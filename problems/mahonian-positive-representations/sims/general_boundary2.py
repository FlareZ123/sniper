#!/usr/bin/env python3
"""Independent literal test of arbitrary ordered boundary rank transfer."""
from itertools import permutations
from collections import Counter, defaultdict
from math import factorial
import sys

KINDS='SOAC'
def is_start(k):return k in 'SO'
def is_close(k):return k in 'SC'
def runs(w):
    out=[]
    for x in w:
        if not out or out[-1][-1]>x:out.append([])
        out[-1].append(x)
    return out

def left_bounds(h,k,x,pre):
    ps=runs(pre);full=ps[:-1];partial=ps[-1]
    L=sum(r[0]<x<=r[-1] for r in full)
    for i,r in enumerate(ps):
        if x not in r:continue
        digit=sum(s[0]<x<=s[-1] for s in ps[:i])
        if x==r[0]:
            prev=[s for s in ps[:i] if s[0]<x]
            if prev and prev[-1][-1]<x:return None
            if not is_start(k):return None
        elif is_start(k):return None
        if x!=r[-1] and is_close(k):return None
        if i<len(full) and x==r[-1] and not is_close(k):return None
        return digit,digit
    waiting=partial[0]<x<partial[-1]
    fullcreated=[r for r in full if r[0]<x]
    alpha=int(partial[0]<x or bool(fullcreated and fullcreated[-1][-1]<x))
    gamma=int(waiting)
    assert alpha>=gamma
    return L+(alpha if is_start(k) else gamma),h if is_start(k) else h-1

def right_bounds(h,k,x,suf):
    ss=runs(suf);partial=ss[0];full=ss[1:]
    R=sum(r[0]<x<=r[-1] for r in full)
    t=h if is_start(k) else h-1
    for i,r in enumerate(ss):
        if x not in r:continue
        digit=t-sum(s[0]<x<=s[-1] for s in ss[i+1:])
        if i==0:
            if x!=r[0] and is_start(k):return None
            if x==r[-1] and not is_close(k):return None
            if x!=r[-1] and is_close(k):return None
        else:
            if is_start(k)!=(x==r[0]):return None
            if is_close(k)!=(x==r[-1]):return None
            if x==r[0]:
                prev=[s for s in ss[:i] if s[0]<x]
                if prev and prev[-1][-1]<x:return None
        return digit,digit
    beta=int(x<partial[-1])
    delta=int(partial[0]<x<partial[-1])
    assert beta>=delta
    return 0,t-R-(beta if is_close(k) else delta)

def allowed(h,k,x,pre,suf):
    t=h if is_start(k) else h-1
    left=left_bounds(h,k,x,pre) if pre else (0,t)
    right=right_bounds(h,k,x,suf) if suf else (0,t)
    if left is None or right is None:return range(0)
    return range(max(0,left[0],right[0]),min(t,left[1],right[1])+1)

def mak(w):
    return sum(v+sum(v<x<u for x in w[i+2:]) for i,(u,v) in enumerate(zip(w,w[1:])) if u>v)

def transfer(n,pre,suf):
    dp={(0,0):1}
    for x in range(1,n+1):
        nxt=defaultdict(int)
        for (h,s),v in dp.items():
            for k in KINDS:
                h1=h+(k=='O')-(k=='C')
                for j in allowed(h,k,x,pre,suf):
                    assert h1>=0
                    nxt[h1,s+j+(x-1)*is_start(k)]+=v
        dp=nxt
    return {s:v for (h,s),v in dp.items() if h==0 and v}

def check(n):
    ps=list(permutations(range(1,n+1)))
    ms=[mak(w) for w in ps]
    total=0
    for l in range(n+1):
        for r in range(n-l+1):
            hist=defaultdict(Counter)
            for w,m in zip(ps,ms):hist[(w[:l],w[n-r:])][m]+=1
            for (p,s),want in hist.items():
                got=transfer(n,p,s)
                if got!=want:
                    print('FAIL',n,p,s,got,want,flush=True)
                    return False
                total+=1
            assert len(hist)==factorial(n)//factorial(n-l-r)
    print('PASS n',n,'fibers',total,flush=True)
    return True
if __name__=='__main__':
    for n in range(1,int(sys.argv[1])+1):
        if not check(n):sys.exit(1)
