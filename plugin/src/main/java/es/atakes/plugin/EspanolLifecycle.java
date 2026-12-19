package es.atakes.plugin;

import android.content.Context;

import com.atak.plugins.impl.AbstractPluginLifecycle;

/** Punto de entrada que ATAK carga desde assets/plugin.xml. */
public class EspanolLifecycle extends AbstractPluginLifecycle {

    public EspanolLifecycle(Context ctx) {
        super(ctx, new EspanolMapComponent());
    }
}
