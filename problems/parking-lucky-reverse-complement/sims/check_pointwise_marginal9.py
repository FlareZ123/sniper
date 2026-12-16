#!/usr/bin/env python3
"""Literal conditional counts for fixed prefix multisets, no algebraic proof assumptions."""
from itertools import combinations, combinations_with_replacement

def park(w, slots):
    slots=list(slots)
    for x in w:
        i=next((i for i,a in enumerate(slots) if a>=x),None)
        if i is not None:
            slots.pop(i)
    return slots

def check(u,r,B):
    n=len(u)-r+1
    M=u[-1]
    E=set(u)
    A=[a for a in range(1,M+1) if a not in B]
    C1=C2=True
    for p in combinations_with_replacement(range(1,M+1),n-1):
        rem=park(p,u)
        if len(rem)!=r:
            continue
        c=rem[-1]
        f1=len(set(rem))
        a1=sum(b<=c for b in B)
        f2=sum(e<=c for e in E)
        a2=c-sum(a<=c for a in park(p,A))
        C1 &= f1==a1
        C2 &= f2==a2
        if not C1 and not C2:
            break
    s=len(E)
    repeated=s<len(u)
    pred1=((r==1 and max(B)<=u[0])
           or (not repeated and max(B)<=u[r-1])
           or (r==2 and repeated and s>=2 and len(u)-u.count(u[0])==s-1
               and sum(b<=u[0] for b in B)==1 and max(B)<=sorted(E)[1]))
    pred12=((not repeated and max(B)<=u[r-1])
            or (repeated and pred1 and M==s))
    assert C1==pred1,(u,r,B,C1,pred1)
    assert (C1 and C2)==pred12,(u,r,B,C1,C2,pred12)
    return C1,C1 and C2

def main():
    cases=first=both=0
    for n in range(1,5):
        for r in range(1,5):
            for M in range(r,7):
                for us in combinations_with_replacement(range(1,M+1),n+r-2):
                    u=us+(M,)
                    for B in combinations(range(1,M+1),r):
                        x,y=check(u,r,B)
                        cases+=1
                        first+=x
                        both+=y
    assert (cases,first,both)==(33859,1665,989),(cases,first,both)
    print(cases,first,both,"PASS")
if __name__=="__main__":
    main()
