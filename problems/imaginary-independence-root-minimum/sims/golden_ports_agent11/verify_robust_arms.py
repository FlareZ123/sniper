#!/usr/bin/env python3
"""Exact all-base-degree mixed small/large path-arm zero-free certificate."""
from verify_path_ports import N,F,SCALE,BETA,D,mul,exp_any,lm,point_check,check,sm
from pathlib import Path
import json
Q=json.loads(Path(__file__).with_name('robust_Q_0.025.json').read_text())
def main():
 L,S=D['L'],D['S'];assert len(Q)==len(N) and all(type(q) is int and q>0 for q in Q)
 point_check(lm(F(0),F(0))[0],L);assert all(l<=s<=q for l,s,q in zip(L,S,Q))
 a=F(Q[N.index((-1,0))],10000);delta=-F(S[N.index((-1,0))],10000)
 assert delta>0 and 6*delta/5>=a
 r=F(1,40);assert all(F(q,10000)**2>r*r*(i*i+j*j) for (i,j),q in zip(N,Q))
 t=F(mul(BETA,exp_any(-20*delta))[1],SCALE);assert 0<t<1 and t/(1-t)<r
 wide=[10000000]*len(N)
 tests=[('path',S,S),('cavity',sm((4,Q)),Q),('root',sm((5,Q)),wide)]
 total=0;deep=0
 for label,cs,out in tests:
  z=check(cs,out);total+=z[0];deep=max(deep,z[1]);print(label,z,flush=True)
 print('ALL EXACT PASS',len(tests),'image/root tests',total,'boundary leaves','maxdepth',deep,flush=True)
if __name__=='__main__':main()
