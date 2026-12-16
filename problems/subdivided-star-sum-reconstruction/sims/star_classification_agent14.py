#!/usr/bin/env python3
"""Independent exact check of the all-pair S_(1,k,l) sum classification.
Python 3 standard library only. Proof is analytic; this is a finite diagnostic.
"""
from fractions import Fraction
from itertools import product
from math import gcd
import argparse


def classification(k, l):
    assert 2 <= k < l
    K, L = k+1, l+1
    g, h = gcd(k,l), gcd(K,L)
    if g > 1: return 'gcd'
    if h >= 3: return 'block'
    r = L % K
    if k % 2 == 0:
        assert l % 2 == 1 and h == 1
        return 'even' if r == 1 or (r % 2 == 0 and ((K-1)%r == 0 or (K+1)%r == 0)) else 'positive'
    if l % 2 == 0:
        assert h == 1
        return 'odd-even' if r in (1,K-1) else 'positive'
    assert h == 2
    return 'odd-exception' if l == 2*k-1 else 'positive'


def witness(k,l):
    kind=classification(k,l); K,L=k+1,l+1
    if kind=='positive': return None
    if kind=='gcd':
        g=gcd(k,l)
        def p(i): return int(i%g==g-1)-int(i%g==0)
        return [0]+[p(i) for i in range(1,k)]+[0]+[-p(i) for i in range(1,l)]+[0]
    if kind=='block':
        d=gcd(K,L); w=[0]*(d-2)+[1]; rev=w[::-1]
        v=[x-y for x,y in zip((w+[0])*((K+L)//d),(rev+[0])*((K+L)//d))][:-1]
        assert len(v)==k+l+1 and v[k]==0
        return [0]+[v[k-i] for i in range(1,k+1)]+[v[k+i] for i in range(1,l+1)]
    r=L%K
    if kind=='even':
        # q_0=1; cyclic walk in step r, q_i-q_(i-r)=delta_(r-1)-2delta_r+delta_(r+1).
        q=[0]*K; q[0]=1
        for j in range(1,K):
            i=j*r%K
            q[i]=q[(j-1)*r%K]+int(i==(r-1)%K)-2*int(i==r)+int(i==(r+1)%K)
        B=[-q[i]-(0 if i==1 else (-1)**i) for i in range(1,K)]
        C=[q[i%K] for i in range(1,l+1)]; C[-1]-=1
        return [1]+B+C
    if kind=='odd-even':
        B=[0]*k; B[k-1 if r==1 else 0]=-1
        q=[0]+[-B[i-1]-( (-1)**i if 2<=i<=k-1 else 0) for i in range(1,K)]
        return [1]+B+[q[i%K] for i in range(1,l+1)]
    assert kind=='odd-exception'
    B=[-1]+[0]*(k-2)+[-1]
    C=[(-1)**(i+1) if i<k else (-1)**i if k<i<l else 0 for i in range(1,l+1)]
    return [1]+B+C


def incidence(k,l):
    """Direct connected-subtree counts, with the forced-zero center omitted.
    Count center-free branch intervals and independent initial segments through center.
    This does NOT use the proof's multiplied incidence identity or its cyclic recurrence.
    Rows indexed by order-1; columns short, medium, long arms in center-out order.
    """
    arms=(1,k,l); n=2+k+l
    cols=[]
    for a,d in enumerate(arms):
        p,q=[arms[j] for j in range(3) if j!=a]
        for i in range(1,d+1):
            base=[]
            for t in range(n):
                j=t-i
                pairs=max(0,min(p,j)-max(0,j-q)+1)
                base.append(int(t<i)+pairs)
            col=[]; tot=0; span=d-i+1
            for t,z in enumerate(base):
                tot+=z
                if t>=span:tot-=base[t-span]
                col.append(tot)
            cols.append(col)
    return list(map(list,zip(*cols)))


def validate_witness(k,l,v):
    assert len(v)==1+k+l and any(v) and all(z in (-1,0,1) for z in v),(k,l,v)
    m=incidence(k,l)
    assert all(sum(a*b for a,b in zip(row,v))==0 for row in m),(k,l,v)


def exact_kernel(m):
    """Fraction-free-in-spirit small exact RREF (standard Fraction)."""
    a=[[Fraction(x) for x in row] for row in m]; n=len(a[0]); piv=[]; t=0
    for j in range(n):
        i=next((i for i in range(t,len(a)) if a[i][j]),None)
        if i is None:continue
        a[t],a[i]=a[i],a[t]; v=a[t][j]
        a[t]=[x/v for x in a[t]]
        for i,row in enumerate(a):
            if i==t or not row[j]:continue
            v=row[j];a[i]=[x-v*y for x,y in zip(row,a[t])]
        piv.append(j);t+=1
        if t==len(a):break
    free=[j for j in range(n) if j not in piv]; basis=[]
    for j in free:
        v=[Fraction(0)]*n;v[j]=1
        for i,p in enumerate(piv):v[p]=-a[i][j]
        basis.append(v)
    return basis


def has_ternary(basis):
    if not basis:return False
    assert len(basis)<=8, 'diagnostic bound only'
    for a in product((-1,0,1),repeat=len(basis)):
        if any(a) and all(sum(x*y for x,y in zip(a,col)) in (-1,0,1) for col in zip(*basis)):
            return True
    return False


def main():
    p=argparse.ArgumentParser();p.add_argument('--max-k',type=int,default=22);p.add_argument('--span',type=int,default=35);p.add_argument('--rref-k',type=int,default=9);p.add_argument('--rref-span',type=int,default=18);a=p.parse_args()
    count=pos=neg=rr=0; kinds={}
    for k in range(2,a.max_k+1):
        for l in range(k+1,k+a.span+1):
            kind=classification(k,l);kinds[kind]=kinds.get(kind,0)+1;count+=1
            v=witness(k,l)
            if v is not None:validate_witness(k,l,v);neg+=1
            else:pos+=1
            if k<=a.rref_k and l<=k+a.rref_span:
                # Exact independent decision whenever nullity is small enough.
                basis=exact_kernel(incidence(k,l))
                if len(basis)<=8:
                    assert has_ternary(basis)==(v is not None),(k,l,kind,len(basis))
                    rr+=1
    print('PASS',count,'pairs;',neg,'explicit ternary kernels;',pos,'positive classifications;',rr,'independent exact RREF decisions;',kinds)
if __name__=='__main__':main()
