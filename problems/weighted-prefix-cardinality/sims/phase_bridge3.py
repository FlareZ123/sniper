"""Deterministic exact diagnostic for the phase-bridge theorem."""
from itertools import product
from random import Random
from math import gcd

def image_closure(f):
    m=len(f); full=(1<<m)-1
    maps=[[1<<f[(g-x)%m] for x in range(m)] for g in range(m)]
    todo=[full]; seen={full}
    for S in todo:
        for F in maps:
            T=0
            for x in range(m):
                if S>>x&1:T|=F[x]
            if T not in seen:
                seen.add(T);todo.append(T)
    return min(S.bit_count() for S in seen)

def partition_possible(sizes,k,m):
    bins=[0]*k;target=m//k
    def dfs(i):
        if i==len(sizes):return all(b==target for b in bins)
        used=set()
        for b in range(k):
            if bins[b] in used or bins[b]+sizes[i]>target:continue
            used.add(bins[b]);bins[b]+=sizes[i]
            if dfs(i+1):return True
            bins[b]-=sizes[i]
        return False
    return dfs(0)

def test_f(f):
    m=len(f);k=image_closure(f)
    sizes=sorted((f.count(y) for y in set(f)),reverse=True)
    assert m%k==0 and k<=len(sizes)
    assert partition_possible(sizes,k,m)
    if m in (2,3,5,7,11) and len(sizes)<m:assert k==1
    return k

def residuals(C):
    R={v[len(u):] for u in C for v in C if u!=v and v.startswith(u)}
    todo=list(R)
    for x in todo:
        for w in C:
            if x.startswith(w):y=x[len(w):]
            elif w.startswith(x):y=w[len(x):]
            else:continue
            if y not in R:R.add(y);todo.append(y)
    return R

def main():
    total=0; sync=0
    for m in range(2,6):
        for f in product(range(m),repeat=m):
            k=test_f(f);total+=1;sync+=k==1
    rng=Random(35933)
    for m in (6,7,8,9,10,11,12):
        for _ in range(500):
            f=tuple(rng.randrange(m) for _ in range(m))
            k=test_f(f);total+=1;sync+=k==1
    C=('aaa','b','aaaaba','aaaaabaaa','baab','abaaab','aababa','aabaab')
    assert residuals(C)=={'aba','aabaaa','aab'}
    mon=[(0,0),(4,1),(5,3)]
    ds=[(0,2,0),(1,3,0),(2,1,1),(2,2,0)]
    count=[0]*3
    for I,t,J in ds:
        r=I%3;j=mon[r][1]
        assert I+t+J<=4
        count[r if t<j else (t-j)%3]+=1
    assert count==[0,0,4]
    assert sum(count)<=sum(max(0,min(5,i+j)-r) for r,(i,j) in enumerate(mon))
    assert count[2]>max(0,min(5,sum(mon[2]))-2)
    print(f'PASS transformation maps={total}, synchronized={sync}; row-wise counterexample exact')
if __name__=='__main__':main()
