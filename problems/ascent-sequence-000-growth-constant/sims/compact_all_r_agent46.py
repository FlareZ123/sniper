"""Exact O_r(n^{r+2}) arithmetic algorithm for terminal occupancy counts.
Also a small independent literal enumeration test.
"""
from collections import defaultdict, Counter
import argparse

def compact(r, n):
    if r < 2 or n < 1:
        raise ValueError("r>=2 and n>=1")
    d = [0]*r
    d[r-2] = d[r-1] = 1
    layer = {tuple(d): [0,1]}
    for length in range(1,n):
        nxt={}
        for d, arr in layer.items():
            total = sum(arr)
            if total == 0:
                continue
            prefix = 0
            i = 0
            for j, count in enumerate(d, 1):
                for _ in range(count):
                    prefix += arr[i]
                    h = i+1-(j==1)
                    for ascent, weight in ((0,total-prefix),(1,prefix)):
                        if not weight:
                            continue
                        e = list(d)
                        e[j-1] -= 1
                        if j>1:
                            e[j-2] += 1
                        e[-1] += ascent
                        key = tuple(e)
                        if key not in nxt:
                            nxt[key] = [0]*sum(e)
                        assert 0<=h<len(nxt[key])
                        nxt[key][h] += weight
                    i += 1
        layer=nxt
    return Counter({d:sum(arr) for d,arr in layer.items() if sum(arr)})

def literal(r,n):
    out=Counter()
    def rec(k,last,a,uses):
        if k==n:
            d=[0]*r
            for i in range(a+2):
                c=r-uses.get(i,0)
                if c:
                    d[c-1]+=1
            out[tuple(d)]+=1
            return
        for i in range(a+2):
            c=uses.get(i,0)
            if c==r: continue
            uses[i]=c+1
            rec(k+1,i,a+(i>last),uses)
            if c: uses[i]=c
            else: del uses[i]
    rec(1,0,0,{0:1})
    return out

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--max-n",type=int,default=10)
    p.add_argument("--max-r",type=int,default=5)
    args=p.parse_args()
    checks=0
    for r in range(2,args.max_r+1):
        for n in range(1,args.max_n+1):
            a,b=compact(r,n),literal(r,n)
            assert a==b,(r,n,a-b,b-a)
            checks+=1
        print("r=",r,"n=",args.max_n,"total=",sum(a.values()),"histograms=",len(a))
    print("PASS",checks,"entire terminal histograms")
