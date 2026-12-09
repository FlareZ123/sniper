#!/usr/bin/env python3
"""Independent concrete-embedding DFA and minimization for 1^d 2...m.
No reliance on the proposed canonical signatures in DFA construction.
"""
from collections import Counter
from itertools import combinations
from math import comb
from functools import lru_cache

def expected(d,m,k):
    if k < m: return (1,0)
    H=k-m+1
    if m==1:return(d**k,(d-1)*k)
    return(sum(d**i*comb(H-i+m-2,m-2) for i in range(H+1)),(d+m-2)*H)

def raw_dfa(d,m,k):
    p=(0,)*d+tuple(range(1,m))
    concrete=[tuple(a[i] for i in p) for a in combinations(range(k),m)]
    L=len(p)
    empty=(0,)*len(concrete)
    states=[empty]; ids={empty:0}; rows=[]; i=0
    sink=(-1,)
    while i<len(states):
        u=states[i]; row=[]
        for a in range(k):
            if u==sink:v=sink
            else:
                v=tuple(j+(c[j]==a) for c,j in zip(concrete,u))
                if L in v:v=sink
            if v not in ids:ids[v]=len(states);states.append(v)
            row.append(ids[v])
        rows.append(row);i+=1
    return rows,ids.get(sink,-1)

def minimize(rows,sink):
    part=[int(i==sink) for i in range(len(rows))]
    while True:
        C={}; new=[]
        for i,row in enumerate(rows):
            key=(i==sink,tuple(part[j] for j in row)); new.append(C.setdefault(key,len(C)))
        if len(set(new))==len(set(part)):
            part=new;break
        part=new
    R=[None]*len(set(part))
    for i,row in enumerate(rows):R[part[i]]=tuple(part[j] for j in row)
    return R,part[sink] if sink>=0 else -1,part[0]

def paths(rows,sink,start):
    @lru_cache(None)
    def f(i):
        Q=Counter(j for j in rows[i] if j not in (sink,i))
        best,count=0,1
        for j,c in Q.items():
            h,n=f(j);h+=1
            if h>best:best,count=h,c*n
            elif h==best:count+=c*n
        return best,count
    return f(start)

def poset(d,m,H):
    @lru_cache(None)
    def f(s):
        if s==(d+m-2,)*H:return 1
        ans=0
        for i,t in enumerate(s):
            if t==d+m-2:continue
            if t>=d-1 and i>0 and s[i-1]<=t:continue
            ans+=f(s[:i]+(t+1,)+s[i+1:])
        return ans
    return f((0,)*H)

if __name__=='__main__':
    count=0
    for d in range(1,4):
        for m in range(1,5):
            for k in range(1,8):
                if d+m>6 and k==7:continue
                raw,s=raw_dfa(d,m,k)
                R,s,i=minimize(raw,s)
                A=len(R)-(s>=0);L,N=paths(R,s,i)
                assert (A,L)==expected(d,m,k),(d,m,k,A,L,expected(d,m,k))
                if k>=m:
                    assert all(sum(x==j for x in r)==m-1 for j,r in enumerate(R) if j!=s),(d,m,k)
                    if m>=2:assert N==poset(d,m,k-m+1),(d,m,k,N)
                print(d,m,k,len(raw),A,L,N,flush=True)
                count+=1
    print('PASS',count)
