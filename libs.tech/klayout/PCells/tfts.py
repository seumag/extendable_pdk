# -*- coding: utf-8 -*-
"""
Created on Fri Aug 21 19:58:10 2026

@author: Labdoc
"""
import pya

def tft(origin=pya.Point(0,0),
                  W=60, L=30,
                  sd_overlap=10,
                  semi_margin=10,
                  diel_margin=10,
                  gate_margin=10,
                  contact_extend = 10):


    ox, oy = origin.x, origin.y

    # --- source/drain metal ---------------------------------------------------
    # Source: left of channel, extends left by contact_w
    # Drain:  right of channel, extends right by contact_w
    # Both overlap into channel by sd_overlap

    contact_w = L/2 + contact_extend + diel_margin
    # source contact pad + channel overlap
    src_box = pya.Box(
        -L/2 - contact_w,      # left edge
        W/2,                        # bottom
        -L/2 + sd_overlap,      # right edge (overlaps channel)
        W/2,                        # top
    )
   

    # drain contact pad + channel overlap
    drn_box = pya.Box(
       L/2 - sd_overlap,      # left edge (overlaps channel)
        -W/2,                        # bottom
        L/2 + contact_w,       # right edge
        W/2,                        # top
    )
    

    # --- semiconductor island -------------------------------------------------
    # Covers channel + sd_overlap on both sides + semi_margin beyond S/D


    semi_box = pya.Box(
        -L/2 - sd_overlap - semi_margin,
        -W/2 - semi_margin,
        L/2 + sd_overlap + semi_margin,
        W/2 + semi_margin
    )
   

    # --- gate dielectric ------------------------------------------------------
    # Covers semiconductor + diel_margin on all sides

    diel_box = pya.Box(
        semi_box.left  - diel_margin,
        semi_box.bottom - diel_margin,
        semi_box.right  + diel_margin,
        semi_box.top    + diel_margin
    )
  

    # --- gate metal -----------------------------------------------------------
    # Covers channel width + gate_margin on both sides (Y)
    # Covers channel length + gate_margin on both sides (X)
    # Does NOT extend over S/D contacts — only over channel region


    gate_box = pya.Box(
         -L/2 -gate_margin,     # extends gate_margin past channel
         -W/2 - gate_margin + diel_margin+ contact_extend,
         L/2 + gate_margin,
        W/2 + gate_margin + diel_margin+ contact_extend)
    
    geom = {}
    geom['sd']= [drn_box, src_box]
    geom['semi']= semi_box
    geom['diel']= diel_box
    geom['gate']= gate_box

    # --- pin locations --------------------------------------------------------
    pins = {
        "S":   pya.Point(ox - L/2 - contact_w/2, oy),   # source center
        "D":   pya.Point(ox + L/2 +contact_w/2, oy),   # drain center
        "G":   pya.Point(ox, oy + W/2 + gate_margin),   # gate top center
        
    }

    return geom, pins


DEFAULT_LAYERS = {
    "sd":   pya.LayerInfo(1, 0),   # source/drain metal
    "semi": pya.LayerInfo(2, 0),   # semiconductor
    "diel": pya.LayerInfo(3, 0),   # gate dielectric
    "gate": pya.LayerInfo(4, 0),   # gate metal
}

def instantiate(cell, geom, layers=None):
    if layers==None:
        layers=DEFAULT_LAYERS
    for elem in geom[0]:
        cell.shapes(layers[elem]).insert(geom[0][elem])
        
    