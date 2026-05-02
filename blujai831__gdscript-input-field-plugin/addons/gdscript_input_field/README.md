## GDScript Input Field Plugin

This is a plugin for Godot 4 that adds a GDScript input field
to the bottom of the editor output panel.

## Installation

Copy the directory `addons/gdscript_input_field`
into the directory `[your project]/addons`,
such that you wind up with `[your project]/addons/gdscript_input_field`.

You can then enable or disable the plugin in Godot under
`Project -> Project Settings... -> Plugins`.

Enabling it should place a new input field in the `Output` panel,
underneath `Filter Messages`, with the placeholder text
`Evaluate GDScript Expression`.

## Usage

The field functions like a REPL: you may type a GDScript expression there
and then a line break (return / enter), and the expression will be consumed
and evaluated, and its result printed to the log above.

This plugin can only evaluate expressions. An "expression"
is almost any valid code that's neither a declaration nor a block statement.
For more information, see:
https://docs.godotengine.org/en/stable/tutorials/scripting/evaluating_expressions.html

In the context of the expressions evaluated,
`self` is the root node of the scene you have open in the editor.
If you have no scene open in the editor, there will be no `self`;
in this case, you can still evaluate expressions,
but will have no access to any non-global non-static properties or methods.
