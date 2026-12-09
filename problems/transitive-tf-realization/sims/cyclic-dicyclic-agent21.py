#!/usr/bin/env python3
"""Exact finite positive witnesses for cyclic dicyclic TF realizations."""
CASES = [[8,1,4,[1,7,8,9,10,12]],
 [12,1,6,[3,4,5,7,8,9,12,14,18,19,21,22]],
 [12,5,0,[1,2,7,12,13,14,16,18,23]],
 [12,7,0,[3,4,7,8,11,12,13,14,15,17,18,20,21]],
 [12,11,0,[1,3,7,13,14,16,17]],
 [16,9,0,[4,6,9,10,12,15,16,17,22,24,30]],
 [20,9,0,[2,5,9,10,14,15,18,19,23,24,26,32,37,38]],
 [20,11,5,[4,8,11,12,13,16,17,19,23,24,25,28,30,31,33,36,38,39]],
 [24,5,0,[5,6,15,18,21,23,24,25,28,29,30,32,34,35,36,37,38,39,41,42,43,45]],
 [24,7,0,[2,3,4,7,8,9,10,11,16,19,20,23,24,25,28,30,31,32,34,35,36,37,39,40,41,43,44,45]],
 [24,7,3,[1,7,8,11,14,16,17,19,22,23,24,26,29,30,33,34,35,37,39,42,44,45]],
 [24,13,0,[1,2,3,4,5,6,7,8,9,11,15,16,17,18,19,20,21,22,24,25,27,29,30,31,32,33,36,37,39,41,42,44,45,47]],
 [24,17,0,[1,2,3,4,5,6,7,11,12,13,14,17,18,19,21,23,33,37,40,41,44,45]],
 [24,19,0,[1,2,3,5,7,8,10,11,15,16,24,27,29,30,35,36,37,38,41,42,43,45,47]],
 [28,13,0,[3,5,6,7,10,11,17,19,21,25,26,30,34,36,40,41,43,44,46,52,54]],
 [40,9,0,[11,21,27,36,37,53,57,64,76]]]

def verify(n,u,v,T):
    N=2*n; Z=n//2
    assert n%2==0 and u*u%n==1 and (u+1)*v%n==0
    T=set(T)
    def mul(x,y):
        a,i=x%n,x//n; b,j=y%n,y//n
        return (a+(-1 if i else 1)*b+Z*i*j)%n+n*(i^j)
    def inv(x):
        a,i=x%n,x//n
        return ((a+Z)%n if i else -a%n)+n*i
    def sigma(x):
        a,i=x%n,x//n
        return (u*a+v*i)%n+n*i
    assert all(0<=x<N for x in T)
    assert {inv(sigma(x)) for x in T}==T,(n,u,v,"symmetry")
    assert not T & {mul(sigma(x),inv(x)) for x in range(N)},(n,u,v,"diagonal")
    adj=[[] for _ in range(2*N)]
    for x in range(N):
        for y in range(N):
            if mul(y,inv(x)) in T:
                adj[x].append(N+y);adj[N+y].append(x)
    c=[2]+[1]*(N-1)+[0]*N
    while True:
        keys=[(c[x],tuple(sorted(c[y] for y in adj[x]))) for x in range(2*N)]
        ids={k:i for i,k in enumerate(sorted(set(keys)))}
        if len(ids)==len(set(c)):break
        c=[ids[k] for k in keys]
    assert len(set(c))==2*N,(n,u,v,"rooted refinement")
    print(n,u,v,len(T),len(set(c)))

if __name__=="__main__":
    for case in CASES:verify(*case)
    print("All",len(CASES),"exact witnesses passed.")
