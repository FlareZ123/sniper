from itertools import permutations, product
from math import comb, factorial
from fractions import Fraction
from collections import Counter

def occurrence(p, cls):
    return sum(1 for j in range(len(p)-1)
        if ((p[j]<p[j+1]) == (cls==1))
        for i in range(j) if p[i]<min(p[j],p[j+1]))

def profiles(p, cls):
    b = [min(p[j],p[j+1]) for j in range(len(p)-1)
         if ((p[j]<p[j+1]) == (cls==1))]
    return [sum(x>i for x in b) for i in range(len(p)+1)]

checks = 0
for cls in (1,2):
    moments = [Counter(occurrence(p,cls) for p in permutations(range(1,n+1)))
               for n in range(8)]
    for n in range(1,6):
        one,two = Counter(),Counter()
        for p in permutations(range(1,n+1)):
            d = occurrence(p,cls); m=profiles(p,cls); r=p[0]
            for a in m: one[d+a]+=1
            for a in m:
                for b in m: two[d+a+b]+=1
                two[d+2*a]+=1
            pairs = ((i,j) for i in range(r) for j in
                     (range(i,r) if cls==1 else range(r,n+1)))
            for i,j in pairs:
                two[d+m[i]+m[j]+1]+=1
                two[d+m[i]+m[j]]-=1
        assert one==moments[n+1] and two==moments[n+2]
        checks+=1

for n in (5,39,114,200):
    p=[1,2,3,n]+list(range(n-1,3,-1)); s=[1,n-1,n]+list(range(n-2,1,-1))
    a,b=profiles(p,1),profiles(s,1); d=occurrence(p,1)+occurrence(s,1)
    diff=Counter(a);diff.subtract(b)
    pol=Counter()
    for i,ci in diff.items():
        for j,cj in diff.items(): pol[i+j+d]+=ci*cj
    for m in (a,b):
        for i in m: pol[2*i+d]+=1
        pol[2*m[0]+d+1]+=1;pol[2*m[0]+d]-=1
    assert sum(v*comb(i,7) for i,v in pol.items() if i>=7)==534-14*n
    assert sum(v*comb(i,8) for i,v in pol.items() if i>=8)==226-2*n
    checks+=1

def marked_counts(n,e,single_run=False):
    ans=Counter()
    for p in permutations(range(1,n+1)):
        hs=[sum(p[i]<p[j] for i in range(j)) if p[j]<p[j+1] else 0
            for j in range(n-1)]
        if single_run:
            ans[e]+=sum(__import__('math').prod(hs[j:j+e])
                        for j in range(n-e))
        else:
            c=Counter({(0,0):1})
            for h in hs:
                cc=c.copy()
                for (u,v),z in c.items():
                    if u<e:
                        for k in range(1,h+1): cc[u+1,v+k]+=z*comb(h,k)
                c=cc
            for (u,v),z in c.items():
                if u==e:ans[v]+=z
    return ans

for e in range(1,6):
    n=e+3
    a,b=marked_counts(n-1,e),marked_counts(n,e)
    assert all(b[k]>=(n*(n-1)//2+n-2)*v for k,v in a.items())
    assert marked_counts(n-1,e,True)[e]==factorial(e)
    assert marked_counts(n,e,True)[e]==factorial(e)*(e+5+2*(e+1)*sum(Fraction(1,i) for i in range(1,e+2)))
    checks+=len(a)+2

for d in range(1,5):
    for alpha in product(range(5),repeat=d):
        n=sum(alpha); c=Counter(sum(j) for j in product(*(range(a+1) for a in alpha)))
        assert all((n-j+1)*c[j-1]>=j*c[j] for j in range(1,n//2+1))
        checks+=1
assert 10+5+22*sum(Fraction(1,i) for i in range(1,12)) < 84
print('exact checks passed:',checks)
