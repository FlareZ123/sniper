#!/usr/bin/env python3
"""Exact diagnostics for integer-unit-width rank hardness (A146).
The finite sample is not a proof of the reduction. Prime sampling here is a
fast checked diagnostic; the manuscript gives deterministic polynomial-time
conditional expectation. A separate small case exercises that algorithm.
"""
from fractions import Fraction as F
from dataclasses import dataclass
from itertools import product, combinations
from math import lcm, prod
import argparse
import json
import random

@dataclass(frozen=True)
class Value:
    b: F
    a: F
    approx: bool

class Arithmetic:
    def __init__(self):
        self.v = []
        self.const = []
        self.gates = []
    def new(self, b, a=None, approx=False):
        b = F(b)
        a = b if a is None else F(a)
        assert F(1,2) <= b <= 16 and F(1,2) <= a <= 16
        assert approx or a == b
        self.v.append(Value(b,a,approx))
        return len(self.v)-1
    def fixed(self,c):
        i=self.new(c)
        self.const.append((i,F(c)))
        return i
    def gate(self,op,x,y,z=None):
        vx,vy=self.v[x],self.v[y]
        b=vx.b+vy.b if op=="+" else vx.b*vy.b
        a=vx.a+vy.a if op=="+" else vx.a*vy.a
        if z is None:
            z=self.new(b,a,vx.approx or vy.approx)
        assert self.v[z].a==a
        if op=="*":
            assert self.v[z].b==b
        self.gates.append((op,x,y,z))
        return z

def sample(s):
    """Use a bounded-occurrence positive circuit, with a genuine epsilon chain.
    Fresh fixed-one constants keep observation-column degrees small. Repeated
    operands in a gate are allowed; final column degrees are checked."""
    A=Arithmetic()
    ep=F(1,1<<(1<<s))
    e=A.fixed(F(3,2))
    for k in range(s):
        p=A.gate("*",e,e)
        t=A.gate("+",e,e)
        l=A.gate("+",p,A.fixed(2))
        en=A.new(1+(A.v[e].a-1)**2)
        A.gate("+",en,t,l)
        e=en
    assert A.v[e].a==1+ep
    f=A.new(1,1+ep,True)
    ss=A.new(2,2+ep,True)
    A.gate("+",e,A.fixed(1),ss)
    A.gate("+",f,A.fixed(1),ss)
    def enc(x): return A.new(1,1+ep*F(x),True)
    # Both signs, repeated factors, a shared output, and a raw constant.
    x,y,z=enc(F(-1,2)),enc(F(3,2)),enc(F(-3,4))
    one,half,two=enc(1),enc(F(1,2)),enc(2)
    a=A.gate("+",x,y)
    A.gate("+",one,A.fixed(1),a)
    # For encoded addition the shared output is X+Y=Z+1.
    # x+y=1, so a is indeed 2+eps.
    for u,c in [(one,1),(half,F(1,2)),(two,2)]:
        if c==1:
            q=A.gate("+",u,A.fixed(1))
            A.gate("+",f,A.fixed(1),q)
        elif c==F(1,2):
            q=A.gate("+",u,u)
            A.gate("+",f,A.fixed(1),q)
        else:
            q=A.gate("+",u,A.fixed(1))
            A.gate("+",f,f,q)
    def mul(i,j,k):
        p=A.gate("*",i,j)
        q=A.gate("+",p,f)
        h=A.gate("+",q,k)
        v=A.gate("*",f,k)
        r=A.gate("+",i,j)
        A.gate("+",r,v,h)
    mul(x,y,z)
    q=enc(F(1,4))
    mul(x,x,q)
    for v in A.v:
        assert abs(v.a-v.b)<=20*ep
    return A,ep

@dataclass(frozen=True)
class Vec:
    b: tuple
    a: tuple
    approx: bool
    label: str

def dot(a,b):
    return sum((x*y for x,y in zip(a,b) if x and y),F(0))

def basis_duals(u,k,r):
    if k is None:
        return [tuple(F(i==j) for i in range(r)) for j in range(r)]
    e=[F(0)]*r
    e[k]=1/u[k]
    out=[tuple(e)]
    for j in range(r):
        if j==k: continue
        a=[F(0)]*r
        a[j]=F(1); a[k]=-u[j]/u[k]
        out.append(tuple(a))
    return out

class Matrix:
    def __init__(self,A,r):
        self.A=A; self.r=r; self.rows=[]; self.cols=[]; self.obs={}
        self.bases=[]; self.private=[]
        for k in range(r):
            u=tuple(F(k==i) for i in range(r))
            self.rows.append(Vec(u,u,False,"anchor"))
            self.cols.append(Vec(u,u,False,"anchor"))
        for i,j in product(range(r),repeat=2):
            self.observe(i,j,F(i==j))
        slopes=[]
        qlist=[F(1) for v in A.v]
        for op,x,y,z in A.gates:
            qlist.append(A.v[y].b/A.v[x if op=="+" else z].b)
        l=len(qlist); self.delta=F(1,128*(4*l+1))
        gauges=[]
        for q in qlist:
            assert F(1,32)<=q<=32
            for k in range(4*l+2):
                g=1+F(k,4*l+1)
                h=q*g
                if all(abs(h-v)>=self.delta for v in slopes):
                    slopes.append(h); gauges.append(g); break
            else:
                raise AssertionError("gauge grid exhausted")
        self.min_slope_gap=min((abs(x-y) for x,y in combinations(slopes,2)),default=F(1))
        self.vdata=[]
        for i,v in enumerate(A.v):
            b,a=v.b,v.a; g=gauges[i]; p=v.approx
            d=self.row((g,-1),(g,-1),False,"d")
            u=self.row((1/b,0),(1/a,0),p,"U")
            w=self.row((0,1/b),(0,1/a),p,"V")
            D=self.col((b,g*b),(a,g*a),p,"D")
            P=self.col((b,0),(a,0),p,"P")
            Q=self.col((0,b),(0,a),p,"Q")
            self.core(d,0,g); self.core(d,1,-1)
            self.core(u,1,0); self.core(w,0,0)
            self.core(1,P,0); self.core(0,Q,0)
            for ii,jj,val in [(d,D,0),(u,D,1),(w,D,g),(u,P,1),(w,Q,1)]:
                self.core(ii,jj,val)
            self.vdata.append((u,w,P,Q))
        for i,c in A.const:
            self.core(0,self.vdata[i][2],c)
        for k,(op,x,y,z) in enumerate(A.gates):
            vx,vy,vz=A.v[x],A.v[y],A.v[z]
            ux,_,px,_=self.vdata[x]
            _,wy,_,_=self.vdata[y]
            uz,_,pz,qz=self.vdata[z]
            t=gauges[len(A.v)+k]
            if op=="+":
                j=self.col((vx.b,t*vy.b),(vx.a,t*vy.a),vx.approx or vy.approx,"add-A")
                i=self.row((1/vz.b,1/(t*vz.b)),(1/vz.a,1/(t*vz.a)),vz.approx,"add-B")
                for ii,jj,val in [(ux,j,1),(wy,j,t),(i,pz,1),(i,qz,1/t),(i,j,1)]:
                    self.core(ii,jj,val)
            else:
                assert vz.b==vx.b*vy.b
                j=self.col((vz.b,t*vy.b),(vz.a,t*vy.a),vz.approx or vy.approx,"mul-A")
                i=self.row((1/vx.b,-1/t),(1/vx.a,-1/t),vx.approx,"mul-B")
                for ii,jj,val in [(uz,j,1),(wy,j,t),(i,px,1),(i,1,-1/t),(i,j,0)]:
                    self.core(ii,jj,val)
        self.original_rows=len(self.rows)
        for j,c in enumerate(self.cols):
            if j<r:
                k=None; B=list(range(r))
            else:
                k=next(i for i,v in enumerate(c.b) if v>=F(1,256))
                B=[j]+[i for i in range(r) if i!=k]
                assert c.a[k]>=F(1,256)
                assert sum(c.b)<=F(1,2) and sum(c.a)<=F(1,2)
            self.bases.append(B)
            eb=basis_duals(c.b,k,r); ea=basis_duals(c.a,k,r)
            fb=tuple(sum(x[i] for x in eb) for i in range(r))
            fa=tuple(sum(x[i] for x in ea) for i in range(r))
            for f in (fb,fa):
                assert all(1<=x<=256 for x in f)
            start=len(self.rows)
            for t in range(r):
                vb=tuple(512*fb[i]+eb[t][i] for i in range(r))
                va=tuple(512*fa[i]+ea[t][i] for i in range(r))
                assert min(vb+va)>0
                i=len(self.rows); self.rows.append(Vec(vb,va,c.approx,"private"))
                for h,jj in enumerate(B):
                    self.observe(i,jj,512+int(t==h))
            vb=tuple(sum(self.rows[start+t].b[i] for t in range(r)) for i in range(r))
            va=tuple(sum(self.rows[start+t].a[i] for t in range(r)) for i in range(r))
            i=len(self.rows); self.rows.append(Vec(vb,va,c.approx,"last"))
            for jj in B: self.observe(i,jj,512*r+1)
            self.private.append((start,i))
    def pad(self,x): return tuple(map(F,x))+(F(0),)*(self.r-2)
    def row(self,b,a,p,label):
        i=len(self.rows); self.rows.append(Vec(self.pad(b),self.pad(a),p,label))
        for j in range(2,self.r): self.observe(i,j,0)
        return i
    def col(self,b,a,p,label):
        j=len(self.cols)
        b=tuple(v/128 for v in self.pad(b)); a=tuple(v/128 for v in self.pad(a))
        self.cols.append(Vec(b,a,p,label))
        for i in range(2,self.r): self.observe(i,j,0)
        return j
    def observe(self,i,j,v):
        v=F(v)
        if (i,j) in self.obs: assert self.obs[i,j]==v
        self.obs[i,j]=v
    def core(self,i,j,v): self.observe(i,j,F(v)/(128 if j>=self.r else 1))

def prime(n):
    if n<2:return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n%p==0:return n==p
    assert n<1<<64
    d=n-1;s=0
    while d%2==0:d//=2;s+=1
    for a in (2,325,9375,28178,450775,9780504,1795265022):
        a%=n
        if not a:continue
        x=pow(a,d,n)
        if x in (1,n-1):continue
        for _ in range(s-1):
            x=x*x%n
            if x==n-1:break
        else:return False
    return True

def prime_pool(B,count):
    p=max(B+1,3)|1; out=[]
    while len(out)<count:
        if prime(p):out.append(p)
        p+=2
    return out

def dist_grid(n,d,BP):
    _,rem=divmod(n,d)
    return 4*BP*min(rem,d-rem)>=d

def exact_solve(A,b):
    A=[list(map(F,row))+[F(x)] for row,x in zip(A,b)]
    n=len(A)
    for k in range(n):
        t=next(i for i in range(k,n) if A[i][k])
        A[k],A[t]=A[t],A[k]; v=A[k][k]
        A[k]=[x/v for x in A[k]]
        for i in range(n):
            if i==k:continue
            v=A[i][k]; A[i]=[x-v*y for x,y in zip(A[i],A[k])]
    return [row[-1] for row in A]

def check_private_perturbation(r):
    rng=random.Random(146+r); w=F(1,64*r)
    # Exact inverse positivity at many signed boundary/interior perturbations.
    for trial in range(100):
        P=[[F(512+(i==j))+w*rng.choice((-1,0,1)) for j in range(r)] for i in range(r)]
        v=[F(512*r+1)+w*rng.choice((-1,0,1)) for i in range(r)]
        h=exact_solve(list(zip(*P)),v)
        assert min(h)>0 and max(abs(x-1) for x in h)<F(1,2)
    return 100

def conditional_small():
    """Exact conditional expectation on nontrivial sparse prime events."""
    ps=prime_pool(100,31); rows=4; scopes=[]
    for i,j in combinations(range(rows),2):
        scopes.append(((i,j),lambda a:a[0]==a[1]))
    # X=beta*product of observed primes; fixed beta generates some bad events.
    for i,S,b in [(2,(0,1),F(ps[0],ps[1])),(3,(0,2),F(ps[2],ps[3])),(1,(2,),F(ps[4],ps[5]))]:
        def bad(a,b=b):
            v=b*prod(a[1:])/a[0]
            return not dist_grid(v.numerator,v.denominator,100*ps[-1])
        scopes.append(((i,)+S,bad))
    def expected(fixed):
        out=F(0)
        for scope,pred in scopes:
            opts=[(fixed[i],) if i in fixed else ps for i in scope]
            out+=F(sum(pred(a) for a in product(*opts)),prod(map(len,opts)))
        return out
    fixed={}; start=expected(fixed)
    assert 0<start<1
    for i in range(rows):
        before=expected(fixed)
        candidates=[(expected(dict(fixed,**{} ) | {i:p}),p) for p in ps]
        score,p=min(candidates)
        assert score<=before
        fixed[i]=p
    assert expected(fixed)==0
    return {"initial_expected":str(start),"chosen":list(fixed.values()),"violations":0}

def check(r,s):
    A,ep=sample(s); M=Matrix(A,r)
    R,C=len(M.rows),len(M.cols); N=R+C
    K=10**12*r**3
    assert M.min_slope_gap>=M.delta
    # Uniform coordinate errors; then the entry error bound follows by products.
    for v in M.rows:
        assert max(abs(x-y) for x,y in zip(v.b,v.a))<=4*10**7*r*r*ep
        assert max(map(abs,v.b+v.a))<=2*10**5*r
        if not v.approx:assert v.b==v.a
    for v in M.cols:
        assert max(abs(x-y) for x,y in zip(v.b,v.a))<=ep
        assert max(map(abs,v.b+v.a))<=1
        if not v.approx:assert v.b==v.a
    S=[[] for _ in M.cols]
    for (i,j),b in M.obs.items():
        assert dot(M.rows[i].a,M.cols[j].a)==b,("obs",i,j)
        S[j].append(i)
    assert max(map(len,S[r:]))<=2*r+12
    active=[]; structural=exact=0
    B=max(64*r,4*10**6*N,2)
    mm=B
    D=lcm(*(x.denominator for x in M.obs.values()))
    B=max(B,max(x.denominator for x in M.obs.values()))
    for i,u in enumerate(M.rows):
        for j,v in enumerate(M.cols):
            if (i,j) in M.obs:continue
            if not (u.approx or v.approx):
                exact+=1; continue
            b=dot(u.b,v.b)
            if not b:
                # The only zero starred approximate entries are structural.
                assert all(not(x*y) for x,y in zip(u.b,v.b))
                assert all(not(x*y) for x,y in zip(u.a,v.a))
                structural+=1;continue
            assert abs(b)>=F(1,10**6*N),("star lower",i,j)
            assert abs(b)<=10**6*r*r
            if j<r:B=max(B,abs(b.numerator),b.denominator)
            active.append((i,j,b))
    ps=prime_pool(B,2*R+97); P=ps[-1]
    if not K*ep*mm*D*P**R<F(1,8*B*P):
        return {"rank":r,"s":s,"needs_larger_s":True,"rows":R,"cols":C,"required_bits":(8*B*P*K*mm*D*P**R).bit_length()}
    rng=random.Random(1460+r)
    for attempt in range(1,9):
        pp=rng.sample(ps,R)
        cs=[mm*D*prod(pp[i] for i in u) for u in S]
        margins=True
        for i,j,b in active:
            n=b.numerator*cs[j]; d=b.denominator*pp[i]
            if not dist_grid(n,d,B*P):
                margins=False; break
        if margins:break
    else:raise AssertionError("diagnostic prime assignments missed grid")
    # Explicit integer observations and both unit intervals; rank preservation
    # follows from the actual factors and duplicate columns.
    for (i,j),v in M.obs.items():
        a=v*cs[j]/pp[i]
        assert a.denominator==1 and F(cs[j],pp[i])>=mm
        q=int(a)
        start,last=M.private[j]
        plus,minus=(q-1,q) if start<=i<last else (q,q-1)
        assert max(plus,minus)==q==min(plus+1,minus+1)
    # Full margin check above certifies every active star using the uniform
    # analytic entry error; independently replay a deterministic dot sample.
    checked=0
    for k,(i,j,b) in enumerate(active):
        if k%max(1,len(active)//160)!=0:continue
        n=b.numerator*cs[j]; d=b.denominator*pp[i]
        floor=n//d
        actual=dot(M.rows[i].a,M.cols[j].a)*cs[j]/pp[i]
        assert floor<=actual<=floor+1
        checked+=1
    return {"rank":r,"s":s,"rows":R,"predup_cols":C,
        "observations":len(M.obs),"max_nonanchor_degree":max(map(len,S[r:])),
        "active_star_margins":len(active),"structural_zero_stars":structural,
        "exact_exact_stars":exact,"sample_actual_dots":checked,
        "prime_attempt":attempt,"max_prime":P,"max_scale_bits":max(cs).bit_length(),
        "epsilon_exponent":1<<s,"private_perturbations":check_private_perturbation(r)}

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--rank",type=int,action="append")
    p.add_argument("--start-s",type=int,default=16)
    a=p.parse_args()
    print(json.dumps({"conditional_expectation":conditional_small()}),flush=True)
    for r in a.rank or [2,3]:
        for s in range(a.start_s,19):
            result=check(r,s)
            print(json.dumps(result),flush=True)
            if not result.get("needs_larger_s"):break
        else:raise AssertionError("s bound diagnostic")
    print("PASS integer unit grid exact diagnostics",flush=True)
