"""Reuse the unchanged direction and annulus primitives from the B11 proof."""
import importlib.util
from pathlib import Path
_spec=importlib.util.spec_from_file_location("shell11_topology",Path(__file__).resolve().parent.parent/"shell11"/"topology.py")
_module=importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_module)
comps,canonical,annuli,map_data,directed,DIRECTIONS=(_module.comps,_module.canonical,_module.annuli,_module.map_data,_module.directed,_module.DIRECTIONS)
