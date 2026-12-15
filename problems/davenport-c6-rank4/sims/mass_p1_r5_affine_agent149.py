"""Exact multivariate affine-hyperplane count-grid exclusion for #5778 (A149).

Uses A44's inherited necessary stock templates and arbitrary-Q Fourier lemma.
A rational branching tree is specialized away from an explicitly collected
set of bad primes, which are then replayed over their actual prime fields.
Every accepted branch uses an exact integer or modular forbidden-row dual.
A residual is reported, not silently counted as an exclusion.
"""
import argparse
import json
import itertools as I
import time
from math import factorial, prod
from collections import Counter
from functools import lru_cache
from math import gcd
import numpy as np
from mass_p1_three_exceptions_agent44 import ES, modbad, primes
from mass_p1_multi_value44 import comps
from mass_p1_general_R5_templates44 import gen
from mass_p1_any_profile44 import grid_any as grid
from mass_p1_three_values44 import cert_dual


def specs(E, ds, g, cap, sole, cmax=2):
    q = sum(d[3] for d in ds)
    ms = tuple(m for d in ds for m in d[6])
    ts = E + tuple(E[i] for i,d in enumerate(ds) for m in d[6])
    if sole:
        h = 2*q-2-ds[g][0]
        if h >= 1:
            ns = tuple(0 if i==g else d[0] for i,d in enumerate(ds))+ms
            assert sum(ns)==h+6
            yield ns,ts,(1+h)%2,E[g],tuple(range(1,h))
    for C in range(max(1,q-1),cmax+1):
        for s in comps(C+1-q,4):
            if any(x>y for x,y in zip(s,cap)):
                continue
            ns=tuple(d[0]+2*s[i] for i,d in enumerate(ds))+ms
            assert sum(ns)==2*C+6
            yield ns,ts,1,None,tuple(2*h for h in range(1,C))


def primitive(v):
    v=tuple(map(int,v))
    g=gcd(*v)
    if not g:
        return v
    s=1 if next(x for x in v if x)>0 else -1
    return tuple(s*x//g for x in v)


def pf(n):
    return {p for p in primes(abs(int(n))) if p>=11} if n else set()


def vmax(V):
    return max((abs(int(x)) for x in V.flat),default=0)


def initspace(ms,p):
    k=len(ms)
    V=np.zeros((k,k),dtype=np.int64)
    V[:-1,:-1]=np.eye(k-1,dtype=np.int64)*ms[-1]
    V[-1,:-1]=-np.array(ms[:-1])
    V[-1,-1]=sum(ms)-6
    if p:
        return V*pow(ms[-1],-1,p)%p,1
    return V,ms[-1]


def child(V,D,h,p):
    k=max(i for i,x in enumerate(h[:-1]) if x)
    h=np.array(h,dtype=np.int64)
    a=int(h[k])
    keep=[i for i in range(len(h)) if i!=k]
    assert 2*vmax(V)*vmax(h)<2**62
    W=V[:,keep]*a-V[:,k,None]*h[keep]
    if p:
        W%=p
        inv=pow(a,-1,p)
        assert vmax(W)*inv<2**62
        return W*inv%p,1
    DD=D*a
    if DD<0:
        W=-W
        DD=-DD
    z=gcd(DD,*W.ravel().tolist())
    return W//z,DD//z


def forbidden(ds,cap,V,D,p):
    k=0
    bad=[]
    one=np.zeros(V.shape[1],dtype=np.int64)
    one[-1]=D
    for i,d in enumerate(ds):
        groups=d[6]
        vs=V[k:k+len(groups)]
        k+=len(groups)
        for j,m in enumerate(groups):
            bad.append(vs[j]-one)  # exceptions differ from common 1
            if m>=2:
                bad.append(vs[j])  # repeated zero gives zero pair
            if d[0] or cap[i]:
                bad.append(vs[j]+one)
            for l in range(j):
                bad.append(vs[j]+vs[l])
    if p:
        bad=[x%p for x in bad]
    return any(not np.any(x) for x in bad) or len({tuple(x) for x in V})<(3 if sum(sum(d[6]) for d in ds) in (5,6) else 2)


@lru_cache(maxsize=8192)
def point_rows(E,ns,ts,par,hit,p,ids):
    _,As=grid(E,ns,ts,par,hit)
    for Q,A in As:
        M=A[:,ids]
        if p:
            M=M%p
        direct=np.flatnonzero(np.all(M==0,axis=1))
        if len(direct):
            row=A[direct[0]]
            if p:
                row=row%p
            assert row[0]==1 and all(row[i]==0 for i in ids)
            return 1,tuple(np.flatnonzero(row).tolist()),Q
        if len(ids)<100 and modbad(M,p or 65537):
            ans=cert_dual(M,p)
            if ans:
                rhs,c=ans
                row=sum((int(v)*A[j].astype(object) for j,v in c.items()),
                        np.zeros(A.shape[1],dtype=object))
                if p:
                    row=row%p
                assert rhs and row[0]==rhs and all(row[i]==0 for i in ids)
                return rhs,tuple(np.flatnonzero(row).tolist()),Q
    return None


def best_dual(E,ds,g,cap,sole,V,D,p=0,cmax=2):
    best=None
    for spec in specs(E,ds,g,cap,sole,cmax):
        ns,ts,par,hit,targets=spec
        X,As=grid(E,ns,ts,par,hit)
        assert 32*(vmax(V)+D)<2**62
        L=X[:,4:]@V
        L[:,-1]+=X[:,:4].sum(axis=1)*D
        eqs=np.repeat(L[:,None,:],len(targets),axis=1)
        eqs[:,:,-1]-=np.array(targets,dtype=np.int64)*D
        if p:
            eqs%=p
        ids=np.flatnonzero(np.all(eqs==0,axis=2).any(axis=1))
        assert 0 not in ids
        if V.shape[1]==1:
            a=point_rows(E,ns,ts,par,hit,p,tuple(ids.tolist()))
            if a:
                rhs,ix,Q=a
                return set(),eqs,np.array(ix,dtype=np.int64),rhs,spec,Q
            continue
        hypers=[]
        for rs in eqs:
            hs=set()
            for v in rs:
                if not np.any(v[:-1]):
                    continue
                if p:
                    a=next(int(x) for x in v if x)
                    inv=pow(a,-1,p)
                    assert vmax(v)*inv<2**62
                    hs.add(tuple((v*inv%p).tolist()))
                else:
                    hs.add(primitive(v))
            hypers.append(hs)
        wt=np.array([len(h) for h in hypers],dtype=np.int64)
        for Q,A in As:
            M=A[:,ids]
            if p:
                M=M%p
            direct=np.flatnonzero(np.all(M==0,axis=1))
            candidates=[]
            if len(direct):
                S=A[direct]
                if p:
                    S=S%p
                rank=(S!=0)@wt
                candidates=[(S[j],1) for j in np.argsort(rank,kind='stable')[:5]]
            elif len(ids)<100 and ((p>=2**31) or modbad(M,p or 65537)):
                ans=cert_dual(M,p)
                if ans:
                    rhs,c=ans
                    row=sum((int(v)*A[j].astype(object) for j,v in c.items()),
                            np.zeros(A.shape[1],dtype=object))
                    if p:
                        row=row%p
                    candidates=[(row,rhs)]
            for row,rhs in candidates:
                assert rhs and row[0]==rhs and all(row[i]==0 for i in ids)
                ix=np.flatnonzero(row)
                hs=set().union(*(hypers[i] for i in ix if i))
                if best is None or len(hs)<len(best[0]):
                    best=(hs,eqs,ix,rhs,spec,Q)
            if best is not None and not best[0]:
                return best
        if best is not None and len(best[0])<=1:
            return best
    return best


def perms_groups(ds):
    pos=0
    blocks=[]
    for d in ds:
        by={}
        for i,m in enumerate(d[6],pos):
            by.setdefault(m,[]).append(i)
        for v in by.values():
            blocks.append((tuple(v),tuple(I.permutations(v))))
        pos+=len(d[6])
    for opts in I.product(*(x[1] for x in blocks)):
        pi=list(range(pos))
        for (inds,_),values in zip(blocks,opts):
            for i,j in zip(inds,values):
                pi[i]=j
        yield tuple(pi)


def group_blocks(ds):
    pos=0
    blocks=[]
    for d in ds:
        by={}
        for i,m in enumerate(d[6],pos):
            by.setdefault(m,[]).append(i)
        blocks.extend(tuple(v) for v in by.values())
        pos+=len(d[6])
    return tuple(blocks)


def pointline_key(V,D,blocks,p):
    # Canonical orbit of the point, or of the line expressed in each
    # possible nonconstant coordinate. Equality implies a permitted
    # group permutation taking one affine set onto the other.
    if V.shape[1]==1:
        vals=tuple(int(x) for x in V[:,0])
        if p:
            return (0,tuple(tuple(sorted(vals[i]%p for i in b)) for b in blocks))
        z=gcd(D,*vals)
        return (0,D//z,tuple(tuple(sorted(vals[i]//z for i in b)) for b in blocks))
    assert V.shape[1]==2
    u,v=map(tuple,V.T.tolist())
    ans=[]
    for k,a in enumerate(u):
        if not a:
            continue
        if p:
            inv=pow(a,-1,p)
            fs=tuple((x*inv%p,(y-x*inv*v[k])%p) for x,y in zip(u,v))
        else:
            fs=[]
            for x,y in zip(u,v):
                f=(D*x,a*y-x*v[k],D*a)
                z=gcd(*f)
                z=z if f[-1]>0 else -z
                fs.append(tuple(t//z for t in f))
        ans.append(tuple(tuple(sorted(fs[i] for i in b)) for b in blocks))
    return (1,min(ans))


def rref_space(V,D,pi,p):
    R=[list(map(int,V[list(pi),j]))+[D*(j==V.shape[1]-1)]
       for j in range(V.shape[1])]
    m=len(R)
    n=len(R[0])
    r=0
    for j in range(n):
        h=next((k for k in range(r,m)
                if (R[k][j]%p if p else R[k][j])!=0),None)
        if h is None:
            continue
        R[r],R[h]=R[h],R[r]
        a=R[r][j]
        if p:
            R[r]=[x*pow(a,-1,p)%p for x in R[r]]
            a=1
        else:
            R[r]=list(primitive(R[r]))
            a=R[r][j]
        for k in range(m):
            if k==r:
                continue
            b=R[k][j]
            if not b:
                continue
            row=[a*x-b*y for x,y in zip(R[k],R[r])]
            R[k]=[x%p for x in row] if p else list(primitive(row))
        r+=1
        if r==m:
            break
    assert r==m
    return tuple(tuple(x) for x in R)


def bits(n):
    while n:
        low=n&-n
        yield low.bit_length()-1
        n^=low


class ClauseSet:
    """Globally necessary ORs of original missing-column hyperplanes."""
    def __init__(self,k,p):
        self.k=k
        self.p=p
        self.forms=[]
        self.index={}
        self.clauses=[]
        self.seen=set()

    def add(self,forms,rhs):
        p=self.p
        assert rhs and (not p or rhs%p)
        mask=0
        for v in forms:
            v=tuple(map(int,v))
            if p:
                v=tuple(x%p for x in v)
                if any(v):
                    inv=pow(next(x for x in v if x),-1,p)
                    v=tuple(x*inv%p for x in v)
            else:
                # For R>=5 and C<=4, original coefficients/constant
                # are bounded by 9: primitive reduction cannot lose a prime >=11.
                assert not pf(gcd(*v))
                v=primitive(v)
            if not any(v):
                return False
            if v not in self.index:
                self.index[v]=len(self.forms)
                self.forms.append(v)
            mask|=1<<self.index[v]
        if mask in self.seen:
            return False
        if any((m&mask)==m for m,r in self.clauses):
            return False
        self.clauses=[(m,r) for m,r in self.clauses if (m&mask)!=mask]
        self.clauses.append((mask,rhs))
        self.seen.add(mask)
        return True

    def export(self):
        return [(tuple(self.forms[i] for i in bits(m)),r)
                for m,r in self.clauses]

    def choose(self,V,D):
        p=self.p
        if not self.clauses:
            return None
        M=np.array(self.forms,dtype=np.int64).reshape(-1,self.k+1)
        assert (self.k+1)*vmax(M)*(vmax(V)+D)<2**62
        A=M[:,:-1]@V
        A[:,-1]+=M[:,-1]*D
        if p:
            A%=p
        true=0
        free=0
        for i in np.flatnonzero(np.all(A==0,axis=1)):
            true|=1<<int(i)
        for i in np.flatnonzero(np.any(A[:,:-1]!=0,axis=1)):
            free|=1<<int(i)
        opts=[]
        for m,r in self.clauses:
            if m&true:
                continue
            opts.append(((m&free).bit_count(),m,r))
        if not opts:
            return None
        opts.sort()
        best=None
        for count,m,rhs in opts[:min(12,len(opts))]:
            hs=set()
            for i in bits(m&free):
                v=A[i]
                if p:
                    inv=pow(next(int(x) for x in v if x),-1,p)
                    assert vmax(v)*inv<2**62
                    h=tuple((v*inv%p).tolist())
                else:
                    h=primitive(v)
                hs.add(h)
            if best is None or len(hs)<len(best[0]):
                best=(hs,A,m,rhs)
            if not hs:
                break
        return best


def learn_clause(E,ans):
    hs,eqs,ix,rhs,spec,Q=ans
    ns,ts,par,hit,targets=spec
    X,_=grid(E,ns,ts,par,hit)
    forms=[]
    for i in ix:
        if i:
            for t in targets:
                forms.append(tuple(X[i,4:].tolist())+(int(X[i,:4].sum())-t,))
    return forms,rhs


def merge_equal(ds,V):
    """At a fixed affine point, pool equal labels within one marked type."""
    out=[]
    rows=[]
    pos=0
    for d in ds:
        groups={}
        for m,v in zip(d[6],V[pos:pos+len(d[6])]):
            key=tuple(v)
            groups[key]=groups.get(key,0)+m
        pos+=len(d[6])
        out.append((*d[:6],tuple(groups.values())))
        rows.extend(groups)
    return tuple(out),np.array(rows,dtype=np.int64)


def merged_point(E,ds,g,cap,sole,V,D,p,cmax):
    if V.shape[1]!=1:
        return None
    dm,W=merge_equal(ds,V)
    if len(W)==len(V):
        return None
    ans=best_dual(E,dm,g,cap,sole,W,D,p,cmax)
    if ans is not None:
        assert not ans[0]
    return ans


def pool_size(spec):
    return (sum(spec[0])-6)//2 if spec[3] is None else 0


def solve(E,ds,g,cap,sole,p=0,cmax=3,limit=100000,seed=()):
    ms=tuple(m for d in ds for m in d[6])
    assert 5<=sum(ms)<=11
    assert not p or (11<=p<2**30 and pf(p)=={p})
    V,D=initspace(ms,p)
    ex=set()
    stats=Counter()
    bad=[]
    cache=set()
    smallcache=set()
    blocks=group_blocks(ds)
    perms=tuple(perms_groups(ds))
    identity=tuple(range(len(ms)))
    clauses=ClauseSet(len(ms),p)
    for forms,rhs in seed:
        if not p or rhs%p:
            clauses.add(forms,rhs%p if p else rhs)
    def visit(V,D):
        assert D>0 and vmax(V)+D<2**60
        # The free-variable rows give rank preservation modulo any p not dividing D.
        rows=set(map(tuple,V.tolist()))
        for j in range(V.shape[1]-1):
            assert tuple(D*(i==j) for i in range(V.shape[1])) in rows
        if not p:
            ex.update(pf(D))
        if V.shape[1]<=2:
            key=pointline_key(V,D,blocks,p)
            if key in smallcache:
                return
            smallcache.add(key)
        else:
            key=rref_space(V,D,identity,p)
            if key in cache:
                return
            cache.update(rref_space(V,D,pi,p) for pi in perms)
        stats['nodes']+=1
        if stats['nodes']>limit:
            raise RuntimeError('node limit')
        if forbidden(ds,cap,V,D,p):
            stats['forbidden']+=1
            return
        chosen=clauses.choose(V,D)
        if chosen is None:
            ans=best_dual(E,ds,g,cap,sole,V,D,p,min(cmax,2))
            if ans is None and V.shape[1]==1:
                merged=merged_point(E,ds,g,cap,sole,V,D,p,cmax)
                if merged is not None:
                    _,eqs,ix,rhs,spec,Q=merged
                    if not p:
                        ex.update(pf(rhs))
                        for i in ix:
                            if i:
                                for v in eqs[i]:
                                    ex.update(pf(gcd(*v.tolist())))
                    stats['merged_point']+=1
                    stats['maxpool']=max(stats['maxpool'],pool_size(spec))
                    return
            for C in range(3,cmax+1):
                if ans is None:
                    ans=best_dual(E,ds,g,cap,sole,V,D,p,C)
            if ans is None:
                bad.append((V.tolist(),D))
                stats['unresolved']+=1
                return
            forms,rhs=learn_clause(E,ans)
            stats['maxpool']=max(stats['maxpool'],pool_size(ans[4]))
            assert clauses.add(forms,rhs),(forms,rhs)
            stats['learned']+=1
            if not p:
                ex.update(pf(rhs))
            chosen=clauses.choose(V,D)
            assert chosen is not None
        else:
            stats['reused']+=1
        hs,A,m,rhs=chosen
        if not p:
            for i in bits(m):
                z=gcd(*A[i].tolist())
                if z:
                    ex.update(pf(z))
            for h in hs:
                ex.update(pf(next(x for x in reversed(h[:-1]) if x)))
        stats['certificates']+=1
        if not hs:
            stats['terminal']+=1
        for h in sorted(hs):
            W,DD=child(V,D,h,p)
            visit(W,DD)
    visit(V,D)
    return bad,stats,ex,clauses.export()


def all_cases(shape,groups,R=5):
    E=ES[shape]
    cases=[c for c in gen(E,R) if sum(len(d[6]) for d in c[0])>=(3 if R in (5,6) else 2)]
    if R==5:
        assert len(cases)==(54,40,158,80)[shape]
        assert sum(sum(len(d[6]) for d in c[0])==3 for c in cases)==(34,25,98,50)[shape]
        assert not any(c[3] for c in cases)
    if R==6:
        assert len(cases)==(63,47,187,94)[shape]
        assert sum(sum(len(d[6]) for d in c[0])==3 for c in cases)==(28,21,84,42)[shape]
        assert sum(sum(len(d[6]) for d in c[0])==4 for c in cases)==(28,21,84,42)[shape]
    expected_two={7:(34,25,98,50),8:(46,34,139,70)}
    if R==7:
        assert sum(sum(len(d[6]) for d in c[0])==2 for c in cases)==expected_two[R][shape]
    return [(i,c) for i,c in enumerate(cases) if sum(len(d[6]) for d in c[0])==groups]


def finite_fields(E,ds,g,cap,sole,p,cmax,clauses,limit,max_assignments=3000000):
    """Exhaustive finite field replay, filtering by necessary global clauses.

    Canonicalize only interchangeable same-type, equal-multiplicity groups.
    Every remaining point gets an exact Fourier dual or is reported unresolved.
    New modular duals give globally necessary clauses for other field points.
    """
    ms=tuple(m for d in ds for m in d[6])
    k=len(ms)
    R=sum(ms)
    assert 11<=p<2**30 and pf(p)=={p}
    if p**(k-1)>max_assignments:
        b,s,_,_=solve(E,ds,g,cap,sole,p=p,cmax=cmax,limit=limit,seed=clauses)
        return b,dict(s)
    cfs=[]
    for forms,rhs in clauses:
        if rhs%p:
            assert all(not pf(gcd(*v)) for v in forms)
            fs=tuple(sorted(set(tuple(x%p for x in v) for v in forms)))
            if any(not any(v) for v in fs):
                continue
            cfs.append(np.array(fs,dtype=np.int64).reshape(-1,k+1))
    cfs.sort(key=len)
    offsets=[]
    pos=0
    for d in ds:
        offsets.append(tuple(range(pos,pos+len(d[6]))))
        pos+=len(d[6])
    stats=Counter()
    bad=[]
    chunksize=40000
    for start in range(0,p**(k-1),chunksize):
        vals=np.arange(start,min(start+chunksize,p**(k-1)),dtype=np.int64)
        xs=[]
        for j in range(k-1):
            xs.append(vals%p)
            vals//=p
        X=np.column_stack(xs)
        last=((R-6-X@np.array(ms[:-1],dtype=np.int64))*pow(ms[-1],-1,p))%p
        X=np.column_stack((X,last))
        stats['raw']+=len(X)
        ok=np.all(X!=1,axis=1)
        for i,d in enumerate(ds):
            ids=offsets[i]
            for j in ids:
                if ms[j]>=2:
                    ok &= X[:,j]!=0
                if d[0] or cap[i]:
                    ok &= X[:,j]!=p-1
                for h in ids:
                    if h<j:
                        ok &= (X[:,h]+X[:,j])%p!=0
                        if ms[h]==ms[j]:
                            ok &= X[:,h]<=X[:,j]
        ok &= np.count_nonzero(np.diff(np.sort(X,axis=1),axis=1),axis=1)>=(2 if R in (5,6) else 1)
        X=X[ok]
        stats['valid_orbits']+=len(X)
        for F in cfs:
            if not len(X):
                break
            if not len(F):
                X=X[:0]
                break
            assert (k+1)*(p-1)**2<2**62
            ok=np.any((X@F[:,:-1].T+F[:,-1])%p==0,axis=1)
            X=X[ok]
        stats['clause_survivors']+=len(X)
        while len(X):
            x=X[0]
            V=x.reshape(k,1)
            assert not forbidden(ds,cap,V,1,p)
            ans=best_dual(E,ds,g,cap,sole,V,1,p,min(cmax,2))
            merged=False
            if ans is None:
                ans=merged_point(E,ds,g,cap,sole,V,1,p,cmax)
                merged=ans is not None
            for C in range(3,cmax+1):
                if ans is None:
                    ans=best_dual(E,ds,g,cap,sole,V,1,p,C)
            if ans is None:
                bad.append(x.tolist())
                stats['unresolved']+=1
                X=X[1:]
                continue
            assert not ans[0]
            stats['point_dual']+=1
            stats['maxpool']=max(stats['maxpool'],pool_size(ans[4]))
            if merged:
                X=X[1:]
                stats['point_closed']+=1
                continue
            forms,rhs=learn_clause(E,ans)
            assert rhs%p
            fs=tuple(sorted(set(tuple(a%p for a in v) for v in forms)))
            assert all(any(v) for v in fs)
            F=np.array(fs,dtype=np.int64).reshape(-1,k+1)
            ok=np.any((X@F[:,:-1].T+F[:,-1])%p==0,axis=1) if len(F) else np.zeros(len(X),dtype=bool)
            assert not ok[0]
            stats['point_closed']+=len(X)-int(np.count_nonzero(ok))
            X=X[ok]
            cfs.append(F)
            stats['new_mod_clause']+=1
    assert stats['raw']==p**(k-1)
    return bad,dict(stats)


def run_case(shape,i,case,cmax,limit):
    E=ES[shape]
    start=time.monotonic()
    bad,stats,ex,cs=solve(E,*case,cmax=cmax,limit=limit)
    field_bad=[]
    field_stats={}
    if not bad:
        for p in sorted(ex):
            b,s=finite_fields(E,*case,p,cmax,cs,limit)
            field_stats[p]=dict(s)
            if b:
                field_bad.append((p,b))
    return dict(shape=shape,case=i,description=case,rational=bad,
                exceptional=sorted(ex),fields=field_bad,
                stats=dict(stats),field_stats=field_stats,clauses=len(cs),
                seconds=round(time.monotonic()-start,2))


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--shape',type=int,required=True,choices=range(4))
    parser.add_argument('--R',type=int,default=5,choices=range(5,12))
    parser.add_argument('--groups',type=int,default=3,choices=range(2,8))
    parser.add_argument('--case',type=int,action='append')
    parser.add_argument('--cmax',type=int,default=3,choices=(2,3,4))
    parser.add_argument('--limit',type=int,default=100000)
    parser.add_argument('--group-specs',action='store_true')
    parser.add_argument('--require-closed',action='store_true')
    a=parser.parse_args()
    cases=all_cases(a.shape,a.groups,a.R)
    if a.case is not None:
        assert set(a.case)<={i for i,c in cases}
        cases=[(i,c) for i,c in cases if i in a.case]
    def signature(c,C):
        ds,g,cap,sole=c
        return (ds,tuple(specs(ES[a.shape],*c,cmax=C)),
                tuple(bool(d[0] or x) for d,x in zip(ds,cap)))
    batches={}
    for i,c in cases:
        batches.setdefault(signature(c,min(a.cmax,2)) if a.group_specs else i,[]).append((i,c))
    closed=0
    def emit(r,covered):
        nonlocal closed
        r['covers']=covered
        closed+=len(covered)*int(not r['rational'] and not r['fields'])
        print(json.dumps(r,sort_keys=True),flush=True)
    for batch in batches.values():
        i,c=batch[0]
        r=run_case(a.shape,i,c,a.cmax,a.limit)
        mx=max(r['stats'].get('maxpool',0),*(s.get('maxpool',0) for s in r['field_stats'].values()),0)
        if not (r['rational'] or r['fields']) and mx<=2:
            emit(r,[j for j,_ in batch])
            continue
        sig=signature(c,a.cmax)
        emit(r,[j for j,v in batch if signature(v,a.cmax)==sig])
        rest={}
        for j,v in batch:
            s=signature(v,a.cmax)
            if s!=sig:
                rest.setdefault(s,[]).append((j,v))
        for sub in rest.values():
            j,v=sub[0]
            emit(run_case(a.shape,j,v,a.cmax,a.limit),[jj for jj,_ in sub])
    print('SUMMARY',a.R,a.shape,a.groups,closed,len(cases),flush=True)
    if a.require_closed:
        assert closed==len(cases)


if __name__=='__main__':
    main()
