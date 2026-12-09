"""Exact DIMACS obstructions for restricted five-color cycle strategies.
Usage: python cycle_restricted35.py equiv N output.cnf (N=4,5,6)
       python cycle_restricted35.py periodic P output.cnf (P=1,2)
Periodic P=1: every stationary rule has a losing C5 touching a losing
2-cycle. P=2: alternating rules have a losing C4 touching a losing 2-cycle.
All variables encode a proper guess (exactly one per observation).
"""
import itertools as it
import sys
Q=range(5)
D=range(1,5)
mode,n,path=sys.argv[1:]; n=int(n)
V={}; C=[]
def v(*key): return V.setdefault(key,len(V)+1)
def add(*ls): C.append(tuple(dict.fromkeys(ls)))
def one(ls):
    add(*ls)
    for x,y in it.combinations(ls,2): add(-x,-y)
if mode=='equiv':
    assert n in (4,5,6)
    for i in range(n):
        for s in Q:
            one([v(i,a,b) for a,b in it.product(D,repeat=2) if (a+b)%5==s])
    for d in it.product(D,repeat=n-1):
        last=(-sum(d))%5
        if last:
            d=d+(last,)
            add(*(v(i,d[i-1],d[i]) for i in range(n)))
elif mode=='periodic':
    assert n in (1,2)
    for i in range(n):
        for a,c in it.product(Q,repeat=2):
            one([v(i,a,c,b) for b in Q if b not in (a,c)])
    # Global color renaming: fix the first rule on these observations.
    add(v(0,0,0,1));add(v(0,0,1,2));add(-v(0,0,2,4))
    m=5 if n==1 else 4
    for cs in it.product(Q,repeat=m):
        if any(cs[i]==cs[i-1] for i in range(m)): continue
        h=[v(i%n,cs[i-1],cs[(i+1)%m],cs[i]) for i in range(m)]
        for i in range(m):
            a,b=cs[i-1],cs[i]
            # At the two vertices of this ordered adjacent pair, the
            # alternating 2-cycle is hit iff one of these guesses hits.
            add(*h,v(i%n,a,a,b),v((i-1)%n,b,b,a))
else: raise ValueError(mode)
with open(path,'w') as f:
    print(f'p cnf {len(V)} {len(C)}',file=f)
    for c in C: print(*c,0,file=f)
print(mode,n,len(V),len(C))
