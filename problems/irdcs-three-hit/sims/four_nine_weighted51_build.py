"""Build the weighted exact-phase extension from the unchanged A148 base."""
from pathlib import Path
import sys
base=Path(__file__).with_name("four_nine_phase148.cpp").read_text()
anchor='#include "four_nine_phase148_advanced.inc"'
gate='        if(pairs&&(!paircuts(s,c,omit,R)||!conditionalCuts(z,s,c,omit,R)))return false;'
assert base.count(anchor)==1 and base.count(gate)==1
base=base.replace(anchor,anchor+'\n#include "four_nine_weighted51.inc"')
base=base.replace(gate,'        if(pairs&&j==0&&!weighted51::pass(z,s,c,omit,R,it%2))return false;\n'+gate)
Path(sys.argv[1]).write_text(base)
