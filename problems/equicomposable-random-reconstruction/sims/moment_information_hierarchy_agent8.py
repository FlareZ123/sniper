#!/usr/bin/env python3
"""Exact diagnostics for recursive moment hierarchy and complete n=27 reduction."""
from collections import Counter
from itertools import product

def interleave(a,c):
    return "".join(a+(c[i] if i<len(c) else "") for i in range(len(c)+1))

def d2k(a,b):
    c,d="01","10"
    return interleave(a,c)+"0"+interleave(b,d),interleave(a,d)+"0"+interleave(b,c)

def k2d(a,b,c="01",d="10"):
    E,F=interleave(a,c),interleave(b,d)
    U,V=interleave(a[::-1],c),interleave(b[::-1],d)
    return E+"0"+F+"0"+E,U+"0"+V+"0"+U

def k2d_simple(a,b):
    return a+"0"+b,a[::-1]+"0"+b[::-1]

def prefix(s):
    pre=[0]
    for b in s: pre.append(pre[-1]+int(b))
    return pre

def moments(s,k):
    pre=prefix(s); n=len(pre)
    return tuple(sum((pre[j+l]-pre[j])**k for j in range(n-l)) for l in range(1,n))

def spectrum(s):
    pre=prefix(s); n=len(pre)
    return tuple(tuple(sorted(Counter(pre[j+l]-pre[j] for j in range(n-l)).items())) for l in range(1,n))

def first_difference(a,b,maxk=6):
    return next((k for k in range(1,maxk+1) if moments(a,k)!=moments(b,k)),None)

def family(m,q,r):
    B0="1"+"0"*(m-2)
    B1=list(B0); B1[1]=B1[-2]="1"; B1="".join(B1)
    T="1"+"0"*(q-2)
    Bs=[B1 if j==r//2 else B0 for j in range(r)]
    return ("0".join(interleave(b,T) for b in Bs),
            "0".join(interleave(b[::-1],T) for b in Bs))

def anti_word(n,coord):
    return [0]+list(coord)+[-x for x in reversed(coord)]

def cumulative(g):
    out=[]; s=0
    for v in g:
        s+=v;out.append(s)
    return out

def pencil(G,y=2):
    m=len(G)
    return [[(G[t]-G[(r-t)%m])*y**((t+(r-t)%m)//m) for t in range(m)] for r in range(m)]

def rank_mod(A,p=1009):
    A=[[x%p for x in row] for row in A]; m=len(A); n=len(A[0]); k=0
    for j in range(n):
        i=next((i for i in range(k,m) if A[i][j]),None)
        if i is None:continue
        A[i],A[k]=A[k],A[i]
        a=pow(A[k][j],-1,p); A[k]=[(x*a)%p for x in A[k]]
        for i in range(k+1,m):
            if A[i][j]:
                a=A[i][j]; A[i]=[(x-a*y)%p for x,y in zip(A[i],A[k])]
        k+=1
        if k==m:break
    return k

def h_period3():
    for coord in product([-1,0,1],repeat=4):
        if any(coord):
            v=anti_word(9,coord)
            yield [v[i//3] if i%3==0 else 0 for i in range(27)]

def h_generic9():
    for a in [-1,1]:
        yield [a if i==9 else -a if i==18 else 0 for i in range(27)]

def h_exception9():
    for a,d0,d1 in product([-1,0,1],repeat=3):
        if not(a or d0 or d1):continue
        H=[(d0 if s==1 else 0) if j!=1 else a+(d1 if s==1 else 0)
           for j in range(3) for k in range(3) for s in range(3)]
        h=[H[i]-H[i-1] if i else H[0] for i in range(27)]
        assert all(abs(x)<=1 for x in h)
        yield h

def splits27():
    for x in [-1,1]:
        g=anti_word(3,[x])*9
        for h in h_period3():yield "period3",g,h
    ranks=Counter()
    for coord in product([-1,0,1],repeat=4):
        g=anti_word(9,coord)
        if not any(g) or all(g[i]==g[i%3] for i in range(9)):continue
        G=cumulative(g); rank=rank_mod(pencil(G));ranks[rank]+=1
        if rank==8:
            hs=h_generic9(); tag="generic9"
        else:
            assert rank==6 and G==[0,0,0,G[3],G[3],G[3],0,0,0] and abs(G[3])==1
            hs=h_exception9();tag="exception9"
        for h in hs:yield tag,g*3,h
    assert ranks=={8:76,6:2},ranks

def words_of_split(g,h):
    n=len(g); L=n-1
    f=[a+b for a,b in zip(g,h)]
    assert all(x*y==0 for x,y in zip(g,h))
    zero=[i for i in range(1,(n+1)//2) if f[i]==0]
    for ass in product([0,1],repeat=len(zero)):
        W=[0]*L;V=[0]*L
        for i in range(1,(n+1)//2):
            if f[i]:
                W[i-1]=int(f[i]>0);W[n-i-1]=1-W[i-1]
                V[i-1]=int(h[i]-g[i]>0);V[n-i-1]=1-V[i-1]
        for i,a in zip(zero,ass):
            W[i-1]=W[n-i-1]=V[i-1]=V[n-i-1]=a
        yield tuple(W),tuple(V)

def can(s):return min(s,s[::-1])

def components(E):
    g={}
    for a,b in E:
        g.setdefault(a,set()).add(b);g.setdefault(b,set()).add(a)
    for a,N in g.items():
        assert a!=a[::-1]
        assert all(g[b]|{b}==N|{a} for b in N)
    return Counter(len(x)+1 for x in g.values()),len(g)

def check():
    for a,b,r in [("100","010",1),("0011","0101",2)]:
        assert first_difference(a,b)==r
        assert first_difference(*k2d_simple(*d2k(a,b)))==r+1
        assert first_difference(*k2d(*d2k(a,b)))==r+2
    for m,q,r in [(4,3,3),(5,5,5),(7,7,7),(11,11,11),(4,5,7)]:
        a,b=family(m,q,r)
        assert all(moments(a,k)==moments(b,k) for k in [1,2,3])
        assert moments(a,4)[2*m-2]-moments(b,4)[2*m-2]==(24 if m==4 else 96)
    stats=Counter();edges2=set();edges3=set()
    for tag,g,h in splits27():
        stats[tag,"splits"]+=1
        for a,b in words_of_split(g,h):
            stats[tag,"word_pairs"]+=1
            assert moments(a,1)==moments(b,1)
            assert moments(a,2)==moments(b,2)
            e=tuple(sorted((can(a),can(b))))
            assert e[0]!=e[1];edges2.add(e)
            if moments(a,3)==moments(b,3):
                stats[tag,"pass3"]+=1;edges3.add(e)
                assert spectrum(a)==spectrum(b)
    expected={"period3":(160,480,480),"generic9":(152,9728,440),"exception9":(52,3232,96)}
    for t,vals in expected.items():
        assert tuple(stats[t,key] for key in ["splits","word_pairs","pass3"])==vals
    assert (len(edges2),len(edges3))==(3358,252)
    assert components(edges2)==(Counter({2:6704,4:4}),6708)
    assert components(edges3)==(Counter({2:492,4:4}),496)
    print("PASS: gadget seeds/orders, 5 families, exact n=27 rank and complete split census")
    print(stats, "edges", len(edges2), len(edges3), "ambiguous words", 13416, 992)

if __name__=="__main__":check()
