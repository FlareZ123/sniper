#!/usr/bin/env python3
"""Generate and independently verify sparse F5 cubic puncture duals.
Input tuples are 12 base-five encoded odd labels; output one JSON line per
fiber, including an explicit dual for every rejected endpoint. The 8-bit
mask parameter and 11 probes match PunctureBridge132.lean exactly.
"""
import argparse
import itertools as it
import json
from pathlib import Path
import time
import numpy as np

W=[w for k in range(4) for w in it.combinations_with_replacement(range(4),k)]
V=np.array([[a//5**i%5 for i in range(4)] for a in range(625)],dtype=np.int64)
EV=np.array([[np.prod(v[list(w)],dtype=np.int64)%5 for w in W] for v in V],dtype=np.int64)
C=[151,171,205,1,254,2,4,8,16,32,64,128]
MASK=np.array([[(u&c).bit_count()%2 for c in C] for u in range(256)],dtype=np.int64)
P=np.array([[0]*4]+[tuple(int(i==j) for i in range(4)) for j in range(4)]+[tuple(int(i in (j,k)) for i in range(4)) for j,k in it.combinations(range(4),2)],dtype=np.int64)
FIVE=5**np.arange(4,dtype=np.int64)
N=139
INV=[0,1,3,2,4]

assert len(W)==35 and len(P)==11
assert len(set(tuple(x) for x in MASK))==256
assert all(__import__('functools').reduce(int.__xor__, [i+4 for i,x in enumerate(m) if x],0)==0 for m in MASK)

def base_rows(ys,g):
    ms=MASK[MASK[:,g]==0]
    assert len(ms)==128 and not np.any(ms[0])
    points=((-ms@V[ys])%5)@FIVE
    a=np.concatenate([EV[points],np.array([1]+[0]*127,dtype=np.int64)[:,None]],axis=1)
    return a,points

def reflection_rows(ys,g,z):
    S=(-V[ys].sum(axis=0)+V[ys[g]]-V[z])%5
    c=3*S%5
    x=((c+P)%5)@FIVE
    r=((S-(c+P))%5)@FIVE
    a=np.concatenate([(EV[x]+EV[r])%5,np.zeros((11,1),dtype=np.int64)],axis=1)
    return a,x,r

class Echelon:
    def __init__(self):self.piv={}
    def copy(self):
        c=Echelon();c.piv=self.piv.copy();return c
    def push(self,row,index):
        w=np.zeros(N,dtype=np.int64);w[index]=1
        v=row.copy()
        for j in range(35):
            a=int(v[j])
            if not a:continue
            if j not in self.piv:
                self.piv[j]=(v*INV[a]%5,w*INV[a]%5)
                return None
            r,s=self.piv[j];v=(v-a*r)%5;w=(w-a*s)%5
        if v[-1]: return w
        return None

def verify(A,w):
    v=w@A%5
    assert not v[:35].any() and v[-1]!=0

def domain(ys,g):
    a,points=base_rows(ys,g)
    e=Echelon();bc=None
    for i,r in enumerate(a):
        bc=e.push(r,i)
        if bc is not None:break
    good=[];bad={};sizes=[]
    for z in range(625):
        r,x,y=reflection_rows(ys,g,z)
        w=bc
        if w is None:
            h=e.copy()
            for i,v in enumerate(r):
                w=h.push(v,128+i)
                if w is not None:break
        if w is None:good.append(z);continue
        verify(np.concatenate([a,r]),w)
        sparse=[[i,int(v)] for i,v in enumerate(w) if v]
        sizes.append(len(sparse));bad[str(z)]=sparse
    return {'g':g,'labels':ys,'rank':len(e.piv),'allowed':good,'rejected':bad,'max_support':max(sizes,default=0),'mean_support':sum(sizes)/max(len(sizes),1)}

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('labels',type=Path,help='one 12-code tuple per line (trailing fields ignored)')
    ap.add_argument('--case',type=int,default=None)
    ap.add_argument('--g',type=int,choices=range(12),default=None)
    ap.add_argument('--output',type=Path,required=True)
    a=ap.parse_args();start=time.monotonic()
    count=good=bad=0
    with a.output.open('w') as out:
        for k,line in enumerate(a.labels.read_text().splitlines()):
            if a.case is not None and k!=a.case:continue
            ys=list(map(int,line.split()[:12]));assert len(ys)==12 and all(0<=v<625 for v in ys)
            for g in range(12) if a.g is None else [a.g]:
                d=domain(ys,g);d['case']=k
                out.write(json.dumps(d,separators=(',',':'))+'\n');out.flush()
                count+=1;good+=len(d['allowed']);bad+=len(d['rejected'])
                print(f'case {k} fiber {g}: rank {d["rank"]}, allowed {d["allowed"]}, max support {d["max_support"]}, mean {d["mean_support"]:.1f}',flush=True)
    print(f'{count} fibers; {good} allowed / {bad} rejected; {time.monotonic()-start:.2f} seconds')

if __name__=='__main__':main()
