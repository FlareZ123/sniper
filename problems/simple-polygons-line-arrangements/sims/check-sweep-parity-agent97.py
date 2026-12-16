"""Exact diagnostic for generalized sweep parity; no dependencies."""
from fractions import Fraction
from itertools import combinations
import random

def check(lines, retained):
    n=len(lines)
    if len({a for a,b in lines})!=n: return False
    events=[(Fraction(d-b,a-c),i,j) for i,(a,b) in enumerate(lines)
            for j,(c,d) in enumerate(lines) if i<j]
    if len({x for x,i,j in events})!=len(events): return False
    order=sorted(range(n),key=lambda i:-lines[i][0])
    color=[0]*n
    for p,i in enumerate(order,1): color[i]=p%2
    active=[0]*n
    rows=[[] for _ in lines]
    A=B=term=0
    for _,i,j in sorted(events):
        u,v=order.index(i),order.index(j)
        assert abs(u-v)==1
        p=min(u,v)+1
        r=sum(active[k] for k in order[:p-1])
        if (i,j) in retained:
            rows[i].append((i,j)); rows[j].append((i,j))
            if color[i]!=color[j]:
                A+=1
                B+=not active[i] and not active[j]
            active[i]^=1; active[j]^=1
        else:
            if active[i] and active[j]: return False
            if active[i]^active[j]: term+=p+1+r
            color[i]^=1; color[j]^=1
        order[p-1],order[p]=order[p],order[p-1]
        assert all(active[k]==(color[k]^(q%2)) for q,k in enumerate(order,1))
    assert not any(active) and A==2*B
    adj={}
    for row in rows:
        assert len(row)%2==0
        for a,b in zip(row[::2],row[1::2]):
            adj.setdefault(a,[]).append(b)
            adj.setdefault(b,[]).append(a)
    seen=set(); cycles=0
    for u in adj:
        if u in seen: continue
        cycles+=1; seen.add(u); stack=[u]
        while stack:
            for v in adj[stack.pop()]:
                if v not in seen: seen.add(v); stack.append(v)
    assert cycles%2==(A//2+term)%2
    if len(retained)==n*(n-1)//2:
        assert n%2==1 and cycles%2==((n*n-1)//8)%2
    return True

def main():
    rng=random.Random(97)
    passed=0
    for n in range(3,18):
        allpairs=set(combinations(range(n),2))
        for _ in range(400):
            lines=list(zip(rng.sample(range(-10000,10001),n),
                           rng.sample(range(-100000,100001),n)))
            R=set(allpairs) if n%2 and rng.randrange(3)==0 else set()
            for _ in range(rng.randrange(n+1)):
                tri=sorted(rng.sample(range(n),3))
                R.symmetric_difference_update(combinations(tri,2))
            passed+=check(lines,R)
    print("PASS exact valid instances:",passed)

if __name__=="__main__": main()
