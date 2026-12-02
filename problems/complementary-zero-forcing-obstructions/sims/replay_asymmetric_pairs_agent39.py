"""Replay the exact two-core attachment classification (stdlib and C++17 only)."""
from itertools import permutations, combinations
from pathlib import Path
import subprocess
import tempfile
from twin_edge_affine_agent39 import profile, canonical, CORES

EXPECTED = (
    {(7,56),(7,60),(20,55),(30,51)},
    {(7,56),(7,57),(12,52),(12,53),(12,60),(12,61),(15,57)}
)

def make(n,E,X,Y,m):
    E=list(E); P=[]
    for i in range(m):
        u,v=n+2*i,n+2*i+1
        P.append((u,v))
        E.append((u,v))
        E.extend((j,u) for j in X)
        E.extend((j,v) for j in Y)
    return n+2*m,E,P

def drop(n,E,X,Y,v):
    ren={u:i for i,u in enumerate(j for j in range(n) if j!=v)}
    return n-1,[(ren[a],ren[b]) for a,b in E if v not in (a,b)],[ren[j] for j in X if j!=v],[ren[j] for j in Y if j!=v]

def bits(x):
    return [j for j in range(6) if x>>j&1]

def aut(E):
    S={tuple(sorted(e)) for e in E}
    return [p for p in permutations(range(6)) if {tuple(sorted((p[a],p[b]))) for a,b in E}==S]

def orbit(x,y,A):
    def f(z,p):
        return sum(1<<p[j] for j in bits(z))
    return min(tuple(sorted((f(x,p),f(y,p)))) for p in A)

def adjacency(n,E):
    A=[set() for _ in range(n)]
    for u,v in E:
        A[u].add(v);A[v].add(u)
    return A

def main():
    here=Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory() as d:
        exe=Path(d)/"search"
        subprocess.run(["g++","-O3","-std=c++17",str(here/"asymmetric_pair_families_agent39.cpp"),"-o",str(exe)],check=True)
        out=subprocess.check_output([str(exe)],text=True)
    found=[set(),set()]
    for l in out.splitlines():
        k,x,y,b0,b1,c0,c1,d0,d1=map(int,l.split())
        assert (b0,b1,c0,c1,d0,d1)==(4,7,4,7,4,7)
        assert (x,y) not in found[k]
        found[k].add((x,y))
    assert tuple(map(len,found))==(10,12)
    degree_keys={m:set() for m in range(2,6)}
    canon=set()
    for k,(n,E,_) in enumerate(CORES):
        A=aut(E)
        assert len(A)==(4,2)[k]
        assert {orbit(x,y,A) for x,y in found[k]}==EXPECTED[k]
        for x,y in sorted(EXPECTED[k]):
            X,Y=bits(x),bits(y)
            assert all(u in X or u in Y or v in X or v in Y for u,v in E)
            assert profile(*make(n,E,X,Y,3))==(4,7)
            assert all(profile(*make(*drop(n,E,X,Y,v),3))[1]<=6 for v in range(n))
            for D in (X,Y):
                assert profile(*make(n+1,E+[(j,n) for j in D],X,Y,3))==(4,7)
            for m in range(1,6):
                N,F,P=make(n,E,X,Y,m); adj=adjacency(N,F)
                assert min(map(len,adj))>=2
                assert all(adj[u]-{v}!=adj[v]-{u} for u,v in F)
                if m<=3:
                    assert max(profile(N,F,P))==m+4
                    assert all(max(profile(*make(*drop(n,E,X,Y,v),m)))<=m+3 for v in range(n))
                    for D in (X,Y):
                        assert max(profile(*make(n+1,E+[(j,n) for j in D],X,Y,m-1)))<=m+3
                if m==1:
                    key=canonical(N,F)
                    assert key not in canon
                    canon.add(key)
                else:
                    key=tuple(sorted(map(len,adj)))
                    assert key not in degree_keys[m]
                    degree_keys[m].add(key)
            print("PASS",k,x,y)
    assert len(canon)==11 and all(len(s)==11 for s in degree_keys.values())
    print("PASS 22 labeled masks, 11 core orbits, exact coefficients, small criticality and distinctness")

if __name__=="__main__":
    main()
