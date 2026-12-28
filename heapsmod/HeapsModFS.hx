package heapsmod;

import haxe.io.Path;
import heapsmod.format.ParseFormat;
import hxd.fs.FileEntry;
import hxd.fs.FileSystem;
import hxd.fs.LocalFileSystem;
import hxd.fs.MultiFileSystem;
import hxd.res.Loader;
import hxd.Res;

using Lambda;

/**
 * Filesystem class for HeapsMod.
 */
class HeapsModFS extends MultiFileSystem
{
	/**
	 * The `HeapsModFS` instance.
	 */
	public static var instance:HeapsModFS;

	/**
	 * A local filesystem used for mods.
	 */
	public static var modFS:LocalFileSystem;

	/**
	 * The original filesystem used.
	 */
	public static var baseFS:FileSystem;

	public function new(fs:FileSystem)
	{
		instance = this;

		modFS = try new LocalFileSystem(HeapsMod.config.modRoot, null) catch (e) null;
		baseFS = fs;

		super([baseFS]);
	}

	/**
	 * Same as `dir`, but checks subdirectories.
	 */
	public function dirRecursive(path:String):Array<FileEntry>
	{
		var result:Array<FileEntry> = [];

		for (entry in dir(path))
		{
			if (entry.isDirectory)
			{
				result = result.concat(dirRecursive(entry.path));

				continue;
			}

			result.push(entry);
		}

		return result;
	}

	override function get(path:String):FileEntry
	{
		return ParseFormat.parse(path, super.get(path));
	}

	override function dir(path:String):Array<FileEntry>
	{
		var result:Array<FileEntry> = [];

		for (fs in fs)
		{
			var entries:Array<FileEntry> = try fs.dir(path) catch (e) [];

			for (entry in entries)
			{
				if (result.exists(file -> return Path.normalize(file.path) == Path.normalize(entry.path) && file.isDirectory == entry.isDirectory)) continue;

				result.push(entry);
			}
		}

		return result;
	}

	override function dispose()
	{
		Res.loader = new Loader(baseFS);

		fs.remove(baseFS);

		modFS?.dispose();

		modFS = null;
		baseFS = null;
		instance = null;

		super.dispose();
	}
}
