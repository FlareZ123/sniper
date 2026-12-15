"""Exact actual-position split for exceptional-pair leaves."""
import mass_p_affine_agent21 as b
from collections import Counter
from itertools import product

class SplitDefect(b.Pattern):
    def __init__(self,E,P):
        super().__init__(E,P);self.options=None;self.triples=[]
        self.smax=max(self.smax,min(4,(7-self.c+len(self.B)-1)//len(self.B)))
        assert (self.e in self.minor and self.mm[self.minor.index(self.e)]==1) or (self.e in self.B and self.e!=self.g)
    def build(self):
        if self.options is not None:return
        self.options=[];E=self.E;B=self.B;g=self.g;e=self.e;n=len(self.mm)
        for s in range(0 if self.c or e in B else 1,self.smax+1):
            C=self.c+s+int(e in B)
            if C>7:continue
            for rs in product(*(range(m+1) if h!=e else (1,) for h,m in zip(self.minor,self.mm))):
                types=[0]*n;sizes=[m-r for m,r in zip(self.mm,rs)]
                vals=[(0,*[2*int(i==j) for j in range(n)],0,0) for i in range(n)]
                for h in E:
                    r=rs[self.minor.index(h)] if h in self.minor else 0
                    v=(1,*[0]*n,0,0) if h in B else (0,*[int(h==a) for a in self.minor],0,0)
                    q=2*s*(h==g)+2*r
                    if h==e:
                        # One pair is split into u,2*t_e-u, never presumed equal.
                        types.extend((h,h,h));sizes.extend((1,1,1));vals.extend(((0,*[0]*n,1,0),(0,*[0]*n,0,1),tuple(2*x-int(i==n+2) for i,x in enumerate(v))))
                    else:
                        types.append(h);sizes.append(q+1);vals.append(v)
                ty=[];sz=[];vs=[]
                for h,m,v in zip(types,sizes,vals):
                    while m>5:ty.append(h);sz.append(5);vs.append(v);m-=5
                    ty.append(h);sz.append(m);vs.append(v)
                types,sizes,vals=tuple(ty),tuple(sz),tuple(vs)
                xs=tuple(x for x in product(*(range(m+1) for m in sizes)) if x<=tuple(m-k for m,k in zip(sizes,x)))
                assert not any(xs[0])
                forms=tuple(tuple(sum(k*v[j] for k,v in zip(x,vals)) for j in range(n+3)) for x in xs)
                for d,Q,degs in b.colopts(E,types,sizes):
                    mat=tuple(b.rowvec(sizes,degs,x) for x in xs)
                    self.options.append((s,Q,C,forms,mat,xs))
        self.options.sort(key=lambda o:(len(o[4][0]),o[0],o[1]))
    def solve_leaf(self,T,p):
        f=b.Field(p,((0,1),)*len(self.minor)+((),()))
        U=tuple(tuple(t)+(f.num(0),) for t in T)+(tuple(f.num(x) for x in [0]*len(T[0])+[1]),)
        stats=Counter();fail=[];ok=self.visit(U,f,{},stats,fail)
        return ok,stats,f.nums,fail
