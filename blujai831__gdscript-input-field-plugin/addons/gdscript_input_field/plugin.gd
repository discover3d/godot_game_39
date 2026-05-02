@tool
extends EditorPlugin
## Adds a GDScript input field to the EditorLog.

var _field: CodeEdit


## Traverses the editor's interface tree in search of the EditorLog.
func _find_editor_log(start: Node = null) -> Node:
	if not start:
		start = get_editor_interface().get_base_control()
	var result: Node = null
	if start.get_class() == 'EditorLog':
		result = start
	else:
		for child in start.get_children():
			result = _find_editor_log(child)
			if result:
				break
	return result


## Our desired parent should be the second child of the EditorLog.
func _find_parent_for_field() -> VBoxContainer:
	var editor_log := _find_editor_log()
	if editor_log:
		return editor_log.get_child(1) as VBoxContainer
	else:
		return null


## Creates and executes an Expression from a given code string.
func _exec(code: String) -> Variant:
	var expr := Expression.new()
	var error := OK
	var result: Variant
	error = expr.parse(code)
	if error == OK:
		result = expr.execute(
			[], get_editor_interface().get_edited_scene_root()
		)
		if expr.has_execute_failed():
			error = FAILED
	if error == OK:
		return result
	else:
		push_error(expr.get_error_text())
		return error


## Executes and clears the field the instant it contains line breaks.
func _on_field_text_changed() -> void:
	if _field.text.contains("\n") or _field.text.contains("\r"):
		var code := _field.text.replace("\n", '').replace("\r", '')
		_field.text = ""
		if not code.is_empty():
			print("> %s" % code)
			var result := _exec(code)
			print("=> %s" % var_to_str(result))


## Creates the input field, connects it to our handler, and inserts it.
func _enter_tree() -> void:
	_field = CodeEdit.new()
	_field.text_changed.connect(_on_field_text_changed)
	_field.caret_blink = true
	_field.scroll_fit_content_height = true
	_field.placeholder_text = "Evaluate GDScript Expression"
	var parent := _find_parent_for_field()
	if parent:
		parent.add_child(_field)
	else:
		push_error("Couldn't find the EditorLog's first VBoxContainer")
		queue_free()


## Disconnects and deletes the input field.
func _exit_tree() -> void:
	_field.text_changed.disconnect(_on_field_text_changed)
	_field.queue_free()
