# Exact integer verification of finite slope-cover and included-prime bounds.
# Literal LP certificates: (cutoff, denominator, weight numerators, penalty numerators).
from math import isqrt
from itertools import combinations
from heapq import heappop, heappush

GROUPS={
    (23,): [6029312,2,[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1],{"31":2,"73":1,"127":1}],
    (31,): [1048576,19,[8,6,5,10,7,12,9,14,11,16,13,18,15,19,17,19,19,18,19,16,19,14,17,12,15,10,13,8,11,6,9,4,7],{"47":12,"59":4,"61":14,"73":5,"89":1,"127":14,"191":8,"307":2,"383":6,"409":4,"509":8,"1021":6,"4093":2}],
    (37,43): [1048576,9,[4,3,3,5,4,6,5,7,6,8,7,9,8,9,9,9,9,8,9,7,8,6,7,5,6,4,5,3,4,2,3],{"47":6,"59":2,"61":6,"73":2,"127":6,"191":4,"307":1,"383":3,"409":1,"509":3,"1021":2}],
    (47,53): [1048576,8,[3,2,2,4,3,5,4,6,5,7,6,8,7,8,8,8,8,8,8,7,8,6,7,5,6,4,5,3,4,2,3],{"59":2,"61":6,"73":2,"127":5,"191":4,"307":1,"383":3,"409":1,"509":3,"1021":2}],
    (59,): [1048576,17,[7,5,6,9,8,11,10,13,12,15,14,17,16,17,17,17,17,17,17,15,16,13,14,11,12,9,10,7,8,5,6],{"61":12,"73":5,"83":2,"89":1,"127":12,"191":10,"307":4,"383":8,"409":2,"509":6,"1021":4}],
    (61,): [1048576,8,[4,3,3,5,4,6,5,7,6,8,7,8,8,8,8,8,8,8,8,7,8,6,7,5,6,4,5,3,4,2,3],{"73":3,"83":1,"89":1,"127":6,"191":5,"307":2,"383":4,"409":2,"509":4,"1021":3,"4093":1}],
    (67,71): [1048576,7,[3,2,2,4,3,5,4,6,5,7,6,7,7,7,7,7,7,7,7,6,7,5,6,4,5,3,4,2,3],{"73":2,"127":4,"191":4,"307":1,"383":3,"409":1,"509":3,"1021":2}],
    (73,79): [1048576,47,[21,14,18,28,24,35,30,42,36,47,42,47,47,47,47,47,47,47,47,41,47,35,40,29,33,23,26,16,19],{"83":6,"89":4,"127":30,"191":30,"307":12,"383":24,"409":7,"509":21,"1021":14}],
    (83,): [1048576,26,[12,8,12,16,15,20,18,24,21,26,24,26,26,26,26,26,26,26,26,23,26,20,22,17,18,14,14,10,10],{"89":4,"127":18,"191":18,"307":9,"383":15,"409":4,"509":12,"1021":8,"6143":3}],
    (89,): [2097152,35,[15,10,15,20,19,25,23,30,27,35,31,35,35,35,35,35,35,35,35,35,35,31,35,27,30,23,25,19,20,15,15],{"127":30,"191":27,"307":15,"383":23,"409":10,"509":20,"1021":15,"1117":3,"4093":5,"6143":7}],
    (97,101,103,107,109,113): [1048576,32,[17,12,16,22,20,27,24,32,28,32,32,32,32,32,32,32,32,32,32,28,32,24,27,20,22,16,17,12,12],{"127":24,"191":24,"307":12,"383":20,"409":7,"509":17,"1021":12,"4093":2,"6143":4}],
    (127,): [4194304,81,[40,30,36,50,45,60,54,70,63,80,72,81,81,81,81,81,81,81,81,81,81,72,81,63,71,54,61,45,51,36,41,27,31],{"191":63,"307":36,"383":54,"409":30,"431":10,"509":50,"1021":40,"1117":9,"4093":20,"6143":18,"8191":6}],
    (131,137,139): [1048576,40,[24,16,20,32,25,40,30,40,35,40,40,40,40,40,40,40,40,40,40,35,40,30,32,25,24,20,16],{"191":30,"307":15,"383":25,"409":8,"509":24,"1021":16,"6143":5}],
}
def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def primes(n):
    return [p for p in range(2,n) if prime(p)]
def factors(n):
    out=set();d=2
    while d*d<=n:
        if n%d==0:
            out.add(d)
            while n%d==0:n//=d
        d+=1
    if n>1:out.add(n)
    return out
def direct_forced(p,B):
    H={}
    for r in [1]+primes(p):
        S=set();v=r
        while v<=B:S.add(v%p);v*=2
        H[r]=S
    minima=[]
    for U in range(1,p):
        T={(-k*U)%p for k in (1,2,3)}
        if H[1]&T:continue
        F={r for r in primes(p) if H[r]&T}
        if 2 in F:continue
        minima.append(len(F|{3}))
    return min(minima,default=None)
def p31():
    p=31;worst=0;count=0
    for S0 in combinations([q for q in primes(p) if q not in (2,3)],5):
        S={3,*S0};allowed=set(primes(p))-S
        D={1:1};Q=[(1,1)]
        while Q:
            v,a=heappop(Q)
            if D[a]!=v:continue
            for q in allowed:
                w=v*q;b=a*q%p
                if w<D.get(b,float('inf')):D[b]=w;heappush(Q,(w,b))
        for U in range(1,p):
            v=min(D.get(-k*U%p,float('inf')) for k in (1,2,3))
            worst=max(worst,v);count+=1
            assert v<=1<<20
    assert count==1680 and worst==4598
    print('p31 subset-residue cases',count,'maximum clean lift multiplier',worst)
    return 7

cert={p:v for ps,v in GROUPS.items() for p in ps}
assert set(cert)==set(primes(149))-{2,3,5,7,11,13,17,19,29,41}
for p,B in [(11,2048),(13,2048),(17,2048),(19,2048),(29,4194304),(41,1048576)]:
    assert direct_forced(p,B) is None
    print(p,B,'all U excluded by power of 2')
special=p31()
for p,(B,D,W,T0) in sorted(cert.items()):
    T={int(r):v for r,v in T0.items()};K=(B//p).bit_length()-1
    F=[(1,k) for k in (1,2,3)]+[(1<<j,k) for j in range(1,K+1) for k in (1,3)]
    assert D>0 and len(F)==len(W) and all(0<=w<=D for w in W)
    assert all(r>p and prime(r) and t>=0 for r,t in T.items())
    rs=set()
    for (a,k),(b,l) in combinations(F,2):
        det=abs(a*l-b*k);assert det>0
        rs.update(r for r in factors(det) if r>p)
    for r in rs:
        G={}
        for (a,k),w in zip(F,W):
            c=k*pow(a,-1,r)%r;G[c]=G.get(c,0)+w
        assert max(G.values())<=D+T.get(r,0),(p,r)
    others=(sum(W)-sum(T.values())+D-1)//D
    incl=special if p==31 else direct_forced(p,B)
    assert incl is not None and 1+others+incl>=25,(p,others,incl)
    print(p,B,K,others,incl,1+others+incl)
print('PASS: all small-prime uniform certificates')
