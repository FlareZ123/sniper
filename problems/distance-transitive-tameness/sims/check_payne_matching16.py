#!/usr/bin/env python3
"""Literal finite-field check for the Payne-derived GQ detour matching.
All coordinates are exact polynomial residues.  Tests are evidence for the
coordinate bridge, not a substitute for the all-field analytic Hall proof.
"""
from itertools import product
import random

class Field:
    def __init__(self,p,modulus):
        self.p=p;self.k=k=len(modulus)-1;self.n=q=p**k
        assert modulus[-1]==1
        self.vals=range(q); self.modulus=modulus
        digits=[tuple(a//p**i%p for i in range(k)) for a in self.vals]
        enc=lambda v:sum(a*p**i for i,a in enumerate(v))
        self.adds=[[enc([(a+b)%p for a,b in zip(u,v)]) for v in digits] for u in digits]
        self.negs=[enc([(-a)%p for a in u]) for u in digits]
        def mul(u,v):
            c=[0]*(2*k-1)
            for i,a in enumerate(u):
                for j,b in enumerate(v):c[i+j]=(c[i+j]+a*b)%p
            for i in range(2*k-2,k-1,-1):
                for j in range(k):c[i-k+j]=(c[i-k+j]-c[i]*modulus[j])%p
            return enc(c[:k])
        self.muls=[[mul(u,v) for v in digits] for u in digits]
        self.invs=[0]+[next(b for b in range(1,q) if self.muls[a][b]==1) for a in range(1,q)]
    def add(self,a,b):return self.adds[a][b]
    def neg(self,a):return self.negs[a]
    def sub(self,a,b):return self.add(a,self.neg(b))
    def mul(self,a,b):return self.muls[a][b]
    def div(self,a,b):assert b;return self.mul(a,self.invs[b])
    def det(self,a,b):return self.sub(self.mul(a[0],b[1]),self.mul(a[1],b[0]))
    def adj(self,a,b):return a!=b and (a[:2]==b[:2] or self.sub(b[2],a[2])==self.det(a,b))
    def points(self,p,d):
        if d is None:return [(p[0],p[1],t) for t in self.vals]
        d=(*d,self.det(p,d))
        return [tuple(self.add(a,self.mul(t,b)) for a,b in zip(p,d)) for t in self.vals]
    def project(self,p,line):
        a=[v for v in line if self.adj(p,v)]
        assert len(a)==1,(p,line,a)
        return a[0]


def check(F,limit=None):
    q=F.n;add,neg,sub,mul,div=F.add,F.neg,F.sub,F.mul,F.div
    p=neg(1); two=add(1,1); P=(0,0,0)
    S=set(F.vals)-{0,p}; directions=[None,(0,1)]+[(1,t) for t in F.vals]
    configs=[(z,w) for z,w in product(range(1,q),repeat=2) if z!=p and w not in [1,z,add(z,1)]]
    random.Random(1601+q).shuffle(configs)
    if limit is not None: configs=configs[:limit]
    detours=0; special=0; generic=0; singular=0; commutator=0; fullmatch=0
    for z,w in configs:
        x,y=(1,0,z),(0,1,w); c=(w,neg(z),0); D=sub(w,z); E=sub(D,1); K=mul(z,w)
        h=div(p,w); d=div(sub(1,w),K); b=div(1,K); h2=div(neg(add(z,1)),w); hi=div(neg(D),w)
        c0=div(1,z); c1=div(neg(sub(w,1)),z); ci=div(D,z)
        # Free block coordinates r=t/(1-t), t=r/(1+r).
        def free(base,r):
            t=div(r,add(1,r))
            return tuple(add(a,mul(t,sub(bb,a))) for a,bb in zip(base,c))
        X={r:free(x,r) for r in S}; Y={r:free(y,r) for r in S}; revY={v:r for r,v in Y.items()}
        Lh=[x,c,*X.values()]; Mh=[y,c,*Y.values()]
        assert len(set(Lh))==q==len(set(Mh))
        assert all(not F.adj(P,v) for v in X.values()) and all(not F.adj(P,v) for v in Y.values())
        assert F.adj(P,c)
        PL=[F.points(P,direction) for direction in directions]
        def blocks(base,other):
            out={}
            for direction in directions:
                L=F.points(base,direction)
                e=F.project(P,L); v=F.project(other,L)
                j=next(j for j,pp in enumerate(PL) if e in pp)
                assert j not in out;out[j]=L,e,v
            return out
        L,R=blocks(x,y),blocks(y,x)
        hs=[j for j in L if L[j][1]==L[j][2]]
        assert len(hs)==1 and R[hs[0]][1]==R[hs[0]][2]==c==L[hs[0]][1]
        def swap(r,a,bb):return bb if r==a else a if r==bb else r
        def patched_inv(a,r):
            # r -> a/r on P^1, with p=-1 removed (and 0,inf excluded).
            q0=neg(a)
            return q0 if r==q0 else div(a,r)
        def G(r):return patched_inv(neg(b),r)
        def checkmap(j,formula,hole,out):
            nonlocal detours
            l,e,_=L[j];m,dd,_=R[j]
            f={};omitted=[]
            for r,xx in X.items():
                rr=F.project(xx,m);ll=F.project(rr,l); yy=F.project(ll,Mh)
                assert yy in revY
                s=revY[yy];assert s==formula(r),(q,z,w,j,r,s,formula(r))
                f[r]=s
                if rr==dd:
                    assert ll==e;omitted.append(r)
                else:
                    assert ll!=e
                    assert not F.adj(P,rr) and not F.adj(P,ll)
                detours+=1
            assert omitted==[hole] and f[hole]==out and set(f.values())==S
            return f,hole
        maps=[];genmaps=[]
        for j in L:
            if j==hs[0]:continue
            direction=directions[j]
            if direction is None:
                # m1 inverse(inf)=h, m2*m1 inverse(inf)=hi,
                # extended G_inf inverse(p)=D/K.
                bi=mul(D,b)
                def formula(r):
                    r=swap(r,p,h);r=swap(r,h,hi);r=swap(r,hi,bi)
                    return div(neg(mul(D,b)),r)
                maps.append(checkmap(j,formula,hi,ci));special+=1
            elif direction==(1,0):
                maps.append(checkmap(j,lambda r:patched_inv(div(sub(w,1),K),r),h,c1));special+=1
            elif direction==(0,1):
                maps.append(checkmap(j,lambda r:patched_inv(div(neg(add(z,1)),K),r),h2,c0));special+=1
            else:
                a=L[j][1][0]
                assert a not in [0,w]
                A=div(sub(div(mul(a,E),mul(z,sub(w,a))),1),w)
                # Projective ratio infinity represented by None.
                v=sub(mul(K,A),1);J=div(1,v) if v else None
                def formula(r):
                    r=swap(r,p,A);r=swap(r,A,J);r=swap(r,J,b)
                    assert r not in [None,0]
                    return div(neg(b),r)
                entry=checkmap(j,formula,h,c0);maps.append(entry);genmaps.append((A,entry[0]));generic+=1
        assert len(maps)==q+1 and len(genmaps)==q-2
        assert set(A for A,_ in genmaps)==set(F.vals)-{h,d}
        assert any(A==0 and f=={r:G(r) for r in S} for A,f in genmaps)
        if K!=p:
            # Literal check of the big-component argument (including all
            # patch exceptions), before the purely algebraic Hall proof.
            for A,f in genmaps:
                if A in S-{h,d,b}:
                    assert G(f[A])==b
            if h2==hi==d:
                assert z==1 and w==add(two,1)
                if d in S and d==G(d):
                    assert F.p==7 and any(A==1 and G(f[d])==1 for A,f in genmaps)
                singular+=1
        else:
            commutator+=1
        graph={r:{f[r] for f,hole in maps if r!=hole} for r in S};match={}
        def augment(r,seen):
            for s in graph[r]-seen:
                seen.add(s)
                if s not in match or augment(match[s],seen):match[s]=r;return True
            return False
        assert all(augment(r,set()) for r in S),(q,z,w,graph)
        fullmatch+=1
    print(f'GF({q}): {len(configs)} configurations, {detours} literal detours, {generic} generic maps, {special} special maps, {commutator} K=-1, {singular} simultaneous exceptional holes, {fullmatch} perfect matchings PASS',flush=True)
    return len(configs),detours,generic,special,commutator,singular,fullmatch

if __name__=='__main__':
    # Prime fields and explicit irreducible extension polynomials.
    configs=[(p,[0,1],None) for p in (3,5,7,11,13,17,19,23)] + [(p,[0,1],80) for p in (29,31)]
    configs += [(2,[1,1,1],None),(2,[1,1,0,1],None),(3,[1,0,1],None),(2,[1,1,0,0,1],None),(5,[2,0,1],80),(3,[1,2,0,1],80),(2,[1,0,1,0,0,1],80)]
    total=[0]*7
    import sys
    if len(sys.argv)>1:
        selected=set(map(int,sys.argv[1:])); configs=[(p,m,k) for p,m,k in configs if p**(len(m)-1) in selected]
    for p,m,k in configs:
        for i,v in enumerate(check(Field(p,m),k)):total[i]+=v
    print('TOTAL:',total,'PASS')
