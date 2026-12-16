#!/usr/bin/env python3
"""Exact binary local neighborhood test of the dual polar and half-spin proof.
No database/third-party library. Spaces are literal sets of binary vectors.
The general field-size proof is algebraic; these tests are diagnostics.
"""
from itertools import combinations
from collections import Counter
from functools import lru_cache

def span(basis):
    s=[0]
    for x in basis:
        assert x not in s
        s += [z^x for z in s]
    return frozenset(s)

def basis(s):
    b=[]; t={0}
    for x in sorted(s):
        if x not in t:b.append(x);t|={z^x for z in t}
    assert t==s
    return tuple(b)

def mask(s):return sum(1<<x for x in s)
def dim(s):
    n=len(s);assert n>0 and n&(n-1)==0;return n.bit_length()-1

def intersect_dim(a,b):
    n=(a&b).bit_count();assert n and n&(n-1)==0;return n.bit_length()-1

def subspaces_codim(A,k):
    b=basis(A);n=len(b);assert 0<=k<=n
    if k==1:dual=((h,) for h in range(1,1<<n))
    elif k==2:
        dual=((h,j) for h in range(1,1<<n) for j in range(h+1,1<<n) if j<(h^j))
    else:raise ValueError(k)
    arr=tuple(xor_subset(b,i) for i in range(1<<n))
    for forms in dual:
        yield frozenset(arr[i] for i in range(1<<n) if all((i&h).bit_count()%2==0 for h in forms))

def xor_subset(b,i):
    x=0
    for j,z in enumerate(b):
        if (i>>j)&1:x^=z
    return x

class Geometry:
    def __init__(self,n,kind):
        self.n=n;self.kind=kind;self.extra={'S':0,'O+':0,'O0':1,'O-':2,'HS':0}[kind]
        self.Q=1<<(2*n+self.extra);self.base=(1<<n)-1
    def quadratic(self,x):
        if self.kind=='S':return 0
        n=self.n;v=((x&self.base)&(x>>n)).bit_count()%2
        if self.extra==1:v^=(x>>(2*n))&1
        elif self.extra==2:
            a=(x>>(2*n))&1;b=(x>>(2*n+1))&1;v^=a^b^(a&b)
        return v
    def polar(self,x,y):
        n=self.n
        v=(((x&self.base)&(y>>n)).bit_count()+((y&self.base)&(x>>n)).bit_count())%2
        if self.extra==2:
            v^=((x>>(2*n))&(y>>(2*n+1))&1)^((y>>(2*n))&(x>>(2*n+1))&1)
        return v
    def neighbors(self,A,k):
        seen=set()
        for H in subspaces_codim(A,k):
            hb=basis(H)
            # Select one vector representative of each singular coset of H in H^perp.
            reps=[];visited=set(H)
            for z in range(1,self.Q):
                if z in visited or self.quadratic(z) or any(self.polar(z,h) for h in hb):continue
                reps.append(z);visited.update(x^z for x in H)
            if k==1:
                for z in reps:
                    if z not in A:
                        X=H|frozenset(x^z for x in H);assert len(X)==len(A);seen.add(mask(X))
            else:
                for z,u in combinations(reps,2):
                    if self.polar(z,u) or z in A or u in A or z^u in A:continue
                    X=H|frozenset(x^z for x in H)|frozenset(x^u for x in H)|frozenset(x^z^u for x in H)
                    assert len(X)==len(A);seen.add(mask(X))
        return sorted(seen)

def match(adj,n):
    right=[-1]*n
    def aug(i,seen):
        for j in adj[i]:
            if j in seen:continue
            seen.add(j)
            if right[j]<0 or aug(right[j],seen):right[j]=i;return True
        return False
    return sum(aug(i,set()) for i in sorted(range(n),key=lambda j:len(adj[j])))

def gaussian2(n):return 0 if n<2 else ((1<<n)-1)*((1<<(n-1))-1)//3

def run(n,kind):
    k=2 if kind=='HS' else 1;geo=Geometry(n,kind)
    A=span([1<<j for j in range(n)]);am=mask(A);L=geo.neighbors(A,k)
    rho={'S':2,'O+':1,'O0':2,'O-':4,'HS':2}[kind]
    val=rho*(gaussian2(n) if k==2 else (1<<n)-1)
    assert len(L)==val,(n,kind,len(L),val)
    for d in range(1,n//k+1):
        w=n-k*d;B=span([1<<(n+j) for j in range(k*d)]+[1<<j for j in range(k*d,n)]);bm=mask(B);W=am&bm
        R=geo.neighbors(B,k);assert len(R)==val
        LL={};RR={}
        for arr,C,Opp,store in ((L,am,bm,LL),(R,bm,am,RR)):
            for X in arr:
                r=w-intersect_dim(X,W);dd=(n-intersect_dim(X,Opp))//k
                assert (n-intersect_dim(X,Opp))%k==0
                store.setdefault((dd-d,r),[]).append(X)
        assert {k:len(v) for k,v in LL.items()}=={k:len(v) for k,v in RR.items()}
        c=sum(len(v) for (a,r),v in LL.items() if a==-1);b=sum(len(v) for (a,r),v in LL.items() if a==1)
        if k==1:assert c==(1<<d)-1 and b==rho*(1<<d)*((1<<w)-1)
        else:assert c==gaussian2(2*d) and b==rho*(1<<(4*d))*gaussian2(w)
        for (off,r),left in sorted(LL.items()):
            if off==-1:continue
            right=RR[off,r];target=w+k if off==0 else w
            adj=[[j for j,Y in enumerate(right) if intersect_dim(X,Y)==target] for X in left]
            degrees=list(map(len,adj));assert min(degrees)>0,(kind,n,d,off,r,degrees)
            assert len(set(degrees))==1,(kind,n,d,off,r,degrees)
            if k==1:expected=(1<<d) if off else (1<<(d-1))
            elif off==1:expected=1<<(4*d)
            elif r==1:expected=gaussian2(2*d)-gaussian2(2*d-1)
            else:expected=None
            if expected is not None:assert degrees[0]==expected,(kind,n,d,off,r,degrees[0],expected)
            rdegrees=Counter(j for row in adj for j in row);assert len(rdegrees)==len(right) and set(rdegrees.values())=={degrees[0]}
            # Edge-count Hall already certifies all regular blocks, including the large ones.
            if len(left)<=240:assert match(adj,len(right))==len(left)
            print('block',kind,n,d,'radial',off,'type',r,'size',len(left),'degree',degrees[0],flush=True)
        print('PAIR',kind,n,d,'valency',val,'c/a/b',c,val-c-b,b,flush=True)

if __name__=='__main__':
    for kind in ('S','O+','O0','O-'):
        for n in range(2,5):run(n,kind)
    for n in range(2,7):run(n,'HS')
    print('PASS all exact binary polar witness checks')
