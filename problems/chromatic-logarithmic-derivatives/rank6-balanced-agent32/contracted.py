#!/usr/bin/env python3
"""All connected rank-b multigraphs of minimum degree at least 3 by edge contraction."""
import argparse
from pathlib import Path
from catalog import load,canonical,decode,mul
from collections import Counter

def count(E,max_order):
    p=len(E);v=1+max(x for e in E for x in e);b=p-v+1;total=0
    for s in range(1,(max_order+b-1)//p+1):
        a=[1]
        for (u,w),m in Counter(E).items():
            if u==w and s==1:a=[0];break
            if u==w and s==2:f=[0]*m+[1]
            elif u!=w and s==1:f=[0]*(m-1)+[m,1]
            else:
                f=[1]
                for _ in range(m):f=mul(f,[1,1])
            a=mul(a,f)
        total+=sum(a[:min(p,max_order+b-s*p)])
    return total

def contract(E,v,u,w):
    assert u<w
    F=[];done=False
    def f(x):
        if x==w:x=u
        return x-(x>w)
    for a,b in E:
        if not done and (a,b)==(u,w):done=True;continue
        F.append(tuple(sorted((f(a),f(b)))))
    assert done
    return F

def write(G,path):
    with open(path,'w') as f:
        print(len(G),file=f)
        for E in G:print(' '.join(str(i) for e in E for i in e),file=f)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('input');ap.add_argument('output_prefix');ap.add_argument('--max-order',type=int,default=51);a=ap.parse_args()
    G=load(a.input);v=max(x for E in G for e in E for x in e)+1;b=len(G[0])-v+1
    assert v==2*(b-1)
    for j in range(v-1,0,-1):
        D={}
        for E in G:
            for u,w in set(E):
                if u==w:continue
                F=contract(E,j+1,u,w);key=canonical(j,F)
                if key not in D:D[key]=decode(j,key)
        G=list(D.values());p=j+b-1
        assert all(len(E)==p for E in G)
        path=a.output_prefix+str(j)+'.txt';write(G,path)
        print('KERNELS',j,p,len(G),'profiles',sum(count(E,a.max_order) for E in G),flush=True)
if __name__=='__main__':main()
