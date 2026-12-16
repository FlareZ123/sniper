#!/usr/bin/env python3
"""Certifying 2^{O(k)} core classification (excluding O(mk) preprocessing)."""
from functools import lru_cache
from itertools import product, permutations
from collections import defaultdict, Counter
from pinnacle_slack_agent2 import classify as extrema, pinnacle, code, decode

class Fibre:
    def __init__(self,m,s):
        self.m=m;self.s=tuple(s);self.k=len(s);self.ps={x:j for j,x in enumerate(s)}
        self.reg={};r=((0,self.k),)
        for i in range(m,0,-1):
            self.reg[i]=r
            if i in self.ps:
                h=self.ps[i];j=next(j for j,(a,b) in enumerate(r) if a<=h<b)
                a,b=r[j];r=r[:j]+((a,h),(h+1,b))+r[j+1:]
        self.reg[0]=r
        self.initial=(m,)
    @lru_cache(None)
    def moves(self,i,L):
        r=self.reg[i];out=[];off=0
        for j,((a,b),l) in enumerate(zip(r,L)):
            h=b-a;bl=2*h+1 if h else 0
            if i in self.ps:
                p=self.ps[i]
                if a<=p<b:
                    lo=2*(p-a)+1;hi=l-1-(2*(b-p-1)+1)
                    for x in range(lo,hi+1):out.append((off+x,L[:j]+(x,l-1-x)+L[j+1:]))
            elif l>bl:
                S=L[:j]+(l-1,)+L[j+1:]
                out.append((off,S))
                if l>1:out.append((off+l-1,S))
            off+=l
        return tuple(out)
    def op(self,i,st,x,y,join=True):
        z=max(x,y) if join else min(x,y);ms=self.moves(i,st)
        if join:return next(((v,u) for v,u in ms if v>=z),None)
        return next(((v,u) for v,u in reversed(ms) if v<=z),None)
    def combine(self,p,q,join=True):
        st=self.initial;v=[]
        for i in range(self.m,0,-1):
            r=self.op(i,st,p[i-1],q[i-1],join)
            if r is None:return None
            x,st=r;v.append(x)
        return tuple(reversed(v))
    def lattice(self):
        """Assumes bounded and E<=1. Returns (bool, witness codes p,q,g,u or None)."""
        cur={(self.initial,)*4+(False,): ((),)*4}
        for i in range(self.m,min(self.s)-1,-1):
            nxt={}
            for (p,q,g,u,bad),hist in cur.items():
                for (x,P),(y,Q) in product(self.moves(i,p),self.moves(i,q)):
                    gg=self.op(i,g,x,y);assert gg is not None
                    z,G=gg
                    for w,U in self.moves(i,u):
                        if w<max(x,y):continue
                        key=P,Q,G,U,bad or w<z
                        if key not in nxt:nxt[key]=tuple(t+(a,) for t,a in zip(hist,(x,y,z,w)))
            cur=nxt
        for st,hist in cur.items():
            if st[-1]:return False,tuple((0,)*(min(self.s)-1)+tuple(reversed(t)) for t in hist)
        return True,None
    def distributive(self):
        """Assumes lattice and E<=1. Returns (bool, witness codes or None)."""
        cur={(self.initial,)*8+(False,): ((),)*8}
        for i in range(self.m,min(self.s)-1,-1):
            nxt={}
            for (a,b,c,d,e,f,g,h,bad),hist in cur.items():
                for (x,A),(y,B),(z,C) in product(self.moves(i,a),self.moves(i,b),self.moves(i,c)):
                    w,D=self.op(i,d,y,z)
                    v,E=self.op(i,e,x,w,False)
                    p,F=self.op(i,f,x,y,False)
                    q,G=self.op(i,g,x,z,False)
                    r,H=self.op(i,h,p,q)
                    key=A,B,C,D,E,F,G,H,bad or v!=r
                    if key not in nxt:nxt[key]=tuple(t+(a,) for t,a in zip(hist,(x,y,z,w,v,p,q,r)))
            cur=nxt
        for st,hist in cur.items():
            if st[-1]:return False,tuple((0,)*(min(self.s)-1)+tuple(reversed(t)) for t in hist)
        return True,None

def status(n,s):
    """E=empty, U=unbounded, B=bounded nonlattice, N=nondistributive lattice, D=distributive."""
    s=tuple(s);r=extrema(n,s)
    if r is None:return 'E',None
    if not s:return 'D',None
    m=max(s);k=len(s)
    if k==1:return ('D' if m<=4 else 'N'),None
    if r[0]!=r[2] or r[1]!=r[3]:return 'U',r
    if m-2*k-1>=2:return 'B',None # universal surplus theorem
    f=Fibre(m,s);ok,w=f.lattice()
    if not ok:return 'B',w
    ok,w=f.distributive();return ('D' if ok else 'N'),w

def refstatus(P):
    """Literal order masks, local-cover join test, join-prime criterion."""
    P=sorted(P,key=lambda x:(sum(x),x));N=len(P);A=(1<<N)-1;k=len(P[0]);masks=[[0]*(j+1) for j in range(k)]
    for i,p in enumerate(P):
        bit=1<<i
        for j,d in enumerate(p):masks[j][d]|=bit
    us=[];ds=[]
    for m in masks:
        up=m.copy();down=m.copy()
        for d in range(len(m)-2,-1,-1):up[d]|=up[d+1]
        for d in range(1,len(m)):down[d]|=down[d-1]
        us.append(up);ds.append(down)
    U=[];D=[]
    for p in P:
        u=d=A
        for j,x in enumerate(p):u&=us[j][x];d&=ds[j][x]
        U.append(u);D.append(d)
    if U[0]!=A or D[-1]!=A:return 'U'
    for i,p in enumerate(P):
        rem=U[i]^(1<<i);cov=[]
        while rem:
            j=(rem&-rem).bit_length()-1;cov.append(j);rem&=~U[j]
        for j,l in product(cov,repeat=2):
            inter=U[j]&U[l];t=(inter&-inter).bit_length()-1
            if U[t]!=inter:return 'B'
    for i in range(1,N):
        rem=D[i]^(1<<i);j=rem.bit_length()-1
        if D[j]!=rem:continue
        notabove=A^U[i];t=notabove.bit_length()-1
        if D[t]!=notabove:return 'N'
    return 'D'

def check_greedy(nmax=6):
    tests=0
    for n in range(3,nmax+1):
        F=defaultdict(list)
        for w in permutations(range(1,n+1)):
            s=pinnacle(w)
            if not s or max(s)!=n:continue
            F[s].append(code(w))
        for s,P in F.items():
            f=Fibre(n,s);P=sorted(P,key=lambda x:(sum(x),x));idx={p:i for i,p in enumerate(P)}
            U=[sum(1<<j for j,q in enumerate(P) if all(x<=y for x,y in zip(p,q))) for p in P]
            for i,p in enumerate(P):
                for j,q in enumerate(P):
                    inter=U[i]&U[j];r=f.combine(p,q);tests+=1
                    assert bool(inter)==(r is not None)
                    if r is not None:
                        assert r in idx and (inter>>idx[r])&1
                        assert r==min((P[t] for t in range(len(P)) if (inter>>t)&1),key=lambda p:p[::-1])
    return tests

def check_class(nmax=9):
    total=Counter()
    for n in range(3,nmax+1):
        F=defaultdict(list)
        for w in permutations(range(1,n+1)):
            s=pinnacle(w)
            if len(s)<2 or max(s)!=n:continue
            F[s].append(code(w))
        ct=Counter()
        for s,P in F.items():
            expected=refstatus(P);actual,w=status(n,s);assert expected==actual,(n,s,expected,actual)
            ct[actual]+=1
        total.update(ct);print(n,dict(ct),flush=True)
    return total
if __name__=='__main__':
    import sys
    print('greedy exact tests',check_greedy(),flush=True)
    print('classification totals',dict(check_class(int(sys.argv[1]) if len(sys.argv)>1 else 9)),flush=True)
