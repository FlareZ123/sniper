#!/usr/bin/env python3
"""Independent literal gap DP vs both denominator-free recurrences."""
from collections import defaultdict
from math import gcd,factorial
import random,time
from row_sign_agent41 import packed
from dyck_length_agent41 import length_packed

def literal(A,B):
    # Each state is a prefix of a literal facet gap word. All dx,dy>0,
    # min(dx,dy)=1, and B*y>=A*x. Mark each nondiagonal gap.
    D={(0,0,0):1};rows={}
    for m in range(1,A+1):
        E=defaultdict(int)
        for (x,y,k),count in D.items():
            if x==B or y==A:continue
            for yy in range(y+1,A+1):
                xx=x+1
                if B*yy>=A*xx:E[xx,yy,k+(yy!=y+1)]+=count
            yy=y+1
            for xx in range(x+2,B+1):
                if B*yy>=A*xx:E[xx,yy,k+1]+=count
        rows[m]=[E.get((B,A,k),0) for k in range(m+1)]
        D={p:v for p,v in E.items() if p[0]<B and p[1]<A}
    return rows

def check(A,B):
    n=gcd(A,B);a=A//n;c=(B-A)//n
    rows=literal(A,B);cnt=0
    for m,expected in rows.items():
        d=A-m;K=B-A+2*d
        p=packed(n,c,d,a);q=length_packed(m,n,a,c)[n]
        # literal D includes all nonzero gaps, so D=zH for B>A.
        for k in range(max(K,m)+1):
            e=expected[k] if k<=m else 0
            assert (p[k] if k<=K else 0)==e*factorial(n)*c**n,(A,B,m,k,p,expected)
            assert (q[k] if k<=m else 0)==e*factorial(m),(A,B,m,k,q,expected)
            cnt+=1
    return cnt

if __name__=='__main__':
    cases=[(A,B) for A in range(1,13) for B in range(A+1,19)]
    rng=random.Random(41067)
    cases+=list(set((A,A+rng.randint(1,25)) for A in range(12,21) for _ in range(4)))
    cases += [(12,21),(16,28),(20,35),(18,45),(21,42),(22,33)]
    z=0;start=time.monotonic()
    for A,B in cases:z+=check(A,B)
    print('PASS literal gaps',len(cases),'rectangles',z,'coefficients',round(time.monotonic()-start,2),'seconds')
    for A,B,m in [(12,21,9),(16,28,12),(9,18,8)]:
        print(A,B,m,literal(A,B)[m])
