// Opens the shipped confirm dialog for the focused tab, then closes itself: mod.open (a key) can't pass props.
import { View, div } from "gpui-kit";
import { focused, spaces, panes, openOverlay, closeOverlay, props, checking } from "herdr";

export default class CloseTab extends View {
  init() {
    if (checking()) return;
    const id = focused()?.tab;
    closeOverlay(props()?.overlay);
    if (!id) return;
    const tab = spaces().flatMap((s) => s.tabs).find((t) => t.id === id);
    const name = tab?.named ? tab.name : panes().find((p) => p.pane === focused()?.pane)?.title || tab?.name || id;
    openOverlay({ mod: "confirm", kind: "dialog", width: 360, height: 150, props: {
      title: "Close tab?",
      detail: `"${name}" and its terminals will end.`,
      command: { name: "tab.close", args: { id, confirmed: true } },
    } });
  }

  render() {
    return div();
  }
}
