#!/usr/bin/env python3
"""Exact divisor exclusions from an explicitly unresolved manifest.
Sympy factorint is an untrusted search; every accepted prime leaf is recursively certified.
Usage: python near_factor51.py manifest [seconds per task=10] [processes=4]
"""
import sys, signal, math, json, concurrent.futures as cf
from sympy import factorint
class TaskTimeout(Exception): pass
def timeout(*_): raise TaskTimeout()
signal.signal(signal.SIGALRM, timeout)
def certified_factors(n, cache):
    f={int(p):int(k) for p,k in factorint(n).items()}
    if math.prod(p**k for p,k in f.items())!=n or any(p<2 or k<1 for p,k in f.items()):raise ValueError('incomplete factorization')
    for p in f: certify(p,cache)
    return f
def certify(n,cache):
    if n in cache:return
    if n<2:raise ValueError('not prime')
    if n<=1000000:
        if any(n%p==0 for p in range(2,math.isqrt(n)+1)):raise ValueError('composite leaf')
        cache[n]=None;return
    f=certified_factors(n-1,cache)
    witnesses={}
    for p in f:
        for a in range(2,min(n,257)):
            if pow(a,n-1,n)==1 and math.gcd(pow(a,(n-1)//p,n)-1,n)==1:
                witnesses[p]=a;break
        else:raise ValueError('no Lucas witness')
    cache[n]=[f,witnesses]
def divisors(f, limit):
    ds=[1]
    for p,k in sorted(f.items()):
        ds=[d*p**j for d in ds for j in range(k+1) if d*p**j<=limit]
    return ds
def solve(arg):
    row,secs=arg
    _,p1,p2,p3,p4,q,cost=row.split();ps=tuple(map(int,(p1,p2,p3,p4)));q=int(q)
    A=math.prod(ps);B=math.prod(2*p-1 for p in ps);a=4*B-61*A;d=a*q-2*B;b=B*(2*q-1);e=(b+1)//2
    assert d>0 and d&1 and math.gcd(b,d)==1
    H,rem=divmod(b*b-d*e,4);assert rem==0 and H>0
    x0=max(q+2,b//d+1);x0+=1-x0%2;w0=(d*x0-b)//2
    signal.alarm(secs)
    try:
        cache={};f=certified_factors(H,cache);hits=[]
        for w in divisors(f,math.isqrt(H-1)):
            if w<w0 or (w-w0)%d:continue
            v=H//w;X,Y=b+2*w,b+2*v
            if X%d or Y%d:continue
            x,y=X//d,Y//d
            if not (q<x<y and x%2==1 and y%2==1):continue
            assert B*(2*q-1)*(2*x-1)*(2*y-1)+1==122*A*q*x*y
            hits.append([x,y])
        return {'prefix':[*ps,q],'H':H,'factors':f,'certificates':cache,'hits':hits}
    except (TaskTimeout,ValueError,RecursionError):return {'unresolved':row.strip()}
    finally:signal.alarm(0)
def main():
    fn=sys.argv[1];secs=int(sys.argv[2]) if len(sys.argv)>2 else 10;workers=int(sys.argv[3]) if len(sys.argv)>3 else 4
    rows=[l.strip() for l in open(fn) if l.startswith('UNRESOLVED ')]
    if len(set(rows))!=len(rows):raise ValueError('duplicate manifest row')
    done=fail=hits=0
    with cf.ProcessPoolExecutor(max_workers=workers) as pool:
        for r in pool.map(solve,((row,secs) for row in rows),chunksize=1):
            print(json.dumps(r,separators=(',',':')),flush=True)
            if 'unresolved' in r:fail+=1
            else:done+=1;hits+=len(r['hits'])
    print(json.dumps({'complete':len(rows),'certified':done,'unresolved':fail,'hits':hits}),flush=True)
if __name__=='__main__':main()
