#!/usr/bin/env python3
"""Independent exact finite diagnostics for the four-factor cubic family.
The all-m proof is in the manuscript, not inferred from these tests.
"""
from array import array
import argparse


def params(m):
    assert m >= 6 and m % 2 == 0 and m % 3 != 2
    return 16*m-22, (m-2)*(m-1)*(3*m+4)//2


def count_check(m):
    L, star = params(m)
    # Four unbounded generators, no modular or floor formulas.
    p = array('q', [0])*(star+1)
    p[0] = 1
    for a in range(m-2, m+2):
        for s in range(a, star+1):
            p[s] += p[s-a]
    for s in range(star+1):
        d = p[s]-sum(p[s-j] for j in (1,2) if s>=j)+(p[s-3] if s>=3 else 0)
        assert -1 <= d <= 1 if s < star else d == 2, (m,s,d)
    return L, 4*star+1


def literal_check(m):
    L, star = params(m)
    r = [1]
    for a, step in [(4*m,1),(2*(m-1),2),(m+1,4),((m-2)//2,8)]:
        rr = [0]*(len(r)+step*(a-1))
        for i,v in enumerate(r):
            for j in range(a):
                rr[i+step*j] += v
        r = rr
    assert len(r)==L and r[0]==r[1]==r[-1]==1 and min(r)>0
    c = [2*r[j-1]-r[j] for j in range(1,L)]+[2*r[-1]]
    assert c[0]==1 and c[-1]==2 and min(c)>=0
    # Verify C(1/2)=1 by integer arithmetic.
    assert sum(v << (L-i-1) for i,v in enumerate(c)) == 1<<L
    # Literal source H_1=1, startup +1 for n<L, and full recurrence thereafter.
    H = [1]
    total = 0
    F = 4*star+1
    for n in range(1,F+1):
        if n>1:
            h=sum(c[i]*H[n-2-i] for i in range(min(n-1,L)))+(n<=L)
            H.append(h)
        else:
            h=H[0]
        b=1+total-h
        assert b>=0 if n<F else b==-1, (m,n,b)
        total+=h
    return F


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-m',type=int,default=60)
    args=ap.parse_args()
    cases=0; positions=0
    for m in range(6,args.max_m+1,2):
        if m%3==2: continue
        L,F=count_check(m)
        cases+=1; positions+=(F-1)//4+1
        print(f'm={m} L={L} first_failure={F}',flush=True)
    literal=[(m,literal_check(m)) for m in (6,10,12)]
    print(f'PASS: {cases} count-DP cases, {positions} exact D positions; literal recurrence {literal}')

if __name__=='__main__':
    main()
