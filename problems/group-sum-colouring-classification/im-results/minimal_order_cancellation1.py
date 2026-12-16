"""Exact witnesses and reduced-form-to-theta arithmetic.
The unbounded existence theorem uses the classical class-number-one theorem;
this script tests the constructive reduction and the finite apex-tree exceptions.
"""
from math import gcd,isqrt,prod
from apex_cancellation1 import poly,graph_info

# Tree grammar: L is a marked singleton, E attaches an unmarked parent,
# G identifies roots of trees of equal parity, M marks a permissible root.
L=('L',)
def E(r,n=1):
    for _ in range(n):r=('E',r)
    return r
def G(a,b):return ('G',a,b)
def M(r):return ('M',r)
T17=M(E(G(E(L,2),E(G(E(L,2),E(L,2)),2)),8))
T41=M(E(G(E(L),E(G(E(L),G(E(L,3),E(G(E(L),E(L)),2))),2)),5))


def sig(r):
    if r[0]=='L':return 1,1,1,0
    if r[0]=='E':
        n,b,d,p=sig(r[1]);return n+1,b+d,d,1-p
    if r[0]=='M':
        n,b,d,p=sig(r[1]);assert p==0;return n,b,b,p
    n,b,d,p=sig(r[1]);m,c,e,q=sig(r[2]);assert p==q
    return n+m-1,b*c,b*e+c*d-d*e,p


def realize(r):
    if r[0]=='L':return 1,[],{0},0
    if r[0]=='E':
        n,e,S,u=realize(r[1]);return n+1,e+[(u,n)],S,n
    if r[0]=='M':
        n,e,S,u=realize(r[1]);return n,e,S|{u},u
    n,e,S,u=realize(r[1]);m,f,U,v=realize(r[2]);mp={v:u}
    for i in range(m):
        if i not in mp:mp[i]=n;n+=1
    return n,e+[(mp[a],mp[b]) for a,b in f],S|{mp[i] for i in U},u


def check_tree(r,j):
    n,b,d,p=sig(r);assert d==j*j and n-1<=j-1
    nn,e,S,u=realize(r);assert nn==n and len(e)==n-1 and u in S
    Q=e+[(n,i) for i in S];A,col=graph_info(n+1,Q)
    assert len(set(col[i] for i in S))==1 and min(map(len,A))>=2
    W=[1]*n+[0];W[u]=j-(n-1)
    # Independent exhaustive enumeration of all 2^(n-1) tree subsets.
    count=0
    for mask in range(1<<len(e)):
        par=list(range(n))
        def find(v):
            while par[v]!=v:v=par[v]
            return v
        for k,(a,b0) in enumerate(e):
            if mask>>k&1:par[find(a)]=find(b0)
        if {find(v) for v in range(n)}=={find(v) for v in S}:count+=1
    assert count==j*j
    sign=(-1)**n;R=[sign*j*j,-sign] # unique-split identity
    print('apex tree',j,'vertices',n+1,'edges',len(Q),'signature',(n,b,d,p),'tree-cut count',count,'R',R)


def reduced(p):
    D=1-4*p
    # Find a nonprincipal primitive reduced form, if there is one.
    for a in range(3,isqrt((-D)//3)+1,2):
        for b in range(3,a+1,2):
            v=b*b-D
            if v%(4*a):continue
            c=v//(4*a)
            if c>=a and gcd(gcd(a,b),c)==1:return a,b,c
    return None


def isprime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))


def main():
    check_tree(T17,17);check_tree(T41,41)
    exc={3,5,7,11,17,41};checked=0
    for p in range(3,20000,2):
        if not isprime(p):continue
        f=reduced(p)
        if f is None:assert p in exc;continue
        assert p not in exc
        a,b,c=f; y=(b-1)//2
        ls=(y+1,a-y,c-y)
        assert min(ls)>=2 and len({l%2 for l in ls})==1
        assert prod(ls)-prod(l-1 for l in ls)==p
        assert 2*sum(l-1 for l in ls)<=p-1
        checked+=1
    print('PASS',checked,'prime reduced-form constructions, two literal tree-cut counts')
if __name__=='__main__':main()
