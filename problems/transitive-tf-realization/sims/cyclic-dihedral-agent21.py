#!/usr/bin/env python3
"""Exact finite positive witnesses for the cyclic dihedral classification."""
CASES=[
    (8,1,0,[1,4,7,8,9,11]),
    (16,9,0,[4,6,9,10,12,15,16,17,22,25]),
    (12,1,0,[2,3,5,6,7,9,10,12,13,14,15,19,20,22,23]),
    (12,7,0,[3,4,7,8,9,11,13,17,18,19,22,23]),
    (12,5,0,[1,6,7,10,13,17,18,19,21,23]),
    (12,11,0,[1,3,7,12,13,23]),
    (20,11,5,[4,8,11,12,13,16,17,19,23,24,26,29,31,32,34,37,38,39]),
    (24,7,0,[1,4,14,15,17,20,21,22,30,34,36,37,40,42,43,44,46]),
    (24,7,3,[1,7,8,11,14,16,17,19,22,23,24,26,27,30,36,37,39,41,44,45,46,47]),
    (24,13,0,[1,2,3,4,5,6,7,8,9,11,15,16,17,18,19,20,21,22,24,25,27,29,30,31,32,33,36,37,38,39,40,41,43,44,45,46]),
    (24,19,0,[1,2,3,5,7,8,10,11,15,16,24,27,29,30,31,32,33,35,36,39,40,41,42,45,47]),
    (24,17,12,[2,3,6,14,18,21,25,26,27,28,29,30,32,33,39,42,45,46]),
    (40,9,20,[1,2,3,5,7,13,15,17,18,22,23,25,27,31,33,35,37,38,42,44,45,51,54,55,56,58,62,63,64,65,66,67,68,72,75,76,78,79]),
    (24,5,0,[1,3,5,6,7,9,10,11,13,17,18,19,22,23,25,26,27,28,29,30,32,34,38,39,40,44,46]),
]

def verify(n,u,v,T):
    N=2*n; T=set(T)
    assert u*u%n==1 and (u+1)*v%n==0
    def mul(x,y):
        a,i=x%n,x//n; b,j=y%n,y//n
        return (a+(-1 if i else 1)*b)%n+n*(i^j)
    def inv(x):
        a,i=x%n,x//n
        return (a if i else -a)%n+n*i
    def sigma(x):
        a,i=x%n,x//n
        return (u*a+v*i)%n+n*i
    assert all(0<=x<N for x in T)
    assert {inv(sigma(x)) for x in T}==T
    assert not T & {mul(sigma(x),inv(x)) for x in range(N)}
    adj=[[] for _ in range(2*N)]
    for x in range(N):
        for y in range(N):
            if mul(y,inv(x)) in T:
                adj[x].append(N+y); adj[N+y].append(x)
    colors=[2]+[1]*(N-1)+[0]*N
    counts=[len(set(colors))]
    while True:
        keys=[(colors[x],tuple(sorted(colors[y] for y in adj[x]))) for x in range(2*N)]
        ids={k:i for i,k in enumerate(sorted(set(keys)))}
        if len(ids)==len(set(colors)):
            break
        colors=[ids[k] for k in keys]
        counts.append(len(ids))
    assert counts[-1]==2*N,(n,u,v,counts)
    print(n,u,v,len(T),counts)

if __name__=="__main__":
    for case in CASES: verify(*case)
    print("All 14 exact certificates passed.")
