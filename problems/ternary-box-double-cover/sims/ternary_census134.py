from math import factorial, comb, prod
from collections import Counter

def types(n):
    out=[(1,3,1,'L')]
    if n>=3: out.append((3,6,36,'C3'))
    for d in range(4,n+1):
        out.append((d,2*d,6**d*factorial(d-1)//4,'C'+str(d)))
        if d==4: out.append((4,9,72,'Q'))
    return out

def fall(n,k):return prod(range(n-k+1,n+1))
def active(n):
    ts=types(n); out=Counter()
    def rec(i,left,blocks):
        if left==0:
            b=sum(c for _,c in blocks)
            if not b: return
            S=2+sum((s-2)*c for (_,s,a,t),c in blocks)
            den=prod(factorial(m)**c*factorial(c) for (m,s,a,t),c in blocks)
            assert factorial(n)%den==0
            N=factorial(n)//den*prod(a**c for (m,s,a,t),c in blocks)
            if b>=2:N*=prod(s**c for (m,s,a,t),c in blocks)*fall(sum((s-1)*c for (m,s,a,t),c in blocks),b-2)
            out[S]+=N
            return
        if i==len(ts): return
        t=ts[i];m=t[0]
        for c in range(left//m+1): rec(i+1,left-c*m,blocks+([(t,c)] if c else []))
    rec(0,n,[])
    return out

def hist(d):
    a=Counter()
    for m in range(1,d+1):
        for s,v in active(m).items(): a[s]+=comb(d,m)*3**(d-m)*v
    assert all(v*s%3**d==0 for s,v in a.items())
    return {s:v*s//3**d for s,v in sorted(a.items())}

for d in range(1,13):
    h=hist(d)
    print(d,sum(h.values()),h)

# Pinned independent C++ census, including the entire dimension-seven histogram.
assert [sum(hist(d).values()) for d in range(3,8)] == [53,940,25985,885026,34765381]
assert hist(7) == {3:7,4:84,5:1050,6:12040,7:113680,8:792960,9:3452680,10:7115920,11:13120800,12:7707840,13:2125760,14:322560}
assert sum(hist(8).values()) == 1564390808
print('PASS: exact census and dimension-seven histogram; new dimension-eight count')
