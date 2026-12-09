#!/usr/bin/env python3
"""Exact certificate for the fractional balanced 3x3x3 cost-nine gap.
No external packages, numerical solvers or sampling. Each Bernstein coefficient
of Q on every compact chart of the exposed boundary is checked as an integer.
Q is a sum (not average) of the 24 stabilizer translates of a literal polynomial.
"""
from itertools import product, permutations, combinations
from math import comb
from functools import lru_cache

W=(2,0,0,0,1,1,0,1,1,0,1,1,1,1,0,1,0,1,0,1,1,1,0,1,1,1,0)
DATA='''0000015 1269551259
0111111 1408480341
0001122 780712244
0000033 -1386101467
1011111 -423102814
0010221 3753548571
0012201 4308980197
0130002 -2686983264
2001111 1691594957
6000000 60253234
0130101 3864205634
0021111 -2324997788
0020202 -323323499
0020220 4294178210
0010203 -336533220
3010101 -1807772612
0020130 -6119070181
0060000 216638187
1230000 4834803339
0040011 -1310510022
0110301 -19485521660
0013101 1980514979
0010104 -10254814
0003003 945044966
0001041 -788605629
3010110 -1693830074
0020004 -1291398
0040110 1103948632
1000005 -409836859
1010103 9931012137
0050001 -640207206
1030011 -4208469387
2000004 94963681
0020022 -3746931876
1020120 -324654182
1010202 568259861
1010130 10582346443
1010004 1704012240
3030000 -1532966596'''
TERMS=tuple((tuple(map(int,e)),int(c)) for e,c in (s.split() for s in DATA.splitlines()))
NODES=list(product(range(3),repeat=3)); INDEX={v:i for i,v in enumerate(NODES)}
P=list(permutations(range(3)))
G=[]
for p,a,b,c in product(P,repeat=4):
    z=(a,b,c)
    if all(W[i]==W[INDEX[tuple(z[j][v[p[j]]] for j in range(3))]] for i,v in enumerate(NODES)):
        perm=[0]*9
        for i,j in product(range(3),repeat=2):perm[3*i+z[i][j]]=3*p[i]+j
        G.append(tuple(perm))
assert len(G)==24 and len(set(G))==24
assert len(TERMS)==39 and all(len(e)==7 and sum(e)==6 for e,c in TERMS)
assert all(sum(W[INDEX[v]] for v in NODES if all(v[i]==a for i,a in zip(axes,labels)))==2 for axes in combinations(range(3),2) for labels in product(range(3),repeat=2))

def chart(v):return (sum(v[:3]),v[1],v[2],v[4],v[5],v[7],v[8])
def permute(v,g):return tuple(v[i] for i in g)
def mono(v,e):
    val=1
    for a,b in zip(v,e):val*=a**b
    return val

def q0(v):
    x=chart(v)
    return sum(c*mono(x,e) for e,c in TERMS)

def Q(v):return sum(q0(permute(v,g)) for g in G)

def F(v):
    s=sum(v[:3]); d=[s*s-4*sum(v[3*k+i]*v[3*k+j] for i,j in combinations(range(3),2)) for k in range(3)]
    return s*s*sum(d[i]*d[j] for i,j in combinations(range(3),2))

def node(v):return tuple(int(v[k]==i) for k,i in product(range(3),repeat=2))
V=list(map(node,NODES))
def add(u,v,sign=1):return tuple(a+sign*b for a,b in zip(u,v))
def eval_T_minus_28S(f):
    return sum(W[i]*W[j]*(f(add(V[i],V[j]))+f(add(V[i],V[j],-1))) for i,j in combinations(range(27),2))+sum((32*w*w-(2*sum(W)+28)*w)*f(v) for w,v in zip(W,V))

def eval_S(f):return sum(w*f(v) for w,v in zip(W,V))

# Expand restrictions into exact bivariate monomial coefficients. Each coordinate
# is c+a*x+b*y; the free-block charts use b=0 and integer scaling by 2.
@lru_cache(None)
def power(c,a,b,e):
    return tuple(((i,j),comb(e,i)*comb(e-i,j)*a**i*b**j*c**(e-i-j)) for i in range(e+1) for j in range(e-i+1) if a**i*b**j*c**(e-i-j)!=0)
@lru_cache(None)
def mul_affines(terms):
    p={(0,0):1}
    for c,a,b,e in terms:
        q={}
        for (i,j),v in p.items():
            for (k,l),w in power(c,a,b,e):
                kl=(i+k,j+l);q[kl]=q.get(kl,0)+v*w
        p=q
    return tuple(p.items())

def restriction(c,a,b):
    out=[[0]*7 for _ in range(7)]
    for g in G:
        z=list(zip(chart(permute(c,g)),chart(permute(a,g)),chart(permute(b,g))))
        for e,w in TERMS:
            terms=tuple(sorted((*z[i],j) for i,j in enumerate(e) if j))
            for (k,l),v in mul_affines(terms):out[k][l]+=w*v
    return out

# Integer-scaled monomial->Bernstein transform for degree 6 on [a,a+1].
# 60 is a common multiple of every C(6,k).
def transform(a):
    return [[sum(comb(j,k)*a**(j-k)*comb(i,k)*(60//comb(6,k)) for k in range(min(i,j)+1)) for j in range(7)] for i in range(7)]
B=[transform(-1),transform(0)]

def bern2(p,X,Y):
    return [sum(X[i][k]*Y[j][l]*p[k][l] for k in range(7) for l in range(7)) for i,j in product(range(7),repeat=2)]
def bern1(p,X):
    assert all(p[k][l]==0 for k in range(7) for l in range(1,7))
    return [sum(X[i][k]*p[k][0] for k in range(7)) for i in range(7)]

def chart_directions():
    """All zero-coordinate labels, all max-component choices; no orbit pruning."""
    for z in NODES:
        inds=[tuple(i for i in range(3) if i!=zi) for zi in z]
        vec=[]
        for k in range(3):
            v=[0]*9;v[3*k+inds[k][0]]=1;v[3*k+inds[k][1]]=-1;vec.append(tuple(v))
        for k in range(3):
            j,l=[i for i in range(3) if i!=k]
            yield (0,vec[k],vec[j],vec[l])
        for k in range(3):
            for flip in range(2):
                c=[0]*9;a=[0]*9
                for i in range(3):
                    for h,t in enumerate(inds[i]):
                        c[3*i+t]=1 if i!=k else 2*int(h==flip)
                        a[3*i+t]=1 if i!=k else 2*int(h!=flip)
                yield (1,tuple(c),tuple(a),(0,)*9)

def verify(emit=None):
    assert eval_T_minus_28S(F)==0 and eval_S(F)==54
    qvalue=eval_T_minus_28S(Q); svalue=eval_S(Q)
    assert qvalue==-239999914368 and svalue==75729233808
    print('Q(T-28S) =',qvalue,'Q(S) =',svalue)
    minima=[None,None];counts=[0,0];charts=[0,0];certs=[]
    for t,c,a,b in chart_directions():
        p=restriction(c,a,b);charts[t]+=1
        coeffs=[v for X,Y in product(B,repeat=2) for v in bern2(p,X,Y)] if t==0 else [v for X in B for v in bern1(p,X)]
        m=min(coeffs);assert m>0,(t,c,a,b,m)
        minima[t]=m if minima[t] is None else min(minima[t],m);counts[t]+=len(coeffs)
        if emit is not None:certs.append((t,c,a,b,p,coeffs))
    print('charts',charts,'Bernstein coefficients',counts,'integer minima',minima)
    if emit is not None:emit(certs,qvalue,svalue)
    return minima

if __name__=='__main__':verify()
