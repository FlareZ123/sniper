"""Exact cover checks, using the C++ DP; run with assertions enabled."""
import argparse
import concurrent.futures
from math import comb
import subprocess

EXPECTED = {
    2: (2,1,0,0), 3: (5,7,3,0), 4: (14,40,23,0),
    5: (42,209,127,0), 6: (132,1028,622,0),
    7: (429,4854,2868,0), 8: (1430,22277,12758,0),
    9: (4862,100147,55437,0), 10: (16796,443230,237008,0),
}

def check(q, outputs):
    T={}
    for output in outputs:
        for line in output.splitlines():
            a,h=line.split(':')
            a=tuple(map(int,a.split()))
            h=tuple(map(int,h.split()))
            assert len(a)==len(h)==q
            assert all(0<=a[j]<=j for j in range(q))
            assert all(x<=y for x,y in zip(a,a[1:]))
            assert all(0<=x<=y for x,y in zip(h,h[1:]))
            assert h[0]>=0 and h[-1]==(q+1)**(q-1)
            assert a not in T
            T[a]=h
    assert len(T)==comb(2*q,q)//(q+1)
    pos=zero=neg=0
    for b,hb in T.items():
        for j in range(q):
            if b[j]<j and (j==q-1 or b[j]<b[j+1]):
                a=b[:j]+(b[j]+1,)+b[j+1:]
                for x,y in zip(T[a][:-1],hb[:-1]):
                    if x>y: pos+=1
                    elif x==y: zero+=1
                    else: neg+=1
    row=(len(T),pos,zero,neg)
    assert row==EXPECTED[q], (q,row)
    print(q,*row,flush=True)

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("executable")
    p.add_argument("--max-q",type=int,default=10)
    p.add_argument("--workers",type=int,default=4)
    args=p.parse_args()
    assert 2<=args.max_q<=10 and args.workers>0
    for q in range(2,args.max_q+1):
        shards=8 if q==10 else 1
        depth=6 if q==10 else min(4,q-1)
        def run(i):
            return subprocess.check_output(
                [args.executable,str(q),str(i),str(shards),str(depth)],text=True)
        with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as pool:
            check(q,list(pool.map(run,range(shards))))
    print("PASS")
