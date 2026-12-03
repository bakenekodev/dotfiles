import { View, image } from "gpui-kit";
import { h_flex } from "gpui-base";
import { theme, window, agents, setBadge, home, readTextFile, writeTextFile, checking } from "herdr";

// A timer, not a native loop: a loop redraws the window every frame, this redraws only on a frame change.
const TICK_MS = 400;
// [frame, ticks]
const SLEEP = [["sleep-0", 2], ["sleep-1", 2]];
const YAWN = [["tired", 4]];
const WAKE = [["tired", 3], ["idle", 5], ["scratch-0", 1], ["scratch-1", 1], ["scratch-2", 1], ["scratch-1", 1],
  ["scratch-0", 1], ["scratch-1", 1], ["idle", 4], ["tired", 3]];
// Per sleep cycle (1.6 s): about one yawn or wake-up a minute and a half.
const EVENT_ODDS = 0.018;

const expand = (seq) => seq.flatMap(([frame, n]) => Array(n).fill(frame));

export default class Kitty extends View {
  init(_props, cx) {
    this.frame = "sleep-0";
    this.queue = [];
    cx.timer.every(TICK_MS, (cx) => {
      const waiting = agents().filter((a) => a.status === "blocked" || a.status === "done").length;
      const badge = waiting ? String(waiting) : null;
      if (badge !== this.badge) {
        setBadge((this.badge = badge));
        // Read by the Hammerspoon menu bar item.
        const path = `${home()}/.cache/herdr-attention`;
        if (!checking()) readTextFile(path).then((old) => writeTextFile(path, String(waiting), old)).catch(() => {});
      }
      if (window()?.visible === false) return;
      if (!this.queue.length) {
        const event = Math.random() < EVENT_ODDS ? (Math.random() < 0.4 ? WAKE : YAWN) : SLEEP;
        this.queue = expand(event);
      }
      const next = this.queue.shift();
      if (next === this.frame) return;
      this.frame = next;
      cx.notify();
    });
  }

  render() {
    return h_flex().size_full().justify_center().items_center().bg(theme().chrome)
      .child(image(`mods/kitty/${this.frame}.png`).w(96).h(96));
  }
}
