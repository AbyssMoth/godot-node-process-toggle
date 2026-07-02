@tool
extends EditorPlugin

# Точка входа editor-плагина.
# Регистрирует inspector-плагин, который рисует чекбокс "Process Enabled"
# в самом верху Inspector для любой выбранной Node.

var _inspector_plugin: EditorInspectorPlugin

func _enter_tree() -> void:
	_inspector_plugin = preload("res://addons/abyss_moth/node_process_toggle/node_process_inspector.gd").new()
	# У EditorInspectorPlugin нет get_undo_redo(), поэтому передаём менеджер
	# отмены из EditorPlugin здесь.
	_inspector_plugin.undo_redo = get_undo_redo()
	add_inspector_plugin(_inspector_plugin)

func _exit_tree() -> void:
	if _inspector_plugin:
		remove_inspector_plugin(_inspector_plugin)
		_inspector_plugin = null
