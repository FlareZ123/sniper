#!/usr/bin/env python3
"""Independent exact finite review of the A56 Hodge pair.
No author checker imported. Use the lifted presentation graph and integral
Smith elimination rather than mod-2 Betti numbers or numerical eigenvalues.
"""
from itertools import product

N=8
U=(1,3,5,7)
G=tuple(product(U,range(N)))

def affine_mul(g,h):
    u,b=g; v,c=h
    return ((u*v)%N,(b+u*c)%N)

def k(u):
    return 4 if u in (3,5) else 0

def action(g,i,twisted):
    u,b=g
    return (u*i+b-(k(u) if twisted else 0))%N

def orbits(subgroup):
    unused=set(range(N)); result=[]
    while unused:
        i=min(unused); o={action(g,i,False) for g in subgroup}
        assert o <= unused
        result.append(tuple(sorted(o))); unused-=o
    return result

def inv(w):
    return [-a for a in reversed(w)]

def comm(a,b):
    return a+b+inv(a)+inv(b)

def power(w,n):
    return (w if n>=0 else inv(w))*abs(n)

T,R,S,X=([1],[2],[3],[4])
WORDS=[T*8,R*2,S*2,X*2,comm(R,S),comm(R,X),comm(S,X),
       R+T+inv(R)+power(T,-3), S+T+inv(S)+power(T,3)]
for j in (1,2,4):
    WORDS.append(comm(X,power(T,j)+X+power(T,-j)))
WORDS.append((X+T)*8)
GEN=((1,1),(3,0),(5,0),(1,0))

def relation_matrix(twisted):
    # Positive generator edge is RIGHT monodromy: rho(g^-1), not rho(g).
    # Tree edges: positive t from i to i-1, i=1,...,7.
    P=[[action(g,i,twisted) for i in range(N)] for g in GEN]
    Q=[[p.index(i) for i in range(N)] for p in P]
    columns=[(g,i) for g in range(4) for i in range(N)
             if not (g==0 and i!=0)]
    idx={e:j for j,e in enumerate(columns)}
    rows=[]
    for w in WORDS:
        for start in range(N):
            v=start; row=[0]*len(columns)
            for letter in w:
                g=abs(letter)-1
                if letter>0:
                    e=(g,v); v=Q[g][v]; sign=1
                else:
                    v=P[g][v]; e=(g,v); sign=-1
                if e in idx: row[idx[e]]+=sign
            assert v==start,(twisted,w,start,v)
            rows.append(row)
    return rows,columns

def strip_units(rows):
    """Integer unimodular operations; remove a diagonal unit at each step.
    Remaining entries are B[i,j] - B[i,c]*B[r,j]/B[r,c].
    Return exact remaining rectangular block, number of units and pivot trace.
    """
    B=[list(row) for row in rows]; n=len(B[0]); trace=[]
    while n:
        pivot=next(((r,c) for r,row in enumerate(B) for c,a in enumerate(row)
                    if abs(a)==1),None)
        if pivot is None: break
        r,c=pivot; a=B[r][c]
        trace.append((r,c,a))
        B=[[row[j]-row[c]*a*B[r][j] for j in range(n) if j!=c]
           for i,row in enumerate(B) if i!=r]
        n-=1
    return B,n,trace

def independent_smith(twisted):
    rows,cols=relation_matrix(twisted)
    assert len(rows)==104 and len(cols)==25
    B,n,first=strip_units(rows)
    assert n in (5,6) and all(a%2==0 for row in B for a in row)
    divided=[[a//2 for a in row] for row in B]
    C,m,second=strip_units(divided)
    assert m==0 and all(not row for row in C)
    assert len(first)+len(second)==25 and len(second)==n
    return (len(first),n),first,second,B

def check():
    # Direct group law, two representations and exact matrix identities.
    w=(2,1,0,0,2,0,0,1); z=(7,10,1,-14,7,-14,1,10)
    M=lambda i,j:w[(i-j)%N]
    V=lambda i,j:z[(i-j)%N]
    H=[(u,0) for u in U]; K=[(u,k(u)) for u in U]
    for g,h in product(G,repeat=2):
        gh=affine_mul(g,h)
        for i in range(N):
            for a in (False,True):
                assert action(gh,i,a)==action(g,action(h,i,a),a)
    for g in G:
        ph=[action(g,i,False) for i in range(N)]
        pk=[action(g,i,True) for i in range(N)]
        pki=[pk.index(i) for i in range(N)]
        phi=[ph.index(i) for i in range(N)]
        for i,j in product(range(N),repeat=2):
            assert M(i,ph[j])==M(pki[i],j)
            assert M(i,phi[j])==M(pk[i],j)
    for i,j in product(range(N),repeat=2):
        assert sum(M(i,h)*V(h,j) for h in range(N))==48*(i==j)
        assert sum(V(i,h)*M(h,j) for h in range(N))==48*(i==j)
    print('1024 group pairs; 2 x 2048 intertwiner entries (forward/transpose); 128 inverse entries PASS')
    for subgroup,twisted in [(H,False),(K,True)]:
        O=orbits(subgroup)
        print(('K' if twisted else 'H'),'orbit sizes',list(map(len,O)))
        d=tuple(len(o)%2 for o in O)
        assert len(O)==4
        assert (any(d) is not twisted)
    assert len(WORDS)==13 and sum(map(len,WORDS))==94
    m=3*sum(map(len,WORDS)); f=(9+m+len(WORDS),12+4*m,3*m)
    assert f==(304,1140,846)
    print('base f-vector',f,'cover f-vector',tuple(8*a for a in f))
    for a in (False,True):
        (units,twos),P,Q,B=independent_smith(a)
        print(('K' if a else 'H'), 'SNF', units,'units,',twos,'twos, zero free rank;',len(P),'and',len(Q),'pivots; residual',len(B),'x',twos)
        assert twos==5+int(a)
    print('Independent integral Schreier/SNF review PASS')

if __name__=='__main__':
    check()
