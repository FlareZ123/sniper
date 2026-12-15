"""Generate the extension of A148's exact phase checker; no solver."""
from pathlib import Path
import sys
base=Path(__file__).with_name("four_nine_phase148.cpp").read_text()
anchor='#include "four_nine_phase148_advanced.inc"'
gate='  if(pairs&&recordQuads&&(!quadCuts(z,s,200000)||!units(z,s)))return false;'
assert base.count(anchor)==1 and base.count(gate)==1
base=base.replace(anchor,anchor+'\n#include "four_nine_syndrome35.inc"')
base=base.replace(gate,'  if(pairs&&!syndrome35::run(z,s))return false;\n'+gate)
Path(sys.argv[1]).write_text(base)
