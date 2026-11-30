#!/usr/bin/env python3
"""Build ferrers-lowcut-agent17.cpp with C++17.
Usage: python balanced-scan-agent17.py /path/to/solver [output.jsonl]
"""
import concurrent.futures as cf
import json
import subprocess
import sys
import time

def shapes(n, m, limit):
    def rec(t, last, s):
        if len(t) == m:
            yield tuple(t)
            return
        for x in range(min(last, limit-s-(m-len(t)-1)), 0, -1):
            yield from rec(t+[x], x, s+x)
    yield from rec([n], n, n)

def calc(r):
    a,b,N=r[0],len(r),sum(r)
    M=max([a,b]+[t+sum(x>t for x in r) for t in set(r)])
    pre=0
    low=max(a-1,b-1,1)
    for i,w in enumerate(r,1):
        pre+=w
        low=max(low,min(pre-i,(i-1)*w+N-pre))
    return N,M,low

def cases():
    out=[]
    for n in range(4,10):
        for r in shapes(n,n,44 if n<=7 else 36):
            if len(set(r))<3 or r==tuple(range(n,0,-1)):
                continue
            mu=tuple(sum(x>=j for x in r) for j in range(1,n+1))
            if r<mu:
                continue
            N,M,lo=calc(r)
            if lo<N-M:
                out.append((r,N,M,lo))
    return sorted(out,key=lambda c:(c[1],c[0]))

def run(c, solver):
    r,N,M,lo=c
    st=time.monotonic()
    try:
        x=subprocess.run([solver],input=f'{len(r)} {N-M-1}\n'+' '.join(map(str,r))+'\n',
                         text=True,capture_output=True,timeout=120)
        status='witness' if 'rank 1 ' in x.stdout else 'excluded' if 'rank 0 ' in x.stdout else 'error'
        return dict(rows=r,N=N,M=M,lo=lo,d=N-M-1,status=status,
                    stdout=x.stdout,stderr=x.stderr,sec=time.monotonic()-st)
    except subprocess.TimeoutExpired:
        return dict(rows=r,N=N,M=M,lo=lo,d=N-M-1,status='timeout',sec=time.monotonic()-st)

if __name__=='__main__':
    solver=sys.argv[1]
    out=sys.argv[2] if len(sys.argv)>2 else 'balanced-scan.jsonl'
    with cf.ThreadPoolExecutor(max_workers=4) as ex,open(out,'w') as f:
        for x in ex.map(lambda c:run(c,solver),cases()):
            f.write(json.dumps(x)+'\n')
