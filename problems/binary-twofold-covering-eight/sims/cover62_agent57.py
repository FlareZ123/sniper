#!/usr/bin/env python3
"""Exact necessary-condition CNF for the surviving size-62 twofold covers.
Folded 9-cube model; all constraints justified by the accompanying proof.
The 16 allocations are the survivors of A4/A96 (not re-proved here).
"""
import argparse
from itertools import combinations
MASK=511
V=tuple(v for v in range(512) if v.bit_count()<=4)
ix={v:i for i,v in enumerate(V)}
assert len(V)==256
def fold(v):return v if v.bit_count()<=4 else v^MASK
N=tuple(tuple(ix[fold(v^(1<<j))] for j in range(9)) for v in V)
assert all(len(set(n))==9 for n in N)
assert all(i in N[j] for i,n in enumerate(N) for j in n)
F=list(range(1,257))
ALLOC={10:((13,5,5,2),(4,0,0,0)),22:((16,2,6,2),(4,0,0,0)),34:((18,2,4,3),(4,0,0,0)),82:((14,4,4,3),(4,0,0,0)),106:((17,1,5,3),(4,0,0,0)),122:((19,1,3,4),(4,0,0,0)),135:((21,1,1,5),(4,0,0,0)),147:((18,0,4,4),(4,0,0,0)),150:((18,0,4,4),(6,0,0,0)),159:((20,0,2,5),(4,0,0,0)),162:((20,0,2,5),(6,0,0,0)),188:((14,2,4,4),(2,1,0,0)),192:((14,2,4,4),(3,0,1,0)),197:((14,2,4,4),(4,0,0,0)),199:((14,2,4,4),(4,1,0,0)),207:((14,2,4,4),(6,0,0,0))}
class CNF:
    def __init__(self):self.n=256;self.cl=[];self.T=self.new();self.cl.append((self.T,))
    def new(self):self.n+=1;return self.n
    def add(self,*lits):
        if self.T in lits:return
        s=set(lits)-{-self.T}
        if any(-x in s for x in s):return
        self.cl.append(tuple(sorted(s,key=lambda x:(abs(x),x))))
    def and2(self,a,b):
        if a==self.T:return b
        if b==self.T:return a
        if -a==self.T or -b==self.T or a==-b:return -self.T
        if a==b:return a
        r=self.new();self.add(-r,a);self.add(-r,b);self.add(r,-a,-b);return r
    def xor2(self,a,b):
        if a==self.T:return -b
        if b==self.T:return -a
        if a==-self.T:return b
        if b==-self.T:return a
        if a==b:return -self.T
        if a==-b:return self.T
        r=self.new();self.add(a,b,-r);self.add(-a,-b,-r);self.add(a,-b,r);self.add(-a,b,r);return r
    def xor(self,ls):
        r=-self.T
        for x in ls:r=self.xor2(r,x)
        return r
    def total(self,ls,cap=None):
        if not ls:return []
        if cap is None:cap=len(ls)
        if cap<=0:return []
        if len(ls)==1:return list(ls)
        a=self.total(ls[:len(ls)//2],cap);b=self.total(ls[len(ls)//2:],cap)
        n=min(cap,len(ls));r=[self.new() for _ in range(n)]
        ap=[self.T]+a+[-self.T];bp=[self.T]+b+[-self.T]
        for i in range(len(a)+1):
            for j in range(len(b)+1):
                k=i+j
                if 0<k<=n:self.add(-ap[i],-bp[j],r[k-1])
                if k<n:self.add(ap[i+1],bp[j+1],-r[k])
        for x,y in zip(r,r[1:]):self.add(x,-y)
        return r
    def bounds(self,ls,lo,hi):
        assert 0<=lo<=hi<=len(ls),(len(ls),lo,hi)
        r=self.total(ls,min(hi+1,len(ls)))
        if lo:self.add(r[lo-1])
        if hi<len(ls):self.add(-r[hi])
        return r
    def eq(self,a,b):self.add(-a,b);self.add(a,-b)
    def lex_le(self,A,B,guard=()):
        prefix=self.T
        for a,b in zip(A,B):
            if a==b:continue
            self.add(*(-x for x in guard),-prefix,-a,b)
            prefix=self.and2(prefix,-self.xor2(a,b))
    def output(self,p):
        with open(p,'w') as f:
            f.write(f'p cnf {self.n} {len(self.cl)}\n')
            for c in self.cl:f.write(' '.join(map(str,c))+' 0\n')
def encode(alloc,m2,lex=True,split=False,profile=False,mod3=False,witness=False):
    hist,out=ALLOC[alloc]
    c=CNF();
    if m2==8:
        # Analytic rootShellCap theorem: this branch is impossible.
        c.add();return c
    Z=[];O=[];H=[]
    c.bounds(F,62,62)
    for i,nei in enumerate(N):
        s=c.total([F[y] for y in nei],7)
        c.add(s[1]);c.add(-s[6])
        z=s[2:6];Z.append(z)
        c.add(F[i],-z[-1]);o=[c.and2(-F[i],a) for a in z];O.append(o)
        H.append(c.xor(z))
    for j in range(4):
        num=sum(hist[j:]);c.bounds([z[j] for z in Z],num,num)
        num=sum(out[j:]);c.bounds([o[j] for o in O],num,num)
    c.add(F[ix[0]]);c.add(Z[ix[0]][3]);
    for j in range(9):c.add(F[ix[1<<j]] if j<6 else -F[ix[1<<j]])
    c.bounds([F[i] for i,v in enumerate(V) if v.bit_count()==2],m2,m2)
    for i,nei in enumerate(N):c.eq(F[i],c.xor([H[j] for j in nei]))
    if lex:
        for group in (list(range(6)),list(range(6,9))):
            for u,v in zip(group,group[1:]):
                for a,b in zip(Z[ix[1<<u]],Z[ix[1<<v]]):c.add(a,-b)
            for u,v in combinations(group,2):
                eq=[-c.xor2(a,b) for a,b in zip(Z[ix[1<<u]],Z[ix[1<<v]])]
                perm=[]
                for w in V:
                    w2=w
                    if ((w>>u)^(w>>v))&1:w2^=(1<<u)|(1<<v)
                    perm.append(F[ix[w2]])
                c.lex_le(F,perm,eq)
    even=[v if v.bit_count()%2==0 else v^MASK for v in V]
    for j in range(9):
        ls=[F[i] for i,v in enumerate(even) if (v>>j)&1]
        c.bounds(ls,29,33)
    if split:
        from math import isqrt
        Q=sum((i+1)**2*n for i,n in enumerate(hist));tau=sum((i+1)*n for i,n in enumerate(out))
        energy=8*Q-3*62*62+440*62-16384-16*tau
        assert energy>=0
        a=isqrt(energy)//2*2
        for i,j in combinations(range(9),2):
            ls=[F[k] for k,v in enumerate(even) if ((v>>i)^(v>>j))&1]
            c.bounds(ls,(62-a)//2,(62+a)//2)
    if witness:
        odd=hist[0]+hist[2]
        c.bounds(H,odd,odd)
        surplus=(3*hist[0]+5*hist[2]-62)//2
        assert 2*surplus==3*hist[0]+5*hist[2]-62 and surplus>=0
        charges=[]
        for i,nei in enumerate(N):
            b=c.total([H[j] for j in nei],9)
            # For selected x, b is odd and >=1. Its charge is (b-1)/2.
            # Each selected odd witness incidence is counted once, and the
            # total of these charges is exactly surplus.
            for k in (3,5,7,9):charges.append(c.and2(F[i],b[k-1]))
        c.bounds(charges,surplus,surplus)
    if profile:
        from radial57 import profiles
        shell=[[i for i,v in enumerate(V) if v.bit_count()==d] for d in range(5)]
        pvars=[]
        rows=list(profiles(hist,m2))
        # Every actual root supplies a row of this necessary profile census.
        if not rows:
            c.add()
        else:
            mt=c.total([F[i] for i in shell[3]],max(m[3] for m,h in rows)+1)
            zs={(d,j):c.total([Z[i][j] for i in shell[d]],min(len(shell[d]),max(sum(h[k][d] for k in range(j,4)) for m,h in rows)+1)) for d in range(1,5) for j in range(4)}
            def exact_under(P,rs,k):
                if k:c.add(-P,rs[k-1])
                if k<len(rs):c.add(-P,-rs[k])
            for m,h in rows:
                P=c.new();pvars.append(P);exact_under(P,mt,m[3])
                for d in range(1,5):
                    for j in range(4):exact_under(P,zs[d,j],sum(h[k][d] for k in range(j,4)))
            c.add(*pvars)
    if mod3:
        # Residue indicators and deterministic ternary addition. The third
        # state is represented explicitly, with a truth-table implication
        # for each pair of input states. Start at residue 0.
        rr=[]
        for z in Z:
            one=c.and2(z[0],-z[1]);four=z[3]
            r1=-c.and2(-one,-four)
            r2=c.and2(z[1],-z[2]);r0=c.and2(-r1,-r2)
            rr.append((r0,r1,r2))
        for i,v in enumerate(V):
            st=(c.T,-c.T,-c.T)
            for j,w in enumerate(V):
                d=min((v^w).bit_count(),9-(v^w).bit_count())
                if d not in (0,2):continue
                nex=tuple(c.new() for _ in range(3))
                c.add(*nex)
                for a,b in combinations(nex,2):c.add(-a,-b)
                for a in range(3):
                    for b in range(3):c.add(-st[a],-rr[j][b],nex[(a+b)%3])
                st=nex
            c.add(st[1])
    return c
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('path');p.add_argument('alloc',type=int,choices=ALLOC);p.add_argument('m2',type=int,choices=range(5,9));p.add_argument('--no-lex',action='store_true');p.add_argument('--split',action='store_true');p.add_argument('--profile',action='store_true');p.add_argument('--mod3',action='store_true');p.add_argument('--witness',action='store_true');a=p.parse_args()
    c=encode(a.alloc,a.m2,not a.no_lex,a.split,a.profile,a.mod3,a.witness);c.output(a.path);print(c.n,len(c.cl))
