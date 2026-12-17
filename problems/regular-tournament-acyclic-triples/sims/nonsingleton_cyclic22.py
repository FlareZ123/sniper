#!/usr/bin/env python3
"""Literal checks of the exact all-rank nonsingleton cyclic theorem."""
from rank_access22 import Literal, tournament, transitive, substitute, random_tree, BAD
from itertools import product
import random,argparse

def windows(c):
    q=len(c);r=q//2
    return [sum(c[(i+j)%q] for j in range(r+1)) for i in range(q)]

def small_sums(c):
    q=len(c);r=q//2
    return [sum(c[(i+j)%q] for j in range(1,r+1)) for i in range(q)]

def trap_profile(s,c,k):
    """Find a barrier with a feasible full window and insufficient later sum."""
    assert k>min(small_sums(s)) and k<=max(windows(c))
    p=list(s)
    if max(windows(p))<k:
        for i in range(len(p)):
            p[i]=c[i]
            if max(windows(p))>=k:break
    for i,(w,u) in enumerate(zip(windows(p),small_sums(p))):
        if u<k<=w:return p,i,k-u
    raise AssertionError((s,c,k,p))

def formula(blocks,k,bads=None):
    c=[b.cap for b in blocks];ws=windows(c);a=max(ws)
    if k>a:return False
    if k==0:return True
    if k==a and ws.count(a)==1:
        i=ws.index(a);q=len(c);r=q//2
        return all(blocks[(i+j)%q].strong(c[(i+j)%q]) for j in range(r+1))
    if bads is None:bads=[b.bad() for b in blocks]
    for side in [0,1]:
        s=[min(b[side]) for b in bads]
        if k>min(small_sums(s)):
            # Both orientations have the same set of consecutive r-sums.
            if side:c=c[::-1];s=s[::-1]
            trap_profile(s,c,k)
            return False
    return True

def regular_tree(n,rng):
    if n==1:return transitive(1)
    q=rng.choice([x for x in range(3,n+1,2) if n%x==0]);s=n//q
    return substitute([regular_tree(s,rng) for i in range(q)],True)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=300);ap.add_argument('--seed',type=int,default=22204);args=ap.parse_args();rng=random.Random(args.seed)
    ncases=ntraps=nq=0
    for q in [3,5,7]:
        for _ in range(1000):
            c=[rng.randint(2,30) for i in range(q)];s=[rng.randint(2,x) for x in c]
            lo=min(small_sums(s));hi=max(windows(c));k=rng.randint(lo+1,hi)
            p,i,x=trap_profile(s,c,k)
            assert all(y in (u,v) for y,u,v in zip(p,s,c)) and 1<=x<=p[i] and x+small_sums(p)[i]==k
            ntraps+=1
    for i in range(args.trials):
        q=rng.choice([3,5,7]);sizes=[rng.randint(2,5) for j in range(q)]
        if sum(sizes)>15:continue
        aa=[random_tree(s,rng)[0] if i%2 else tournament(s,rng.randrange(1<<(s*(s-1)//2))) for s in sizes]
        bb=[Literal(a) for a in aa];caps=[b.cap for b in bb];bad=[b.bad() for b in bb]
        l=Literal(substitute(aa,True));nq+=1
        for k in range(l.cap+1):
            pred=formula(bb,k,bad);actual=l.strong(k)
            assert pred==actual,(q,sizes,caps,k,bad,aa,pred,actual);ncases+=1
    # Regular U5-free trees with n<=15, also explicitly cover nonextension child.
    for q,n in [(3,3),(3,5),(5,3),(3,1)]:
        aa=[regular_tree(n,rng) for j in range(q)]
        if n==1:continue
        bb=[Literal(a) for a in aa];bad=[b.bad() for b in bb];l=Literal(substitute(aa,True));nq+=1
        for k in range(l.cap+1):assert formula(bb,k,bad)==l.strong(k);ncases+=1
    # A symbolic 27-vertex heterogeneous regular example: C3[C9,C9,C3[C3,C3,C3]].
    c9=regular_tree(9,random.Random(1))
    c9=substitute([transitive(1)]*9,True)
    c3cubed=substitute([substitute([transitive(1)]*3,True)]*3,True)
    bb=[Literal(a) for a in [c9,c9,c3cubed]]
    assert [b.cap for b in bb]==[5,5,4] and formula(bb,10) and not formula(bb,5)
    print('PASS',ntraps,'packed-profile selections;',nq,'literal cyclic substitutions;',ncases,'all-rank checks; unique-max example')
if __name__=='__main__':main()
