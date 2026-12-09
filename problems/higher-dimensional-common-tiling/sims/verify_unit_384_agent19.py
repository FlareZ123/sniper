#!/usr/bin/env python3
"""Exact mass-16 planar catalogue and no balanced proper subset."""
from collections import Counter
from itertools import combinations

def catalogue(m):
    n=m//4+1
    rows=[]
    for r in range(1,1<<n):
        i=0
        while i<n:
            if not (r>>i)&1:
                i+=1
            elif i+1<n and (r>>(i+1))&1:
                i+=2
            else:
                break
        if i==n:rows.append(r)
    out=set()
    def go(a,b,left,used,word):
        if a==b==0 and word:
            if left==0 and used&1:out.add(tuple(word))
            return
        if not left or len(word)==n:return
        for r in rows:
            c=r.bit_count()
            if c>left or (a|b)&~r:continue
            aa=r^a;bb=(r^b)<<1
            if bb>>n or (aa|bb).bit_count()>left-c:continue
            go(aa,bb,left-c,used|r,word+[r])
    go(0,0,m,0,[])
    return out

def balanced(S):
    x,y,d=Counter(),Counter(),Counter()
    for i,j in S:
        x[i]+=(-1)**j
        y[j]+=(-1)**i
        d[i-j]+=(-1)**j
    return not any(x.values()) and not any(y.values()) and not any(d.values())

def main():
    assert not catalogue(8)
    C=catalogue(16)
    assert C=={(6,15,15,30,24),(3,15,30,30,12)}
    tests=0
    for w in C:
        A={(i,j) for i,r in enumerate(w) for j in range(5) if r>>j&1}
        assert len(A)==16 and balanced(A)
        for S in combinations(A,8):
            assert not balanced(S)
            tests+=1
    assert tests==25740
    print('PASS: exact 8/16 catalogues 0/2; no balanced 8-subset in either 16-point shape (25740 tests)')
if __name__=='__main__':main()
