#!/usr/bin/env python3
"""Exact replay of row-wise anisotropy, shear parity, and cylinder convergence.
Only Python standard library. Integer arithmetic throughout.
"""
from random import Random
from functools import lru_cache

TRIPLES = [(1,0,1), (0,1,1), (1,1,1), (3,8,7), (8,3,7),
           (5,8,7), (7,15,13), (15,7,13), (2,2,2)]
assert all(c*c==a*a+b*b-a*b for a,b,c in TRIPLES)

@lru_cache(None)
def matrices(W, a, b, c):
    n=1<<W
    states=[(u,t) for u in range(n) if (2*u.bit_count()-W)%3==0
            for t in range(3)]
    stateindex={s:i for i,s in enumerate(states)}
    T=[{} for _ in range(n)]
    C=[{} for _ in states]
    for u in range(n):
        for v in range(n):
            if u.bit_count()!=v.bit_count(): continue
            for s in (0,1):
                l=s; w=1
                for x in range(W):
                    ui=(u>>x)&1; vi=(v>>x)&1
                    r=l+ui-vi
                    if r not in (0,1): break
                    w*=c if ui!=vi else (b if ui==l else a)
                    l=r
                else:
                    assert l==s
                    if not w: continue
                    T[u][v]=T[u].get(v,0)+w
                    if (2*u.bit_count()-W)%3==0:
                        for t in range(3):
                            i=stateindex[u,t]; j=stateindex[v,(t+2*s-1)%3]
                            C[i][j]=C[i].get(j,0)+w
    return T,C

def multiply(X,Y):
    Z=[]
    for row in X:
        out={}
        for j,x in row.items():
            for k,y in Y[j].items():
                out[k]=out.get(k,0)+x*y
        Z.append(out)
    return Z

def identity(n): return [{i:1} for i in range(n)]

@lru_cache(None)
def shifts(W):
    P,Q=matrices(W,1,0,1)
    I,J=matrices(W,0,1,1)
    assert multiply(P,I)==identity(len(P))
    assert multiply(Q,J)==identity(len(Q))
    Pp=[identity(len(P))]; Qp=[identity(len(Q))]
    for _ in range(W):
        Pp.append(multiply(Pp[-1],P));Qp.append(multiply(Qp[-1],Q))
    assert Pp[-1]==Pp[0] and Qp[-1]==Qp[0]
    return Pp,Qp

def traces(W, rows):
    Pp,Qp=shifts(W)
    X=Pp[0];Y=Qp[0]
    for w in rows:
        T,C=matrices(W,*w)
        X=multiply(X,T);Y=multiply(Y,C)
    # append powers of the unit row shift. This is the shear convention.
    return [(sum(r.get(i,0) for i,r in enumerate(multiply(X,Pp[s]))),
             sum(r.get(i,0) for i,r in enumerate(multiply(Y,Qp[s]))))
            for s in range(W)]

def check(W, rows):
    H=len(rows); d=1; m=1; compressed_m=1; pure=0
    for a,b,c in rows:
        d*=abs(a-b)**W; m*=min(a,b)**W
        if min(a,b)==0:
            pure+=1;compressed_m*=max(a,b)**W
        else:compressed_m*=min(a,b)**W
    for s,(Z,C) in enumerate(traces(W,rows)):
        assert Z>0
        if W%2==0 and (H+s)%2==0:
            assert C-Z==2*d,(W,rows,s,Z,C)
        else:
            assert Z-C>0,(W,rows,s,Z,C)
            if pure==H:assert Z-C==2*d,(W,rows,s,Z,C)
            else:assert Z-C>=4*compressed_m+2*d,(W,rows,s,Z,C)
            assert Z-C>=4*m+2*d
    return W

def main():
    rng=Random(100601); cases=0; shapes=0
    # all triples on one and two rows; mixed and pure weights included.
    for W in (2,3,4,5):
        for a in TRIPLES:
            shapes+=check(W,[a]);cases+=1
            for b in TRIPLES:
                shapes+=check(W,[a,b]);cases+=1
    for W in (2,3,4,5,6):
        for H in (3,4,5):
            for _ in range(12):
                rows=[rng.choice(TRIPLES) for __ in range(H)]
                shapes+=check(W,rows);cases+=1
    print('PASS:',cases,'row arrays,',shapes,'sheared torus traces')
    # Deterministic nonconstant positive row weights, increasingly long cylinders.
    for W in (2,4,6):
        pattern=[(1,1,1),(3,8,7),(8,3,7),(5,8,7)]
        for H in (5,9,17,33):
            rows=[pattern[i%len(pattern)] for i in range(H)]
            Z,C=traces(W,rows)[0]
            assert 0<Z-C<Z
            print(f'W={W}, H={H}, deficit/Z={(Z-C)/Z:.12g}')

if __name__=='__main__': main()
