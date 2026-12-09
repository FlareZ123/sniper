"""Exact labelled directed-lattice reachability; Python 3, no dependencies."""
from functools import lru_cache
from itertools import product
import argparse

@lru_cache(None)
def local(A, L):
    q, r = divmod(A, 2)
    return tuple((L-z-y,y) for z in range(r+1)
                 for y in range(q+1) if 0 <= y <= L-z-y <= q)

@lru_cache(None)
def local3(A, L):
    out = []
    if L > 0: # c north; partner low goes east
        out.extend((x+1,y,0) for x,y in local(A-2,L-1))
    if A-L-1 > 0: # c east; partner high goes north
        out.extend((x,y,1) for x,y in local(A-2,L))
    return tuple(out)

def totals(N):
    t = [(N,)]
    while any(t[-1]):
        f = tuple(v//2 for v in t[-1])
        t.append(tuple(x+y for x,y in zip((0,)+f,f+(0,))))
    return t

def reachable(N,c):
    states = {((c-1,),0)}
    out = [{0}]
    for d,arrivals in enumerate(totals(N)[:-1]):
        nxt = set()
        for st,pos in states:
            choices = [local3(A,L) if i == pos else local(A,L)
                       for i,(A,L) in enumerate(zip(arrivals,st))]
            for moves in product(*choices):
                low = [0]*(d+2)
                for i,(x,y,*_) in enumerate(moves):
                    low[i] += y
                    low[i+1] += x
                nxt.add((tuple(low),pos+moves[pos][2]))
        states = nxt
        out.append({pos for _,pos in states})
    return out

def greedy_low(N,m):
    out = [(m,)]
    for d,arrivals in enumerate(totals(N)[:-1]):
        low = [0]*(d+2)
        for i,(A,L) in enumerate(zip(arrivals,out[-1])):
            x,y = min((L+1)//2,A//2),L//2
            low[i] += y
            low[i+1] += x
        out.append(tuple(low))
    return out

def census(N):
    R = [reachable(N,c) for c in range(1,N+1)]
    checked = 0
    for d,arrivals in enumerate(totals(N)[:-1]):
        for a,A in enumerate(arrivals):
            ranks = [c for c in range(1,N+1) if a in R[c-1][d]]
            assert bool(ranks) == bool(A), (N,a,d-a,ranks,A)
            if ranks:
                assert ranks == list(range(ranks[0],ranks[-1]+1)), (N,a,d-a,ranks)
                checked += 1
    return checked

if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--max-n",type=int,default=30)
    args = p.parse_args()
    assert [c for c in range(1,9) if 2 in reachable(8,c)[5]] == [4,5,6]
    assert greedy_low(8,4)[5][2] == 0
    total=0
    for N in range(1,args.max_n+1):
        total += census(N)
        print(N,total,flush=True)
    print("PASS",args.max_n,total)
