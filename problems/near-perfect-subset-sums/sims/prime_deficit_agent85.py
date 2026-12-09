#!/usr/bin/env python3
"""Exact scalar deficit and signed-moment diagnostics (not the asymptotic proof)."""
from itertools import combinations_with_replacement
from math import comb
from fractions import Fraction
from random import Random

def layers(p, mult):
    m=sum(mult); r=m//2
    a=[[0]*p for _ in range(r+1)];a[0][0]=1;n=0
    for x,k in enumerate(mult):
        for _ in range(k):
            n+=1
            for i in range(min(n,r),0,-1):
                b=a[i];c=a[i-1]
                for y in range(p): b[(y+x)%p]+=c[y]
    return a

def finite():
    rng=Random(8512);total=0;profiles=0
    for p in (3,5,7,11,13):
        for c in range(1,p):
            for j in range(1,p-1):
                m=c*p+j
                rs=[r for r in range(1,m//2+1) if r%p>j]
                if not rs:continue
                for poles in ((1,), (2,), (1,1), (3,)):
                    if max(poles)>c:continue
                    d=sum(poles);e=j+d;xs=list(range(len(poles),p));
                    if p<=5:
                        extras=combinations_with_replacement(xs,e)
                    else:
                        extras=[tuple(rng.choice(xs) for _ in range(e)) for _ in range(4)]
                    for E in extras:
                        mult=[c]*p
                        for x,k in enumerate(poles):mult[x]-=k
                        for x in E:mult[x]+=1
                        a=layers(p,mult);profiles+=1
                        for r in rs:
                            assert sum(a[r])==comb(m,r)
                            assert len(set(a[r]))!=1,(p,c,j,r,poles,E)
                            total+=1
    print('scalar diagnostics:',profiles,'profiles,',total,'admissible layers')

def moment(c,t):
    b=(c-1)//2;W=(-1)**b*comb(c-1,b)
    return sum(((-1)**l*comb(c,l)*Fraction(c-2*l,2)**t for l in range(b+1)),Fraction(0))/W

def moments():
    n=0
    for c in range(1,102,2):
        for t in range(0,min(c,13)):
            x=moment(c,t)
            if t%2:assert x==0
            else:assert (-1)**(t//2)*x>0
            if c>=3 and t%2==0:
                rhs=Fraction(1,2**t)-Fraction(c-1,c-2)*sum((Fraction(comb(t,i),2)*moment(c-2,t-i) for i in range(2,t+1,2)),Fraction(0))
                assert x==rhs
            n+=1
    print('signed moments:',n,'exact checks')

def triples():
    checked=0;boxes=0
    for p in (101,1009,2003):
        for j in (1,2,3,4):
            E=[1<<i for i in range(j)];M=1<<j
            T=[(mask.bit_count(),sum(E[i] for i in range(j) if mask>>i&1)) for mask in range(M)]
            assert all(len({z for k,z in T if k==u})==comb(j,u) for u in range(j+1))
            for s in (j+1,p//2,p-1):
                inv=[pow(s-k,-1,p) for k in range(j+1)];t=sum(E)%p;y0=s*t*pow(j,-1,p)%p
                A=sum((-1)**k*comb(j,k)*inv[k] for k in range(j+1))%p
                assert A!=0
                rows=[]
                for y in range(p):
                    labels=[(y-z)*inv[k]%p for k,z in T]
                    wt=sum((-1)**k*x for (k,_),x in zip(T,labels))
                    assert wt%p==A*(y-y0)%p
                    if len(set(labels))==M:
                        assert not set(labels)&set(E)
                        rows.append(set(labels))
                    else:rows.append(None)
                    checked+=1
                used=set();count=0
                for u in range(p):
                    if rows[u] is None or rows[u]&used:continue
                    for v in range(p):
                        w=(u+v-y0)%p
                        if rows[v] is None or rows[w] is None:continue
                        if len(rows[u]|rows[v]|rows[w])!=3*M:continue
                        if (rows[v]|rows[w])&used:continue
                        used|=rows[u]|rows[v]|rows[w];count+=1;break
                    if count>=p//(18*M*M):break
                assert count>=p//(18*M*M),(p,j,s,count)
                boxes+=count
    print('generic row diagnostics:',checked,'weighted rows,',boxes,'disjoint triples')

if __name__=='__main__':
    finite();moments();triples()
