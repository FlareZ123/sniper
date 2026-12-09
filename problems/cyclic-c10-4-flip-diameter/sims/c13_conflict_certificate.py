#!/usr/bin/env python3
"""Exact conflict-union lower-bound certificate; Python 3.10+, no dependencies."""
from functools import lru_cache
from itertools import combinations

N = 13
A = [(0,2,4),(0,2,5),(0,6,11),(0,7,11),(0,8,10),(0,8,11),(0,9,11),
     (1,5,12),(1,6,11),(1,6,12),(1,7,10),(1,7,11),(1,8,10),(1,8,11),
     (2,4,6),(2,4,11),(2,4,12),(2,5,12),(2,6,10),(2,6,11),(2,6,12),
     (2,7,9),(2,7,10),(2,7,11),(2,8,10),(3,6,9),(3,6,10),(3,6,11),
     (3,7,9),(3,7,10),(4,6,9),(4,6,10),(4,6,11),(4,6,12),(4,7,9),(5,7,9)]
B = [(0,2,9),(0,2,10),(0,3,8),(0,3,9),(0,4,8),(0,4,9),(0,5,7),(0,5,8),
     (1,3,5),(1,3,6),(1,3,7),(1,3,8),(1,3,9),(1,4,7),(1,4,8),(1,5,7),
     (1,5,8),(1,10,12),(2,9,12),(2,10,12),(3,5,7),(3,9,12),(3,10,12),
     (4,8,12),(4,9,11),(4,9,12),(4,10,12),(5,7,11),(5,7,12),(5,8,10),
     (5,8,11),(5,8,12),(5,9,11),(5,9,12),(6,8,10),(6,8,11)]

def cross(a, b):
    return (a[0]<b[0]<a[1]<b[1]<a[2]<b[2] or
            b[0]<a[0]<b[1]<a[1]<b[2]<a[2])

def verify(T):
    assert len(T) == len(set(T)) == (N-4)*(N-5)//2
    for a,b,c in T:
        assert 0<=a<b<c<N and min(b-a,c-b,N+a-c)>=2
    assert not any(cross(a,b) for a,b in combinations(T,2))

def chain_height(T,U):
    X=sorted(set(T)-set(U)); Y=sorted(set(U)-set(T))
    masks=tuple({sum(1<<i for i,x in enumerate(X) if cross(x,y)) for y in Y})
    @lru_cache(None)
    def f(s):
        return max((1+f(s|m) for m in masks if s|m!=s),default=0)
    h=f(0)
    return len(X),h,f.cache_info().currsize

def main():
    verify(A); verify(B)
    r,h,states=chain_height(A,B)
    rr,hh,reverse_states=chain_height(B,A)
    incidence=[sum(v in t for t in A+B) for v in range(N)]
    assert (r,h,states)==(36,22,17296)
    assert (rr,hh)==(r,h)
    assert max(incidence)==17
    print('r, union height, union states:',r,h,states)
    print('reverse height, reverse states:',hh,reverse_states)
    print('combined incidences:',incidence)
    print('distance lower bound:',2*r-h)

if __name__=='__main__':
    main()
