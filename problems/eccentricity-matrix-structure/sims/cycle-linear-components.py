#!/usr/bin/env python3
from collections import deque
from itertools import product

def components(g, edges):
    adj=[[] for _ in range(g)]
    for i,j in edges:
        adj[i].append(j); adj[j].append(i)
    seen=set(); result=set()
    for i in range(g):
        if i in seen: continue
        seen.add(i); stack=[i]; part={i}
        while stack:
            for j in adj[stack.pop()]:
                if j not in seen:
                    seen.add(j); part.add(j); stack.append(j)
        result.add(frozenset(part))
    return result

def direct(h):
    g=len(h)
    edges=[]
    for i in range(g):
        scores=[min((i-j)%g,(j-i)%g)+h[j] for j in range(g)]
        m=max(scores[j] for j in range(g) if j!=i)
        edges.extend((i,j) for j in range(g) if i!=j and scores[j]==m)
    return components(g,edges)

def sliding_max(a,w):
    q=deque(); out=[]
    for j,v in enumerate(a):
        while q and a[q[-1]]<=v:q.pop()
        q.append(j)
        if q[0]<=j-w:q.popleft()
        if j>=w-1:out.append(a[q[0]])
    return out

def linear(h):
    g=len(h); k=g//2; x=list(h)*3
    plus=sliding_max([v+j for j,v in enumerate(x)],k+1)
    minus=sliding_max([v-j for j,v in enumerate(x)],k+1)
    H=[max(plus[i]-i,minus[i-k]+i) for i in range(g,2*g)]
    edges=[]
    for i in range(g):
        j=(i+1)%g
        if abs(H[i]-H[j])==1:edges.append((i,j))
        for j in {(i+k)%g,(i-k)%g}:
            if H[i]==k+h[j]:edges.append((i,j))
    return components(g,edges)

def binary(h):
    g=len(h); k=g//2
    if g%2==0:
        a=[(h[i],h[i+k]) for i in range(k)]
        b=sum(a[i]==a[i+1] for i in range(k-1))+(a[-1]==a[0][::-1])
    else:
        a=[h[(k*t)%g] for t in range(g)]
        b=sum(tuple(a[(i+j)%g] for j in range(-2,4))==(1,1,0,0,1,1) for i in range(g))
    return max(1,b)

if __name__=="__main__":
    n=0
    for g in range(3,10):
        for h in product(range(3),repeat=g):
            assert linear(h)==direct(h),(g,h)
            if g%2:assert len(linear(h))<=max(1,g//4),(g,h)
            n+=1
    print("ternary linear checks",n)
    n=0
    for g in range(3,15):
        for h in product(range(2),repeat=g):
            assert binary(h)==len(linear(h)),(g,h)
            n+=1
    print("binary local checks",n)
