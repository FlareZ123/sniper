#!/usr/bin/env python3
"""Exact replay of ordinary skew-tableau descent counterexample and 2-row minimum."""
from fractions import Fraction as F
from itertools import combinations
from math import comb

def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0

def formula(s, b, d):
    assert s >= b >= 1 and 0 <= d <= b
    c = d + 1
    return [C(s,k)*C(b,k) - C(s+c,k)*C(b-c,k) for k in range(b+1)]

def prefix_dp(s, b, d):
    # Last=0 means empty or B, last=1 means A. k counts AB transitions.
    layer = {(0,0,0,0): 1}
    for _ in range(s+b):
        nxt = {}
        for (i,j,last,k), v in layer.items():
            if i < s:
                key = (i+1,j,1,k)
                nxt[key] = nxt.get(key,0)+v
            if j < b and j+1 <= i+d:
                key = (i,j+1,0,k+last)
                nxt[key] = nxt.get(key,0)+v
        layer = nxt
    return [sum(layer.get((s,b,last,k),0) for last in (0,1)) for k in range(b+1)]

def literal_words(s, b, d):
    h = [0]*(min(s,b)+1)
    for positions in combinations(range(s+b),s):
        aset = set(positions)
        i=j=k=last=0
        for pos in range(s+b):
            if pos in aset:
                i += 1
                last = 1
            else:
                j += 1
                if j > i+d:
                    break
                k += last
                last = 0
        else:
            h[k] += 1
    return h

def jet(a, r, p, q):
    # q^(deg-r) times derivative of order r at -p/q.
    n = len(a)-1
    return sum(a[j]*falling(j,r)*(-p)**(j-r)*q**(n-j) for j in range(r,n+1))

def falling(j,r):
    out=1
    for h in range(r):
        out*=j-h
    return out

def trim(p):
    while p and p[-1] == 0:
        p.pop()
    return p

def remainder(p,q):
    p=p[:]
    while len(p)>=len(q) and p:
        n=len(p)-len(q)
        c=p[-1]/q[-1]
        for i,v in enumerate(q):
            p[i+n]-=c*v
        trim(p)
    return p

def variation(signs):
    return sum(a!=b for a,b in zip(signs,signs[1:]))

def sign(x):
    assert x
    return 1 if x>0 else -1

def real_count_squarefree(a):
    while len(a)>1 and a[0]==0:
        a=a[1:]
    p=trim(list(map(F,a)))
    if len(p)<=1:
        return 0,len(p)-1
    chain=[p,[j*p[j] for j in range(1,len(p))]]
    while True:
        rem=remainder(chain[-2],chain[-1])
        if not rem:
            break
        chain.append([-v for v in rem])
    assert len(chain[-1])==1, ('not squarefree after zero removal',a)
    neg=[sign(g[-1])*(-1)**(len(g)-1) for g in chain]
    pos=[sign(g[-1]) for g in chain]
    return variation(neg)-variation(pos),len(p)-1

def main():
    expected=[0,56,1008,4704,8820,7056,2352,288,9]
    assert literal_words(9,8,6)==prefix_dp(9,8,6)==formula(9,8,6)==expected
    a=expected[1:]
    P,Q,R=(jet(a,r,5,12) for r in range(3))
    assert (P,Q,R)==(-26198037,-80121033,-271004994)
    assert Q*Q-P*R==-680418931009689
    assert real_count_squarefree(expected)==(5,7)
    print('Witness: coefficients',expected,'tableaux',sum(expected))
    print('Scaled jets',P,Q,R,'defect',Q*Q-P*R,'real roots 5/7 after stripping zero')
    tests=0;bad=[]
    for n in range(2,18):
        for b in range(1,n//2+1):
            s=n-b
            for d in range(b+1): # d=b represents all disconnected two-row shapes
                h=prefix_dp(s,b,d)
                assert h==formula(s,b,d),(s,b,d,h,formula(s,b,d))
                r,degree=real_count_squarefree(h)
                if r!=degree:
                    bad.append((s,b,d,r,degree))
                tests+=1
    assert bad==[(9,8,6,5,7)],bad
    print('Two-row exact census:',tests,'normalized types through 17 cells; sole failure',bad)

if __name__=='__main__':
    main()
