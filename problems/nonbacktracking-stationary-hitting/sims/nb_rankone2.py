#!/usr/bin/env python3
"""Exact small independent-edge moment and repeated-path checks.
Python stdlib only. The asymptotic concentration proof is analytic.
"""
from fractions import Fraction as F
from itertools import product, combinations


def states(probs):
    for bits in product((0,1),repeat=len(probs)):
        prob=F(1)
        for b,p in zip(bits,probs):prob*=p if b else 1-p
        if prob:yield bits,prob


def ordinary(a):
    n=len(a);edges=list(combinations(range(n),2));p=[a[i]*a[j] for i,j in edges]
    actual=F(0);count=0
    for bits,pr in states(p):
        A=[[0]*n for _ in range(n)];X=[[F(0)]*n for _ in range(n)]
        for (i,j),b,q in zip(edges,bits,p):A[i][j]=A[j][i]=b;X[i][j]=X[j][i]=b-q
        Y=F(0)
        for v,u in product(range(n),repeat=2):
            if v==u:continue
            Q=sum(X[v][w]*X[w][u]/a[w] for w in range(n))/(a[v]*a[u])
            Y+=A[v][u]*Q*Q
        actual+=pr*Y;count+=1
    expected=sum((1-a[v]*a[w])*(1-a[u]*a[w])
                 for v,u,w in product(range(n),repeat=3) if len({v,u,w})==3)
    assert actual==expected
    return count


def bipartite(a,b):
    m,l=len(a),len(b);As,Bs=sum(a),sum(b);n=m+l
    dL=[Bs*x for x in a];dR=[As*y for y in b]
    meanL=Bs*sum(x*x for x in a)/As;meanR=As*sum(y*y for y in b)/Bs
    idx=list(product(range(m),range(l)));p=[a[i]*b[j] for i,j in idx]
    Y=F(0);crossL=F(0);crossR=F(0);count=0;repeats=0
    for bits,pr in states(p):
        A=[[0]*l for _ in range(m)];X=[[F(0)]*l for _ in range(m)]
        for (i,j),bit,q in zip(idx,bits,p):A[i][j]=bit;X[i][j]=bit-q
        for v,u in idx:
            simple=sum(X[v][j]*X[i][j]*X[i][u]/(a[i]*b[j])
                       for i,j in idx if i!=v and j!=u)
            full=sum(X[v][j]*X[i][j]*X[i][u]/(a[i]*b[j]) for i,j in idx)
            repeated=X[v][u]*(sum(X[v][j]**2/(a[v]*b[j]) for j in range(l))+
                          sum(X[i][u]**2/(a[i]*b[u]) for i in range(m)))-X[v][u]**3/(a[v]*b[u])
            assert full-simple==repeated;repeats+=1
            Q=simple/(a[v]*b[u]);Y+=pr*A[v][u]*Q*Q
            crossL+=pr*A[v][u]*(dR[u]-meanR)*Q
            crossR+=pr*A[v][u]*(dL[v]-meanL)*Q
            # Cleared deterministic plus repeated-mean cancellation on a present edge.
            q=1-a[v]*b[u]
            assert ((n-dL[v])-q*(n-dL[v]-dR[u]))/(a[v]*b[u])+dR[u]==As/a[v]+n-dL[v]
            assert ((n-dR[u])-q*(n-dR[u]-dL[v]))/(a[v]*b[u])+dL[v]==Bs/b[u]+n-dR[u]
        count+=1
    expected=sum((1-a[v]*b[j])*(1-a[i]*b[j])*(1-a[i]*b[u])
                 for v,i in product(range(m),repeat=2) for u,j in product(range(l),repeat=2)
                 if v!=i and u!=j)
    assert Y==expected and crossL==crossR==0
    # Deterministic limit uses expected row weights, not a random-star ratio.
    detL=sum(a[v]*b[u]*(dR[u]-meanR)**2 for v,u in idx)
    detR=sum(a[v]*b[u]*(dL[v]-meanL)**2 for v,u in idx)
    assert detL==As**3*(sum(y**3 for y in b)-sum(y*y for y in b)**2/Bs)
    assert detR==Bs**3*(sum(x**3 for x in a)-sum(x*x for x in a)**2/As)
    return count,repeats

if __name__=='__main__':
    ordinary_arrays=[[F(1,2),F(2,3),F(3,4),F(1)], [F(1,3)]*4,[F(1)]*4,
                     [F(1,2),F(1),F(1),F(3,5)]]
    bi_arrays=[([F(1,2),F(2,3),F(1)],[F(1,3),F(3,4),F(4,5)]),
               ([F(2,3)]*3,[F(1,2)]*3),([F(1)]*3,[F(1)]*3),
               ([F(1),F(2,5)],[F(1),F(3,5),F(1)]),
               ([F(1,3),F(2,3),F(4,5)],[F(3,7),F(1)])]
    q=sum(ordinary(a) for a in ordinary_arrays)
    r=[bipartite(a,b) for a,b in bi_arrays]
    print('Ordinary exact weighted moments:',len(ordinary_arrays),'arrays,',q,'positive-probability states')
    print('Bipartite exact weighted cubic moments and zero cross terms:',len(r),'arrays,',sum(x[0] for x in r),'states,',sum(x[1] for x in r),'repeated-path identities; PASS')
