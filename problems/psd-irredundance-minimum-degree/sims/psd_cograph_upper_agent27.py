#!/usr/bin/env python3
"""Scalar upper PSD parameters and forbidden-induced-pattern diagnostics.
Uses the binary cotree convention from psd_cograph_gap_agent27.py.
"""
from dataclasses import dataclass
from functools import lru_cache
from psd_cograph_gap_agent27 import values, all_cotrees, modular, fold

@dataclass(frozen=True)
class Upper:
    n: int
    complete: bool
    universal: bool
    gamma: int
    m: int       # min P-white size
    ell: int     # min nondominating A-white size
    sigma: int   # min maximal nontrivial-fort-free white size

    @property
    def a(self): return min(self.gamma,self.ell)

@lru_cache(None)
def upper(T):
    if T is None:return Upper(1,True,True,1,1,0,1)
    op,A,B=T;x,y=upper(A),upper(B)
    n=x.n+y.n
    if not op:
        return Upper(n,False,False,x.gamma+y.gamma,x.m+y.m,
                     min(x.ell+y.m,x.m+y.ell),x.sigma+y.sigma)
    if x.complete and y.complete:
        return Upper(n,True,True,1,1,0,1)
    uni=x.universal or y.universal
    gamma=1 if uni else 2
    nc=[z for z in (x,y) if not z.complete]
    ell=min(z.ell for z in nc);sigma=min(z.sigma for z in nc)
    c=[]
    for z in (x,y):
        if not z.complete:c.append(z.m)
        elif z.n>=2:c.append(2)
        if z.n>=2:c.append(1+max(2,z.a))
    if x.n>=2 and y.n>=2:c.append(4)
    if x.a<=1 and y.a<=1:c.append(2)
    return Upper(n,False,uni,gamma,min(c),ell,sigma)

@lru_cache(None)
def max_table(T):
    from psd_module_profiles_agent27 import WHITE,BLUE,compose_aug
    if T is None:return {WHITE:0,BLUE:1}
    op,A,B=T;q=(2,1) if op else (0,0);d={}
    for a,x in max_table(A).items():
        for b,y in max_table(B).items():
            s=compose_aug(q,(a,b));d[s]=max(d.get(s,-1),x+y)
    return d

def profile_upper(T):
    from psd_module_profiles_agent27 import maximal_ir,minimal_forcing
    d=max_table(T)
    return max(v for s,v in d.items() if minimal_forcing(s)),max(v for s,v in d.items() if maximal_ir(s))

def literal_upper(T):
    from psd_module_profiles_agent27 import closure_spectra,expand
    I,F,_,_=closure_spectra(expand(modular(T)))
    return max(F),max(I)

@lru_cache(None)
def patterns(T):
    # Presence of P3, claw, K2 join 3K1, 2P3, cone(2P3), K5,5.
    if T is None:return (False,)*6
    op,A,B=T;a,b=patterns(A),patterns(B);x,y=values(A),values(B)
    if not op:
        return (a[0] or b[0],a[1] or b[1],a[2] or b[2],
                a[3] or b[3] or (a[0] and b[0]),a[4] or b[4],a[5] or b[5])
    return (a[0] or b[0] or x.alpha>=2 or y.alpha>=2,
            a[1] or b[1] or x.alpha>=3 or y.alpha>=3,
            a[2] or b[2] or a[1] or b[1] or (x.edge and y.alpha>=3) or (y.edge and x.alpha>=3),
            a[3] or b[3],a[4] or b[4] or a[3] or b[3],
            a[5] or b[5] or (x.alpha>=5 and y.alpha>=5))

def main():
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--max-order',type=int,default=12);p.add_argument('--literal-order',type=int,default=8)
    args=p.parse_args();N=L=free=0
    for n in range(1,args.max_order+1):
        cnt=eqfree=0
        for T in all_cotrees(n):
            a=values(T);u=upper(T);z=n+a.isolates-u.sigma;i=n+a.isolates-u.m
            assert (z,i)==profile_upper(T),(T,u,profile_upper(T))
            if n<=args.literal_order:
                assert (z,i)==literal_upper(T),(T,u,literal_upper(T));L+=1
            pat=patterns(T)
            if not (pat[2] or pat[4] or pat[5]):
                assert z==i,(T,u,pat);eqfree+=1
            cnt+=1
        N+=cnt;free+=eqfree
        print(f'n={n} cographs={cnt}, obstruction-free={eqfree}',flush=True)
    print(f'PASS {N} upper profile cross-checks, {L} literal closure, {free} obstruction-free equality checks')
    I=lambda n:fold(0,(None,)*n)
    P3=(1,None,I(2));Y=(1,fold(1,(None,None)),I(3));Z=(1,None,(0,P3,P3));W=(1,I(5),I(5))
    for T in (Y,Z,W):
        u=upper(T);assert u.sigma-u.m==1
        print('obstruction:',u.n,u.n-u.sigma,u.n-u.m)

if __name__=='__main__':main()
