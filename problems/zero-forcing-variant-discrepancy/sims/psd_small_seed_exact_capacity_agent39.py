"""Deterministic certificates for the four small one-round/serial PSD capacities."""
from itertools import combinations
from psd_eventual_exact_capacity_agent39 import schedule

# n, edges, fast seed S, slow seed T, ordered serial targets
CASES = {
    1: (3, [(0,1),(1,2)], (1,), (0,), (1,2)),
    2: (6, [(0,1),(0,4),(1,2),(1,4),(1,5),(2,3),(3,4)],
        (1,4), (2,5), (1,3,4,0)),
    3: (11, [(0,5),(0,8),(0,9),(1,2),(1,4),(1,6),(1,9),(2,3),(2,4),
             (2,7),(2,10),(4,9),(5,7),(6,7),(8,10)],
        (0,1,2), (3,9,10), (2,8,0,5,7,6,1,4)),
    4: (17, [(0,1),(0,10),(0,13),(0,15),(1,7),(1,10),(1,11),(2,4),(2,5),
             (2,8),(2,11),(2,14),(3,6),(3,9),(3,12),(3,16),(5,6),(7,8),
             (7,9),(8,9),(9,15),(10,11),(11,12),(13,14),(14,16)],
        (0,1,2,3), (4,5,15,16), (2,6,3,14,13,0,9,12,11,8,7,1,10)),
}

def check():
    total=0
    for k,(n,edges,S,T,order) in CASES.items():
        A=[set() for _ in range(n)]
        for u,v in edges:
            assert u!=v and v not in A[u]
            A[u].add(v); A[v].add(u)
        seen={0}; queue=[0]
        for u in queue:
            for v in A[u]-seen:
                seen.add(v); queue.append(v)
        assert len(seen)==n and len(S)==len(T)==k
        f,_=schedule(A,S); s,h=schedule(A,T)
        assert f==[n-k] and s==[1]*(n-k)
        assert all(c==1 for _,c,_ in h)
        assert tuple(z[0] for _,c,z in h)==order
        ct=0
        for B in combinations(range(n),k-1):
            ct+=1
            assert schedule(A,B)[0] is None,(k,B)
        total+=ct
        print(f'PASS k={k}: n={n}, {ct} smaller-seed certificates')
    assert total==742
    for k,target in [(3,11),(4,17)]:
        for R in range(2,k+1):
            b=k-R
            P=k*k-k+1+(R-R*R)//2-int(b>0)
            stop=min(k-2,R-1)+1
            tail=4 if R==2 else 2*R-1
            assert P+stop+tail<=target
    print('PASS 742 smaller-seed cases; exact upper score arithmetic k=3,4')

if __name__=='__main__': check()
