#!/usr/bin/env python3
"""Replay the relaxed recovery-capacity census from the earlier standalone census."""
from pathlib import Path
import sys
def once(s,a,b):
    if s.count(a)!=1: raise ValueError(f'expected one anchor: {a[:80]}')
    return s.replace(a,b)
def patch(s):
    s=once(s,'#include "golden_joint_capacity_agent93.hpp"','#include "golden_mark_recovery_agent93.hpp"')
    s=once(s,'long long types=0,options=0,solves=0,nodes=0,strict=0;','long long types=0,options=0,solves=0,nodes=0,strict=0; long long mopt=0,mtest=0,mgood=0,mref=0,mstates=0,mhit=0,mcap=0;')
    s=once(s,'if(pair<NEED||pair<=v.joint)return;','if(pair<NEED)return;')
    a='int ans=solver.solve();solves++;nodes+=solver.nodes;if(ans<pair)strict++;v.joint=max(v.joint,ans);'
    s=once(s,a,a+'''if(ans<NEED)return;
 vector<joint93::DemandSwitch> dem;for(int S:switches){int cap=0;for(int i=0;i<7;i++)if(!(S>>i&1))cap+=pop(adj[i]&S);int cc=max(0,NEED-(m-cap)),dd=0;for(;dd<=W;dd++){int cover=0;for(int C=0;C<128;C++)if(pop(C)==dd){int z=0;for(int i=0;i<7;i++)if(!(S>>i&1))z+=pop(adj[i]&S&((C>>i&1)?127:C));cover=max(cover,z);}if(cover>=cc)break;}assert(dd<=W);dem.push_back({(unsigned)S,dd});}
 auto mark=joint93::mark_caps(solver,NEED,15-R,dem);mopt++;mtest+=mark.coverTests;mgood+=mark.coverGood;mref+=mark.refined;
 for(int a=1;a<=15-R;a++)for(int u=0;u<=R-a;u++)for(int v=0;v<=7-a;v++)for(int p=max(0,u+v-R);p<=min(u,v);p++){
  bool old=true;for(int s=1;s<=7;s++)if(sig[s]){int cap=0;for(int b=max(p,u-(R-7));b<=min({u,7,7-v+p});b++){int x=b-p,y=v-p,z=7-x-y,cc=0;for(int i=0;i<=x;i++)for(int j=0;j<=y;j++)if(R-u+i-j>=a){auto C=[](int n,int k){if(k<0||k>n)return 0;int x=1;for(int i=1;i<=k;i++)x=x*(n-i+1)/i;return x;};cc+=C(x,i)*C(y,j)*C(z,s-i-j);}cap=max(cap,cc);}if(cap<sig[s])old=false;}
  auto cap=mark.caps[joint93::state_index(a,u,v,p)];if(cap[0]>=0)assert(old);if(old){mstates++;mhit+=cap[0]<0;}if(cap[0]>=0&&mark.demand[0]>0){mcap+=cap[0]<mark.demand[0];}
 }
''')
    s=once(s,'<<" nodes="<<nodes<<"\\n";','<<" nodes="<<nodes<<"\\n";cerr<<"MARK options="<<mopt<<" tests="<<mtest<<" good="<<mgood<<" refined="<<mref<<" old states="<<mstates<<" new hit exclusions="<<mhit<<" partial capacity="<<mcap<<"\\n";')
    return s
if __name__=='__main__':
    if len(sys.argv)!=3: raise SystemExit(__doc__)
    Path(sys.argv[2]).write_text(patch(Path(sys.argv[1]).read_text()),encoding='utf-8')
