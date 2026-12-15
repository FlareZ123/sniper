#!/usr/bin/env python3
"""Exact forest record polynomial relation search via subtree-pruning recurrence."""
from collections import Counter, defaultdict, deque
from math import factorial
from pathlib import Path
import argparse, pickle, time, os
from sympy.polys.factortools import dup_zz_factor
from sympy.polys.domains import ZZ
from sympy.polys.densearith import dup_mul, dup_pow
import sympy as sp
T=sp.Symbol('t')

class Census:
    def __init__(self):
        self.size=[];self.children=[];self.ids={};self.poly=[];self.peels=[];self.factors=[]
        self.by_size={};self.n=0
    def forests(self,n,low=0):
        if n==0:
            yield ();return
        for i in range(low,len(self.size)):
            if self.size[i]>n:break
            for tail in self.forests(n-self.size[i],i):yield (i,)+tail
    def new(self,cs,n):
        p=Counter({(n,-1):1})
        counts=Counter(cs)
        for c,mc in counts.items():
            cc=list(cs);cc.remove(c)
            for k,r,count in self.peels[c]:
                cc2=tuple(sorted(cc+([r] if r!=-1 else [])))
                rem=self.ids[cc2]
                p[k,rem]+=mc*count
        assert sum(p.values())==n
        arr=[0]*(n+1)
        for (k,r),count in p.items():
            q=(1,) if r==-1 else self.poly[r]
            coef=count*factorial(n-1)//factorial(n-k)
            for j,a in enumerate(q):arr[j+1]+=coef*a
        assert sum(arr)==factorial(n) and arr[-1]>0 and arr[0]==0
        i=len(self.size);self.size.append(n);self.children.append(cs);self.ids[cs]=i
        self.poly.append(tuple(arr));self.peels.append(tuple((k,r,c) for (k,r),c in p.items()))
        return i
    def factor(self,i):
        arr=list(self.poly[i][::-1])
        unit,fac=dup_zz_factor(arr,ZZ);q=[unit];row={}
        for f,e in fac:
            q=dup_mul(q,dup_pow(f,e,ZZ),ZZ);row[tuple(map(int,f))]=e
        assert q==arr
        return row
    def extend(self,n):
        assert n==self.n+1
        begin=len(self.size);fs=list(self.forests(n-1));self.by_size[n]=(begin,begin+len(fs))
        for cs in fs:self.new(cs,n)
        self.n=n
        print('built',n,'types',len(fs),'total',len(self.size),flush=True)
    def core(self):
        rev=defaultdict(set)
        for i,row in enumerate(self.factors):
            for k in row:rev[k].add(i)
        live=set(range(len(self.factors)));todo=deque(k for k,v in rev.items() if len(v)==1)
        while todo:
            k=todo.popleft()
            if len(rev[k])!=1:continue
            i=next(iter(rev[k]));live.remove(i)
            for q in self.factors[i]:
                rev[q].remove(i)
                if len(rev[q])==1:todo.append(q)
        print('factor core',len(live),'of',len(self.factors),'distinct factors',len(rev),flush=True)
        if live:
            ids=sorted(live);keys=sorted(set().union(*(self.factors[i] for i in ids)))
            if len(ids)>2000: print('core too large for dense nullspace; retain data');return False
            mat=sp.Matrix([[self.factors[i].get(k,0) for i in ids] for k in keys])
            kernel=mat.nullspace();print('nullity',len(kernel),flush=True)
            for v in kernel[:5]:
                D=sp.ilcm(*(x.q for x in v));z=[int(x*D) for x in v];print('RELATION',[(self.desc(i),a) for i,a in zip(ids,z) if a],flush=True)
                L=sp.Poly(1,T);R=sp.Poly(1,T);dl=dr=1
                for i,a in zip(ids,z):
                    if not a:continue
                    P=sp.Poly.from_list(self.poly[i][::-1],T);d=factorial(self.size[i])
                    if a>0:L*=P**a;dl*=d**a
                    else:R*=P**(-a);dr*=d**(-a)
                assert dr*L==dl*R
                print('VERIFIED exact normalized polynomial relation',flush=True)
            return not kernel
        return True
    def desc(self,i):return '('+','.join(self.desc(c) for c in self.children[i])+')'

def main():
    p=argparse.ArgumentParser();p.add_argument('--max',type=int,default=14);p.add_argument('--checkpoint',default='');p.add_argument('--seconds',type=int,default=0);args=p.parse_args()
    path=Path(args.checkpoint) if args.checkpoint else None
    if path and path.exists():
        with path.open('rb') as f:c=pickle.load(f)
    else:c=Census()
    def save():
        if path:
            tmp=path.with_suffix('.tmp')
            with tmp.open('wb') as f:pickle.dump(c,f,protocol=5)
            os.replace(tmp,path)
    start=time.monotonic()
    for n in range(1,args.max+1):
        if n>c.n:
            c.extend(n);save()
            if args.seconds and time.monotonic()-start>=args.seconds:return
        end=c.by_size[n][1]
        while len(c.factors)<end:
            i=len(c.factors);c.factors.append(c.factor(i))
            if i%1000==0 and args.seconds and time.monotonic()-start>=args.seconds:
                if path:
                    save();print('saved',len(c.factors),'built',len(c.size),flush=True)
                return
        if len(c.factors)==end and (n>=13 or n==args.max):assert c.core()
        print('factored through',n,'elapsed',round(time.monotonic()-start,2),flush=True)
        if path:save()
    print('PASS exact pruning/factor search through',args.max,flush=True)
if __name__=='__main__':main()
