#!/usr/bin/env python3
"""Independent exact packed-bit replay of Agent 50's pinned archive."""
from pathlib import Path
from hashlib import sha1
from base64 import b64decode
from zlib import decompress
import sys

PIN='8f151c8aeb0a1d8a33b73cd21cc7a3600c998946'

def bits(n,m,r):
    assert 0<=r<m and m>=2 and r+m<n
    k=(n-1-r)//m+1
    return (((1<<(k*m))-1)//((1<<m)-1))<<r

def unpack(n,ms):
    left=(1<<n)-1; out={}
    for m in ms:
        assert left and m not in out
        r=(left&-left).bit_length()-1
        b=bits(n,m,r)
        assert b&left==b
        left^=b; out[m]=r
    assert left==0
    return out

def verify(n,classes,minimum=2,avoid3=False,required=()):
    left=(1<<n)-1
    for m,r in classes.items():
        assert m>=minimum and (not avoid3 or m%3)
        b=bits(n,m,r)
        assert b&left==b
        left^=b
    assert left==0 and set(required)<=classes.keys()
    return classes

def archive(path):
    data=Path(path).read_bytes()
    assert sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()==PIN
    raw=decompress(b64decode(data,validate=False))
    assert len(raw)==5134 and raw[-1]==0
    rec=raw[:-1].split(b'\0'); assert len(rec)==325 and all(rec)
    t=iter(rec)
    A={n:verify(n,unpack(n,next(t)),avoid3=True) for n in range(41,82)}
    P={}
    for n in range(43,129):
        a=verify(n,unpack(n,next(t)),required=(2,))
        b=verify(n,unpack(n,next(t)),required=(3,))
        assert a.keys().isdisjoint(b.keys())
        P[n]=(a,b)
    S={n:verify(n,unpack(n,next(t)),minimum=3,required=(3,6,9) if n>=25 else ()) for n in range(17,129)}
    assert next(t,None) is None
    return A,P,S

def restrict(classes, start, n):
    c={m:(r-start)%m for m,r in classes.items()}
    try: return verify(n,c)
    except AssertionError: return None

def available_lengths(n,classes):
    def good(x): return sum(x%m==r for m,r in classes.items())==1
    lo=0; hi=n
    while lo>-128 and good(lo-1):lo-=1
    while hi<n+128 and good(hi):hi+=1
    out={}
    for start in range(lo,hi):
        low=max((r-start)%m+m+1 for m,r in classes.items())
        for k in range(max(low,17),min(hi-start,128)+1):
            if k not in out: out[k]=start
    for k,start in out.items():assert restrict(classes,start,k) is not None
    return out

def main(path):
    A,P,S=archive(path)
    for n,c in S.items():
        if n>=25:
            patt=any(all((x+j)%m==c[m] for j,m in enumerate(order)) for order in [(9,6,3),(3,6,9)] for x in range(n-2))
            assert patt
    print('PASS: pinned 325 seeds, exact geometric-bit partition, 104 pattern/reflection cases')
    return A,P,S

def compact(path):
    pool=[]
    for line in Path(path).read_text().splitlines():
        tag,n,*ms=line.split(); n=int(n)
        c=unpack(n,map(int,ms))
        pool.append((tag,n,c,available_lengths(n,c)))
    assert len(pool)==52 and len({row[0] for row in pool})==52
    A={}; P={}; S={}
    for n in range(41,82):
        A[n]=next(restrict(c,starts[n],n) for _,_,c,starts in pool
                  if n in starts and all(m%3 for m in c))
        verify(n,A[n],avoid3=True)
    for n in range(43,129):
        a,b=next((restrict(c,starts[n],n),restrict(d,ends[n],n))
                 for _,_,c,starts in pool if n in starts and 2 in c
                 for _,_,d,ends in pool if n in ends and 3 in d and c.keys().isdisjoint(d.keys()))
        verify(n,a,required=(2,));verify(n,b,required=(3,))
        assert a.keys().isdisjoint(b.keys())
        P[n]=a,b
    for n in range(17,129):
        c=next(restrict(c,starts[n],n) for _,_,c,starts in pool
               if n in starts and min(c)>=3 and (n<25 or {3,6,9}<=c.keys()))
        S[n]=verify(n,c,minimum=3,required=(3,6,9) if n>=25 else ())
    print('PASS: independent 52-cover certificate supplies all 325 base obligations (239 target lengths)')
    return A,P,S

def construct(n,base):
    A,P,S=base
    def lift(c,k,r):return {k*m:k*a+r for m,a in c.items()}
    def a(n):
        if n<=81:return A[n]
        return {2:0,**lift(a(n//2),2,1)}
    def f(n):
        assert n>=129
        sizes=[(n+2-r)//3 for r in range(3)]
        r,s=next((r,s) for r in range(3) for s in range(r+1,3) if sizes[r]==sizes[s])
        m=sizes[r];t=3-r-s
        u,v=P[m] if m<=128 else (a(m),f(m))
        assert u.keys().isdisjoint(v.keys()) and 2 in u and 3 in v
        return {3:t,**lift(u,3,r),**lift(v,3,s)}
    c=S[n] if n<=128 else f(n)
    verify(n,c,minimum=3,required=(3,6,9) if n>=25 else ())
    if n>=25 and not any(all((x+j)%m==c[m] for j,m in enumerate((9,6,3))) for x in range(n-2)):
        c={m:(n-1-r)%m for m,r in c.items()}
        verify(n,c,minimum=3,required=(3,6,9))
    if n>=25: assert any(all((x+j)%m==c[m] for j,m in enumerate((9,6,3))) for x in range(n-2))
    return c

if __name__=='__main__':
    d=Path(__file__).parent
    if '--compact-only' not in sys.argv:
        main(d/'seeds.b64')
    base=compact(d/'compact-agent7.txt')
    for n in range(17,2001):construct(n,base)
    for n in (10001,10002,10003,100000):construct(n,base)
    print('PASS: compact induction diagnostic n=17..2000, 10001..10003, 100000')
