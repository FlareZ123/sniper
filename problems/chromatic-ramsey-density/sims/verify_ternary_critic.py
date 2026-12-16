from itertools import combinations

for k in range(1,9):
    N=(3**k+1)//2
    for d in range(1,N):
        assert any(N<3*((3**t*d)%N)<2*N for t in range(k))
    assert sorted((3**k*(2*a+1))//(3**k+1) for a in range(N))==list(range(0,3**k,2))
print('ternary exact difference/signature k<=8 PASS')
for k in range(1,6):
    N=(3**k+1)//2
    E=[set() for _ in range(k)]
    for a,b0 in combinations(range(N),2):
        d=(a-b0)%N
        t=next(t for t in range(k) if N<3*((3**t*d)%N)<2*N)
        pa=(3**t*(2*a+1))%(2*N);pb=(3**t*(2*b0+1))%(2*N)
        assert 3*pa//(2*N)!=3*pb//(2*N)
        E[t].add((a,b0))
    for es in E:
        adj=[set() for _ in range(N)]
        for a,b0 in es:adj[a].add(b0);adj[b0].add(a)
        assert all(not(adj[a]&adj[b0]) for a,b0 in es)
print('ternary explicit edge/triangle k<=5 PASS')
