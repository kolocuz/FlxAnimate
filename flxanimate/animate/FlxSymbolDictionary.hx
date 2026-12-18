package flxanimate.animate;

import flixel.FlxG;
import haxe.extern.EitherType;
import haxe.io.Path;

class FlxSymbolDictionary
{
	var _parent:FlxAnim;

	var _mcFrame:Map<String, Int> = [];

	var _symbols:Map<String, FlxSymbol> = [];

	public var length(default, null):Int;

	public function new()
	{
		_symbols = [];
	}


	public function getLibrary(library:String)
	{
		var path = Path.directory(Path.addTrailingSlash(library));

		var libraries:Map<String, FlxSymbol> = [];
		for (instance in _symbols.keys())
		{
			if (path == instance)
				libraries.set(path, _symbols.get(path));
		}

		return libraries;
	}

	public function existsSymbol(symbol:String)
	{
		return _symbols.exists(symbol);
	}

	public function getSymbol(symbol:String)
	{
		return _symbols.get(symbol);
	}

	public function addSymbol(item:FlxSymbol, ?forceReplace:Bool = false)
	{
		var key:String = item.name;
		if (_symbols.exists(key) && !forceReplace)
			key += " Copy";
		_symbols.set(key, item);
		length++;
	}

	public function addLibrary(library:Map<String, FlxSymbol>, ?overrideSymbol:Bool = false)
	{
		for (symbol in library)
		{
			addSymbol(symbol, overrideSymbol);
		}
	}

	public function removeLibrary(library:String)
	{
		var bool:Bool = false;

		var library = getLibrary(library);

		for (symbol in library)
		{
			if (removeSymbol(symbol))
				bool = true;
		}

		return bool;
	}
	public function removeSymbol(entry:EitherType<FlxSymbol, String>)
	{
		var key:String = Std.isOfType(entry, FlxSymbol) ? cast(entry, FlxSymbol).name : cast entry;
		var deleted:Bool = _symbols.remove(key);
		if (deleted)
			length--;
		return deleted;
	}
}
