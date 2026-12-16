#!/usr/bin/env python3
"""Exact certificate for arbitrary attached bounded-degree modules and mixed core."""
from verify_robust_arms import Q,N,F,SCALE,BETA,D,mul,exp_any,lm,point_check,check,sm
from pathlib import Path
import json
HERE=Path(__file__).parent
S={1:D['S'],**{b:json.loads((HERE/f'module_S{b}.json').read_text()) for b in (2,3,4)}}
def main():
 L=D['L'];a=F(Q[N.index((-1,0))],10000);assert a==F(1926,10000)
 r=F(1,40);assert all(F(q,10000)**2>r*r*(i*i+j*j) for (i,j),q in zip(N,Q))
 t=F(mul(BETA,exp_any(-F(1617,500)))[1],SCALE);assert 0<t<1 and t/(1-t)<r
 wide=[10000000]*len(N);z0=lm(F(0),F(0))[0];point_check(z0,L)
 tests=[('core cavity',sm((4,Q)),Q),('core root',sm((5,Q)),wide)]
 for b,T in S.items():
  assert all(type(t) is int for t in T);assert len(T)==len(N);assert all(l<=s<=q for l,s,q in zip(L,T,Q))
  delta=-F(T[N.index((-1,0))],10000);assert delta=={1:F(1617,10000),2:F(1187,10000),3:F(98,10000),4:F(-1212,10000)}[b]
  print('module degree',b+1,'real lower bound',delta,flush=True)
  for k in range(1,b+1):tests.append((f'module {b+1} {k} children',sm((k,T)),T))
 total=0;deep=0
 for label,cs,out in tests:
  z=check(cs,out);total+=z[0];deep=max(deep,z[1]);print(label,z,flush=True)
 print('ALL EXACT PASS',len(tests),'image/root tests',total,'boundary leaves','maxdepth',deep,flush=True)
if __name__=='__main__':main()
