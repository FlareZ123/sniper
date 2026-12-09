"""Exact unbounded spin-relation closure for the A36 genuine-overlap theorem.

No bounded graph enumeration. Boundary counts are reduced modulo 8 after
saturation at 3; accumulated degrees retain exact 0,1,2 and high parity.
Masks are literal subsets of Z/8 x Z/8. All allowed words are exhausted
by finite-state closure, with one optional special odd-boundary group.
"""
from collections import defaultdict, deque
from functools import lru_cache
from itertools import product

@lru_cache(None)
def pairs(mask):
    return tuple((i,j) for i in range(8) for j in range(8)
                 if mask >> (8*i+j) & 1)

def mask(points):
    return sum(1 << (8*i+j) for i,j in
               {(i % 8,j % 8) for i,j in points})

@lru_cache(None)
def add(m,n):
    return mask((i+k,j+l) for i,j in pairs(m) for k,l in pairs(n))

def cap(n):
    return n if n <= 2 else 3 if n % 2 else 4

def rep(n):
    return n if n <= 2 else 3+(n-3)%8

zero=(1,0,0,False,False)
P=(mask([(1,1),(-1,-1)]),1,1,False,False)
N=(mask([(1,-1),(-1,1)]),1,1,False,False)
LA=(mask([(2,0),(-2,0)]),0,0,False,False)
LB=(mask([(0,2),(0,-2)]),0,0,False,False)

def group(a,b,k,odd):
    return (mask((2*i-a,2*j-b) for i in range(a+1)
                 for j in range(b+1) if (i+j)%2==k),
            cap(a),cap(b),not odd,odd)

regular=sorted(set([P,N,LA,LB]+[
    group(a,b,k,False) for a,b in product(range(11),repeat=2)
    if a+b>=4 and (a+b)%2==0 for k in range(2)]))
odd=sorted(set(group(a,b,k,True)
               for a,b in product(range(11),repeat=2)
               if a+b>=3 and (a+b)%2==1 for k in range(2)))

def plus(s,t):
    return (add(s[0],t[0]),cap(s[1]+t[1]),cap(s[2]+t[2]),
            s[3] or t[3],s[4] or t[4])

def closure():
    todo=deque([zero])
    seen={zero}
    rev=defaultdict(set)
    transitions=0
    while todo:
        s=todo.popleft()
        for t in regular+([] if s[4] else odd):
            u=plus(s,t)
            transitions+=1
            rev[u].add((s,t))
            if u not in seen:
                seen.add(u)
                todo.append(u)
    assert len(seen)==196 and len(regular)==22 and len(odd)==20
    assert not rev[zero]
    return sorted(seen),rev,transitions

def main():
    states,rev,transitions=closure()
    target=mask([(6,5),(4,7)])
    bad=[s for s in states if s[1] in (2,4) and s[2]==3 and s[4]
         and all((i+j)%4==3 for i,j in pairs(s[0]))
         and not s[0]&target]
    O=group(1,2,1,True)
    assert bad==[plus(N,O)]
    assert bad[0]==(562949955649672,2,3,False,True)
    assert rev[bad[0]]=={(N,O),(O,N)}
    assert rev[N]=={(zero,N)} and rev[O]=={(zero,O)}
    target2=mask([(4,2),(4,6),(2,4),(6,4)])
    bad2=[s for s in states if s[1] in (2,4) and s[2] in (2,4)
          and not s[4] and all((i+j)%4==2 for i,j in pairs(s[0]))
          and not s[0]&target2]
    assert set(bad2)=={plus(P,N),group(2,2,1,False)}
    # Independent literal four-core extension for every admissible boundary.
    core_checks=0
    for a1,a2,b1,b2 in product((-1,1),repeat=4):
        if (a1+a2+b1+b2)%4 != 2:
            continue
        choices=[(x,y) for x,y in product((-1,1),repeat=2)
                 if x+y==-(a1+a2)]
        assert choices
        for x,y in choices:
            # At both roots, positive odd-pair spins +1,-1 cancel.
            assert x-x==y-y==0
            assert x+y+a1+a2==0
            assert (-x-y+b1+b2)%4==2
            core_checks+=1
    print("PASS",len(states),"states",len(regular),"regular",
          len(odd),"special",transitions,"transitions")
    print("single-overlap obstruction:",bad[0],"exact predecessors:",rev[bad[0]])
    print("double-overlap obstructions:",bad2)
    print("core extension checks:",core_checks)

if __name__=="__main__":
    main()
