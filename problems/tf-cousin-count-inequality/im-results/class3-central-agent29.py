from collections import Counter
from itertools import product

# Identity first; T[i][j] is i*j.
def group(elements, mul):
    ix = {g:i for i,g in enumerate(elements)}
    T = [[ix[mul(a,b)] for b in elements] for a in elements]
    inv = [row.index(0) for row in T]
    return T,inv

def closure(T,S):
    H={0}; todo=[0]
    while todo:
        a=todo.pop()
        for b in S:
            c=T[a][b]
            if c not in H: H.add(c);todo.append(c)
    return H

def comm(T,I,a,b):
    return T[T[T[I[a]][I[b]]][a]][b]

def classes(T,I,P,out):
    unseen={y for y in out if T[y][y]==0}; parts=[]
    while unseen:
        y=min(unseen); orbit={T[T[I[p]][y]][p] for p in P}
        assert orbit <= unseen
        unseen-=orbit;parts.append(orbit)
    return parts

def quotient(T,I,C):
    left=set(range(len(T))); reps=[]; q={}
    while left:
        a=min(left); k=len(reps);reps.append(a)
        orbit={T[a][c] for c in C};assert orbit<=left
        for b in orbit:q[b]=k
        left-=orbit
    return [[q[T[a][b]] for b in reps] for a in reps],[q[I[a]] for a in reps],q

def check_group(name,T,I,chars):
    n=len(T); G=range(n)
    derived=closure(T,{comm(T,I,a,b) for a in G for b in G})
    C=closure(T,{comm(T,I,a,b) for a in derived for b in G})
    assert all(T[a][b]==T[b][a] for a in C for b in G)
    c=len(C); h=sum(T[a][a]==0 for a in C); squares={T[a][a] for a in C}
    U,J,q=quotient(T,I,C)
    summary=Counter()
    for chi in chars:
        P=[a for a in G if not chi[a]];out=[a for a in G if chi[a]]
        assert len(P)==len(out) and C<=set(P)
        PP=sorted({q[a] for a in P}); OO=sorted({q[a] for a in out})
        parts=classes(T,I,P,out); qp=classes(U,J,PP,OO)
        for part in parts:
            x=min(part); F=sum(T[a][x]==T[x][a] for a in P)
            g=sum(U[a][q[x]]==U[q[x]][a] for a in PP)
            dset={comm(T,I,a,x) for a in P if q[comm(T,I,a,x)]==0}
            eset={comm(T,I,comm(T,I,a,x),x) for a in P}
            assert dset<=C and eset<=dset
            d=len(dset); e=len(eset)//len(eset&squares)
            assert g*c==F*d
            N=len(parts); Q=len(qp)
            assert N*d*e <= h*e + h*d*(Q-1)
            assert 4*Q<=4+g*g
            if e==h==c: assert N<=Q and g==F
            if F==2: assert N<=2
            if e==d: assert 4*N<=4+F*F
            summary[(F,d,e,N,Q)]+=1
    print(name, 'order',n,'gamma3',c,'cases',sum(summary.values()))
    for key,value in sorted(summary.items()):print('  F,d,e,N,Q=',key,'multiplicity',value)

# UT(4,2), coordinates 01,12,23,02,13,03.
E=list(product(range(2),repeat=6))
def ut(a,b):
    u,v,w,r,s,t=a; U,V,W,R,S,T=b
    return (u^U,v^V,w^W,r^R^(u*V),s^S^(v*W),t^T^(u*S)^(r*W))
T,I=group(E,ut)
check_group('UT4(2)',T,I,[[sum(g[i]*((mask>>i)&1) for i in range(3))%2 for g in E] for mask in range(1,8)])

# D16 x D16, rotations mod 8; first reflection coordinate gives P=C8 x D16.
E=list(product(range(8),range(2),range(8),range(2)))
def dd(a,b):
    r,s,t,u=a; R,S,T,U=b
    return ((r+(-1)**s*R)%8,s^S,(t+(-1)**u*T)%8,u^U)
T,I=group(E,dd)
check_group('D16 x D16',T,I,[[g[1] for g in E]])
