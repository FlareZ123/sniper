#!/usr/bin/env python3
"""Exact bounded parallel-depth SAT encoding of reduced Winkler paths.
Each layer selects vertex-disjoint pile boundaries. Every selected move removes
three inversions. The earliest-layer convention loses no sequential solution.
The SAT witness is replayed independently, not inferred from solver status.
"""
from pathlib import Path
import argparse

class CNF:
    def __init__(self): self.n=0; self.cl=[]
    def var(self): self.n+=1; return self.n
    def add(self,*l): self.cl.append(l)
    def eq_if(self,conds,a,b):
        neg=tuple(-x for x in conds)
        self.add(*neg,-a,b); self.add(*neg,a,-b)
    def ge_if(self,c,A,B):
        prev=None
        for a,b in zip(A,B):
            v=self.var()
            self.add(-c,-a,b,v); self.add(-c,a,-b,-v)
            if prev is None:
                self.add(-c,a,b,v); self.add(-c,-a,-b,v)
            else:
                self.add(-c,a,b,-prev,v); self.add(-c,a,b,prev,-v)
                self.add(-c,-a,-b,-prev,v); self.add(-c,-a,-b,prev,-v)
            prev=v
        self.add(-c,prev)
    def write(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(self.cl)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in self.cl)

def encode(P,H,filename,asap=True,fixprefix=(),bounds=True):
    N=len(P);n=N//2;B=(N-1).bit_length();F=CNF()
    X=[[F.var() for j in range(n-1)] for t in range(H)]
    A=[[[F.var() for b in range(B)] for i in range(N)] for t in range(H+1)]
    for t,p in [(0,P),(H,list(range(1,N+1)))]:
        for i,r in enumerate(p):
            for k,x in enumerate(A[t][i]):F.add(x if ((r-1)>>k)&1 else -x)
    for t in range(H):
        for j in range(n-2):F.add(-X[t][j],-X[t][j+1])
        for j,x in enumerate(X[t]):
            if asap and t:F.add(-x,*X[t-1][max(0,j-1):min(n-1,j+2)])
            a,b,c,d=A[t][2*j:2*j+4]
            F.ge_if(x,a,c); F.ge_if(x,b,c); F.ge_if(x,b,d)
            for out,inp in zip(A[t+1][2*j:2*j+4],(c,a,d,b)):
                for u,v in zip(out,inp):F.eq_if([x],u,v)
        for j in range(n):
            cond=[]
            if j:cond.append(-X[t][j-1])
            if j<n-1:cond.append(-X[t][j])
            for k in (2*j,2*j+1):
                for u,v in zip(A[t+1][k],A[t][k]):F.eq_if(cond,u,v)
    for t,layer in enumerate(fixprefix):
        for j,x in enumerate(X[t]):F.add(x if j+1 in layer else -x)
    if bounds:
        pos={r:i for i,r in enumerate(P)}
        for t in range(1,H):
            if 2*t>=N and 2*(H-t)>=N:continue
            for i in range(N):
                for r in range(1,N+1):
                    if abs(pos[r]-i)>2*t or abs(r-1-i)>2*(H-t):
                        F.add(*(-x if ((r-1)>>b)&1 else x for b,x in enumerate(A[t][i])))
    F.write(filename)
    print('CNF',N//2,H,F.n,len(F.cl),filename,flush=True)

def layers(word,n):
    last=[0]*n;out=[]
    for j in word:
        t=max(last[j-1],last[j])+1
        while len(out)<t:out.append([])
        out[t-1].append(j);last[j-1]=last[j]=t
    return out

def replay(P,H,sol):
    N=len(P);n=N//2
    ass=set()
    for line in Path(sol).read_text().splitlines():
        if line.startswith('v '):ass.update(int(x) for x in line.split()[1:] if int(x)>0)
    p=P[:];word=[];I=sum(a>b for i,a in enumerate(P) for b in P[i+1:]);assert I%3==0
    for t in range(H):
        js=[j+1 for j in range(n-1) if t*(n-1)+j+1 in ass]
        assert all(y-x>1 for x,y in zip(js,js[1:]))
        for j in js:
            i=2*j-2;a,b,c,d=p[i:i+4];assert a>c and b>c and b>d,(t,j,[a,b,c,d]);p[i:i+4]=[c,a,d,b];word.append(j)
    assert p==list(range(1,N+1));assert len(word)==I//3
    print('FOUND',n,len(word));print(*word)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('input');ap.add_argument('depth',type=int);ap.add_argument('output');ap.add_argument('--replay',action='store_true');ap.add_argument('--no-asap',action='store_true');ap.add_argument('--no-bounds',action='store_true');ap.add_argument('--prefix');ap.add_argument('--prefix-layers',type=int,default=0);a=ap.parse_args()
    P=list(map(int,Path(a.input).read_text().split()))
    if a.replay:replay(P,a.depth,a.output)
    else:
        prefix=layers(list(map(int,Path(a.prefix).read_text().split())),len(P)//2)[:a.prefix_layers] if a.prefix else []
        encode(P,a.depth,a.output,not a.no_asap,prefix,not a.no_bounds)
