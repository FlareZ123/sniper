#!/usr/bin/env python3
"""Direct replay of balanced multiwinding and arbitrary two-track factors.

Group coordinates: m*a=0, d*b=h*a. Only standard library required.
The direct graph code never uses the abstract template to construct edges.
"""
from math import gcd


def word(q,L):
    g=gcd(q,L); p=L//g; v=q//g
    B=(v-(p+1)//2 if p%2 else (v-p-1)//2)%v
    c=[((t+1)*p+B)//v-(t*p+B)//v for t in range(q)]
    assert sum(c)==L and all(c[t]==c[-t] for t in range(q))
    return c


def balanced(m,H,q):
    K,L=divmod(q*H,m)
    if not (1<=K<q and L<=q and gcd(K,q)==1 and 2*q<m):
        return None
    c=word(q,L)
    p0=(c[0]-1)*pow(2,-1,m)%m
    p=[p0]
    for t in range(q-1): p.append((p[-1]+H-c[t])%m)
    assert (p[-1]+H-c[-1])%m==p0
    assert all((p[t]+p[-t]+1-c[t])%m==0 for t in range(q))
    X={x for u in p for x in (u,(u+1)%m)}
    assert len(X)==2*q and {(H-x)%m for x in X}==X
    return K,L,c,X


def template(q,K,L,s):
    c=word(q,L); inv=pow(K,-1,q)
    middle=[c[inv*j%q] for j in range(1,(q+1)//2)]
    if c[0]:
        b=[1]+[x for bit in middle for x in (bit,bit)]+([0] if q%2==0 else [])
    else:
        b=([1] if q%2==0 else [])+[x for bit in reversed(middle) for x in (bit,bit)]+[0]
    assert len(b)==q
    n=2*q
    left=[j if b[j]==0 else n-1-j for j in range(q)]
    right=[n-1-i for i in left]
    edges=[(right[j],left[j+1]) for j in range(q-1)]
    k=(2*(K-s)-1)%n
    edges += [(i,(k-i)%n) for i in range(n) if i<(k-i)%n]
    return components(n,edges)


def components(n,edges):
    adj=[[] for _ in range(n)]
    for u,v in edges: adj[u].append(v);adj[v].append(u)
    seen=set();sizes=[]
    for u in range(n):
        if u in seen: continue
        todo=[u];seen.add(u);count=0
        while todo:
            x=todo.pop();count+=1
            for y in adj[x]:
                if y not in seen:seen.add(y);todo.append(y)
        sizes.append(count)
    return len(sizes)


def tracks(m,H,c,x0):
    p=[x0]
    for t in range(len(c)-1):p.append((p[-1]+H-c[t])%m)
    assert (p[-1]+H-c[-1])%m==x0
    X=set(p);Y={(H-x)%m for x in p}
    assert len(X)==len(c) and not X&Y
    return X|Y


def direct(m,d,h,C,X):
    r=(d-1)//2;H=(h-2*C)%m
    assert {(H-x)%m for x in X}==X and len(X)%2==0
    def v(i,j):return i%m+(j+r)*m
    def dec(u):return u%m,u//m-r
    def norm(i,j):
        carry,j0=divmod(j+r,d)
        return (i+carry*h)%m,j0-r
    edges=[];adj=[set() for _ in range(m*d)]
    def edge(u,w):
        assert u!=w and w not in adj[u]
        i,j=dec(u);x,y=dec(w)
        assert norm(i+x,j+y) in {(0,0),(1,0),(0,1)}
        edges.append((u,w));adj[u].add(w);adj[w].add(u)
    P=[0]+[x%m for i in range(1,(m+1)//2) for x in (i,-i)]
    ids=[i for i,x in enumerate(P) if x in X]
    assert all(ids[j]+1==ids[j+1] for j in range(0,len(ids),2))
    cut=set(ids[::2])
    for j,(u,w) in enumerate(zip(P,P[1:])):
        if j not in cut:edge(v(u,0),v(w,0))
    shift=0
    for j in range(1,r+1):
        e=int(j<=C);entries={(-x-shift)%m for x in X}
        for i in entries:edge(v(-i,-(j-1)),v(i,j))
        for i in range(m):
            for color in (0,1):
                if color==e and i in entries:continue
                edge(v(i,j),v(color-i,-j))
        shift+=e
    W={(x+shift)%m for x in X}
    for x in W:
        y=(h-x)%m
        assert y in W and x!=y
        if x<y:edge(v(x,-r),v(y,-r))
    endpoints={v(0,0),v((m+1)//2,0)}
    assert all(len(a)==(1 if u in endpoints else 2) for u,a in enumerate(adj))
    return components(m*d,edges)


def one_bit_formula(q,K,s):
    n=2*q;k=(2*(K-s)-1)%n;D=gcd(k,n)
    return (D-1)//2 if D>1 else (1 if pow(k,-1,n)>q else 2)


# The five representatives not settled by the earlier constructions or
# the centered balanced multiwinding test through odd m=2501.
# For reflected cases use h'=3-h mod m, then x -> a/2-x reverses endpoints.
WITNESSES=[(17,7,13,1,[0,1,1,1,1],4),
           (31,10,24,0,[0,0,0,0,0,0,1,0,0,0,0,0,1],5),
           (37,12,12,0,[0,0,1,0,1,0,1,0,0,1,0,1,0,1,0,1],20),
           (73,21,21,0,[0,0,0,0,0,0,1],1)]
PATH13=[0,13,34,38,21,5,9,17,29,30,16,10,4,22,37,35,25,1,12,2,24,36,23,3,11,15,31,28,18,8,6,20,26,33,14,32,27,19,7]


def exceptional():
    for m,h,hh,C,c,x0 in WITNESSES:
        assert hh in (h,(3-h)%m)
        H=(hh-2*C)%m
        assert direct(m,3,hh,C,tracks(m,H,c,x0))==1
    m,d,h=13,3,6
    assert sorted(PATH13)==list(range(m*d)) and PATH13[0]==0 and PATH13[-1]==7
    for u,v in zip(PATH13,PATH13[1:]):
        carry,j=divmod(u//m+v//m,d)
        i=(u%m+v%m+carry*h)%m
        assert (i,j) in {(0,0),(1,0),(0,1)}


if __name__=='__main__':
    tests=verts=connected=single=0
    # Direct graph, arithmetic template and analytic L=1 formula.
    for m in range(5,62,2):
        for H in range(2,m):
            for q in range(2,m//2+1):
                z=balanced(m,H,q)
                if z is None:continue
                K,L,c,X=z
                for d in (3,5,7):
                    for C in range((d-1)//2+1):
                        s=(d-1)//2-2*C;h=(H+2*C)%m
                        n=direct(m,d,h,C,X)
                        assert n==template(q,K,L,s),(m,d,h,C,q,K,L,n)
                        if L==1:
                            assert n==one_bit_formula(q,K,s);single+=1
                        tests+=1;verts+=m*d;connected+=n==1
    exceptional()
    print(f'{tests} direct factors, {verts} vertices, {connected} connected; {single} L=1 checks; five exceptional representatives PASS')
