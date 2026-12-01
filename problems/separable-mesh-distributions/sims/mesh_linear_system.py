#!/usr/bin/env python3
"""Construct an ordinary finite polynomial system for any at-most-linear
mesh-pattern count on separable permutations, directly from interval states.

The bottom-up bounded profile and top-down context profile closures terminate
by the degree theorem. The equations count canonical signed binary trees.
The code evaluates their coefficients without symbolic elimination.
"""
from collections import Counter
from itertools import product
import argparse,random
from mesh_degree import Geometry
from mesh_profile import profile,histogram

class LinearSystem:
    def __init__(self,tau,mask):
        G=Geometry(tau);d,degs,_=G.degree(mask,True);self.degree=d
        if d<0:raise ValueError('underlying permutation must be separable')
        if d>1:raise ValueError('superlinear maximum: not algebraic')
        self.root=G.root
        loops=G.loops(mask);N=G.n
        T=[[(0,0,0)] for _ in range(2)]
        for q in range(1,N):
            if not G.accessible[q]:continue
            for e in (0,1):
                if loops[q]>>(2*e)&1:T[e].append((q,0,q))
                if loops[q]>>(2*e+1)&1:T[e].append((0,q,q))
            for e,j,h in G.splits[q]:T[e].append((j,h,q))
        useful={G.root}
        for q in reversed(range(N)):
            if q in useful:
                for j,h,r in T[0]+T[1]:
                    if q==r:useful.update((j,h))
        zero=[q for q in sorted(useful) if degs[q]==0];one=[q for q in sorted(useful) if degs[q]==1]
        assert len(zero)+len(one)==len(useful)
        self.zero=zero;self.one=one;zid={q:i for i,q in enumerate(zero)};oid={q:i for i,q in enumerate(one)}
        self.b0=tuple(int(G.length[q]<=1) for q in zero)
        self.b1=tuple(int(G.length[q]==1) for q in one)
        self.T0=[[] for _ in range(2)];self.T1=[[] for _ in range(2)];self.TL=[[] for _ in range(2)];self.TR=[[] for _ in range(2)]
        for e in (0,1):
            for j,h,q in T[e]:
                if q not in useful:continue
                if q in zid:self.T0[e].append((zid[j],zid[h],zid[q]))
                elif j in zid and h in zid:self.T1[e].append((zid[j],zid[h],oid[q]))
                elif j in oid:self.TL[e].append((oid[j],zid[h],oid[q]))
                else:self.TR[e].append((zid[j],oid[h],oid[q]))
        self.zroot=zid.get(G.root)
        self.croot=tuple(int(q==G.root) for q in one)
        # Every profile in this closure is attainable on some signed binary tree.
        B={self.b0}
        while True:
            old=set(B)
            for l,r in product(old,repeat=2):
                for e in (0,1):B.add(self.join(e,l,r))
            if B==old:break
        self.B=sorted(B)
        # The context vectors are actual outside counts; any attainable sibling
        # profile can be inserted independently of the rest of the context.
        C={self.croot}
        while True:
            old=set(C)
            for c,b in product(old,self.B):
                for e in (0,1):C.update((self.left(e,c,b),self.right(e,c,b)))
            if C==old:break
        self.C=sorted(C)
    def join(self,e,l,r):
        b=[0]*len(self.zero)
        for j,h,q in self.T0[e]:b[q]+=l[j]*r[h]
        return tuple(b)
    def left(self,e,c,r):
        b=[0]*len(self.one)
        for j,h,q in self.TL[e]:b[j]+=c[q]*r[h]
        return tuple(b)
    def right(self,e,c,l):
        b=[0]*len(self.one)
        for j,h,q in self.TR[e]:b[h]+=c[q]*l[j]
        return tuple(b)
    def toll(self,e,c,l,r):return sum(c[q]*l[j]*r[h] for j,h,q in self.T1[e])
    def leaf_toll(self,c):return sum(a*b for a,b in zip(c,self.b1))
    def terms(self):
        # (sign, parent bottom, parent outside, left bottom, left outside,
        #  right bottom, right outside, local exponent)
        for e,l,r,c in product(range(2),self.B,self.B,self.C):
            yield (e,self.join(e,l,r),c,l,self.left(e,c,r),r,self.right(e,c,l),self.toll(e,c,l,r))
    def hist(self,N):
        # type -1 leaf; type e internal root. Whole is sum of types.
        whole=[{} for _ in range(N+1)];roots=[[{} for _ in range(N+1)] for _ in range(2)]
        if N:whole[1]={(self.b0,c):Counter({self.leaf_toll(c):1}) for c in self.C}
        terms=list(self.terms())
        for n in range(2,N+1):
            for e,b,c,l,cl,r,cr,t in terms:
                out=None
                for i in range(1,n):
                    lc=(whole[i] if i==1 else roots[1-e][i]).get((l,cl));rc=whole[n-i].get((r,cr))
                    if lc and rc:
                        if out is None:out=roots[e][n].setdefault((b,c),Counter())
                        for j,a in lc.items():
                            for h,z in rc.items():out[t+j+h]+=a*z
            for e in (0,1):
                for key,v in roots[e][n].items():whole[n].setdefault(key,Counter()).update(v)
        out=[]
        for W in whole:
            h=Counter()
            for b in self.B:
                for t,a in W.get((b,self.croot),{}).items():h[t+(b[self.zroot] if self.degree==0 else 0)]+=a
            out.append(h)
        return out
    def equations(self):
        # Leaf and root grammar with a single y_{e,b,c} per internal sign.
        B={b:i for i,b in enumerate(self.B)};C={c:i for i,c in enumerate(self.C)}
        Y=lambda e,b,c:f'Y{e}_{B[b]}_{C[c]}'
        X=lambda b,c:f'x*t^{self.leaf_toll(c)}' if b==self.b0 else '0'
        eq={Y(e,b,c):[] for e,b,c in product(range(2),self.B,self.C)}
        for e,b,c,l,cl,r,cr,t in self.terms():
            eq[Y(e,b,c)].append(f't^{t}*({X(l,cl)}+{Y(1-e,l,cl)})*({X(r,cr)}+{Y(0,r,cr)}+{Y(1,r,cr)})')
        out=[]
        for b in self.B:
            t=b[self.zroot] if self.degree==0 else 0;c=self.croot
            out.append(f't^{t}*({X(b,c)}+{Y(0,b,c)}+{Y(1,b,c)})')
        return eq,out

def check(N=6,trials=200):
    from itertools import permutations
    rng=random.Random(14141201);checks=0;maxsize=(0,None);cases=[]
    for k in (1,2):
        for tau in permutations(range(k)):
            G=Geometry(tau)
            for m in range(1<<((k+1)**2)):
                if G.degree(m) in (0,1):cases.append((tau,m))
    while trials:
        k=rng.randrange(3,6);tau=list(range(k));rng.shuffle(tau);tau=tuple(tau);m=rng.randrange(1<<((k+1)**2));d=Geometry(tau).degree(m)
        if d in (0,1):cases.append((tau,m));trials-=1
    for tau,m in cases:
        S=LinearSystem(tau,m);want=histogram(profile(tau,m),N);got=S.hist(N)
        assert got==want,(tau,m,got,want)
        checks+=N
        size=len(S.B)*len(S.C)
        if size>maxsize[0]:maxsize=(size,(tau,m,len(S.B),len(S.C)))
    print(len(cases),'patterns;',checks,'exact histogram comparisons; max profile product',maxsize)

if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--check',type=int);p.add_argument('--trials',type=int,default=200);p.add_argument('--pattern',default='123');p.add_argument('--mask',type=int,default=65535);p.add_argument('--equations',action='store_true');p.add_argument('-n',type=int,default=6);a=p.parse_args()
 if a.check is not None:check(a.check,a.trials)
 else:
  S=LinearSystem(tuple(int(v)-1 for v in a.pattern),a.mask);print('degree',S.degree,'bottom/context sizes',len(S.B),len(S.C));print(S.hist(a.n))
  if a.equations:
   eq,out=S.equations()
   for k,v in eq.items():print(k,'=', ' + '.join(v) or '0')
   print('F =',' + '.join(out))
