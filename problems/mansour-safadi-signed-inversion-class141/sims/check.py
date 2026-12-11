#!/usr/bin/env python3
"""Independent exact enumeration and regression for Class 141, INTEGERS 26 A74.
Letters are (bar, absolute value); order comparisons are of absolute values.
The proof is in im-results/complete-agent42.md; finite tests are not the proof.
"""
from collections import Counter
from argparse import ArgumentParser
A = {(1,1,1),(1,0,1),(1,1,0),(1,0,0),(0,0,0)}
B = {(1,1,1),(1,0,1),(1,1,-1),(0,1,-1),(0,0,0)}

def cmp(x,y):
    return (x>y)-(x<y)

def append_ok(w, sign, v, forbidden):
    return 0 <= v <= len(w) and all((s,sign,cmp(a,v)) not in forbidden for s,a in w)

def level(words, forbidden):
    for w in words:
        for v in range(len(w)+1):
            for s in (0,1):
                if append_ok(w,s,v,forbidden):
                    yield w+((s,v),)

def valid(w, forbidden):
    return all(append_ok(w[:i],s,v,forbidden) for i,(s,v) in enumerate(w))

def bars(w): return sum(s for s,v in w)
def lastbar(w): return max((v for s,v in w if s), default=-1)
def unused(w): return sorted(set(range(len(w)+1))-{v for s,v in w if not s})

def forward(w,u):
    assert u in unused(w) and u <= lastbar(w)
    inds=[i for i,(s,v) in enumerate(w) if s]
    h=next(h for h,i in enumerate(inds) if w[i][1]>=u)
    out=list(w); out[inds[h]]=(0,u)
    for j in range(h+1,len(inds)):
        out[inds[j]]=(1,w[inds[j-1]][1])
    return tuple(out),w[inds[-1]][1]

def inverse(w,J):
    assert lastbar(w)<J<len(w)
    out=list(w); V=J; L=len(w)
    while True:
        i=next(i for i in range(L-1,-1,-1) if out[i][1]<=V)
        s,v=out[i]; out[i]=(1,V)
        if not s: return tuple(out),v
        V=v; L=i

def encode(w):
    if not w:return ((0,),)
    n=len(w)-1; p=w[:-1]; s,v=w[-1]
    if s and v==n:return encode(p)+((n+1,),)
    if s:p,u=inverse(p,v)
    else:u=v
    rank=unused(p).index(u)
    blocks=list(encode(p)); blocks[rank]+=(n+1,)
    return tuple(blocks)

def decode(P):
    if P==((0,),):return ()
    n=sum(map(len,P))-1; i=next(i for i,block in enumerate(P) if n in block)
    if len(P[i])==1:
        assert i==len(P)-1
        return decode(P[:-1])+((1,n-1),)
    Q=list(P); Q[i]=Q[i][:-1]; w=decode(tuple(Q)); u=unused(w)[i]
    if u>lastbar(w):return w+((0,u),)
    w,J=forward(w,u)
    return w+((1,J),)

def main():
    p=ArgumentParser();p.add_argument('--max-n',type=int,default=8);m=p.parse_args().max_n
    aa=bb=[()]; stir=[1]; tested=0
    for n in range(m+1):
        ca=Counter(map(bars,aa));cb=Counter(map(bars,bb))
        assert [ca[k] for k in range(n+1)]==stir==[cb[k] for k in range(n+1)]
        ds=es=0; partitions=set()
        for w in aa:
            for u in unused(w):
                if u>lastbar(w):break
                z,J=forward(w,u)
                assert valid(z,A) and bars(z)==bars(w)-1 and lastbar(z)<J<n
                assert inverse(z,J)==(w,u); ds+=1
            for J in range(lastbar(w)+1,n):
                z,u=inverse(w,J)
                assert valid(z,A) and bars(z)==bars(w)+1 and u<=lastbar(z) and u in unused(z)
                assert forward(z,u)==(w,J); es+=1
            P=encode(w); assert len(P)==bars(w)+1 and decode(P)==w
            partitions.add(P)
        assert ds==es and len(partitions)==len(aa)
        print(n,len(aa),stir,'marks',ds,es,flush=True)
        tested+=len(aa)
        if n==m:break
        aa=list(level(aa,A));bb=list(level(bb,B))
        stir=[(k+1)*(stir[k] if k<len(stir) else 0)+(stir[k-1] if k else 0) for k in range(len(stir)+1)]
    print('PASS: independently enumerated both literal pattern sets; checked',tested,'A words and all marks and partition round trips.')
if __name__=='__main__':main()
