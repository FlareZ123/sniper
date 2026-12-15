#!/usr/bin/env python3
"""Build factored-prefix variant with exact short terminal-run integration."""
from pathlib import Path
import subprocess,sys
here=Path(__file__).resolve().parent
out=Path(sys.argv[1])
subprocess.run([sys.executable,str(here/"build_factored_prefix_agent83.py"),str(out)],check=True)
hdr=out.with_suffix(".hpp")
s=hdr.read_text()
def replace(a,b):
    global s
    assert s.count(a)==1,a[:100]
    s=s.replace(a,b)
replace('#include "prefix_group_factor_agent83.hpp"\nvoid pm_init(){',
        '#include "prefix_group_factor_agent83.hpp"\n#include "prefix_exact_tail_agent83.hpp"\nvoid pm_init(){')
replace(" pm_factor_groups();"," pm_factor_groups();pm_tail_init();")
replace("const auto &r=rows[b][mi];const V *f=v.data()+r.off;",
        "const auto &r=rows[b][mi];const V *f=v.data()+r.off;I128 exact;\n    if(pm_tail_dot(b,mi,S,f,exact)){x+=exact;y+=exact;continue;}")
replace(" vector<vector<uint64_t>> gm(t+1);"," vector<vector<uint64_t>> gm(t+1);vector<vector<I128>> gd(t+1);")
replace("  gm[b].assign(rows[b].size()*pm_flags[t][b].size(),0);",
        "  {gm[b].assign(rows[b].size()*pm_flags[t][b].size(),0);gd[b].assign(gm[b].size(),0);}")
replace("   gm[b][size_t(mrank[M])*pm_flags[t][b].size()+pm_frank[t][P.S]]+=m;",
        "   size_t gi=size_t(mrank[M])*pm_flags[t][b].size()+pm_frank[t][P.S];\n   gm[b][gi]+=m;gd[b][gi]+=I128(m)*layers[t][P.S][P.idx];")
replace("   assert(gm[b][i]==sum+pm_residual[b][i]);",
        "   assert(gm[b][i]==sum+pm_residual[b][i]);I128 exact;\n   if(pm_tail_dot(b,mi,S,layers[t][S].data()+r.off,exact))assert(exact==gd[b][i]);")
hdr.write_text(s)
