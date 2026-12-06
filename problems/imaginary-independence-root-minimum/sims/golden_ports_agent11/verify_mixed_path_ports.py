#!/usr/bin/env python3
"""Exact degree-dependent pendant-path and pendant-leaf certificate, common P."""
from verify_path_ports import N,P,F,SCALE,BETA,D,ONE,mul,exp_any,lm,point_check,check,sm

# Each row: (base degree d, finite tail start K, small and intermediate allowed counts).
# Counts K and above are certified by a disk bound, not enumeration.
TABLES={
 'path':[(1,45,[0,1,2,3,4,44]),(2,46,[0,1,2,3,44,45]),(3,47,[0,1,2,44,45,46]),(4,48,[0,1,44,45,46,47]),(5,48,[0,45,46,47])],
 'leaf':[(1,45,[0,1,2,3,4,11,12,13,14,15,22,23,24,25,26,33,34,35,36,37,38,43,44]),(2,46,[0,1,2,3,11,12,13,14,22,23,24,25,33,34,35,36,37,43,44,45]),(3,47,[0,1,2,11,12,13,23,24,34,35,36,43,44,45,46]),(4,48,[0,1,12,23,34,35,43,44,45,46,47]),(5,48,[0,34,43,44,45,46,47])]
}

def main():
 L,S=D['L'],D['S'];z,re=lm(F(0),F(0));point_check(z,L);assert all(a<=b for a,b in zip(L,S));z=check(S,S)
 tests=1;leaves=z[0];dep=z[1];nx=N.index((-1,0));wide=[10000000]*len(N)
 for kind,table in TABLES.items():
  T=S if kind=='path' else L;delta=-F(T[nx],10000);assert delta>0
  for d,K,counts in table:
   assert all(0<=m<K for m in counts)
   eta=min(F(0),-F(P[nx],10000))*d;t=F(mul(BETA,exp_any(-K*delta-eta))[1],SCALE);assert 0<t<1
   rad=t/(1-t);assert all(F(c,10000)**2>rad**2*(a*a+b*b) for (a,b),c in zip(N,P))
   print('CASE',kind,d,K,'tail',float(rad),flush=True)
   for m in counts:
    for tag,n,out in [('CAVITY',d-1,P),('ROOT',d,wide)]:
     cs=sm((n,P),(m,T))
     if n==0 and m==0:
      point_check(lm(F(0),F(0))[0],out);z=(0,0,0.)
     else:z=check(cs,out)
     tests+=1;leaves+=z[0];dep=max(dep,z[1]);print(tag,m,z,flush=True)
 print('ALL EXACT PASS',tests,'image/root tests',leaves,'boundary leaves','maxdepth',dep,flush=True)
if __name__=='__main__':main()
