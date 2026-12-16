"""Exact minimum 5x9 multiset and order-three fixed-layer checks."""
from itertools import combinations,combinations_with_replacement
from collections import Counter
E=list(combinations(range(5),2))
S=[(1<<i)|(1<<j) for i,j in E]
W=S+[31^s for s in S]
F=[[c*10+e for c in (0,1) for e,s in enumerate(S) if ((w if c else 31^w)&s)==s] for w in range(32)]
counts=[0]*20;ans=[]
def rec(start,l,m):
    if l==9:
        if min(counts)>=1:ans.append(tuple(m))
        return
    if counts.count(0)>4*(9-l):return
    for i in range(start,20):
        w=W[i]
        if any(counts[j]==2 for j in F[w]):continue
        for j in F[w]:counts[j]+=1
        rec(i,l+1,m+[w])
        for j in F[w]:counts[j]-=1
rec(0,0,[])
assert len(ans)==120 and all(len(set(a))==9 for a in ans)
for a in ans:
    completions=[w for w in W if all(sum(j in F[x] for x in a+(w,))==2 for j in range(20))]
    assert len(completions)==1
print('PASS 120 distinct minimum multisets; all uniquely extend')
def g(w):return ((w&1)<<1)|((w&2)<<1)|((w&4)>>2)|(w&24)
fixed=[w for w in range(32) if g(w)==w]
for t,expected in enumerate([52,32,19,21]):
    best=10000;c=Counter()
    for bases in combinations_with_replacement(range(32),t):
        ws=[x for w in bases for x in (w,g(w),g(g(w)))];a=[0]*20
        for w in ws:
            for s in F[w]:a[s]+=1
        for z in combinations_with_replacement(fixed,9-3*t):
            b=a.copy()
            for w in z:
                for s in F[w]:b[s]+=1
            val=sum(x*(x-1)//2 for x in b)
            c[val]+=1
            best=min(best,val)
    assert best==expected
    print('PASS row cycle3 col cycles',t,'minimum',best)
