#!/usr/bin/env python3
"""Exact diagnostics for the all-dimensional TNS edge-refinement theorem.

The proof is analytic (nonnegative homogeneous forms and finite fan
subdivision). This script independently constructs the prescribed refinements
and checks every sign-separation and radical-certificate operation over Z.
No external libraries, SDP, tolerances, or finite-degree truncation.
"""
from dataclasses import dataclass
from fractions import Fraction
from itertools import combinations
from math import gcd
from functools import reduce


def dot(a,b): return sum(x*y for x,y in zip(a,b))
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def scale(a,s): return tuple(s*x for x in a)
def unit(n,i): return tuple(int(i==j) for j in range(n))


def solve(rows, rhs):
    """Solve square system exactly; also return determinant."""
    n=len(rows)
    a=[[Fraction(x) for x in row]+[Fraction(y)] for row,y in zip(rows,rhs)]
    det=Fraction(1)
    for i in range(n):
        j=next(j for j in range(i,n) if a[j][i])
        if j!=i: a[i],a[j]=a[j],a[i];det=-det
        p=a[i][i];det*=p;a[i]=[x/p for x in a[i]]
        for j in range(n):
            if i!=j:
                c=a[j][i]
                a[j]=[x-c*y for x,y in zip(a[j],a[i])]
    return tuple(row[-1] for row in a),det


@dataclass(frozen=True)
class Fan:
    rays: tuple
    facets: tuple
    def edges(self):
        return set(e for f in self.facets for e in combinations(f,2))
    def star(self,a,b):
        a,b=sorted((a,b));assert (a,b) in self.edges()
        r=add(self.rays[a],self.rays[b]);m=len(self.rays)
        assert r not in self.rays
        fs=[]
        for f in self.facets:
            if a in f and b in f:
                fs.extend(tuple(sorted((set(f)-{x})|{m})) for x in (a,b))
            else:fs.append(f)
        assert len(fs)==len(set(fs))
        return Fan(self.rays+(r,),tuple(sorted(fs)))
    def smooth(self):
        n=len(self.rays[0]);assert all(len(f)==n for f in self.facets)
        for f in self.facets:
            _,det=solve([self.rays[i] for i in f],[0]*n)
            assert abs(det)==1


def normalized(a):
    if not any(a):return None
    assert all(int(x)==x for x in a)
    a=tuple(int(x) for x in a)
    g=reduce(gcd,map(abs,a));a=tuple(x//g for x in a)
    return a if next(x for x in a if x)>0 else scale(a,-1)


def pieces(fan,h):
    out=[]
    for f in fan.facets:
        m,d=solve([fan.rays[i] for i in f],[h[i] for i in f])
        assert abs(d)==1 and all(x.denominator==1 for x in m)
        out.append(tuple(map(int,m)))
    return tuple(out)


def convex_data(fan,h0):
    """Return convex support functions generating all original ray classes."""
    m=len(fan.rays);p0=pieces(fan,h0)
    for f,p in zip(fan.facets,p0):
        for j,u in enumerate(fan.rays):
            g=h0[j]-dot(p,u)
            assert g==0 if j in f else g>0
    hs=[(h0,p0)]
    mult=[]
    for i in range(m):
        h=unit(m,i);ps=pieces(fan,h);M=1
        for f,p,q in zip(fan.facets,p0,ps):
            for j,u in enumerate(fan.rays):
                g=h0[j]-dot(p,u);d=dot(q,u)-h[j]
                if j not in f:M=max(M,d//g+1)
                else:assert d==0
        H=add(h,scale(h0,M));P=pieces(fan,H)
        assert all(H[j]==max(dot(p,u) for p in P) for j,u in enumerate(fan.rays))
        hs.append((H,P));mult.append(M)
    return hs,mult


def crossing(fan,ell):
    v=[dot(ell,r) for r in fan.rays]
    return {e:tuple(sorted((abs(v[e[0]]),abs(v[e[1]])),reverse=True))
            for e in fan.edges() if v[e[0]]*v[e[1]]<0}


def refine(fan,forms):
    """Lexicographically maximal crossing edge; verify well-founded descent."""
    history=[];done=[];peak=0
    for ell in forms:
        bad=crossing(fan,ell)
        while bad:
            a,b=max(bad,key=lambda e:(bad[e],e));key=bad[a,b]
            new=fan.star(a,b);newbad=crossing(new,ell)
            assert (a,b) not in newbad
            # Existing edges other than ab are unchanged. Any new crossing
            # edge joins the new ray to a previously adjacent old ray.
            assert {e for e in bad if e!=(a,b)}<=newbad.keys()
            assert all(newbad[e]==bad[e] for e in bad if e!=(a,b))
            assert all(newbad[e]<key for e in newbad.keys()-bad.keys())
            for old in done:assert not crossing(new,old)
            history.append((a,b));fan=new;bad=newbad;peak=max(peak,len(bad))
        done.append(ell)
    return fan,history,peak


def pull(vec,history):
    v=list(vec)
    for a,b in history:v.append(v[a]+v[b])
    return tuple(v)


class RadicalCertificate:
    """Check radical deductions for arbitrary nonnegative power functional.

    This is not a positivity test for one form. Each operation is a universal
    rule proved in the manuscript: linear closure, and if (A-E)(B-E)=0
    with A,B radical then E radical (square-annihilation). A=max/min step
    is the special case E=(p-q)_+, A=p-q, B=0.
    """
    def __init__(self,fan):
        self.fan=fan;self.edges=fan.edges();self.known={tuple(0 for _ in fan.rays)}
        self.roots=0;self.linear_steps=0
    def linear(self,m):
        x=tuple(dot(m,u) for u in self.fan.rays);self.known.add(x);return x
    def combination(self,x,y,s=1,t=1):
        assert x in self.known and y in self.known
        z=add(scale(x,s),scale(y,t));self.known.add(z);self.linear_steps+=1;return z
    def zero_product(self,x,y):
        xs=[i for i,a in enumerate(x) if a];ys=[i for i,b in enumerate(y) if b]
        assert all(i!=j and tuple(sorted((i,j))) not in self.edges for i in xs for j in ys)
    def root(self,A,B,E):
        assert A in self.known and B in self.known
        self.zero_product(sub(A,E),sub(B,E))
        self.known.add(E);self.roots+=1;return E
    def maximum(self,p,q):
        d=self.combination(p,q,1,-1);zero=tuple(0 for _ in d)
        E=tuple(max(x,0) for x in d)
        self.root(d,zero,E)
        return self.combination(q,E)
    def prove_convex(self,ps):
        v=self.linear(ps[0])
        for m in ps[1:]:v=self.maximum(v,self.linear(m))
        assert v==tuple(max(dot(m,u) for m in ps) for u in self.fan.rays)
        return v
    def propagate(self,old,history):
        assert all(x in self.known for x in old)
        old=list(old)
        for j,(a,b) in enumerate(history):
            E=pull(unit(len(old)+1,len(old)),history[j+1:])
            assert len(E)==len(self.fan.rays)
            self.root(old[a],old[b],E)
            old[a]=self.combination(old[a],E,1,-1)
            old[b]=self.combination(old[b],E,1,-1)
            old.append(E)
        assert old==[unit(len(old),i) for i in range(len(old))]
        return old


def certify(fan,h0,name):
    fan.smooth();hs,Ms=convex_data(fan,h0)
    forms=sorted({n for _,ps in hs for p,q in combinations(ps,2)
                  if (n:=normalized(sub(p,q))) is not None})
    new,history,peak=refine(fan,forms);new.smooth()
    cert=RadicalCertificate(new)
    H0=cert.prove_convex(hs[0][1]);assert H0==pull(h0,history)
    old=[]
    for i,((h,ps),M) in enumerate(zip(hs[1:],Ms)):
        H=cert.prove_convex(ps);assert H==pull(h,history)
        x=cert.combination(H,H0,1,-M);assert x==pull(unit(len(fan.rays),i),history)
        old.append(x)
    cert.propagate(old,history)
    print(name,'hyperplanes',len(forms),'cuts',len(history),'rays',len(new.rays),
          'facets',len(new.facets),'max crossing count',peak,'square-root rules',cert.roots,
          'linear rules',cert.linear_steps,flush=True)
    return len(history),len(new.rays),len(new.facets),cert.roots


def simplex(n):
    return Fan((tuple(-1 for _ in range(n)),)+tuple(unit(n,i) for i in range(n)),
               tuple(combinations(range(n+1),n)))


def product(A,B):
    a,b=len(A.rays[0]),len(B.rays[0]);m=len(A.rays)
    return Fan(tuple(r+(0,)*b for r in A.rays)+tuple((0,)*a+r for r in B.rays),
               tuple(sorted(f+tuple(i+m for i in g) for f in A.facets for g in B.facets)))


def hirz(k):
    return Fan(((1,0),(0,1),(-1,k),(0,-1)),((0,1),(1,2),(2,3),(0,3)))


def minimal_simplex(n):
    """Check n-1 edge splits produce crosspolytope and triangular radicals."""
    fan=simplex(n);m=n+1
    history=[];a=0
    for b in range(1,n):
        history.append((a,b));fan=fan.star(a,b);a=m;m+=1
    assert len(fan.rays)==2*n and len(fan.facets)==2**n
    missing=set(combinations(range(2*n),2))-fan.edges()
    expected={tuple(sorted(e)) for e in history}|{(n,2*n-1)}
    assert missing==expected and len(missing)==n
    # The linear relation for coordinate i says x_i = x_0 + w_1+...+w_{i-1}.
    cert=RadicalCertificate(fan);z=unit(2*n,0);zero=(0,)*(2*n)
    for i in range(1,n+1):
        rel=cert.linear(unit(n,i-1));x=unit(2*n,i)
        assert rel==sub(x,z)
        if i==1:
            # (rel+E)(E)=x_1*x_0=0: root(-rel,0,E=x_0)
            cert.root(cert.combination(zero,rel,0,-1),zero,z)
        else:
            E=unit(2*n,n+i-1)
            # x_i=z+rel=z_old+E+rel; nonedge E*x_i=0.
            prev=sub(z,E);assert prev in cert.known
            A=cert.combination(prev,rel, -1,-1)
            cert.root(A,zero,E)
            assert cert.combination(prev,E)==z
        cert.combination(z,rel)
        if i<n:z=add(z,unit(2*n,n+i))
    assert all(unit(2*n,i) in cert.known for i in range(2*n))
    fan.smooth()
    print('minimal CP',n,'cuts',n-1,'rays',len(fan.rays),'facets',len(fan.facets),flush=True)


def main():
    for n in range(2,5):certify(simplex(n),(1,)*(n+1),f'CP{n}')
    for k in (-4,0,5):certify(hirz(k),(abs(k)+1,1,abs(k)+1,1),f'Hirzebruch({k})')
    A=product(simplex(1),simplex(2));certify(A,(1,)*len(A.rays),'CP1 x CP2')
    for n in range(2,7):minimal_simplex(n)


if __name__=='__main__':main()
