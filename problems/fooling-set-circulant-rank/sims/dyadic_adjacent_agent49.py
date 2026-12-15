#!/usr/bin/env python3
"""Exact adjacent counterexample lower certificates.
Proof: ../im-results/mersenne-exact-agent49.md.
Usage: python3 dyadic_adjacent_agent49.py PATH_TO_COMPILED_COVER_ENGINE
"""
from fractions import Fraction as F
from collections import Counter
import sys
import dyadic_cover_next49 as cover
from dyadic_exact6_agent49 import IntLinear as Linear,exclude,canon
from outer_axes49 import verify

def mean_fibers(S,p,q,K):
    n=p*p;N=2*n
    def row(i):return [F(j==i) for j in range(N)]
    def add(a,b):return [x+y for x,y in zip(a,b)]
    def sub(a,b):return [x-y for x,y in zip(a,b)]
    def mul(k,a):return [k*x for x in a]
    def proj(j,v,off):
        if j==0:return [F(off<=i<off+n,n) for i in range(N)]
        avg=[F(off<=i<off+n and (i-off-v)%p==0,p) for i in range(N)]
        return sub(avg,proj(0,v,off)) if j==1 else sub(row(off+v),avg)
    def clone(L):
        x=Linear(L.n);x.rows=L.rows.copy();x.bad=L.bad;return x
    Z=[(i,j) for i,j,k in S if k];tw=next(i for i,j in Z if j==3)
    Z={(i^tw,j) for i,j in Z};low={(i^tw,j) for i,j,k in S if i<=1 and k==0}
    eps=1 if (0,0) in Z else -1
    s=F(p+eps*(p-2),p*p);gamma=1-s
    assert 0<gamma<1 and s.denominator==p*p
    mu=F(p*q-1,2*p*q);mu1=-(F(p-1,2*p)+F(q-1,2)*gamma)/q
    B=[mu-F(p-1,2*p),mu,mu-1]
    # Choose only ONE nonzero opposite z-pair. No uniformity assumption.
    for sigma in (1,-1):
        Bp=[-F(p-1,2*p)-mu1,-mu1-(gamma if sigma<0 else 0),-mu1-(gamma if sigma>0 else 0)]
        L=Linear(N);L.add(row(0),F(1,K)-mu);L.add(row(n),mu1)
        for j in range(3):
            signs={i for i in range(2) if (i,j) in low}
            for v in range(n):
                x=proj(j,v,0);y=proj(j,v,n)
                if not signs:L.add(x);L.add(y)
                elif len(signs)==1:L.add(sub(y,mul(1 if 0 in signs else -1,x)))
        if L.bad:continue
        def dfs(L,z):
            if z==3:return True
            w=(0,2,1)[z];v=p;u=n-p
            lv=row(v);lu=row(u);dv=sub(row(v+n),lv);du=sub(row(u+n),lu)
            clv=B[z];clu=B[w];cdv=Bp[z]-B[z];cdu=Bp[w]-B[w]
            opts=[[(dv,-cdv),(du,-cdu)],[(dv,-cdv),(lv,-clv)],[(du,-cdu),(lu,-clu)]]
            for m in range(p+1):
                opts.append([(add(mul(p,lv),mul(m,dv)),-p*clv-m*cdv),(add(mul(p,lu),mul(p-m,du)),-p*clu-(p-m)*cdu)])
            for eqs in opts:
                M=clone(L)
                for r,c in eqs:M.add(r,c)
                if not M.bad and dfs(M,z+1):return True
            return False
        if dfs(L,0):return False
    return True

def adjacent_special(S,b,p,a,q):
    if a!=3:return None
    Z0=[(i,j) for i,j,k in S if k]
    if len(Z0)!=3 or {j for i,j in Z0}!={0,1,3} or any(i>1 for i,j in Z0):return None
    tw=next(i for i,j in Z0 if j==3)
    Z={(i^tw,j) for i,j in Z0};low={(i^tw,j) for i,j,k in S if i<=1 and k==0}
    if len({i for i,j in Z if j<3})!=2:return None
    H=tuple(tuple(j for j in range(4) if (i,j,0) in S) for i in range(2,b+1))
    if not all(hh and max(hh)<=2 for hh in H) or not any(0 in hh and 1 not in hh for hh in H):return None
    if (1,3) in low and (0,3) not in low:return 'denominator'
    if (0,3) in low and (1,3) not in low and mean_fibers(S,p,q,2**(b-1)):return 'mean_fibers'
    return None

oldlb=cover.exactlb
def exactlb(b,p,a,q):
    if b==6:return cover.target((2**b,p**a,q))
    return oldlb(b,p,a,q)
cover.exactlb=exactlb

def profile(b,p,a,q,T,exe):
    T,n,mins=cover.search(b,p,a,q,T,exe)
    ALL=cover.expand(b,p,a,q,T,mins);ct=Counter()
    counts=Counter(canon(S) for S in ALL)
    for s,m in counts.items():
        S=frozenset(s);key=exclude(S,b,p,a,q)
        if key=='surviving':key=adjacent_special(S,b,p,a,q) or key
        assert key!='surviving',(b,p,a,q,s)
        ct[key]+=m
    print('PROFILE',b,p,a,q,T,n,len(mins),len(ALL),dict(ct),flush=True)
    return n,len(mins),len(ALL),ct

def main():
    exe=sys.argv[1]
    a=profile(7,3,3,127,3554,exe)
    assert a==(183974,341,1076,Counter(linear=576,sign_unique=74,rigidity=174,missing_middle=16,A49=8,denominator=220,mean_fibers=8)),a
    b=profile(7,5,3,127,15998,exe)
    assert b==(291736,528,19221,Counter(linear=18684,sign_unique=33,rigidity=156,missing_middle=16,A49=8,denominator=316,mean_fibers=8)),b
    assert verify(128,27,127)==3554
    assert verify(128,125,127)==15998
    print('EXACT UNRESTRICTED MERSENNE RANKS PASS',flush=True)
if __name__=='__main__':main()
