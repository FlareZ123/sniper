"""Exact tests of nearhalf bundle obstructions. Python 3 + NumPy.
Uses sibling nearhalf-flux-agent21.py, integer kernels (no floating point).
Optional: pass the stdout file of the existing nearhalf-cube-closure.cpp
program to reproduce the additional h=2 nonuniform two-rail cycle test.
"""
from itertools import product, permutations, combinations
from pathlib import Path
import runpy, re, sys
import numpy as np
flux=runpy.run_path(str(Path(__file__).with_name('nearhalf-flux-agent21.py')))['flux']
W=((2,2,2),(1,0,0),(0,1,0),(0,0,1))

def reduce_word(w):
    z=[]
    for x in w:
        if z and z[-1]==x:z.pop()
        else:z.append(x)
    return tuple(z)

class Tests:
    def __init__(self,h,colors):
        self.h=h;self.colors=tuple(colors);self.M=2*h+1;self.q=3*h+1
        F=flux(h);self.f={(x,y):tuple(map(int,F[x+h,y+h]))
            for x,y in product(range(-h,h+1),repeat=2)}
    def m(self,x):return (2*self.h-x)%self.M-self.h
    def J(self,p):return tuple(self.m(x) for x in reversed(p))
    def wa(self,x):return 6*x if x>=0 else self.q+3*x
    def charge(self,p):
        return sum(self.wa(x) if c==0 else -self.wa(self.m(x))
            for x,c in zip(p,self.colors* (len(p)//len(self.colors))))%(2*self.q)
    def ring(self,p):
        return tuple(-x if c==0 else self.h+1+x
            for x,c in zip(p,self.colors*(len(p)//len(self.colors))) if x<0)
    def parity(self,p):
        a=0
        for x in self.ring(p):a^=1<<x
        return a
    def diff(self,p,t):
        return tuple(abs(x)+abs(y) if c==0 else self.M-abs(x)-abs(y)
            for x,y,c in zip(p,t,self.colors*(len(p)//len(self.colors))) if (x<0)!=(y<0))
    def F(self,p,t):return tuple(map(sum,zip(*(self.f[x,y] for x,y in zip(p,t)))))
    def uniform(self):
        P=list(product(range(-self.h,self.h+1),repeat=len(self.colors)))
        A=[p for p in P if self.J(p)==p];counts=[0,0,0];out=[]
        for b in P:
            c=self.J(b)
            if b==c or 4*self.charge(b)%(2*self.q) or self.parity(b):continue
            fb=self.F(c,b)
            for a in A:
                if any(x+2*y for x,y in zip(fb,self.F(c,a))):continue
                counts[0]+=1
                if any(reduce_word(self.ring(p)) for p in (a,b,c)):continue
                counts[1]+=1
                if any(reduce_word(self.diff(p,t)) for p,t in combinations((a,b,c),2)):continue
                counts[2]+=1;out.append((a,b,c))
        return counts,out
    def admissible(self,E):
        rows=[tuple(x for t in w for x in E[t]) for w in W]
        if len(set(map(self.charge,rows)))!=1:return False
        if any(reduce_word(self.ring(row)) for row in rows):return False
        return all(not any(self.F(p,t)) and not reduce_word(self.diff(p,t)) for p,t in combinations(rows,2))
    def nonuniform(self):
        P=list(product(range(-self.h,self.h+1),repeat=len(self.colors)))
        for E in permutations(P,3):
            E2=(self.J(E[0]),self.J(E[2]),self.J(E[1]))
            if self.admissible(E) and self.admissible(E2):yield E,E2

def cycle_test(log,encs):
    h=2;T=Tests(h,(0,1));L=range(-h,h+1)
    Q=[(0,0,0)]+[tuple(r if i==j else -r for i in range(3)) for r in range(1,3) for j in range(3)]
    base=[Q,[(-1,-1,0),(2,2,2)],[(-2,-2,1),(-1,0,-1)],
          [(-2,-2,1),(-2,1,-2)],[(1,1,1)]]
    for l in Path(log).read_text().splitlines():
        if l.startswith('new '):base.append(tuple(tuple(map(int,x)) for x in re.findall(r'\((-?\d+),(-?\d+),(-?\d+)\)',l.split(' via ')[0])))
    D=sorted({tuple(sorted(tuple(x[i] for i in p) for x in rows)) for rows in base for p in permutations(range(3))})
    assert len(D)==62
    # A two-vertex block needs nonempty transfer on each of its 3 possible words.
    checked=0
    for E,E2 in encs:
        for R,S in product(D,repeat=2):
            def feasible(word):
                x,y=word
                return any(a[2]==x and b[2]==y and T.m(a[1])==b[0] for a,b in product(R,S))
            assert not all(map(feasible,E)),(E,R,S)
            checked+=1
    print('nonuniform two-rail cycle: incompatible block choices',checked,flush=True)

if __name__=='__main__':
    for h in range(1,13):
        c,_=Tests(h,(0,1)).uniform()
        assert c==([2,2,0] if h==1 else [0,0,0]),(h,c)
        print('uniform two-rail',h,c,flush=True)
    for colors,expected in [((0,1,0,1),[192,192,180]),((0,0,1,1),[192,174,150])]:
        c,_=Tests(2,colors).uniform();print('four-rail',colors,c,flush=True)
        assert c==expected,(colors,c,expected)
    encs=list(Tests(2,(0,1)).nonuniform());assert len(encs)==60
    assert all(Tests(2,(0,1)).J(p)==p for E,E2 in encs for p in E+E2)
    print('nonuniform two-rail h=2',len(encs),'all words self-mated',flush=True)
    if len(sys.argv)>1:cycle_test(sys.argv[1],encs)
