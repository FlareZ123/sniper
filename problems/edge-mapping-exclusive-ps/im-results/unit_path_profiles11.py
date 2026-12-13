#!/usr/bin/env python3
"""Exhaustive finite necessary path profiles for unit-deficit sites."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product

def parts(n,m=3):
    if n==0:
        yield ()
    else:
        for h in range(min(m,n),0,-1):
            yield from ((h,)+p for p in parts(n-h,h))

@lru_cache(None)
def capacities(counts,b):
    # counts[0] is R; other entries are first-appearance K5 labels.
    for_holes=[]
    for hs in product(range(4),repeat=len(counts)-1):
        if sum(hs)>3-b: continue
        caps=(4-b,)+tuple(5-h for h in hs)
        rem=tuple(c-m for c,m in zip(caps,counts))
        if any(x<0 or x in (1,2) for x in rem): continue
        for a in range(sum(hs),4-b):
            for extra in parts(a-sum(hs)):
                left=Counter(rem)
                left.update(5-h for h in extra)
                if left[1] or left[2] or left[3]%2 or left[4]%2: continue
                for_holes.append((a,left[0]%2,hs,extra))
    return tuple(for_holes)

def words(n,k,l,r):
    def dfs(w,cross,counts):
        j=len(w)
        if j==n:
            yield tuple(w),cross,tuple(counts)
            return
        for x in range(min(4,len(counts))+1):
            if w and x==w[-1]: continue
            c=counts[x] if x<len(counts) else 0
            if c >= (4 if x==0 else 5): continue
            cx=cross
            if j>=2:
                s=j-2; y=w[-2]
                src,dst=(y,x) if s<k else (x,y)
                an=(s==0 and l) or (s==n-3 and r)
                if an:
                    # In nonclean rows a K->R anomaly is allowed.
                    if src==dst: continue
                elif src!=dst:
                    if src!=0 or dst==0: continue
                    cx+=1
                    if cx>2: continue
            cc=counts[:]
            if x==len(cc): cc.append(1)
            else: cc[x]+=1
            yield from dfs(w+[x],cx,cc)
    yield from dfs([],0,[0])

def main():
    profiles=defaultdict(set)
    shapes=defaultdict(set)
    no_path=set()
    for b in range(4):
        for a,p,hs,extra in capacities((0,),b):
            assert p==0
            no_path.add((a,b))
        for w in [(0,),(1,)]:
            counts=(1,) if w==(0,) else (0,1)
            for a,p,hs,extra in capacities(counts,b):
                if p: profiles[a,b].add((0,0,0,0,1,w.count(0)))
    for n in range(2,17):
        for k in range(n-1):
            for l,r in product(range(2),repeat=2):
                if (l and k==0) or (r and k==n-2) or (n==2 and (l or r)): continue
                for w,x,counts in words(n,k,l,r):
                    for cl,cr in product(range(2),repeat=2):
                        if (k>0 and not cl) or (k+1<n-1 and not cr): continue
                        H=cl*cr; B=(1-cl)*(1-cr)
                        if H and ((w[k]==0)+(w[k+1]==0)!=1): continue
                        if x+H>2: continue
                        rl=(1-cl) if k==0 else l
                        rr=(1-cr) if k==n-2 else r
                        I=rl+rr-l-r-2*B
                        if I<0: continue
                        for b in range(4):
                            for a,p,hs,extra in capacities(counts,b):
                                assert n%2==(p-1-a-b)%2
                                if not p: continue
                                profiles[a,b].add((x,H,l+r,I,n,counts[0]))
                                if a+b<=2 and not l and not r:
                                    shapes[a,b].add((w,k,hs,extra,cl,cr))
    expected={
      (0,0):set(), (0,1):{(0,1,2,0)}, (1,0):{(1,0,0,1)},
      (0,2):{(0,0,1,1),(0,1,1,0),(0,1,2,0),(1,0,1,1)},
      (1,1):{(0,0,1,1),(0,1,1,0),(1,0,1,1)},
      (2,0):{(0,0,1,1),(1,0,0,1),(1,0,1,1)}}
    for key,ex in expected.items():
        got={p[:4] for p in profiles[key]}
        assert got==ex,(key,got,ex)
        print(key,sorted(got))
    assert profiles[0,1]=={(0,1,2,0,7,3)}
    assert profiles[1,0]=={(1,0,0,1,7,1)}
    assert {k for k in no_path if sum(k)<=2}=={(1,0)}
    assert shapes[1,0]=={
      ((1,0,1,2,1,2,1),5,(1,0),(),1,0),
      ((1,2,1,2,1,0,1),0,(1,0),(),0,1)}
    assert shapes[2,0]=={
      ((0,1,2,1,2,1),4,(2,0),(),1,0),
      ((1,0,1,2,1,2),4,(2,0),(),1,0),
      ((1,2,1,2,0,2),0,(0,2),(),0,1),
      ((1,2,1,2,1,0),0,(2,0),(),0,1)}
    assert all(not z for k,z in shapes.items() if k not in [(1,0),(2,0)])
    print("All assertions passed; zero-path hole profiles:",sorted(no_path))

if __name__=="__main__":
    main()
