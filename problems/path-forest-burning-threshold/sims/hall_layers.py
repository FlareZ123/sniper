#!/usr/bin/env python3
"""Hall modular differences and exact layer swaps; integer-only constructions."""
from pathlib import Path
from sys import path
from math import isqrt
from random import Random
path.insert(0,str(Path(__file__).resolve().parents[2]/'comb-burning-greedy'/'sims'))
from comb_constant_agent19 import prefix
from linear import centered_path

def hall(z):
    """Two permutations p,q of 0..n-1 with p_i-q_i == z_i mod n.
    Implements Hall (1952)'s two-difference replacement via alternating holes.
    """
    n=len(z);assert sum(z)%n==0
    b=[0]*n;label=list(range(n));row=list(range(n));out=list(range(n))
    for i in range(n-1):
        a0,a1=row[i],row[-1];assert a0!=a1
        u,v=out[a0],out[a1];label[a0]=label[a1]=-1
        b[i]=z[i]%n;b[-1]=(b[-1]-b[i])%n
        active=i;pending=n-1
        for _ in range(n):
            a=(u-b[active])%n
            old=label[a];oldc=out[a]
            label[a]=active;row[active]=a;out[a]=u
            if old<0:
                c=a1 if a==a0 else a0
                assert label[c]<0 and (c+b[pending])%n==v
                label[c]=pending;row[pending]=c;out[c]=v
                break
            active=old;u,v=v,oldc
        else:raise AssertionError('Hall replacement failed')
    p=[out[a] for a in row];q=row
    assert sorted(p)==sorted(q)==list(range(n))
    assert all((a-b-c)%n==0 for a,b,c in zip(p,q,z))
    return p,q

def compatible_slots(rel):
    """For a path, choose permutations x,y with x_j==y_(j+1) or
    x_j+y_(j+1)==n-1 according to rel[j] (False/True)."""
    n=len(rel)+1;t=sum(rel);A=[]
    for i in range(t//2):A += [i,n-1-i]
    reserve=None
    if t%2:
        if n%2:A.append(n//2)
        else:A.append(t//2);reserve=n-1-t//2
    assert len(set(A))==t
    used=set(A)
    if reserve is not None:used.add(reserve)
    B=[i for i in range(n) if i not in used]
    if reserve is not None:B.append(reserve)
    x=[];y=[None];itA=iter(A);itB=iter(B)
    for c in rel:
        s=next(itA if c else itB);x.append(s);y.append(n-1-s if c else s)
    x.append(next(itB));y[0]=(n*(n-1)//2)-sum(y[1:])
    assert sorted(x)==sorted(y)==list(range(n))
    return x,y

def layers(q,z,pattern,G):
    """Exact correction z in half-weight units, using R*n consecutive odds."""
    n=len(z);R=len(pattern);assert R%2==0 and pattern==pattern[::-1] and pattern.count('H')==2
    p,v=hall(z);d=[a-b for a,b in zip(p,v)];w=[(a-b)//n for a,b in zip(z,d)]
    assert all(a==b+n*c for a,b,c in zip(z,d,w))
    order,flows=centered_path(w)
    gaps={}
    for a in range(R):
        for b in range(a+1,R):
            if {pattern[a],pattern[b]}=={'X','Y'}:
                gaps[b-a]=(a,b)
    rel=[];swaps=[]
    for j,(don,rec,h) in enumerate(flows):
        if not h:rel.append(False);continue
        assert h in gaps,(h,pattern,w)
        a,b=gaps[h];x,y=(a,b) if pattern[a]=='X' else (b,a)
        assert {don,rec}=={order[j],order[j+1]}
        if (don==order[j]) != (x>y):x,y=R-1-x,R-1-y
        assert (don==order[j]) == (x>y)
        rel.append((x<R//2)!=(y<R//2));swaps.append((order[j],x,order[j+1],y))
    x,y=compatible_slots(rel);X=[0]*n;Y=[0]*n
    for j,i in enumerate(order):X[i]=x[j];Y[i]=y[j]
    W=[]
    for l,t in enumerate(pattern):
        a=p if t=='H' and l<R//2 else v if t=='H' else X if t=='X' else Y
        W.append([q+l*n+(s if l<R//2 else n-1-s) for s in a])
    before=[sum(W[l][i] for l in range(R)) for i in range(n)]
    used=set()
    for i,l,j,k in swaps:
        assert (i,l) not in used and (j,k) not in used
        assert (W[l][i]-W[k][j])%n==0
        used.add((i,l));used.add((j,k));W[l][i],W[k][j]=W[k][j],W[l][i]
    base=R*(2*q+R*n-1)//2
    assert all(sum(W[l][i] for l in range(R))==base+z[i] for i in range(n))
    assert all(before[i]==base+d[i] for i in range(n))
    for i in range(n):G[i] += [W[l][i] for l in range(R)]

def simple_prefix(n,A):
    O=[i for i,a in enumerate(A) if a%2];E=[i for i,a in enumerate(A) if not a%2];o=len(O)
    assert o%2==0;G=[[] for _ in A]
    if not o:return 0,G,[0]*n
    h=o//2
    for i in range(h):
        G[O[i]]=[2*n-1-i]
        G[O[h+i]]=[i,h+i,2*n-1-h-i]
    for i,j in enumerate(E,2*h):G[j]=[i,2*n-1-i]
    b=[sum(2*r+1 for r in g) for g in G]
    assert sorted(sum(G,[]))==list(range(2*n))
    assert max(b)-min(b)<=2*n-2
    return 2*n,G,b

def partition(L,A,simple=False):
    n=len(A);assert sum(A)==L*L and min(A)>=0
    if simple:
        assert L==12*n and max(A)-min(A)<=26*n-3
        q,G,b=simple_prefix(n,A);pattern='XXYHYYHYXX'
    else:
        assert n>=4 and L>=9*n-2 and max(A)-min(A)<=n
        o=sum(a%2 for a in A);q=o+(L-o)%(2*n);G,b=prefix(q,A)
        assert max(b)-min(b)<=6*n
        pattern='HXYYXH'
    R=len(pattern);E=(L*L-q*q)//n
    z=[(a-v-E)//2 for a,v in zip(A,b)];assert sum(z)==0 and (L-q)%(2*n)==0 and L-q>=R*n
    layers(q,z,pattern,G)
    for r in range(q+R*n,L,2*n):
        for i in range(n):G[i]+=[r+i,r+2*n-1-i]
    assert sorted(sum(G,[]))==list(range(L))
    assert [sum(2*r+1 for r in g) for g in G]==A
    return G

def forest(A):
    n=len(A);L=12*n;m=isqrt(sum(A));assert min(A)>=144*n and sum(A)==m*m and m>=L
    A=list(A);G=[[] for _ in A]
    from heapq import heapify,heappop,heappush
    H=[(-a,i) for i,a in enumerate(A)];heapify(H)
    for k in range(m,L,-1):
        a,i=heappop(H);A[i]=-a-(2*k-1);assert A[i]>=0
        G[i].append(k-1);heappush(H,(-A[i],i))
    assert max(A)-min(A)<=26*n-3
    Q=partition(L,A,True)
    for i,g in enumerate(Q):G[i]+=g
    return G

def test():
    rng=Random(19);cnt=[0,0,0,0,0]
    for n in list(range(2,101))+[128,257,1000]:
        for _ in range(10):
            z=[rng.randrange(-5*n,5*n) for _ in range(n-1)];z.append(-sum(z));hall(z);cnt[0]+=1
            rel=[rng.randrange(2) for _ in range(n-1)];compatible_slots(rel);cnt[1]+=1
            L=12*n;z=[rng.randrange(26*n-3) for _ in range(n)];a,e=divmod(L*L-sum(z),n);A=[a+x+(i<e) for i,x in enumerate(z)];partition(L,A,True);cnt[2]+=1
            m=L+rng.randrange(0,6*n);A=[144*n]*n;remain=m*m-sum(A)
            if _==0:A[0]+=remain
            else:
                for i in range(n-1):
                    v=rng.randrange(remain+1);A[i]+=v;remain-=v
                A[-1]+=remain
            G=forest(A);assert sorted(sum(G,[]))==list(range(m)) and [sum(2*r+1 for r in g) for g in G]==A;cnt[3]+=1
            if n>=4:
                L=9*n-2+rng.randrange(2*n);z=[rng.randrange(n) for _ in range(n)];a,e=divmod(L*L-sum(z),n);A=[a+x+(i<e) for i,x in enumerate(z)];partition(L,A);cnt[4]+=1
    print('Hall, path slots, near partitions, full forests, comb partitions:',cnt,flush=True)

if __name__=='__main__':test()
