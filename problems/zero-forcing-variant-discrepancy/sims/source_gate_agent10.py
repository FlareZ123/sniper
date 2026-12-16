"""Independent source-gate schedule reconstruction, Agent10, #1809."""
from itertools import combinations
from math import isqrt

def graph(n, edges):
    g=[set() for _ in range(n)]
    for a,b in edges:g[a].add(b);g[b].add(a)
    return g

def trace(g,S,rule):
    W=set(range(len(g)))-set(S);out=[]
    while W:
        targets=set()
        if rule=='skew':
            for N in g:
                Q=N&W
                if len(Q)==1:targets.update(Q)
        else:
            unseen=set(W)
            while unseen:
                u=unseen.pop();C={u};Q=[u]
                for v in Q:
                    ns=g[v]&unseen;unseen-=ns;C|=ns;Q.extend(ns)
                for v in set().union(*(g[w] for w in C))-W:
                    B=g[v]&C
                    if len(B)==1:targets.update(B)
        if not targets:return None
        W-=targets;out.append(tuple(sorted(targets)))
    return out

def gate(k,ts):
    E=[];slow=[];fast=[]
    for i in range(k):
        a=9*i
        E.extend((a+u,a+v) for u,v in [(0,3),(0,5),(0,6),(1,4),(1,6),(2,3),(2,5),(3,4),(7,0),(7,2),(8,4),(8,6)])
        slow.append(a+3);fast.append(a)
    n=9*k
    for i,t in enumerate(ts):
        P=[9*i+8]+list(range(n,n+2*t))+[9*(i+1)+7];n+=2*t;E.extend(zip(P,P[1:]))
    E.extend([(n,7),(9*k-1,n+1),(n+1,n+2),(n+2,n+3),(n+3,n+1)])
    return graph(n+4,E),slow,fast

def staircase(k,ls):
    E=list(combinations(range(k+1),2));n=k+1;T=[0]
    for i,l in enumerate(ls):
        V=list(range(n,n+l));n+=l;T.append(V[0]);E.extend(zip(V,V[1:]));E.extend(zip(V,[i]+list(range(l-2))+[i+1]))
    return graph(n,E),T,list(range(k))

def B(n):
    a=isqrt(4*n);return n+1-a-(a*a!=4*n)

def main():
    ng=ns=na=0
    for k in range(1,13):
        for p in range(1,9):
            ts=[1+(i*p+p)%7 for i in range(k-1)]
            G,T,S=gate(k,ts);A=trace(G,T,'skew');F=trace(G,S,'skew')
            assert A and F and len(A)==len(G)-k-1 and sorted(map(len,A)).count(2)==1 and max(map(len,A))==2
            assert len(F)<=max(4+max(ts,default=0),6)+3
            ng+=1
    for n in range(91,400):
        ok=False
        for k in range(2,n//11+1):
            if (n-k)%2 or n<11*k+2:continue
            T=(n-9*k-4)//2;M=(T+k-2)//(k-1)
            if n-k-1-max(4+M,6)-3>B(n):ok=True;break
        assert ok;na+=1
    for k in range(2,15):
        for n in range(3*k-1,k*(k+3)//2+1):
            extra=n-(3*k-1);ls=[]
            for i in range(1,k):
                d=min(i-1,extra);ls.append(2+d);extra-=d
            assert not extra
            G,T,S=staircase(k,ls)
            assert len(G)==n
            A=trace(G,T,'psd');F=trace(G,S,'psd')
            assert A and F and len(A)==n-k and len(F)==1
            ns+=1
    print('Independent reconstructed schedules PASS',ng, 'skew gates;',ns,'PSD staircase; arithmetic orders',na)
if __name__=='__main__':main()
