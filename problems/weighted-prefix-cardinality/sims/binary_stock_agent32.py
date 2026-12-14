"""Exact binary degree-eight stock witness and regenerable residual CNF.
Run: python binary_stock_agent32.py
Optional search: python binary_stock_agent32.py --search 5 3 --singleton 1 --cadical cadical
"""
from itertools import product
from math import comb
from pathlib import Path
import argparse, subprocess
from terminal_joint32 import choices, expand, terminal

CODE = """1 1000 1001 00001 00101 10100 10101 10110
001001 010001 010101 0000101 0010101 0101001
00101001 01000101 10100001 10101000 10110000 11000001 11001000""".split()
RESIDUALS = set("""000 000001 0001 000101 001 001000 01 0100
0100001 01001 0101 0101000 0110 0110000 1000001 1001000""".split())

def sp(D):
    D=set(D)
    R={v[len(u):] for u in D for v in D if v.startswith(u) and u!=v}
    while True:
        if R&D: return False,R
        S=R|{v[len(u):] for u in R for v in D if v.startswith(u)}|{u[len(v):] for u in R for v in D if u.startswith(v)}
        if '' in S: return False,S
        if S==R: return True,R
        R=S

def contribution(a,b,w):
    i,j=w.count('0'),w.count('1')
    return comb(a+b-i-j,a-i) if i<=a and j<=b else 0

def stock(a,b,C=CODE):
    return comb(a+b,a)-sum(contribution(a,b,w) for w in C)

def verify():
    assert len(set(CODE))==len(CODE)==21 and max(map(len,CODE))==8 and '1' in CODE
    assert sp(CODE)==(True,RESIDUALS)
    rows=[[stock(n-b,b) for b in range(n+1)] for n in range(10)]
    assert rows[8]==[1,5,8,-1,6,7,4,1,0]
    assert all(v>=0 for n,row in enumerate(rows) if n!=8 for v in row)
    assert sum(contribution(5,3,w) for w in CODE if w!='1')==36
    assert comb(8,5)-contribution(5,3,'1')==35
    W=[sum(2**w.count('0') for w in CODE if len(w)==k) for k in range(1,9)]
    assert W==[1,0,0,12,40,40,64,224]
    states={(1,):0}; sizes=[]
    for w in W[:-1]:
        out={}
        for c,h in states.items():
            c=expand(c)
            for x in choices(c,w):
                y=tuple(a-b for a,b in zip(c,x))
                if any(y):
                    out[y]=min(out.get(y,10**20),h+sum(x))
        states=out
        sizes.append(len(states))
    assert sizes==[1,1,1,2,8,41,232]
    vals=[h+t[0] for c,h in states.items() if (t:=terminal(expand(c),W[-1])) is not None]
    assert min(vals)==13
    print('PASS: UD, degree-eight stock -1, relative load 36/35, weighted joint minimum 13, state counts',sizes)

class CNF:
    def __init__(self):
        self.n=0; self.cl=[]; self.T=self.new(); self.cl.append((self.T,))
    def new(self):
        self.n+=1; return self.n
    def add(self,*a):
        a=set(a)
        if self.T in a or any(-i in a for i in a): return
        a.discard(-self.T); self.cl.append(tuple(sorted(a)))
    def gate(self,a,x,b):
        # z = a or (x and b)
        if a==self.T: return a
        if x==-self.T or b==-self.T: return a
        if b==self.T:
            if a==-self.T: return x
            if a==x: return a
        z=self.new()
        self.add(-a,z); self.add(-x,-b,z); self.add(-z,a,x); self.add(-z,a,b)
        return z
    def ge(self,vs,ws,t):
        old=[self.T]; total=0
        for x,w in zip(vs,ws):
            total=min(t,total+w); n=[self.T]
            for j in range(1,total+1):
                a=old[j] if j<len(old) else -self.T
                b=old[max(0,j-w)] if max(0,j-w)<len(old) else -self.T
                n.append(self.gate(a,x,b))
            old=n
        return old[t] if t<len(old) else -self.T
    def write(self,p):
        with open(p,'w') as f:
            f.write(f'p cnf {self.n} {len(self.cl)}\n')
            f.writelines(' '.join(map(str,c))+' 0\n' for c in self.cl)

def build(a,b,single=None,threshold=None):
    D=[''.join(w) for k in range(1,a+b+1) for w in product('01',repeat=k)
       if w.count('0')<=a and w.count('1')<=b]
    f=CNF(); X={w:f.new() for w in D}; R={w:f.new() for w in D}
    for w in D:
        f.add(-X[w],-R[w])
        for i in range(1,len(w)):
            u,v=w[:i],w[i:]
            f.add(-X[u],-X[w],R[v])
            f.add(-R[u],-X[w],R[v])
            f.add(-X[u],-R[w],R[v])
    if single is not None: f.add(X[single])
    weights={w:contribution(a,b,w) for w in D}
    DD=sorted(D,key=lambda w:(-weights[w],w))
    f.add(f.ge([X[w] for w in DD],[weights[w] for w in DD],
               threshold if threshold is not None else comb(a+b,a)+1))
    return f,X,R,weights

def search(a,b,single,solver,limit,out):
    f,X,R,weights=build(a,b,single); f.write(out)
    result=subprocess.run([solver,'-q','-t',str(limit),str(out)],capture_output=True,text=True)
    if result.returncode==10:
        values={int(v) for line in result.stdout.splitlines() if line.startswith('v ') for v in line[2:].split()}
        D=[w for w in X if X[w] in values]
        ok,res=sp(D)
        assert ok and sum(weights[w] for w in D)>comb(a+b,a)
        print('SAT verified',sum(weights[w] for w in D),D,sorted(res))
    else:
        print('solver return',result.returncode,'(no certified exclusion without proof replay)')
    return result.returncode

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--search',nargs=2,type=int)
    p.add_argument('--singleton',choices=['0','1'])
    p.add_argument('--cadical',default='cadical')
    p.add_argument('--limit',type=int,default=300)
    p.add_argument('--out',type=Path,default=Path('binary-stock.cnf'))
    a=p.parse_args()
    verify()
    if a.search: search(*a.search,a.singleton,a.cadical,a.limit,a.out)
