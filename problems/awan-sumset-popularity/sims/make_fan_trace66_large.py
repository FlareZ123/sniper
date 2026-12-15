"""Generate accelerated 64-bit fan enumeration with in-process root-jet checks.
Keep the audited M8 baseline model untouched; only widen bitsets, add a final
certificate stage, extend bounded degree/ray limits and report the new stage.
"""
from pathlib import Path
s=Path('fan_fast66.cpp').read_text()
changes=[
 ('#include <algorithm>','#include "trace66.hpp"\n#include <algorithm>'),
 ('using Mask=uint32_t;','using Mask=uint64_t;'),
 ('__builtin_popcount(', '__builtin_popcountll('),
 ('__builtin_ctz(', '__builtin_ctzll('),
 ('all.size()<32','all.size()<64'),
 ('M<=8&&','M<=10&&'),
 ('second=0,residual=0','second=0,trace2=0,residual=0'),
 ('second+=s.second;residual', 'second+=s.second;trace2+=s.trace2;residual'),
 ('else{st.residual++;output(out,fi,n,on);}', 'else{V c;for(int i=0;i<(int)all.size();i++)c.push_back(coefficient(i,on));uint64_t seed=6613+n*1009+uint64_t(fi)*1000003+on*65537;for(unsigned i=0;i<ss.size();i++)seed+=(i+1)*ss[i];if(trace66::witness(all,c,n,seed))st.trace2++;else{st.residual++;output(out,fi,n,on);}}'),
 ('<<" residual="<<st.residual','<<" trace2="<<st.trace2<<" residual="<<st.residual'),
 ('<<" residual="<<total.residual','<<" trace2="<<total.trace2<<" residual="<<total.residual'),
 ('at M<=8 all ray coordinates\n // <=21, hence projection coordinates <=21, candidates <=42 and |t|<=1764.\n // n<=6 => |jet| < 25*25*1764^5*21 < 2^80.','at M<=10 ray coordinates <=55; projections <=55,\n // candidates <=110, |t|<=12100. At most 35 forms, n<=6.\n // |jet| < 35*35*12100^5*55 < 2^90.'),
]
for a,b in changes:
 assert a in s,a
 s=s.replace(a,b)
Path('fan_trace66.cpp').write_text(s)
