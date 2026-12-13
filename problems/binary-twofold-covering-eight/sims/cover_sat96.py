#!/usr/bin/env python3
"""Folded Q9 encoding for a distinct binary double covering of Q8.
Uses threshold totalizers, explicit parity witnesses and stabilizer lex leaders.
Every auxiliary predicate is an equivalence or a proved necessary condition.
"""
import argparse, itertools as it
from pathlib import Path

MASK=511
V=tuple(v for v in range(512) if v.bit_count()<=4)
assert len(V)==256
ix={v:i for i,v in enumerate(V)}
def fold(v): return min(v,v^MASK,key=int.bit_count)
N=tuple(tuple(ix[fold(v^(1<<j))] for j in range(9)) for v in V)
assert all(len(set(n))==9 for n in N)
assert all(x in N[y] for x in range(256) for y in N[x])
D=tuple(tuple(min((v^w).bit_count(),9-(v^w).bit_count()) for w in V) for v in V)
F=list(range(1,257))
class CNF:
    def __init__(self):
        self.n=256; self.cl=[]; self.T=self.new(); self.cl.append((self.T,))
    def new(self): self.n+=1; return self.n
    def add(self,*lits):
        if self.T in lits: return
        x=set(lits)-{-self.T}
        if any(-a in x for a in x): return
        self.cl.append(tuple(sorted(x,key=abs)))
    def and2(self,a,b):
        if a==self.T:return b
        if b==self.T:return a
        if -a==self.T or -b==self.T:return -self.T
        if a==b:return a
        if a==-b:return -self.T
        r=self.new();self.add(-r,a);self.add(-r,b);self.add(r,-a,-b);return r
    def xor2(self,a,b):
        if a==self.T:return -b
        if b==self.T:return -a
        if a==-self.T:return b
        if b==-self.T:return a
        if a==b:return -self.T
        if a==-b:return self.T
        r=self.new(); self.add(a,b,-r);self.add(-a,-b,-r);self.add(a,-b,r);self.add(-a,b,r);return r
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
        n=min(cap,len(ls)); r=[self.new() for _ in range(n)]
        ap=[self.T]+a+[-self.T];bp=[self.T]+b+[-self.T]
        for i in range(len(a)+1):
            for j in range(len(b)+1):
                k=i+j
                if 0<k<=n:self.add(-ap[i],-bp[j],r[k-1])
                if k<n:self.add(ap[i+1],bp[j+1],-r[k])
        for x,y in zip(r,r[1:]):self.add(x,-y)
        return r
    def bounds(self,ls,lo,hi):
        assert 0<=lo<=hi<=len(ls)
        r=self.total(ls,min(hi+1,len(ls)))
        if lo:self.add(r[lo-1])
        if hi<len(ls):self.add(-r[hi])
        return r
    def eq(self,a,b): self.add(-a,b);self.add(a,-b)
    def lex_le(self,A,B,guard=()):
        # If all guard literals are true, A is lexicographically <= B.
        prefix=self.T
        for a,b in zip(A,B):
            if a==b:continue
            self.add(*(-x for x in guard),-prefix,-a,b)
            prefix=self.and2(prefix,-self.xor2(a,b))
    def output(self,p):
        with open(p,'w') as f:
            f.write(f'p cnf {self.n} {len(self.cl)}\n')
            for c in self.cl:f.write(' '.join(map(str,c))+' 0\n')

def encode(m, hist=None, out=None, m2=None, distances=None, parity=True, lex=True, coord=True, extra=False):
    c=CNF(); Z=[]; O=[]; H=[]
    cap=4 if m==62 else 5
    c.bounds(F,m,m)
    for i,nei in enumerate(N):
        s=c.total([F[y] for y in nei],cap+3)
        c.add(s[1]);c.add(-s[cap+2])
        z=s[2:cap+2];Z.append(z)
        # Outside cap one lower than global cap.
        c.add(F[i],-z[-1]);o=[c.and2(-F[i],a) for a in z];O.append(o)
        H.append(c.xor(z))
    if hist is not None:
        assert len(hist)==cap and sum((i+1)*n for i,n in enumerate(hist))==9*m-512
        for j in range(cap):
            num=sum(hist[j:]);c.bounds([z[j] for z in Z],num,num)
    if out is not None:
        assert len(out)==cap and (hist is None or all(x<=y for x,y in zip(out,hist)))
        for j in range(cap):
            num=sum(out[j:]);c.bounds([o[j] for o in O],num,num)
    elif m==62:
        c.bounds([a for o in O for a in o],2,6)
    # Fix a maximum-coverage selected root.  All current size-62 allocations
    # have a root of excess four; a size-63 experiment can separately choose cap.
    root=ix[0];c.add(F[root]);c.add(Z[root][-1]);nsel=2+cap
    for j in range(9):c.add(F[ix[1<<j]] if j<nsel else -F[ix[1<<j]])
    if m2 is not None:
        c.bounds([F[i] for i,v in enumerate(V) if v.bit_count()==2],m2,m2)
    elif m==62:c.bounds([F[i] for i,v in enumerate(V) if v.bit_count()==2],5,8)
    if parity:
        for i,nei in enumerate(N):c.eq(F[i],c.xor([H[j] for j in nei]))
    if distances:
        assert out is not None and out[0]==2 and sum(out)==2
        for i,j in it.combinations(range(256),2):
            if D[i][j] not in distances:c.add(-O[i][0],-O[j][0])
    if lex:
        for group in (list(range(nsel)),list(range(nsel,9))):
            # Order singleton excess, then lex-min among equal-degree transpositions.
            for u,v in zip(group,group[1:]):
                for a,b in zip(Z[ix[1<<u]],Z[ix[1<<v]]):c.add(a,-b)
            for u,v in it.combinations(group,2):
                eq=[-c.xor2(a,b) for a,b in zip(Z[ix[1<<u]],Z[ix[1<<v]])]
                perm=[]
                for w in V:
                    w2=w
                    if ((w>>u)^(w>>v))&1:w2^=(1<<u)|(1<<v)
                    perm.append(F[ix[w2]])
                c.lex_le(F,perm,eq)
    if coord:
        # The even representative of each folded point has even weight.
        even=[v if v.bit_count()%2==0 else v^MASK for v in V]
        for j in range(9):
            ls=[F[i] for i,v in enumerate(even) if (v>>j)&1]
            c.bounds(ls,29,33 if m==62 else 34)
    if extra and hist is not None and out is not None:
        # Exact low-Walsh-energy constraint by unary increments in each weight-1/2 split.
        Q=sum((i+1)**2*n for i,n in enumerate(hist));tau=sum((i+1)*n for i,n in enumerate(out))
        energy=8*Q-3*m*m+440*m-16384-16*tau
        assert energy>=0
        even=[v if v.bit_count()%2==0 else v^MASK for v in V]
        indicators=[]
        for k in (1,2):
            for S in it.combinations(range(9),k):
                mask=sum(1<<j for j in S); ls=[F[i] for i,v in enumerate(even) if (v&mask).bit_count()%2]
                R=c.total(ls,m)
                base=m%2
                # Each absolute Fourier coefficient contributes square. Build thresholds.
                vals=list(range(base+2,int(energy**.5)+1,2))
                if k==1:vals=[a for a in vals if a<=(4 if m==62 else 5)]
                for a in vals:
                    low=(m-a)//2; high=(m+a)//2
                    # abs>=a iff count<=low or count>=high; disjoint.
                    lit=-c.and2(R[low],-R[high-1])
                    indicators.extend([lit]*(a*a-(a-2)**2))
                if vals:
                    a=vals[-1]+2
                else:a=base+2
                low=(m-a)//2;high=(m+a)//2
                if low>=0:c.add(R[low])
                if high<=m:c.add(-R[high-1])
        # Need <= bound; lower is also necessary but omitted for cheap propagation.
        capsum=energy-45*(m%2)
        if capsum<len(indicators):c.bounds(indicators,0,capsum)
    return c

ALLOC={6:((13,5,5,2),(2,0,0,0)),10:((13,5,5,2),(4,0,0,0)),18:((16,2,6,2),(2,0,0,0)),22:((16,2,6,2),(4,0,0,0)),30:((18,2,4,3),(2,0,0,0)),34:((18,2,4,3),(4,0,0,0)),82:((14,4,4,3),(4,0,0,0)),101:((17,1,5,3),(2,0,0,0)),106:((17,1,5,3),(4,0,0,0)),117:((19,1,3,4),(2,0,0,0)),122:((19,1,3,4),(4,0,0,0)),135:((21,1,1,5),(4,0,0,0)),144:((18,0,4,4),(2,0,0,0)),147:((18,0,4,4),(4,0,0,0)),150:((18,0,4,4),(6,0,0,0)),156:((20,0,2,5),(2,0,0,0)),159:((20,0,2,5),(4,0,0,0)),162:((20,0,2,5),(6,0,0,0)),185:((14,2,4,4),(2,0,0,0)),188:((14,2,4,4),(2,1,0,0)),192:((14,2,4,4),(3,0,1,0)),197:((14,2,4,4),(4,0,0,0)),199:((14,2,4,4),(4,1,0,0)),207:((14,2,4,4),(6,0,0,0))}
DIST={6:[3,4],18:[3,4],30:[3],101:[2,3,4],117:[3,4],144:[2,3,4],156:[3],185:[3,4]}

def main():
    p=argparse.ArgumentParser();p.add_argument('path');p.add_argument('--m',type=int,default=62);p.add_argument('--alloc',type=int);p.add_argument('--m2',type=int);p.add_argument('--no-parity',action='store_true');p.add_argument('--no-lex',action='store_true');p.add_argument('--no-coord',action='store_true');p.add_argument('--energy',action='store_true');a=p.parse_args()
    hist,out=ALLOC[a.alloc] if a.alloc is not None else (None,None)
    c=encode(a.m,hist,out,a.m2,DIST.get(a.alloc),not a.no_parity,not a.no_lex,not a.no_coord,a.energy);c.output(a.path);print(c.n,len(c.cl))
if __name__=='__main__':main()
