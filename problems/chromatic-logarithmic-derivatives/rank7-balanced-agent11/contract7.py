#!/usr/bin/env python3
# All minimum-degree-three connected kernels by contracting non-loop edges of cubic kernels.
import sys,time
from catalog7 import canonical,decode

def load(path):
    with open(path) as f:
        count=int(f.readline()); G=[]
        for l in f:
            a=list(map(int,l.split()));G.append(list(zip(a[::2],a[1::2])))
    assert len(G)==count
    return G

def contract(E,i):
    u,v=E[i];assert u<v
    def f(x):
        if x==v:x=u
        return x-(x>v)
    return [tuple(sorted((f(a),f(b)))) for j,(a,b) in enumerate(E) if j!=i]

def main():
    G=load(sys.argv[1]); n=12
    while n>1:
        t=time.monotonic();D={}
        for E in G:
            for i,(u,v) in enumerate(E):
                if u==v or (i and E[i-1]==(u,v)):continue
                H=contract(E,i);k=canonical(n-1,H)
                if k not in D:D[k]=decode(n-1,k)
        n-=1;G=sorted(D.values())
        for E in G:
            assert len(E)==n+6
            deg=[0]*n
            for u,v in E:deg[u]+=1;deg[v]+=1
            assert min(deg)>=3
        with open(f'kernels{n}.tmp','w') as f:
            print(len(G),file=f)
            for E in G:print(' '.join(str(i) for e in E for i in e),file=f)
        import os
        os.replace(f'kernels{n}.tmp',f'kernels{n}.txt')
        print('GEN',n,len(G),'seconds',time.monotonic()-t,flush=True)
if __name__=='__main__':main()
