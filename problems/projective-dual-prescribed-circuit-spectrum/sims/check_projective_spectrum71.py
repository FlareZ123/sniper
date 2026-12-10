#!/usr/bin/env python3
"""Independent exact census and extremizer replay for A71 projective/affine formulas.
Prime fields and binary fields F4,F8; general finite-field proofs are analytic.
"""
from itertools import product, combinations
from math import gcd
from functools import reduce
from random import Random

class Field:
    def __init__(self,q):
        self.q=q
        self.poly={4:0b111,8:0b1011}.get(q)
        self.p=2 if self.poly else q
    def add(self,a,b): return a^b if self.poly else (a+b)%self.q
    def mul(self,a,b):
        if not self.poly: return a*b%self.q
        z=0
        while b:
            if b&1: z^=a
            a<<=1
            if a&self.q: a^=self.poly
            b>>=1
        return z
    def dot(self,u,v):
        z=0
        for a,b in zip(u,v): z=self.add(z,self.mul(a,b))
        return z
    def reps(self,r):
        return [(0,)*i+(1,)+z for i in range(r) for z in product(range(self.q),repeat=r-i-1)]
    def vectors(self,r): return list(product(range(self.q),repeat=r))

def params(q,r):
    k=q**(r-1); N=(q**r-1)//(q-1); L=(k-1)//(q-1)
    return k,N,L

def projective_bounds(q,r):
    k,N,L=params(q,r)
    if r==2: lab=2*N-1
    else: lab=N+(L+1+N*(k-2))//q
    if q%2:
        unordered=N+(N*(k//q)-(r%2))//2
        return lab,unordered,2*lab,2*unordered
    if r==2:
        unordered=N+(N-1)//2
        return lab,unordered,3*N-2,2*N-1
    unordered=N+(N-1)*k//(2*q)-(1 if q==2 and r>=4 else 0)
    return lab,unordered,max(lab,3*N-2),unordered

def projective(q,r,exhaustive,random_checks=64):
    f=Field(q); k,N,L=params(q,r); reps=f.reps(r)
    assert len(reps)==N
    full=(1<<N)-1
    zeros=[sum(1<<j for j,u in enumerate(reps) if f.dot(u,v)==0) for v in reps]
    assert all(z.bit_count()==L for z in zeros)
    assert all((zeros[i]&zeros[j]).bit_count()==(k//q-1)//(q-1) for i in range(N) for j in range(i))
    def calc(mask,detail=False):
        s=mask.bit_count(); hs=[s-q*(z&mask).bit_count() for z in zeros]; a=min(hs); M=max(hs)
        g=reduce(gcd,(h-a for h in hs),k); assert g>=q and M-a<=k
        x=[1+(h-a)//g for h in hs]; y=[1+(M-h)//g for h in hs]
        if q%2: xe=[2*z for z in x]; ye=[2*z for z in y]
        else:
            ge=g if k//g%2==0 else g//2
            xe=[1+(h-a)//ge for h in hs]; ye=[1+(M-h)//ge for h in hs]
        vals=(sum(x),min(sum(x),sum(y)),sum(xe),min(sum(xe),sum(ye)))
        if detail:
            for weights,P,even in [(x,mask,False),(y,full^mask,False),(xe,mask,True),(ye,full^mask,True)]:
                assert min(weights)>=1
                c=[sum(weights[j] for j in range(N) if (zeros[i]>>j)&1==0) for i in range(N)]
                assert len(set(c))==2 and all((z==max(c))==bool((P>>i)&1) for i,z in enumerate(c))
                assert not even or all(z%2==0 for z in c)
        return vals
    # The complement incidence is symmetric in this coordinate ordering.
    v,w=(1,)+(0,)*(r-1),(0,1)+(0,)*(r-2)
    H=[j for j,u in enumerate(reps) if f.dot(u,v)==0]
    A=[j for j,u in enumerate(reps) if f.dot(u,v)==0 and f.dot(u,w)!=0]
    Z=[j for j,u in enumerate(reps) if f.dot(u,v)==0 and f.dot(u,w)==0]
    # Ratios u(v)/u(w) for the forms nonzero on both.
    groups={c:[] for c in range(1,q)}
    for j,u in enumerate(reps):
        x,y=f.dot(u,v),f.dot(u,w)
        if x and y:
            c=next(c for c in range(1,q) if f.mul(c,y)==x)
            groups[c].append(j)
    assert len(A)==k//q and len(Z)==(k//q-1)//(q-1) and all(len(g)==k//q for g in groups.values())
    def mk(S): return sum(1<<j for j in S)
    label_masks=[mk(H),mk(H+[next(j for j in range(N) if j not in H)])]
    # For rank 2 singleton is the labelled maximizer.
    label_masks.append(1)
    if q==2:
        U=A if r<=3 else A+Z[:1]+groups[1][:1]
    else:
        t=k//q
        p=len(Z)//2 if q%2 else 0
        j=((q-2)*t+q%2)//2+(q-1)*p
        counts=[0]*(q-1); left=j
        for i in range(q-1): counts[i]=min(t,left);left-=counts[i]
        assert left==0
        if all(z%f.p==0 for z in counts):
            i,jj=next((i,jj) for i in range(q-1) for jj in range(q-1) if i!=jj and counts[i]>0 and counts[jj]<t)
            counts[i]-=1;counts[jj]+=1
        U=A+Z[:p]+[j for i,g in enumerate(groups.values()) for j in g[:counts[i]]]
    bounds=projective_bounds(q,r)
    test_masks=label_masks+[mk(U),full^mk(U)]
    test_masks=[m for m in test_masks if 0<m<full]
    observed=[0]*4
    for mask in test_masks:
        vals=calc(mask,True); observed=[max(x,y) for x,y in zip(observed,vals)]
    assert tuple(observed)==bounds,(q,r,observed,bounds)
    rng=Random(q*100+r)
    for mask in (range(1,full) if exhaustive else [rng.randrange(1,full) for _ in range(random_checks)]):
        vals=calc(mask)
        assert all(x<=y for x,y in zip(vals,bounds)),(q,r,mask,vals,bounds)
    for _ in range(min(random_checks,16)): calc(rng.randrange(1,full),True)
    print('projective',q,r,N,'all partitions' if exhaustive else 'sharp examples + sampled',bounds)

def affine_bounds_binary(d):
    n=2**d; k=n//2
    if d==1: return 3,3,6,6
    lab=max(2*n-1,n*(n+1)//4)
    u=n+n*(k-1)//4
    le=max(3*n-2,n*(n+1)//4)
    ue=n+n*(k-1)//2 if d==2 else u
    return lab,u,le,ue

def affine(q,d,exhaustive):
    f=Field(q); pts=f.vectors(d); forms=f.reps(d); n=len(pts); k=n//q; N=len(forms)
    ev=[[f.dot(u,v) for u in forms] for v in pts]
    def calc(pens,l,detail=False):
        assert all(len(S)==l for S in pens)
        hs=[sum(a in S for a,S in zip(row,pens)) for row in ev]; H=max(hs); L=min(hs)
        g=reduce(gcd,(H-h for h in hs),k)
        x=[1+(H-h)//g for h in hs];y=[1+(h-L)//g for h in hs]
        # When k is odd, even gap requires doubling differences, not baseline.
        if k//g%2:
            xe=[1+2*(H-h)//g for h in hs];ye=[1+2*(h-L)//g for h in hs]
        else: xe=x;ye=y
        if (q-1)*k%2: xe=[z+1 for z in xe];ye=[z+1 for z in ye]
        vals=(sum(x),min(sum(x),sum(y)),sum(xe),min(sum(xe),sum(ye)))
        if detail:
            for weights,pp,even in [(x,pens,False),(y,[set(range(q))-S for S in pens],False),(xe,pens,True),(ye,[set(range(q))-S for S in pens],True)]:
                lens=[sum(weights[i] for i,row in enumerate(ev) if row[j]!=a) for j in range(N) for a in range(q)]
                assert len(set(lens))==2 and all((z==max(lens))==(a in pp[j]) for (j,a),z in zip(product(range(N),range(q)),lens))
                assert not even or all(z%2==0 for z in lens)
        return vals
    rng=Random(71+q+d)
    if q==2:
        bounds=affine_bounds_binary(d)
        all0=[{0} for _ in forms]
        lab=all0.copy(); lab[0]={1}
        if d>=2:
            U=[{0} if u[0] or not u[1] else {1} for u in forms]
            # both directions with first coordinate zero, one with second 0 and one with second 1
            if d>=3:
                i=next(i for i,u in enumerate(forms) if not u[0] and not u[1]);j=next(i for i,u in enumerate(forms) if not u[0] and u[1]);U[i]={1};U[j]={0}
        else: U=all0
        observed=[0]*4
        for pens in [all0,lab,U,[{0,1}-S for S in U]]:
            vals=calc(pens,1,True); observed=[max(x,y) for x,y in zip(observed,vals)]
        assert tuple(observed)==bounds,(q,d,observed,bounds)
        choices=product(range(2),repeat=N) if exhaustive else ([rng.randrange(2) for _ in forms] for _ in range(64))
        for p in choices:
            vals=calc([{a} for a in p],1)
            assert all(x<=y for x,y in zip(vals,bounds)),(d,p,vals,bounds)
        print('affine binary',d,n,'all assignments' if exhaustive else 'sharp examples + sampled',bounds)
    else:
        count=0
        for l in range(1,q):
            options=list(map(set,combinations(range(q),l)))
            choices=product(options,repeat=N) if exhaustive else ([rng.choice(options) for _ in forms] for _ in range(64))
            for pens in choices:
                calc(pens,l,True);count+=1
        print('affine',q,d,n,count,'exact feasible assignments')

if __name__=='__main__':
    for q,r in [(2,2),(2,3),(2,4),(2,5),(2,6),(3,2),(3,3),(3,4),(4,2),(4,3),(5,2),(5,3),(7,2),(7,3),(8,2),(8,3)]:
        projective(q,r,(q**r-1)//(q-1)<=15)
    for d in range(1,7): affine(2,d,d<=4)
    for q,d in [(3,2),(4,2),(5,2),(3,3),(4,3)]: affine(q,d,q<=4 and d==2)
    print('PASS')
