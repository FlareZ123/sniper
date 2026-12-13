"""Literal finite checks for A40's invariant-three row theorem (Python 3 only)."""
from collections import Counter
from functools import reduce
from operator import xor
from itertools import product, combinations


def xs(a): return reduce(xor, a, 0)
def dot(x, y): return (x & y).bit_count() % 2
def mv(a, x): return xs(y for j, y in enumerate(a) if (x >> j) & 1)
def span(a):
    s = {0}
    for x in a: s |= {x ^ y for y in s}
    return s

def rank(a): return (len(span(a))-1).bit_length()
def ann(a, n): return {x for x in range(1 << n) if all(not dot(x,y) for y in a)}
def ff(a, b, n, poly):
    c = 0
    while b:
        if b & 1: c ^= a
        b >>= 1; a <<= 1
        if a >> n: a ^= poly
    return c

def transpose(a, n):
    return [sum(((v >> j) & 1) << i for i,v in enumerate(a)) for j in range(n)]
def stack(a): return sum(x << (5*j) for j,x in enumerate(a))
def unpack4(m): return [(m >> (4*j)) & 15 for j in range(4)]

# P=F2^4, H=F2^5, V=H+F2^3, X=F2^3; columns in binary basis.
M = [51382,17256,11084,56935,10669]
T0, T1 = [0,23,30], [27,4,11]
S = [[27,31,4,17],[10,18,14,27]]
D = [[27,31,4,5],[27,29,8,19],[1,18,25,25],[22,13,12,2]]
A = [24,21,15,30,25,64,128,96]
B = [9,18,1,2,4,128,96,192]


def kmap(k,p): return sum(dot(k,mv(unpack4(m),p)) << i for i,m in enumerate(M))
def wmap(w,p):
    k,d=w&15,w>>4
    return kmap(k,p) ^ mv([mv(t,p) for t in D],d) ^ ((ff(p,d,4,19)>>1)<<5)


def verify_local():
    I=[1<<j for j in range(8)]
    assert all(rank([mv([I[j],A[j],B[j]],c) for j in range(8)])==8 for c in range(1,8))
    assert all(t[2]==mv(A,t[0])^mv(B,t[1]) for t in [T0,T1])
    assert rank(T0)==2 and rank(T1)==rank([x^y for x,y in zip(T0,T1)])==3
    K=[[kmap(k,p) for p in (1,2,4,8)] for k in range(16)]
    W=[[wmap(w,p) for p in (1,2,4,8)] for w in range(256)]
    assert all(rank(w)==4 for w in W[1:])
    assert len({tuple(w) for w in W})==256
    for p in range(1,16): assert len({wmap(w,p) for w in range(256)})==256
    assert {w for w in range(256) if all(v<32 for v in W[w])}==set(range(16))
    wi={wmap(w,1):w for w in range(256)}
    ops=[[wmap(wi[v],p) for v in range(256)] for p in (2,4,8)]
    for v in range(1,256):
        bs=[v];ss={0,v}
        for x in bs:
            for op in ops:
                u=op[x]
                if u not in ss: bs.append(u);ss|={u^z for z in ss}
            if len(ss)==256:break
        assert len(ss)==256
    hist=Counter();Hwords=[]
    for i,w in product(range(4),range(256)):
        top=[mv([T0[j],T1[j]],i) for j in range(3)]
        bot=[mv([S[0][j],S[1][j]],i)^W[w][j] for j in range(4)]
        rr=rank(top+bot); assert (rr>=5) if i else (rr==(4 if w else 0))
        hist[rr]+=1
        if w<16: Hwords.append(top+bot);assert rr==(5 if i else (4 if w else 0))
    assert hist=={0:1,4:255,5:92,6:340,7:336}
    rb=Counter();z=[]
    for lam in range(1,32):
        b=4-rank([sum(dot(lam,kmap(k,p))<<j for j,p in enumerate((1,2,4,8))) for k in (1,2,4,8)])
        r=rank([sum(dot(lam,u)<<j for j,u in enumerate(t)) for t in (T0,T1)])
        assert b+r>=2; rb[r,b]+=1
        Z=[g for g in range(128) if all(not dot(lam,mv(c,g)) for c in Hwords)]
        assert len(Z)==2**(1+b)
        z.extend(g for g in Z if g>>3)
    assert rb=={(1,1):13,(2,1):2,(2,0):16}
    assert len(z)==len(set(z))==4 and len({g>>3 for g in z})==2
    for g in range(8,128):
        assert sum(not mv(c,g) for c in Hwords)==(4 if g in z else 2)
    print('10D local rank distribution:',dict(sorted(hist.items())))
    print('a=4,n2=1 row profile:',dict(sorted(rb.items())),'exceptional outside points:',z)


def verify_graph_packing():
    # Quotient L^perp/T' in F2^15, using fixed independent quotient representatives.
    aa,bb=24,9
    At=transpose([ff(1<<j,aa,5,37) for j in range(5)],5)
    Bt=transpose([ff(1<<j,bb,5,37) for j in range(5)],5)
    T=[stack([At[j],Bt[j],1<<j]) for j in range(5)]
    d=[3,4,9,17,96,161,256,544]
    conv={mv(T,i)^mv(d,j):j for i in range(32) for j in range(256)}
    assert len(conv)==8192 and all(not dot(v,stack(T0)) and not dot(v,stack(T1)) for v in conv)
    U=[]
    for x in range(1,8):
        U.append({conv[stack([l if (x>>j)&1 else 0 for j in range(3)])] for l in range(1,32) if not dot(l,mv(T0,x)) and not dot(l,mv(T1,x))})
    assert list(map(len,U))==[15,7,7,7,7,7,7]
    forb=set.union(*U);assert len(forb)==57 and set(range(1,16))<=forb
    # Seven disjoint 4-spaces in the quotient, each avoids every rank-one slice.
    G=[61404,56997,51731,39950,45919,20971,10551]
    E=[{mv(unpack4(g),x)^(x<<4) for x in range(1,16)} for g in G]
    assert all(not e&forb for e in E)
    assert all(not a&b for a,b in combinations(E,2))
    masks=[sum(1<<(z&15) for z in forb if z>>4==y) for y in range(16)]
    allowed=sum(all(not (masks[x]>>mv(unpack4(g),x)&1) for x in range(1,16)) for g in range(65536))
    assert allowed==2976
    print('57 rank-one quotient points, 2976 admissible graphs, seven-space packing PASS')

if __name__=='__main__':
    verify_local();verify_graph_packing()
