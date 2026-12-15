from itertools import combinations, product

N, d = 38, 13
masks = [67460,396312,91169,364610,139490,21652,108568,262961,402049,168321,67623,312386,180776,196948,301092,23112,9293,13074,18826]
A = [{j for j in range(19) if m >> j & 1} for m in masks]
assert all(len(a) == 6 and i not in a for i, a in enumerate(A))
assert all((j in A[i]) == (i in A[j]) for i,j in product(range(19),repeat=2))
assert all(A[i] & A[j] for i,j in product(range(19),repeat=2))
assert all(a & L for a in A for L in (set(range(4)),set(range(4,8)),set(range(8,19))))
assert not (A[0] & A[1] & A[8])
G = [set() for _ in range(N)]
def edge(i,j):
    assert i != j
    G[i].add(j); G[j].add(i)
for i,j in combinations(range(19),2):
    if j not in A[i]: edge(i,j)
for i,j in combinations(range(19,35),2):
    if (i-19)//4 != (j-19)//4: edge(i,j)
for i in range(19): edge(i,35 if i<4 else 37 if i<8 else 36)
for i in range(19,35): edge(i,35 if (i-19)%4<2 else 37)
edge(35,36); edge(36,37)
assert {len(a) for a in G} == {d}
def conn(D):
    Q=set(range(N))-set(D); F=[Q.pop()]
    while F:
        for x in G[F.pop()] & Q:
            Q.remove(x); F.append(x)
    return not Q
assert conn([]) and all(conn([i]) for i in range(N)) and not conn([35,37])
assert all(G[i] & {35,36,37} for i in range(N))
C=[sum(1<<x for x in a|{i}) for i,a in enumerate(G)]
full=(1<<N)-1
assert all(C[i]|C[j]!=full for i,j in product(range(N),repeat=2))
W=[0,1,8,19,25]
assert all(i in W or G[i]&set(W) for i in range(N)) and conn(W)
count=0
for D in combinations(range(N),4):
    if C[D[0]]|C[D[1]]|C[D[2]]|C[D[3]]==full:
        count+=1
        assert not conn(D)
assert count == 76
# Necessary arithmetic for the restricted single-attachment two-core certificate.
for e in (2,3):
    for k in range(1,14):
        n=3+3*k-2*e
        if n>=38: continue
        for t in range(max(0,k-2*e)+1):
            u=k-2*e-t
            a,b=k+t,k+u
            if t*(t-1)>=a-1 and u>=2:
                assert (a*t)%2 or (b*u)%2 or (u==2 and b%4)
print('38 vertices, degree 13, TD=3, OCD=5; 76 dominating four-sets, none outer-connected; restricted-class lower bound checked')
