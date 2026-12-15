#!/usr/bin/env python3
"""Translation-invariant size-62 quotient CNF, using the existing certified allocation bounds."""
import itertools,collections,argparse
class CNF:
    def __init__(self,n):self.n=n;self.cl=[];self.T=self.new();self.cl.append((self.T,))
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

def encode(w,alloc,roota,mod3=False):
    # quotient by allones and t=(1<<w)-1; canonical representative min.
    t=(1<<w)-1;mask=511
    def fold(x):return min(x,x^t,x^mask,x^t^mask)
    V=sorted(set(fold(x) for x in range(512)));ix={v:i for i,v in enumerate(V)}
    assert len(V)==128
    N=tuple(tuple(ix[fold(v^(1<<j))] for j in range(9)) for v in V)
    F=list(range(1,129));c=CNF(128);c.bounds(F,31,31)
    hist,out={147:((9,0,2,2),(2,0,0,0)),150:((9,0,2,2),(3,0,0,0)),197:((7,1,2,2),(2,0,0,0)),207:((7,1,2,2),(3,0,0,0))}[alloc]
    Z=[];O=[];H=[]
    for i,nei in enumerate(N):
        s=c.total([F[y] for y in nei],7)
        c.add(s[1]);c.add(-s[6]);z=s[2:6];Z.append(z);c.add(F[i],-z[-1]);o=[c.and2(-F[i],a) for a in z];O.append(o);H.append(c.xor(z))
    for j in range(4):
        num=sum(hist[j:]);c.bounds([z[j] for z in Z],num,num)
        num=sum(out[j:]);c.bounds([o[j] for o in O],num,num)
    c.add(F[ix[0]]);c.add(Z[ix[0]][3]);
    # Root has 6 selected neighbors counted with multiplicity; permute separately within blocks.
    assert 0<=roota<=w and 0<=6-roota<=9-w
    for j in range(9):
        selected=(j<roota) if j<w else (j-w<6-roota)
        c.add(F[ix[fold(1<<j)]] if selected else -F[ix[fold(1<<j)]])
    for i,nei in enumerate(N):c.eq(F[i],c.xor([H[j] for j in nei]))
    c.bounds(H,hist[0]+hist[2],hist[0]+hist[2]);surplus=(3*hist[0]+5*hist[2]-31)//2
    charges=[]
    for i,nei in enumerate(N):
        b=c.total([H[j] for j in nei],9)
        for k in (3,5,7,9):charges.append(c.and2(F[i],b[k-1]))
    c.bounds(charges,surplus,surplus)
    # all characters of the quotient: lift to original 9-coordinate characters annihilating both relations.
    for q in range(1,512):
        if q.bit_count()%2 or (q&t).bit_count()%2:continue
        weight=q.bit_count();ls=[F[i] for i,v in enumerate(V) if (v&q).bit_count()%2]
        lam=9-2*weight
        if weight==8:c.bounds(ls,15,16)
        if weight==2:
            Q=2*sum((i+1)**2*n for i,n in enumerate(hist));tau=2*sum((i+1)*n for i,n in enumerate(out))
            E=8*Q-3*62*62+440*62-16384-16*tau
            from math import isqrt
            a=isqrt(E)//2*2
            c.bounds(ls,max(0,(62-a+3)//4),min(31,(62+a)//4))
    # Sorted neighboring coverages within each selected/unselected block.
    for group in (range(0,roota),range(roota,w),range(w,w+6-roota),range(w+6-roota,9)):
        group=list(group)
        for u,v in zip(group,group[1:]):
            for a,b in zip(Z[ix[fold(1<<u)]],Z[ix[fold(1<<v)]]):c.add(a,-b)
    if mod3:
        rr=[]
        for z in Z:
            one=c.and2(z[0],-z[1]);four=z[3];r1=-c.and2(-one,-four);r2=c.and2(z[1],-z[2]);r0=c.and2(-r1,-r2);rr.append((r0,r1,r2))
        offsets=[0]+[fold((1<<a)^(1<<b)) for a,b in itertools.combinations(range(9),2)]
        counts=collections.Counter(offsets)
        for i,v in enumerate(V):
            st=(c.T,-c.T,-c.T)
            for q,m in counts.items():
                m%=3
                if not m:continue
                j=ix[fold(v^q)];nex=tuple(c.new() for _ in range(3));c.add(*nex)
                for a,b in itertools.combinations(nex,2):c.add(-a,-b)
                for a in range(3):
                    for b in range(3):c.add(-st[a],-rr[j][b],nex[(a+m*b)%3])
                st=nex
            c.add(st[1])
    return c
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('w',type=int);p.add_argument('alloc',type=int);p.add_argument('roota',type=int);p.add_argument('path');p.add_argument('--mod3',action='store_true');a=p.parse_args();c=encode(a.w,a.alloc,a.roota,a.mod3);c.output(a.path);print(c.n,len(c.cl))
