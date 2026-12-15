#!/usr/bin/env python3
from pathlib import Path
import runpy
p=Path(__file__).parent
runpy.run_path(str(p/'patch_reciprocal12.py'))
s=(p/'parking_full_only12.cpp').read_text()
def repl(a,b):
 global s
 assert s.count(a)==1,(a,s.count(a));s=s.replace(a,b)
repl('#include "parking_reciprocal_transfer12.hpp"','#include "parking_reciprocal_transfer12.hpp"\n#include "parking_prefix_moments12.hpp"')
repl('onlyfull=true;prepare();','onlyfull=true;prepare();bool moments=getenv("MOMENT_PREFIX")!=nullptr;if(moments)moment12::build();')
repl('recip12::prefix_anchor(h);','if(moments)moment12::anchor(h);else recip12::prefix_anchor(h);')
repl('if(recip12::rounds)recip12::save_full();','moment12::done();if(recip12::rounds)recip12::save_full();')
(p/'parking_moment12.cpp').write_text(s)
