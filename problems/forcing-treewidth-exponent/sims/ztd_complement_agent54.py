"""Exact ZTD fort and schedule checks, no dependencies."""
from itertools import combinations

LOCAL = [(0,1),(0,4),(0,5),(1,2),(1,5),(2,3),(2,5),(3,4)]
E = [(0,1),(0,2),(1,2)]
for off, target in [(3,0),(9,1)]:
    E += [(off+a,off+b) for a,b in LOCAL] + [(target,off+4)]
SINGLE = [(2,1),(2,2),(0,7),(1,13),(6,5),(6,6),(7,3),(4,8),(3,4),
          (12,11),(12,12),(13,9),(10,14),(9,10)]
DOUBLE = [(8,5),(4,8),(3,7),(5,6),(7,0),(2,1),(2,2),(1,13),
          (12,11),(12,12),(13,9),(10,14),(9,10)]

def lift(r, base):
    A = [set() for _ in range(15*r)]
    def edge(a,b):
        A[a].add(b); A[b].add(a)
    for i in range(r):
        for a,b in E: edge(15*i+a,15*i+b)
    for i,j in base:
        for a in range(2):
            for b in range(2): edge(15*i+a,15*j+b)
    return A

def connected(A,W):
    if not W: return False
    seen={next(iter(W))}
    todo=list(seen)
    while todo:
        for v in A[todo.pop()] & W - seen:
            seen.add(v); todo.append(v)
    return seen==W

def fort(A,F):
    return bool(F) and all(len(N&F)!=1 for N in A) and all(A[v]&F for v in F)

def check(A,S,seq):
    W=set(range(len(A)))-S
    for a,b in seq:
        assert b in W
        assert (A[a]&W=={b}) or (a==b and not A[a]&W), (S,a,b,W)
        W.remove(b)
    assert not W

def schedule(r, moves, cut):
    return [(15*i+a,15*i+b) for i in range(r) for a,b in moves[:cut]] + [
            (15*i+a,15*i+b) for i in range(r) for a,b in moves[cut:]]

def omitted(s):
    if s in (5,7): return {5,6,7}
    if s in (11,13): return {11,12,13}
    return {s}

def greedy(A,S):
    W=set(range(len(A)))-S
    while W:
        for a,N in enumerate(A):
            q=N&W
            if len(q)==1: W.remove(next(iter(q))); break
            if a in W and not q: W.remove(a); break
        else: return False
    return True

def main():
    checks=0
    for r in range(1,21):
        A=lift(r,[(i,i+1) for i in range(r-1)])
        V=set(range(len(A)))
        assert connected(A,V)
        for i in range(r):
            F=set(range(15*i,15*i+15))
            assert fort(A,F); checks+=1
            for s in range(2,15):
                f=F-{15*i+x for x in omitted(s)}
                assert 15*i in f and 15*i+1 in f and 15*i+s not in f
                assert fort(A,f); checks+=1
        check(A,{15*i for i in range(r)},schedule(r,SINGLE,2))
        D={15*i+j for i in range(r) for j in (3,4)}
        assert connected(A,V-D)
        check(A,D,schedule(r,DOUBLE,7))
    A=lift(1,[]); V=set(range(15))
    assert not greedy(A,set())
    assert [s for s in V if greedy(A,{s})]==[0,1]
    assert all(not connected(A,V-{s}) for s in (0,1))
    good=[S for pair in combinations(V,2) if connected(A,V-(S:=set(pair))) and greedy(A,S)]
    assert {3,4} in good
    print(f"PASS: {checks} stalled forts; 40 literal lift schedules; 15 singletons; {len(good)} connected optimal pairs")

if __name__=="__main__":
    main()
