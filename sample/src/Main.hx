package;

import h2d.Bitmap;
import h2d.Text;
import heapsmod.util.ModUtil;
import heapsmod.HeapsMod;
import hxd.App;
import hxd.Res;

class Main extends App
{
	override function init()
	{
		super.init();

		// Initialize HeapsMod

		HeapsMod.init({
			apiVersion: version -> return version >= 1
		});

		HeapsMod.enableMods(HeapsMod.scan().map(meta -> return meta.dir));

		var modsText:Text = new Text(hxd.res.DefaultFont.get(), s2d);
		modsText.setPosition(20, 20);
		modsText.text = 'Enabled mods:\n\n';
		modsText.text += HeapsMod.getEnabledMods().join('\n');

		// Icons

		var icon1:Bitmap = new Bitmap(ModUtil.getIcon('testmod1'), s2d);
		icon1.scale(0.25);
		icon1.setPosition(s2d.width - icon1.tile.width * icon1.scaleX - 20, 20);

		var icon2:Bitmap = new Bitmap(ModUtil.getIcon('testmod2'), s2d);
		icon2.scale(0.25);
		icon2.setPosition(icon1.x, icon1.y + icon1.tile.height * icon1.scaleY + 20);

		// Kitty

		var kitty:Bitmap = new Bitmap(Res.kitty.toTile(), s2d);

		kitty.x = (s2d.width - kitty.tile.width) / 2;
		kitty.y = (s2d.height - kitty.tile.height) / 2;
	}

	static function main()
	{
		Res.initEmbed();

		new Main();
	}
}
