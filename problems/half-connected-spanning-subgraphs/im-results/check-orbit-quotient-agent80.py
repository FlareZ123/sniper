#!/usr/bin/env python3
from random import Random
from itertools import combinations,product

def count(n,edges):
    w=[[0]*n for _ in range(n)];loops=0
    for u,v in edges:
        if u==v:loops+=1
        else:w[u][v]+=1;w[v][u]+=1
    S=1<<n;a=[1]*S;c=[0]*S
    for u in range(1,S):
        b=u&-u;i=b.bit_length()-1;v=u^b
        a[u]=a[v] << sum(w[i][j] for j in range(n) if v>>j&1)
        z=a[u];s=v
        while s:z-=c[u^s]*a[s];s=(s-1)&v
        c[u]=z
    return c[-1]<<loops

def test(p,k,f,rng):
    n=k*p+f
    def g(v):return (v//p)*p+(v+1)%p if v<k*p else v
    orb=[v//p if v<k*p else k+v-k*p for v in range(n)]
    seen=set();E=[];Q=[];volt=[]
    for u,v in combinations(range(n),2):
        if (u,v) in seen:continue
        cur=(u,v);O=set()
        while cur not in O:
            O.add(cur);cur=tuple(sorted(map(g,cur)))
        seen|=O
        if rng.randrange(2):
            E.extend(O);a,b=min(O);Q.append((orb[a],orb[b]));volt.append((orb[a],orb[b],(b%p-a%p)%p))
    C=count(n,E);CQ=count(k+f,Q)
    if f:
        assert C%p==CQ%p
    else:
        B=0
        for tail in product(range(p),repeat=k-1):
            phi=(0,)+tail
            B+=count(k,[(a,b) for a,b,v in volt if (phi[b]-phi[a])%p==v])
        assert C%p==(CQ-B)%p
        if k==2:
            L=sum(a==b for a,b in Q);c=sum(a!=b for a,b in Q)
            assert (CQ-B)%p==(2**L*(2**c-1)-c)%p
            if c==1:assert 2*C%p!=pow(2,len(E),p)

def main():
    rng=Random(801208);fixed=free=0
    for p,k,f,trials in [(3,2,1,80),(3,3,1,25),(5,1,3,80),(5,2,1,20),(7,1,2,40),(3,2,0,100),(3,3,0,50),(5,2,0,50),(7,1,0,40)]:
        for _ in range(trials):test(p,k,f,rng)
        if f:fixed+=trials
        else:free+=trials
    print('prime-order congruences',fixed,'fixed-point cases',free,'free cases')
    rng=Random(801209);passed=0
    for rank in (1,2):
        for _ in range(50):
            def add(x,y):return (x+y)%9 if rank==1 else (x%3+y%3)%3+3*((x//3+y//3)%3)
            def neg(x):return (-x)%9 if rank==1 else (-x%3)%3+3*((-(x//3))%3)
            ds=[d for d in range(1,9) if d<neg(d)]
            D=[d for d in ds if rng.randrange(2)]
            E=sorted({tuple(sorted((x,add(x,d)))) for x in range(9) for d in D})
            maps=[lambda x:x%3] if rank==1 else [lambda x:x%3,lambda x:x//3]+[(lambda a:lambda x:(x%3+a*(x//3))%3)(a) for a in (1,2)]
            C=count(9,E);Q=2**len(D);S=sum(2**sum(f(d)==0 for d in D) for f in maps)
            assert C%3==(Q-S)%3;passed+=1
    print('abelian p-group hyperplane formula',passed,'cases')
    for p in (3,5,7):
        E=[(i,p+j) for i in range(p) for j in range(p)]
        C=count(2*p,E);print('K',p,p,'C',C,'target',2**(p*p-1))
        if p==3:
            for a,b in product((0,1),repeat=2):
                G=E+([(i,j) for i,j in combinations(range(p),2)] if a else [])+([(i,j) for i,j in combinations(range(p,2*p),2)] if b else [])
                print('K33 flags',a,b,count(2*p,G),2**(len(G)-1))
        E=[(i,p+j) for i in range(p) for j in range(p) if i!=j]
        print('crown',p,count(2*p,E),2**(len(E)-1))
        if p==5:
            G=E+[(i,(i+1)%p) for i in range(p)]
            print('p5 crown + cycle',count(2*p,G),2**(len(G)-1))
if __name__=='__main__':main()
