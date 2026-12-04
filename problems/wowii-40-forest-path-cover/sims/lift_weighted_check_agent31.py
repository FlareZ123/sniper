#!/usr/bin/env python3
"""Independent exact subset oracle for weighted triangle with two pendants.
No external libraries. All positive weights with total <= max_n (default 11).
"""
from itertools import product
import sys

def oracle(w):
    a,c,u,v,k=w
    labels=[i for i,t in enumerate(w) for _ in range(t)]
    n=len(labels); N=1<<n
    E={(0,1),(0,3),(1,2),(0,4),(1,4)}
    adj=[sum(1<<j for j,y in enumerate(labels) if tuple(sorted((x,y))) in E) for x in labels]
    path=[0]*N; forest=[False]*N; forest[0]=True
    ind=[False]*N; ind[0]=True
    bestf=besta=delta=0
    for s in range(1,N):
        low=s&-s; i=low.bit_length()-1; q=s^low
        if ind[q] and not adj[i]&q:
            ind[s]=True; besta=max(besta,s.bit_count()); neigh=0;t=s
            while t:
                x=t&-t;t^=x;neigh|=adj[x.bit_length()-1]
            delta=max(delta,s.bit_count()-neigh.bit_count())
        if forest[q]:
            nbr=adj[i]&q;t=nbr;acyclic=True
            while t:
                reach=t&-t;front=reach
                while front:
                    x=front&-front;front^=x
                    y=adj[x.bit_length()-1]&q&~reach;reach|=y;front|=y
                if (reach&nbr).bit_count()>1:acyclic=False;break
                t&=~reach
            if acyclic:forest[s]=True;bestf=max(bestf,s.bit_count())
        if not q:path[s]=s
        else:
            t=s
            while t:
                x=t&-t;t^=x
                if path[s^x]&adj[x.bit_length()-1]:path[s]|=x
    # exact minimum set partition into Hamilton-path subsets
    pc=[0]*N
    for s in range(1,N):
        if path[s]:pc[s]=1;continue
        low=s&-s;best=s.bit_count();t=(s-1)&s
        while t:
            if t&low and path[t]:best=min(best,1+pc[s^t])
            t=(t-1)&s
        pc[s]=best
    return pc[-1],bestf,besta,delta

def closed(w):
    a,c,u,v,k=w;d=a-v;e=c-u
    P=max(1,1-d,1-e,k-d-e,abs(d-e)-k)
    A=max(u+v+k,a+u,c+v)
    D=max(0,-d,-e,k-d-e,abs(d-e)-k)
    return P,A+1,A,D

if __name__=='__main__':
    max_n=int(sys.argv[1]) if len(sys.argv)>1 else 11
    cases=0
    for w in product(range(1,max_n-3),repeat=5):
        if sum(w)>max_n:continue
        got=oracle(w);expected=closed(w)
        assert got==expected,(w,got,expected)
        a,c,u,v,k=w;p,f,alpha,delta=got;n=sum(w);o=min(a,c,k)
        assert p+n-o+1<=2*f
        cases+=1
    print(f'PASS {cases} positive profiles, total order <= {max_n}; exact path/forest/independence/deficiency oracles')
