#!/usr/bin/env python3
"""Exact grouped coefficient census for full/pair cubic trace targets and marginals."""
from cubic_extension_agent40 import *

def rat(H):return np.all(H[...,1:]==H[...,1:2],axis=-1)
def convmod(X,G,p):
    z=np.zeros_like(X)
    for i,c in enumerate(G):
        if c:z+=c*np.roll(X,i,axis=-1)
    return z

def run2(p,r):
    F=Field(p,r);q=F.q;xs=F.x;G=F.hist(F.sq);H=sorted(set(e*e%p for e in range(1,p)))
    ng=defaultdict(list);mg=defaultdict(list)
    A=np.empty((q,p),dtype=np.int64);T=np.empty((q,p),dtype=np.int64);M=np.empty((q,p),dtype=np.int64)
    for a in xs:
        A[a]=F.hist(F.add(F.mul(a,F.cube),xs));T[a]=F.hist(F.neg[F.add(F.mul(a,F.cube),xs)],F.eta);M[a]=F.hist(F.neg[F.mul(a,F.cube)])
        if a:
            ng[cyclo(A[a])].append(int(a));mg[cyclo(F.hist(F.mul(a,F.cube)))].append(int(a))
    keys=sorted(set(ng)|set(mg));n=len(keys)
    valid_pair=np.ones(q,bool);valid_full=np.ones(q,bool)
    # Store only cyclotomic difference vectors; common factors q, G may be removed in pair, not in full.
    full=np.zeros((n,q,p-2),dtype=np.int64);zero=np.zeros((n,q,p-2),dtype=np.int64)
    for i,k in enumerate(keys):
        pa=np.zeros((q,p),dtype=np.int64);fu=pa.copy();ze=pa.copy()
        for a in ng[k]:
            v=F.mul(a,xs)
            # Pair sum over s!=0, A(a*d,1)-1; oddness makes the signs immaterial.
            pa+=A[v];pa[:,0]-=1
            # full sum includes eta(w)=eta(a)
            fu+=F.eta[a]*T[v]
            # u=0,v=0,z prescribed; sum over s!=0 with fixed a=1/w
            # a' = a*s^3, each nonzero s yields character psi(-a'*z).
            ze+=M[v];ze[:,0]-=1
        for a in mg[k]:
            j=F.tr[F.neg[F.mul(a,xs)]];pa[np.arange(q),j]+=1
            fu[np.arange(q),j]+=F.eta[a]
            ze[np.arange(q),j]+=1
        fu=F.eta[F.mul(p-1,pow(3,-1,p))]*convmod(fu,G,p)
        valid_pair &=rat(pa);valid_full &=rat(fu)
        full[i]=fu[:,1:-1]-fu[:,-1:];zero[i]=q*(ze[:,1:-1]-ze[:,-1:])
    good=np.zeros(q,bool);good[0]=True;m=(p-1)//2
    gen=next(c for c in H if all(pow(c,m//l,p)!=1 for l in prime_factors(m)))
    target=F.mul(gen,xs);cur=xs.copy()
    for j in range(1,r):cur=F.pow(cur,p);good|=(cur==target)
    assert np.all(valid_pair[good]) and np.all(valid_full[good])
    assert not np.any(valid_pair[H]) and not np.any(valid_full[H])
    extra1=xs[valid_pair&~good];extra2=xs[valid_full&~good]
    print('GROUPS',p,r,q,'n',n,'Frob',sum(good),'pair',sum(valid_pair),'full',sum(valid_full),'extra pair',extra1[:50].tolist(),'extra full',extra2[:50].tolist(),flush=True)
    if q<=361 or (p,r)==(7,3):
        invu=F.inv[1:];iu3=F.pow(invu,3);iu4=F.pow(invu,4);quarter=pow(4,-1,p)
        valid=[]
        # For t=0, h up to cube class; t nonzero, pick representative of each square class.
        for t in (0,1,int(F.exp[1])):
            for h in xs:
                if t==0 and h not in [0,*F.exp[:math.gcd(3,q-1)]]:continue
                if t and h>F.neg[h]:continue
                ds=F.add(F.sub(quarter,F.mul(F.mul(3,F.sq[t]),iu4)),F.mul(F.mul(3,h),iu3))
                co=full[:,ds].sum(axis=1)
                if t==0:co+=zero[:,F.mul(3,h)]
                if np.all(co==0) and (r%2==0 or t==0):valid.append((t,int(h)))
        print('MARGINAL VALID orbit reps',valid[:100],len(valid),flush=True)

if __name__=='__main__':
    for p,r in [tuple(map(int,s.split(':'))) for s in sys.argv[1:]] or [(7,1),(7,2),(7,3),(11,2),(13,2),(17,2),(19,2)]:run2(p,r)
