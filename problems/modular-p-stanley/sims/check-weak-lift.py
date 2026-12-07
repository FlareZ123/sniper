#!/usr/bin/env python3
# Literal check of weak example and direct digit lifts.
p,q=5,13
B={0,1,2,3,6,8,10}
assert not any(all((a+j*d)%q in B for j in range(p)) for a in B for d in range(1,q))
assert all(any(all((b-j*d)%q in B for j in range(1,p)) for d in range(1,q)) for b in range(q) if b not in B)
def missing(A,N):
    C=set(A)
    for a in A:
        for d in range(1,(N-1-a)//(p-2)+1):
            if all(a+j*d in A for j in range(1,p-1)):
                C.add((a+(p-1)*d)%N)
    return set(range(N))-C
assert 5 in missing(B,q)
for k,expected in enumerate([14,41,133,469],1):
    D={t for t in range(p**k) if all(t//p**i%p!=p-1 for i in range(k))}
    A={b+q*t for b in B for t in D}
    assert len(missing(A,q*p**k))==expected
print("weak example and four lift counts verified")
