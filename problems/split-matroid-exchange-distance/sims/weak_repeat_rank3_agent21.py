#!/usr/bin/env python3
"""Exact local rank-three certificates for A21 weak repeated routing."""
from itertools import combinations, product
from functools import lru_cache

# A38's forced-parallel/forced-line branching, with fixed paths rather than search.
def blocked(t,c):
    p,l=c
    return sum(bool(t&x) for x in p)<3 or any(t&x==t for x in l)

def norm(p,l,required):
    l=tuple(sum(x for x in p if x&t) for t in l)
    l=tuple(t for t in l if sum(bool(t&x) for x in p)>=3)
    if any(blocked(t,(p,l)) for t in required): return set()
    for i,j in combinations(range(len(l)),2):
        common=[x for x in p if x&l[i]&l[j]]
        if len(common)>=2:
            a,b=common[:2]
            return norm(tuple(x for x in p if x not in (a,b))+(a|b,),l,required)|norm(p,tuple(t for k,t in enumerate(l) if k not in (i,j))+(l[i]|l[j],),required)
    return {(tuple(sorted(p)),tuple(sorted(l)))}

def force(t,c,required):
    if blocked(t,c):return {c}
    p,l=c
    return norm(p,l+(t,),required)

P9=(1,2,4,8,16,32,64,128,256)
PATHS3={
 (P9,(14,69)):((7,56,448),(13,50,448),(13,112,386),(76,49,386)),
 (P9,(14,50,69)):((7,56,448),(11,52,448),(73,52,386),(76,49,386)),
 ((2,4,8,16,32,65,128,256),(14,50)):((7,56,448),(7,112,392),(13,112,386),(76,49,386)),
 ((2,4,8,16,32,65,128,256),(14,50,392)):((7,56,448),(11,52,448),(11,112,388),(13,112,386),(76,49,386)),
 (P9,(14,69,112)):((7,56,448),(11,52,448),(73,52,386),(76,49,386)),
 ((1,4,10,16,32,64,128,256),(69,112)):((7,56,448),(70,56,385),(70,49,392),(76,49,386)),
 ((1,4,10,16,32,64,128,256),(69,112,385)):((7,56,448),(67,56,388),(67,52,392),(70,49,392),(76,49,386)),
}
P6=(1,2,4,8,16,32)
PATHS2={(P6,(14,21)):((7,56),(11,52),(25,38),(28,35))}

def double(paths,p,required,excluded,X,Y,budget):
    roots={(p,())}
    for t in excluded: roots={d for c in roots for d in force(t,c,required)}
    seen=set()
    def visit(c):
        if c in seen:return
        seen.add(c)
        assert c in paths,c
        path=paths[c]
        assert path[0]==X and path[-1]==Y and len(path)-1<=budget
        for state in path:
            assert all(t.bit_count()==3 and not blocked(t,c) for t in state)
            assert sum(state)==sum(p) and all(not(a&b) for a,b in combinations(state,2))
        for A,B in zip(path,path[1:]):
            changes=[(a,b) for a,b in zip(A,B) if a!=b]
            assert len(changes)==2 and all((a^b).bit_count()==2 for a,b in changes)
            assert (changes[0][0]^changes[0][1])==(changes[1][0]^changes[1][1])
        for state in path:
            for t in state:
                for d in force(t,c,required):visit(d)
    for c in roots:visit(c)
    assert seen==set(paths)
    return len(seen)

# A23's hard four-row geometry. At most one parallel class is nonsingleton.
F={frozenset(((i+1)%4,(i+2)%4,4+i%2)) for i in range(4)}
choices=[list(combinations(((i+1)%4,(i+2)%4,4+i%2),2)) for i in range(4)]

def four(P,exception):
    classes=list(range(4))+[x for pair in P for x in pair]
    lab=[6+i if c==exception else c for i,c in enumerate(classes)]
    labels=sorted(set(lab));cls={l:c for l,c in zip(lab,classes)}
    def mask(ts):return sum(1<<lab[t] for t in ts)
    X=tuple(mask((i,4+2*i,5+2*i)) for i in range(4))
    Y=tuple(mask(((i-1)%4,4+2*i,5+2*i)) for i in range(4))
    valid={sum(1<<x for x in t) for t in combinations(labels,3) if len(cs:=frozenset(cls[x] for x in t))==3 and cs not in F}
    assert all(x in valid for x in X+Y)
    @lru_cache(None)
    def rec(S,left):
        if S==Y:return True
        if left==0 or sum((x&~y).bit_count() for x,y in zip(S,Y))>2*left:return False
        for i,j in combinations(range(4),2):
            a=S[i]&~S[j]
            while a:
                x=a&-a;a-=x;b=S[j]&~S[i]
                while b:
                    y=b&-b;b-=y;u=S[i]^x^y;v=S[j]^x^y
                    if u not in valid or v not in valid:continue
                    Z=list(S);Z[i]=u;Z[j]=v
                    if rec(tuple(Z),left-1):return True
        return False
    assert rec(X,4),(P,exception)
    return rec.cache_info().currsize

def main():
    n3=double(PATHS3,P9,(7,56,448,76,49,386,70,13),(14,69),(7,56,448),(76,49,386),4)
    n2=double(PATHS2,P6,(7,56,28,35,22,13,49,42),(14,21),(7,56),(28,35),3)
    counts=[four(P,e) for P in product(*choices) for e in range(-1,6)]
    print('PASS doubled residuals:',n3,n2,'normalized states; four-row profiles',len(counts),'search states',sum(counts))
if __name__=='__main__':main()
