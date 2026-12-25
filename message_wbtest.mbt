///|
test "SSE message preserves the difference between an omitted id and a reset id" {
  let event = SseMessage::new(
    event_name="message",
    data="first\nsecond",
    origin="https://example.org",
  )
  let reset = SseMessage::new(
    event_name=event.event_name,
    data=event.data,
    origin=event.origin,
    id="",
  )
  assert_eq(event.id, None)
  assert_eq(reset.id, Some(""))
  assert_eq(reset.data, event.data)
}
