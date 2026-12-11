#!/usr/bin/env python3
"""Exact first-Fermat-block corank in polynomial time in field bit count."""

def rank_rect(d,s,t):
    if not s or not t: return 0
    if not d: return 1
    h=1<<(d-1)
    if s<=h: return rank_rect(d-1,s,(t+1)//2)
    return (t+1)//2+rank_rect(d-1,s-h,t//2)

def solve_anti(cols,f):
    d=len(cols); x=0
    for j in range(d-1,-1,-1):
        if f>>(d-1-j)&1: f^=cols[j]; x|=1<<j
    assert f==0
    return x

def in_span(cols,s,t,f):
    if not s: return True
    if not t: return False
    d=len(cols)
    if not d: return True
    h=1<<(d-1); lo=f&(h-1)
    small=[v&(h-1) for v in cols[1:]]
    if s<=h: return in_span(small,s,(t+1)//2,lo)
    b=solve_anti(small,lo)
    if b>=(t+1)//2: return False
    if b<t//2: return True
    v=0
    for j in range(d-1):
        if b>>j&1:v^=cols[j+1]
    if (v^f)&h==0: return True
    return in_span(small,s-h,t//2,lo)

def corank(m,s):
    assert m>=4 and m&(m-1)==0 and 1<=s<=1<<m
    q=1<<m
    if s==1: return 0
    if s>=q//2:
        r=q-s
        return 0 if r<2 else r-1-rank_rect(m,r,r)
    d=m-2; t=(s+1)//2
    cols=[sum((1<<i) for i in range(d) if ((i+1)|(j+1))==m-1)
          for j in range(d)]
    k=sum(not in_span(cols,t,t,1<<i) for i in range(d))
    return s-1-rank_rect(d,t,t)-k

def compress(S,d):
    if not d:return S
    h=1<<(d-1);A={x for x in S if x<h};B={x-h for x in S if x>=h}
    return compress(A|B,d-1)|{h+x for x in compress(A&B,d-1)}

def selftest():
    for m in (4,8):
        q=1<<m
        cols=[sum(1<<i for i in range(m) if i|j==m-1) for j in range(m)]
        vals=[0]*q
        for x in range(1,q):vals[x]=vals[x&(x-1)]^cols[(x&-x).bit_length()-1]
        for s in range(1,q+1):
            S=set(vals[:s])|{1<<j for j in range(m)}
            ref=s-sum(x<s for x in compress(S,m))
            assert corank(m,s)==ref,(m,s,corank(m,s),ref)
        print('PASS all',q,'first-block sizes',flush=True)
    for s,want in [(4,1),(10,5),(1024,1002),(32767,16382),(32768,16383)]:
        assert corank(16,s)==want
    for m in (16,32,64,128):
        assert corank(m,1<<(m-1))==(1<<(m-2))-1
        print('PASS midpoint m=',m,flush=True)
if __name__=='__main__':selftest()
