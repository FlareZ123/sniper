#!/usr/bin/env python3
"""Literal all-subset replay for the false-twin plateau family."""
for k in range(1,5):
    for t in range(2,5):
        n=1+3*k+t; adj=[0]*n
        def edge(i,j):
            adj[i]|=1<<j; adj[j]|=1<<i
        for i in range(1,n): edge(0,i)
        for i in range(k):
            edge(1+3*i,2+3*i); edge(2+3*i,3+3*i)
        allmask=(1<<n)-1; closure=[]
        for s in range(allmask+1):
            while True:
                r=s; b=s
                while b:
                    x=b&-b; b-=x; w=adj[x.bit_length()-1]&~s
                    if w and not w&(w-1): r|=w
                if r==s: break
                s=r
            closure.append(s)
        ir=[]; m=[]
        for s in range(allmask+1):
            b=s; good=True
            while b:
                x=b&-b; b-=x
                if closure[s^x]&x:
                    good=False; break
            ir.append(good)
            if good and closure[s]==allmask: m.append(s.bit_count())
        lo=n
        for s in range(allmask+1):
            if ir[s] and not any(ir[s|1<<j] for j in range(n) if not s>>j&1):
                lo=min(lo,s.bit_count())
        hi=max(s.bit_count() for s in range(allmask+1) if ir[s])
        got=(lo,min(m),max(m),hi)
        expected=(k+1,t+k-1,t+k-1,max(2*k,t+k))
        assert got==expected,(k,t,got,expected)
print("12 literal family checks pass")
