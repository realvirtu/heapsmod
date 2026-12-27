# HeapsMod

HeapsMod is a modding framework designed specifically for the [Heaps](https://heaps.io) game engine.

## Installation

- Run `haxelib install heapsmod`.
- Add `-lib heapsmod` to your hxml.

Check out the [sample project](sample) to know how to get things working.

## Scripting

HeapsMod uses [hxScript](https://github.com/MeguminBOT/hxscript) for running Haxe code at runtime, allowing for a more flexible modding system.

If you want a class to be extendable in scripts, you need to make a scripted version of it as done below. Scripts can still extend the original class.

```haxe
class ScriptedDummyClass extends DummyClass implements hxscript.IScripted {}
```