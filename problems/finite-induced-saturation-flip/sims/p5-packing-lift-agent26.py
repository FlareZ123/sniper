from itertools import combinations
n=33
D={2,4,11,12,14}
A=[sum(1<<j for j in range(n) if min((i-j)%n,(j-i)%n) in D) for i in range(n)]
FULL=(1<<n)-1

def bits(x):
    while x:
        a=x&-x
        yield a.bit_length()-1
        x^=a

def paths(A,k,allowed=FULL):
    # All induced paths in allowed, once per reversal.
    # After adding v, future vertices cannot neighbor the previous endpoint.
    def dfs(seq,can):
        if len(seq)==k:
            if seq[0]<seq[-1]:yield tuple(seq)
            return
        for v in bits(A[seq[-1]]&can):
            yield from dfs(seq+[v],can&~((1<<v)|A[seq[-1]]))
    for u in bits(allowed):
        yield from dfs([u],allowed&~(1<<u))

def anti(A,P):
    U=FULL
    for v in P:U&=~(A[v]|(1<<v))
    return U

def check(A,P,Q):
    assert len(set(P+Q))==len(P)+len(Q)
    for R in [P,Q]:
        for i,j in combinations(range(len(R)),2):
            assert bool(A[R[i]]>>R[j]&1)==(j==i+1)
    assert all(not (A[u]>>v&1) for u in P for v in Q)

count=0
for P in paths(A,5):
    count+=1
    assert next(paths(A,5,anti(A,P)),None) is None
assert count==19239
W=[
((0,1,15,27,25),(10,24,28,7,18)),
((0,11,7,3,1),(2,16,27,8,10)),
((0,3,17,28,26),(18,20,8,27,23)),
((0,2,4,8,10),(1,3,17,28,9)),
((6,20,32,13,15),(7,5,0,12,23)),
((7,5,16,30,32),(22,0,6,25,23)),
((0,7,3,15,13),(10,6,20,16,30)),
((0,8,6,18,16),(3,15,13,9,23)),
((0,9,23,1,15),(16,18,6,10,24)),
((0,10,6,18,16),(3,15,13,9,23)),
((0,2,16,5,17),(8,10,32,11,25)),
((0,2,6,10,12),(15,3,5,9,30)),
((0,13,15,3,7),(10,6,20,16,30)),
((0,21,9,13,1),(8,6,18,14,26)),
((0,15,1,23,9),(16,18,6,10,24)),
((0,16,5,26,15),(23,25,6,10,32))]
for d,(P,Q) in enumerate(W,1):
    B=A[:]; B[0]^=1<<d; B[d]^=1
    check(B,P,Q)
check(A,(0,2),(1,3,17,28,9))
check(A,(0,2,6),(1,15,26,7,9))
print("PASS: 19239 induced P5s; no anticomplete pair; 16 toggle orbits; both root ports")
