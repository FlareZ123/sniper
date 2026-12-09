#!/usr/bin/env python3
"""Symbolic all-fixed-defect algorithm via triangular exponential-polynomial continuations.
A state at order m is represented by zeros-before-highs a_1,...,a_r.
Each term is a polynomial over Q(y) times c**a_i (i=0: no exponential).
"""
from collections import defaultdict
from functools import lru_cache
from math import comb
import sympy as S
from sympy.polys.rings import ring
from sympy.polys.domains import QQ

class Solver:
    def __init__(self,D):
        self.D=D
        self.F=QQ.frac_field('y')
        self.y=self.F.gens[0]; self.c=1+self.y; self.z=self.y/self.c**2
        self.R,*gens=ring('m '+ ' '.join('a'+str(i) for i in range(1,D+2))+' v',self.F)
        self.m=gens[0]; self.a=[None]+gens[1:-1]; self.v=gens[-1]; self.vi=D+2
        self.zero=self.R.zero; self.one=self.R.one
    def clean(self,f): return {i:p for i,p in f.items() if p}
    def add(self,*fs):
        out=defaultdict(lambda:self.zero)
        for f in fs:
            for i,p in f.items(): out[i]+=p
        return self.clean(out)
    def scale(self,f,b): return self.clean({i:p*b for i,p in f.items()})
    def sub(self,p,subs):
        return p.compose(list(subs.items())) if p else p
    @lru_cache(None)
    def Q(self,p):
        c,v=self.c,self.v
        q=c/self.y*v**p
        for k in range(p-1,-1,-1):
            err=q-q.compose(v,v-1)/c-v**p
            e=err.coeff_wrt(v,k)
            if e: q-=e*c/self.y*v**k
        assert not(q-q.compose(v,v-1)/c-v**p)
        return q
    @lru_cache(None)
    def P(self,p):
        v=self.v
        q=v**(p+1)/self.F(p+1)
        for k in range(p-1,-1,-1):
            e=(q-q.compose(v,v-1)-v**p).coeff_wrt(v,k)
            if e: q-=e*v**(k+1)/self.F(k+1)
        assert not(q-q.compose(v,v-1)-v**p)
        return q
    def moments(self,p,expo,lo,hi):
        # lo/hi each (index, integer offset), index=0 is constant.
        v=self.v
        out=defaultdict(lambda:self.zero)
        for k in range(p.degree(v)+1 if p else 0):
            pp=p.coeff_wrt(v,k)
            if not pp: continue
            for s,(i,offset) in [(1,hi),(-1,(lo[0],lo[1]-1))]:
                b=(self.a[i] if i else self.zero)+offset
                q=self.Q(k) if expo else self.P(k)
                q=q.compose(v,b)
                if expo: out[i]+=s*pp*q*self.c**offset
                else: out[0]+=s*pp*q
        return self.clean(out)
    def A(self,f,r):
        subs={self.m:self.m+1,self.a[1]:self.v}
        subs.update({self.a[j]:self.a[j-1]+1 for j in range(2,r+1)})
        out={}
        for i,p in f.items():
            q=self.sub(p,subs)
            g=self.moments(q,i==1,(0,1),(1,1))
            if i>=2: g={i-1:g.get(0,self.zero)*self.c}
            out=self.add(out,g)
        return out
    def B(self,f,r):
        # Term c^a_i P(m,a_1,...,a_i) needs only i+1 old highs.
        out={}
        for i,p in f.items():
            assert i>=1 and all(not any(e[i+1:]) for e in p)
            for k in range(1,i+1):
                coords=[]
                for j in range(1,i+1):
                    if j<k: coords.append((j+1,1))
                    elif j in (k,k+1): coords.append((-1,0))
                    else: coords.append((j-1,1))
                subs={self.m:self.m+1}
                subs.update({self.a[j]:(self.v if h==-1 else self.a[h])+e for j,(h,e) in enumerate(coords,1)})
                q=self.sub(p,subs)
                e,b=coords[i-1]
                g=self.moments(q,e==-1,(k,1),(k+1,1))
                if e>0: g={e:g.get(0,self.zero)*self.c**b}
                out=self.add(out,g)
            subs={self.m:self.m+1}
            subs.update({self.a[j]:self.a[j+1]+1 for j in range(1,i+1)})
            mult=2*self.m-self.a[i+1]-i
            out=self.add(out,{i+1:self.sub(p,subs)*mult*self.c})
        return out
    @lru_cache(None)
    def Rj(self,j,expo):
        a=self.a[1]; c=self.c; y=self.y; z=self.z
        def binpol(k):
            p=self.one
            for i in range(k): p=p*(a-i)/self.F(i+1)
            return p
        b=c if expo else self.F.one
        den=[b-1-z*b*b,b-2*z*b*b,-z*b*b]
        N=[]
        shift=int(expo)
        for k in range(j+1+shift):
            p=(b-1)*binpol(k)+(b*binpol(k-1) if k else self.zero)
            g={1 if expo else 0:p}
            if k<=1: g=self.add(g,{1:self.one*(-z*b*c)})
            N.append(g)
        if expo:
            assert not den[0] and not N[0]; den=den[1:]; N=N[1:]
        else: assert den[0]
        T=[]
        for k in range(j+1):
            g=N[k]
            for i in range(1,min(k+1,len(den))): g=self.add(g,self.scale(T[k-i],-den[i]))
            T.append(self.scale(g,1/den[0]))
        from sympy.functions.combinatorial.numbers import stirling
        from math import factorial
        return self.add(*(self.scale(T[k],int(stirling(j,k,kind=2))*factorial(k)) for k in range(j+1)))
    def Dz(self,f):
        y,c=self.y,self.c
        out={}
        for i,p in f.items():
            q=self.R.from_dict({k:coef.diff(y) for k,coef in p.items()})
            if i: q+=p*self.a[i]/c
            out[i]=q*y*c/(1-y)
        return self.clean(out)
    @lru_cache(None)
    def Rjl(self,j,l,expo):
        if not l: return self.Rj(j,expo)
        g=self.Dz(self.Rjl(j,l-1,expo))
        if expo:g=self.add(g,self.scale(self.Rjl(j+1,l-1,expo),-self.y/(1-self.y)))
        return g
    def one_resolvent(self,f):
        out={}
        for i,p in f.items():
            assert i in (0,1)
            for powers,coef in p.items():
                m,j,*other=powers
                assert not any(other)
                for l in range(m+1):
                    out=self.add(out,self.scale(self.Rjl(j,l,bool(i)),coef*comb(m,l)*self.m**(m-l)))
        return out
    def resolvent(self,f,r):
        out={}
        for i,p in f.items():
            assert i>=1
            assert all(not any(e[i+1:]) for e in p)
            term={i:p}
            for k in range(i-1):
                out=self.add(out,self.scale(term,self.z**k))
                term=self.A(term,i-k)
            out=self.add(out,self.scale(self.one_resolvent(term),self.z**(i-1)))
        return out
    def K(self):
        K=[{1:self.one*self.c}]
        for j in range(1,self.D+1):
            f=self.B(K[-1],j)
            print('B',j,[(i,len(p)) for i,p in f.items()],flush=True)
            K.append(self.scale(self.resolvent(f,j+1),self.z))
            print('K',j,[(i,len(p)) for i,p in K[-1].items()],flush=True)
        return K
    def evaluate(self,f,m,hs):
        vals=[self.F(m)]+[self.F(h-i) for i,h in enumerate(hs,1)]
        vals += [self.F.zero]*(self.R.ngens-len(vals))
        out=self.F.zero
        for i,p in f.items():
            q=self.F.zero
            for powers,c in p.items():
                for x,k in zip(vals,powers):
                    if k: c*=x**k
                q+=c
            out+=q*(self.c**(hs[i-1]-i) if i else 1)
        return out
    def GF(self,K):
        states={(0,()):1}; m0=self.D+1
        for m in range(m0):
            nxt=defaultdict(int)
            for (b,hs),v in states.items():
                h=hs[0] if hs else 2*m+1
                for g in range(h):nxt[b,(g+2,)+tuple(p+2 for p in hs)]+=v
                if b<self.D:
                    for g in range(h,2*m+1):nxt[b+1,tuple(sorted([g+1,g+2]+[p+2 if p>g else p for p in hs[1:]]))]+=v
            states=nxt
        out=self.F.zero
        groups=defaultdict(int)
        for (b,hs),v in states.items():groups[b,hs[:self.D-b+1]]+=v
        for (b,hs),v in groups.items():
            out+=v*self.evaluate(K[self.D-b],m0,hs)
        return out*self.z**m0

if __name__=='__main__':
    import sys,time
    D=int(sys.argv[1]) if len(sys.argv)>1 else 2
    t=time.time();s=Solver(D); K=s.K(); print('K time',time.time()-t,flush=True)
    f=s.GF(K);print('GF',S.factor(f.as_expr()),flush=True);print('time',time.time()-t,flush=True)
    d=S.symbols('d'); y=S.Symbol('y'); print('D form',S.expand(S.cancel(f.as_expr().subs(y,(1-d)/(1+d)))),flush=True)
