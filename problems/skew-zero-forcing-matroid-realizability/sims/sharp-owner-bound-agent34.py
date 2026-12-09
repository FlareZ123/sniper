#!/usr/bin/env python3
"""Direct checks of extremal owner and block repair constructions; stdlib only."""
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path
p=Path(__file__).with_name('slack-paged-agent34.py')
spec=spec_from_file_location('base',p);base=module_from_spec(spec);spec.loader.exec_module(base)
core_cycles=base.core_cycles

class Witness:
    def __init__(self,E):
        self.E=list(E);self.m=len(E);self.owner=list(range(self.m));self.R=[set() for _ in E];self.mand={}
    def page(self,e):
        j=len(self.E);self.E.append(self.E[e]);self.owner.append(e);self.R.append(set());return j
    def select(self,v,C):
        C=frozenset(C);assert C not in self.mand;assert v not in self.mand.values();self.mand[C]=v;self.R[v]=set(C)
    def regular(self,F,t):
        for i in F:self.R[i].update(F)
        X={(i,j):self.page(i) for i in F for j in F}
        for i in F:
            for j in F:
                x,y=X[i,j],X[j,i];self.select(x,{j,y});self.R[j].add(x)
        if t==len(F)+1:
            for i in F:
                x=self.page(i);self.select(x,{i,x});self.R[i].add(x)
    def check(self,cycles,enumerate_cycles=True):
        R,E=self.R,self.E
        required={frozenset(C) for C in cycles}|{frozenset({self.owner[x],x}) for x in range(self.m,len(E))}
        assert set(self.mand)==required
        assert all(R[v]==C for C,v in self.mand.items())
        assert len(set(self.mand.values()))==len(self.mand)
        if enumerate_cycles:
            actual={frozenset(i for i in range(self.m) if k>>i&1) for k in core_cycles(E[:self.m])}
            assert actual=={frozenset(C) for C in cycles}
        for u,row in enumerate(R):
            for v in row:assert u in R[v],(u,v)
            for j in row:
                a,b=E[j];seen={a};stack=[a]
                while stack and b not in seen:
                    w=stack.pop()
                    for k in row-{j}:
                        c,d=E[k];z=d if w==c else c if w==d else None
                        if z is not None and z not in seen:seen.add(z);stack.append(z)
                assert b in seen,(u,j,row)
        return len(E)

def fan(s):
    F=list(range(s));D=list(range(s,2*s-1));E=[(0,i) for i in range(1,s+1)]+[(i,i+1) for i in range(1,s)]
    W=Witness(E);T=1 if s==1 else 2 if s==2 else s+1
    W.regular(F,T);C=[]
    for i,d in enumerate(D):
        x=W.page(d);triangle={i,i+1,d};C.append(triangle)
        W.select(d,{d,x});W.select(x,triangle)
        W.R[i].add(x);W.R[i+1].add(x)
    assert len(set(W.owner[W.m:]))==2*s-1
    assert W.m-len(C)==s
    return W.check(C,s<=12)

def repair(n):
    f=n+2;F=list(range(f));E=[(0,i) for i in range(1,f+1)]
    d1=[];d2=[]
    for i in range(n):
        d1.append(len(E));E.append((1,i+3));d2.append(len(E));E.append((2,i+3))
    h=len(E);E.append((1,2));mA=len(E)
    B=list(range(mA,mA+n+1));start=f+1
    E.extend((start+i,start+(i+1)%(n+1)) for i in range(n+1));z=B[-1]
    W=Witness(E);W.regular(F,f+1)
    C=[set(B),{h,0,1}];W.select(h,set(B));W.select(z,{h,0,1});W.R[0].add(z);W.R[1].add(z)
    for i,e in enumerate(B[:-1]):
        a,b=d1[i],d2[i];cyc={h,a,b};W.select(e,cyc);C.append(cyc)
        for d,j in [(a,0),(b,1)]:
            x=W.page(e);W.select(d,{e,x});t={d,j,i+2};W.select(x,t);C.append(t);W.R[j].add(x);W.R[i+2].add(x)
    assert mA-(3*n+1)==2
    assert len(set(W.owner[W.m:])&set(range(mA)))==n+2>3
    assert W.m-len(C)==n+2
    return W.check(C,n<=5)

if __name__=='__main__':
    rows=sum(fan(s) for s in range(1,41))
    print('fan owner sharpness: 40 instances',rows,'rows PASS',flush=True)
    rows=sum(repair(n) for n in range(2,31))
    print('block repair: 29 instances',rows,'rows PASS',flush=True)
