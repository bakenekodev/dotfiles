// Opens the shipped confirm dialog for the focused pane, then closes itself: mod.open (a key) can't pass props.
import { View, div } from "gpui-kit";
import { focused, panes, openOverlay, closeOverlay, props, checking } from "herdr";

export default class ClosePane extends View {
  init() {
    if (checking()) return;
    const pane = focused()?.pane;
    closeOverlay(props()?.overlay);
    if (!pane) return;
    const name = panes().find((p) => p.pane === pane)?.title || pane;
    openOverlay({ mod: "confirm", kind: "dialog", width: 360, height: 150, props: {
      title: "Close pane?",
      detail: `"${name}" and its terminal will end.`,
      command: { name: "pane.close", args: { pane } },
    } });
  }

  render() {
    return div();
  }
}
