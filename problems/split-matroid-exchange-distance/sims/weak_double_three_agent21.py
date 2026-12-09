#!/usr/bin/env python3
"""Exhaustive literal 4-slot, 3-row rank-three elementary-split local theorem."""
from itertools import combinations
from functools import lru_cache

# Tokens 0=a,1=b,2=c (R fixed),3=y,6=x; S/T fixed tokens 4,5,7,8.
SRC=((0,1,2),(3,4,5),(6,7,8))
DST=((2,3,6),(0,4,5),(1,7,8))
REQ=SRC+DST+((1,2,6),(0,2,3))
FORB=((1,2,3),(0,2,6))

def profiles():
    p=[0,1,2,3,-1,-1,4,-1,-1]
    fixed=(4,5,7,8)
    def go(i,n):
        if i==len(fixed):
            yield tuple(p);return
        j=fixed[i]
        for a in range(n+1):
            p[j]=a
            if all(len(vals:=tuple(p[t] for t in row if p[t]>=0))==len(set(vals)) for row in REQ):
                yield from go(i+1,max(n,a+1))
        p[j]=-1
    yield from go(0,5)

def norm(lines,required):
    lines=list(set(lines))
    while True:
        merged=False
        for i,j in combinations(range(len(lines)),2):
            if (lines[i]&lines[j]).bit_count()>=2:
                lines[i]|=lines[j];lines.pop(j);merged=True;break
        if not merged:break
    if any((l&t)==t for l in lines for t in required):return None
    return tuple(sorted(lines))

def verify(p,budget):
    def mask(row):return sum(1<<p[t] for t in row)
    X=tuple(map(mask,SRC));Y=tuple(map(mask,DST));required=frozenset(map(mask,REQ));excluded=frozenset(map(mask,FORB))
    assert all(t.bit_count()==3 for t in required|excluded)
    n=max(p)+1
    ncap=nodes=0
    for cap in range(1<<n):
        if cap.bit_count()==1:continue # redundant, same as cap=0
        if any((cap&t).bit_count()>1 for t in required):continue
        roots=[];bad=False
        for t in excluded:
            if (cap&t).bit_count()>=2:continue
            if cap&t:bad=True;break
            roots.append(t)
        if bad:continue
        lines0=norm(roots,required)
        if lines0 is None:continue
        ncap+=1
        def allowed(t,lines):return (t&cap).bit_count()<=1 and all(t&l!=t for l in lines)
        def force(t,lines):
            if t&cap or t in required or not allowed(t,lines):return None
            return norm(lines+(t,),required)
        def search(lines):
            @lru_cache(None)
            def rec(S,left):
                if S==Y:return (S,)
                if left==0 or sum((x&~y).bit_count() for x,y in zip(S,Y))>2*left:return None
                for i,j in combinations(range(3),2):
                    a=S[i]&~S[j]
                    while a:
                        x=a&-a;a-=x;b=S[j]&~S[i]
                        while b:
                            y=b&-b;b-=y;u=S[i]^x^y;v=S[j]^x^y
                            if not allowed(u,lines) or not allowed(v,lines):continue
                            Z=list(S);Z[i]=u;Z[j]=v
                            tail=rec(tuple(Z),left-1)
                            if tail is not None:return (S,)+tail
                return None
            return rec(X,budget)
        @lru_cache(None)
        def solve(lines):
            nonlocal nodes
            nodes+=1
            path=search(lines)
            if path is None:return (p,cap,lines,X,Y)
            for t in set().union(*map(set,path)):
                child=force(t,lines)
                if child is not None:
                    assert child!=lines
                    fail=solve(child)
                    if fail is not None:return fail
            return None
        fail=solve(lines0)
        if fail is not None:return ncap,nodes,fail
    return ncap,nodes,None

def main():
    nc=nn=n=0
    for p in profiles():
        a,b,fail=verify(p,3);nc+=a;nn+=b;n+=1
        if fail:
            raise AssertionError(('FAIL',fail,'after',n,nc,nn))
    assert (n,nc,nn)==(235,341,634)
    print('PASS profiles',n,'cap profiles',nc,'branch states',nn)
if __name__=='__main__':main()
