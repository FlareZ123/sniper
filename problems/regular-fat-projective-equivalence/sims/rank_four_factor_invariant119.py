# Exact bit-field certificate for the rank-six scalar uniqueness obstruction.
M=63; poly=0x43
E=[]; L={}; x=1
for k in range(M):
    assert x not in L
    E.append(x); L[x]=k
    x <<= 1
    if x>>6: x ^= poly
assert x==1 and len(L)==63
A={1,2,3,20,21,22,23}
B={1,2,3,40,41,42,43}
def ratios(S): return {E[(L[x]-L[y])%M] for x in S for y in S}
assert len(ratios(A))==43 and ratios(A)==ratios(B)
assert all({E[(L[x]+k)%M] for x in A}!=B for k in range(M))
def trace(x):
    y=0
    for j in range(6): y ^= E[(L[x]*(1<<j))%M]
    return y
dual={x for x in E if all(trace(E[(L[x]+L[a])%M])==0 for a in A)}
assert len(dual)==7
assert any({E[(L[x]+k)%M] for x in dual}==B for k in range(M))
print("PASS: 43 equal ratios, distinct scalar orbits, trace-dual scalar mates")
