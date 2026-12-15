#!/usr/bin/env python3
"""Independent exact reverse recurrence, transfer and LR-band checks."""
from collections import Counter
from itertools import groupby
from argparse import ArgumentParser

def add(a,b):
    p=[0]*max(len(a),len(b))
    for i,x in enumerate(a):p[i]+=x
    for i,x in enumerate(b):p[i]+=x
    while len(p)>1 and p[-1]==0:p.pop()
    return p

def mul(a,b):
    p=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):p[i+j]+=x*y
    while len(p)>1 and p[-1]==0:p.pop()
    return p

def coeff(p,i):return p[i] if 0<=i<len(p) else 0
def lr(p,q):
    return all(coeff(p,i)*coeff(q,i+1)>=coeff(p,i+1)*coeff(q,i) for i in range(-1,max(len(p),len(q))))
def lc(p):return lr(p,[0]+p)

G={(0,0):[1],(0,1):[1],(0,2):[1,1],(0,3):[1,5,2],(0,4):[1,14,23,6],(1,0):[1],(1,1):[1],(1,2):[1,2],(1,3):[1,8,4]}

def transfer(h):
    f,u=[1],[0]; m=0
    for v,grp in groupby(h):
        c=len(list(grp));a=m+1-v;m+=c
        if a<=1:
            u=mul(f,[(c-1)*x for x in G[a,c-2]]) if c>=2 else [0]
            f=mul(f,G[a,c])
        elif c==1:f=add(f,mul([0,a,a-1],u))
        else:
            assert (a,c)==(2,2)
            f,u=add(mul([1,3],f),mul([0,5,10,3],u)),add(f,mul([1,1],u))
        assert lc(f) and lc(u), (h,f,u)
        if u!=[0]:
            assert lr(mul([4,3],u),f) and lr(f,mul([0,1,1],u)), (h,f,u)
    return f

def states(n):
    def visit(h):
        if len(h)==n:yield h;return
        i=len(h)+1
        for v in range(max(h[-1] if h else 1,i-3),i+1):
            yield from visit(h+(v,))
    yield from visit(())

def run(nmax):
    old={():[1]};total=0
    for n in range(1,nmax+1):
        new={}
        for h in states(n):
            f=old[h[:-1]].copy()
            for v,c in Counter(h).items():
                if c<2:continue
                i=h.index(v);k=h[:i]+h[i+2:]
                if any(x>j for j,x in enumerate(k,1)):continue
                for w in range(h[-1],n):
                    f=add(f,[0]+[(c-1)*x for x in old[k+(w,)]])
            t=transfer(h)
            assert t==f,(h,t,f)
            new[h]=f
        total+=len(new);old=new
        print(n,len(new),total,flush=True)
    print('PASS',total,'states; all LR bands, transfers, and ordinary log-concavity')

if __name__=='__main__':
    ap=ArgumentParser();ap.add_argument('--n',type=int,default=12);run(ap.parse_args().n)
