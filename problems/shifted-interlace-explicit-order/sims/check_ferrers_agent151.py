#!/usr/bin/env python3
"""Exact masked nullity distribution for Ferrers incidence-clique graphs."""
from math import comb
from fractions import Fraction
from check_explicit_agent151 import transitions, rank, brute_coefficients, masked_coefficients


def states(n):
    return [(b,r,t) for b in range(n+1) for r in range(b+1)
            for t in (0,1) if (t==0 and r%2==0) or (t==1 and r>0)]


def add_rows(p, n, rows, used_rows, K):
    """Previous used_rows all see these columns. Before this operation
    the state-dependent denominator is 2**(used_rows*b+C)."""
    ss=states(n)
    for a in range(used_rows+1,used_rows+rows+1):
        q={}
        for b,r,t in ss:
            v=[x << (b+1) for x in p[b,r,t]]
            for c,B,R,T,Z in sum(transitions(b,r,t),()):
                scale=c << ((a-1)*(b-B))
                for k in range(Z,K):v[k]+=scale*p[B,R,T][k-Z]
            q[b,r,t]=v
        p=q
    return p


def remove_columns(p, n, d, used_rows, K):
    """Average over d removed original columns with independent inclusion
    and fair diagonals. Denominator multiplies by 2**((used_rows+2)*d)."""
    q={}
    for b,r,t in states(n-d):
        v=[0]*K
        for b0 in range(d+1):
            for r0 in range(b0+1):
                scale=comb(d,b0)*comb(b0,r0) << ((used_rows+1)*(d-b0))
                for k in range(K):v[k]+=scale*p[b+b0,r+r0,t or int(r0>0)][k]
        q[b,r,t]=v
    return q


def ferrers_coefficients(groups,K=6):
    """groups=(row_count,neighborhood_size), descending neighborhood.
    Integer coefficients with denominator 2**(edges+2*(m+n)+1)."""
    n=groups[0][1];m=0
    assert all(a>=0 and 0<=b<=n for a,b in groups)
    assert all(groups[i][1]>=groups[i+1][1] for i in range(len(groups)-1))
    p={s:[int(k==s[0]-s[1]) for k in range(K)] for s in states(n)}
    for a,b in groups:
        p=remove_columns(p,n,n-b,m,K) if n>b else p
        p=add_rows(p,b,a,m,K)
        n=b;m+=a
    z=remove_columns(p,n,n,m,K)[0,0,0]
    return [z[k]+(z[k-1] if k else 0) for k in range(K)]


def graph_rows(groups,masked):
    m=sum(a for a,b in groups);n=groups[0][1];v=m+n
    supports=[];i=0
    for a,b in groups:
        for _ in range(a):
            supports.extend((1<<i)|(1<<(m+j)) for j in range(b));i+=1
    if masked:supports += [1<<i for i in range(v)]+[0]
    rows=[0]*(v+len(supports));all_clique=((1<<len(supports))-1)<<v
    for j,s in enumerate(supports):
        k=v+j;rows[k]=s|(all_clique^(1<<k))
        for i in range(v):
            if s>>i&1:rows[i]|=1<<k
    return rows


def test_small():
    for groups in (((1,2),(1,1)),((1,3),(1,1)),((1,2),(1,1),(1,0)),
                   ((2,2),(1,1)),((1,2),(1,0)),((1,1),),((0,2),(2,1))):
        want=brute_coefficients(graph_rows(groups,True))
        got=ferrers_coefficients(groups,len(want))
        assert want==got,(groups,want,got)
    for m,n in ((0,0),(1,2),(2,3),(5,5),(12,6)):
        assert ferrers_coefficients(((m,n),),8)==masked_coefficients(m,n,8)
    print('Ferrers masked polynomial checks: PASS')


def certificate(groups,k=4,lower=None):
    m=sum(a for a,b in groups);n=groups[0][1]
    E=sum(a*b for a,b in groups);N=E+2*(m+n)+1
    g=groups[0][0];n1=groups[-1][1]
    assert g>0 and n1>0
    c=ferrers_coefficients(groups,k+2)
    err=(1<<(N+1-g))+(1<<(N+1-n1))
    d1=c[k-1]-c[k];d2=c[k+1]-c[k]
    assert min(d1,d2)>err,(groups,k)
    print('groups',groups,'order',E+m+n,'masked order',N,'valley',k)
    for j in (k-1,k,k+1):
        print('floor(10^12 masked p_%d) =' % j,(10**12*c[j])>>N)
    for j,diff in ((k-1,d1),(k+1,d2)):
        print('floor(10^12 certified unmasked (p_%d-p_%d)) =' % (j,k),(10**12*(diff-err))>>N)
    if lower:
        assert 10**12*(d1-err)>lower[0]*(1<<N)
        assert 10**12*(d2-err)>lower[1]*(1<<N)
    return Fraction(min(d1,d2)-err,1<<N)


if __name__=='__main__':
    test_small()
    certificate(((24,29),(56,26)),lower=(92996658,27548881))
    certificate(((24,29),(34,26),(4,24),(5,21),(1,20),(12,18)),
                lower=(351419,4716598))
