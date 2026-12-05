#!/usr/bin/env python3
"""Exact residual c86 terminal census. Python 3 and GNU factor (search only).
Prime leaves are checked with recursive Lucas certificates, independently of
factor's primality decisions. Timeouts give UNRESOLVED, never exclusion.
Usage: python3 this.py LO HI TIMEOUT WORKERS [manifest]
Manifest mode retests only explicitly listed UNRESOLVED q lines; it does not
assert contiguous coverage. Every output line is deterministic in q order.
"""
import collections, concurrent.futures as cf, functools, math, os, subprocess, sys, time
A=12773710; B=137317383; C=86*A
assert 8*B-C==4 and B%4==3

class Unresolved(Exception): pass
TIMEOUT=0.25
ENGINE=None
PROCESS=None

def search(n):
    global PROCESS
    if ENGINE:
        if PROCESS is None:
            PROCESS=subprocess.Popen([ENGINE,os.environ.get("FACTOR_EFFORT","1")],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
        PROCESS.stdin.write(str(n)+"\n");PROCESS.stdin.flush()
        line=PROCESS.stdout.readline().strip()
        if not line:raise ArithmeticError("factor engine terminated")
        if "UNRESOLVED" not in line:return line
    try:
        return subprocess.run(["factor",str(n)],check=True,capture_output=True,text=True,timeout=TIMEOUT).stdout.strip()
    except (subprocess.TimeoutExpired,subprocess.CalledProcessError) as e:raise Unresolved("factor timeout") from e

def need(ok,msg):
    if not ok: raise ArithmeticError(msg)

@functools.lru_cache(maxsize=131072)
def factors(n):
    if n==1: return ()
    raw=search(n)
    left,right=raw.split(':',1)
    need(int(left)==n,'wrong target')
    f=tuple(sorted(collections.Counter(map(int,right.split())).items()))
    need(all(p>=2 and k>=1 for p,k in f) and math.prod(p**k for p,k in f)==n,'wrong product')
    return f

@functools.lru_cache(maxsize=262144)
def certify(n):
    if n<=10000:
        need(n>=2 and all(n%d for d in range(2,math.isqrt(n)+1)),'composite leaf')
        return
    f=factors(n-1)
    for p,k in f:
        certify(p)
        for a in range(2,258):
            if pow(a,n-1,n)==1 and math.gcd(pow(a,(n-1)//p,n)-1,n)==1:break
        else: raise Unresolved('no Lucas witness in search range')
    # For every prime p dividing n-1 there is an element whose order modulo
    # each prime divisor r of n is divisible by the full p-power in n-1.
    # Thus n-1 | r-1, and n must be prime.


def segment(lo,hi):
    lim=math.isqrt(hi)
    sieve=bytearray(b'\x01')*(lim+1);sieve[:2]=b'\x00\x00'
    for p in range(2,math.isqrt(lim)+1):
        if sieve[p]:sieve[p*p::p]=b'\x00'*((lim-p*p)//p+1)
    s=bytearray(b'\x01')*(hi-lo+1)
    for p in range(2,lim+1):
        if sieve[p]:
            start=max(p*p,((lo+p-1)//p)*p)-lo
            if start<len(s):s[start::p]=b'\x00'*((len(s)-1-start)//p+1)
    return [q for q in range(lo,hi+1) if s[q-lo]]

def compatible(q):return B%q!=0 and math.gcd(C,2*q-1)==1

def divisors(f,limit):
    ds=[1]
    for p,k in f:
        ds=[d*p**j for d in ds for j in range(k+1) if d*p**j<=limit]
    return ds

def solve(q):
    b=B*(2*q-1);d=2*(q-B);H=(b+1)//2;K=b*b-d*H
    need(d>0 and d%4==0 and b%4==3 and math.gcd(b,d)==1 and K>0,'bad invariant')
    need(K%(2*d)==((d-b)**2)%(2*d),'parity congruence')
    try:
        f=factors(K)
        for p,k in f:certify(p)
    except Unresolved as e:return (q,0,0,(),str(e))
    ds=divisors(f,math.isqrt(K-1));pairs=[]
    for u in ds:
        if (u+b-d)%(2*d):continue
        v=K//u
        need(v% (2*d)==(d-b)%(2*d),'companion congruence')
        x,y=(u+b)//d,(v+b)//d
        if not (q<x<y):continue
        need(x%2==y%2==1 and K==u*v and B*(2*q-1)*(2*x-1)*(2*y-1)+1==C*q*x*y,'terminal identity')
        # Every integral pair is reported, including composite pairs.
        pairs.append((x,y))
    return (q,1,len(ds),tuple(pairs),'')

def init(timeout):
    global TIMEOUT,ENGINE
    TIMEOUT=timeout
    ENGINE=os.environ.get("FACTOR42")

def main():
    if not 5<=len(sys.argv)<=6:raise SystemExit(__doc__)
    lo,hi=int(sys.argv[1]),int(sys.argv[2]);timeout=float(sys.argv[3]);workers=int(sys.argv[4])
    need(B<lo<=hi<=B+1500000 and timeout>0 and workers>0,'bad range')
    primes=segment(lo,hi);qs=[q for q in primes if compatible(q)]
    mode='range'
    if len(sys.argv)==6:
        requested=[int(l.split()[1]) for l in open(sys.argv[5]) if l.startswith('UNRESOLVED ')]
        need(len(set(requested))==len(requested) and set(requested)<=set(qs),'manifest not a subset of compatible primes')
        qs=sorted(requested);mode='manifest'
    start=time.monotonic();done=failed=ds=hits=0
    with cf.ProcessPoolExecutor(max_workers=workers,initializer=init,initargs=(timeout,)) as pool:
        for q,ok,nd,pairs,err in pool.map(solve,qs,chunksize=1):
            if not ok:
                failed+=1;print('UNRESOLVED',q,err,flush=True);continue
            done+=1;ds+=nd
            for x,y in pairs:
                hits+=1;print('PAIR',q,x,y,flush=True)
    need(done+failed==len(qs),'incomplete enumeration')
    print(f'COMPLETE mode={mode} lo={lo} hi={hi} primeq={len(primes)} compatibleq={len(qs)} certified={done} unresolved={failed} divisor-tests={ds} pairs={hits} seconds={time.monotonic()-start:.3f}',flush=True)

if __name__=='__main__':main()
