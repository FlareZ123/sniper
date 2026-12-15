"""General exact R6 minority-fiber affine solver, reusing A44/A149 count-grid.
Experimental until complete rational and exceptional-field closure is reported.
"""
from agent4_zero_residual import (ES,T,grid,dot,prime_factors,primitive,normalize,modbad,dual,child)
from collections import Counter,defaultdict
from functools import lru_cache
from itertools import product, permutations, combinations
from math import gcd,prod
import numpy as np
import argparse,json,time

@lru_cache(None)
def symmetries(E):
    out=set()
    for vs in permutations(T,2):
        if vs[0]^vs[1] not in T:continue
        for us in permutations((1,2,3),2):
            v=us+vs
            f=lambda x: __import__('functools').reduce(int.__xor__,(v[j]for j in range(4)if x>>j&1),0)
            if set(map(f,E))==set(E):out.add(tuple(f(x)for x in E))
    return tuple(sorted(out))

def cases(E,symmetric=False):
    P=symmetries(E);out=[]
    for a,b,g,s in permutations(E):
        key=(a,b,g,s)
        orbit=[tuple(pi[E.index(x)]for x in key)for pi in P]
        if symmetric:orbit += [(b1,a1,g1,s1)for a1,b1,g1,s1 in orbit]
        if key==min(orbit):out.append(key)
    return out

def specs(E,a,b,big,small,pat,cmax):
    ms=pat[0]+pat[1]
    for C in range(1,cmax+1):
        for s in range(C):
            t=C-1-s
            if s<=3 and t<=1:
                ns=(2*s+1,2*t+1)+ms
                ts=(big,small)+(a,)*len(pat[0])+(b,)*len(pat[1])
                yield ns,ts,tuple(range(2,2*C,2))

def initspace(ms,zero,p):
    k=len(ms);free=[i for i in range(k)if i not in zero];dep=free.pop();D=ms[dep]
    V=np.zeros((k,len(free)+1),dtype=np.int64)
    for j,i in enumerate(free):V[i,j]=D;V[dep,j]=-ms[i]
    if p:return V*pow(D,-1,p)%p,1
    return V,D

def forbidden(V,D,p,pat,distinct):
    one=np.zeros(V.shape[1],dtype=np.int64);one[-1]=D
    forms=[v-one for v in V];off=0
    for block in pat:
        vv=V[off:off+len(block)];off+=len(block)
        forms.extend(v for n,v in zip(block,vv)if n>=2)
        forms.extend(x+y for x,y in combinations(vv,2))
        if distinct:forms.extend(x-y for x,y in combinations(vv,2))
    if p:forms=[f%p for f in forms]
    return any(not np.any(f)for f in forms) or len({tuple(v)for v in V})<3

def bits(n):
    while n:
        t=n&-n;yield t.bit_length()-1;n^=t

def vmax(V):return max((abs(int(x))for x in V.flat),default=0)

class ClauseSet:
    def __init__(self,k,p,ex):
        self.k=k;self.p=p;self.ex=ex;self.forms=[];self.index={};self.clauses=[];self.seen=set()
    def add(self,forms,rhs):
        p=self.p;mask=0
        assert rhs and (not p or rhs%p)
        for v in forms:
            if not p:assert not prime_factors(gcd(*v))
            v=normalize(v,p)
            if not any(v):return False
            if v not in self.index:self.index[v]=len(self.forms);self.forms.append(v)
            mask|=1<<self.index[v]
        if mask in self.seen:return False
        if any((m&mask)==m for m,r in self.clauses):return False
        self.clauses=[(m,r)for m,r in self.clauses if (m&mask)!=mask]
        self.clauses.append((mask,rhs));self.seen.add(mask)
        return True
    def choose(self,V,D):
        if not self.clauses:return None
        p=self.p;M=np.array(self.forms,dtype=np.int64).reshape(-1,self.k+1)
        assert (self.k+1)*vmax(M)*(vmax(V)+D)<2**62
        A=M[:,:-1]@V;A[:,-1]+=M[:,-1]*D
        if p:A%=p
        true=0;free=0
        for i in np.flatnonzero(np.all(A==0,axis=1)):true|=1<<int(i)
        for i in np.flatnonzero(np.any(A[:,:-1]!=0,axis=1)):free|=1<<int(i)
        opts=sorted(((m&free).bit_count(),m,r)for m,r in self.clauses if not(m&true))
        if not opts:return None
        best=None
        for count,m,rhs in opts[:min(12,len(opts))]:
            hs=set(normalize(A[i],p)for i in bits(m&free))
            if best is None or len(hs)<len(best[0]):best=(hs,A,m,rhs)
            if not hs:break
        return best
    def export(self):return [(tuple(self.forms[i]for i in bits(m)),r)for m,r in self.clauses]

@lru_cache(None)
def blocks_perms(pat,zero):
    blocks=[];off=0
    for block in pat:
        by=defaultdict(list)
        for i,n in enumerate(block,off):by[(n,i in zero)].append(i)
        blocks.extend(tuple(v)for v in by.values());off+=len(block)
    pp=[]
    for opts in product(*(tuple(permutations(b))for b in blocks)):
        pi=list(range(off))
        for inds,vs in zip(blocks,opts):
            for i,j in zip(inds,vs):pi[i]=j
        pp.append(tuple(pi))
    return tuple(blocks),tuple(pp)

def pointline_key(V,D,blocks,p):
    if V.shape[1]==1:
        vals=tuple(int(x)for x in V[:,0])
        if p:return (0,tuple(tuple(sorted(vals[i]%p for i in b))for b in blocks))
        z=gcd(D,*vals);return (0,D//z,tuple(tuple(sorted(vals[i]//z for i in b))for b in blocks))
    assert V.shape[1]==2
    u,v=map(tuple,V.T.tolist());ans=[]
    for k,a in enumerate(u):
        if not a:continue
        if p:
            inv=pow(a,-1,p);fs=tuple((x*inv%p,(y-x*inv*v[k])%p)for x,y in zip(u,v))
        else:
            fs=[]
            for x,y in zip(u,v):
                f=(D*x,a*y-x*v[k],D*a);z=gcd(*f);z=z if f[-1]>0 else -z;fs.append(tuple(t//z for t in f))
        ans.append(tuple(tuple(sorted(fs[i]for i in b))for b in blocks))
    return (1,min(ans))

def rref_space(V,D,pi,p):
    R=[list(map(int,V[list(pi),j]))+[D*(j==V.shape[1]-1)]for j in range(V.shape[1])];m=len(R);n=len(R[0]);r=0
    for j in range(n):
        h=next((k for k in range(r,m)if (R[k][j]%p if p else R[k][j])!=0),None)
        if h is None:continue
        R[r],R[h]=R[h],R[r];a=R[r][j]
        if p:R[r]=[x*pow(a,-1,p)%p for x in R[r]];a=1
        else:R[r]=list(primitive(R[r]));a=R[r][j]
        for k in range(m):
            if k==r:continue
            b=R[k][j]
            if not b:continue
            row=[a*x-b*y for x,y in zip(R[k],R[r])];R[k]=[x%p for x in row]if p else list(primitive(row))
        r+=1
        if r==m:break
    assert r==m
    return tuple(tuple(x)for x in R)

def best_dual(E,data,V,D,p):
    best=None
    for ns,ts,targets in data:
        X,As=grid(E,ns,ts);assert 32*(vmax(V)+D)<2**62
        L=X[:,2:]@V;L[:,-1]+=X[:,:2].sum(axis=1)*D
        eqs=np.repeat(L[:,None,:],len(targets),axis=1);eqs[:,:,-1]-=np.array(targets,dtype=np.int64)*D
        if p:eqs%=p
        ids=np.flatnonzero(np.all(eqs==0,axis=2).any(axis=1));assert 0 not in ids
        hypers=[]
        for rs in eqs:
            hs=set(normalize(v,p)for v in rs if np.any(v[:-1]));hypers.append(hs)
        wt=np.array([len(hs)for hs in hypers],dtype=np.int64)
        for Q,A in As:
            M=A[:,ids]
            if p:M=M%p
            dr=np.flatnonzero(np.all(M==0,axis=1));candidates=[]
            if len(dr):
                S=A[dr]
                if p:S=S%p
                rank=(S!=0)@wt;candidates=[(S[j],1)for j in np.argsort(rank,kind='stable')[:5]]
            elif len(ids)<100 and modbad(M,p or 65537):
                ans=dual(M,p)
                if ans:
                    rhs,c=ans;row=sum((int(v)*A[j].astype(object)for j,v in c.items()),np.zeros(A.shape[1],dtype=object))
                    if p:row=row%p
                    assert row[0]==rhs and all(row[i]==0 for i in ids);candidates=[(row,rhs)]
            for row,rhs in candidates:
                assert rhs and row[0]==rhs and all(row[i]==0 for i in ids)
                ix=np.flatnonzero(row);hs=set().union(*(hypers[i]for i in ix if i))
                if best is None or len(hs)<len(best[0]):best=(hs,eqs,ix,rhs,ns,ts,targets,Q,X)
            if best is not None and not best[0]:return best
        if best is not None and len(best[0])<=1:return best
    return best

def merged_point(E,key,pat,V,D,p,cmax):
    if V.shape[1]!=1:return None
    groups=[];vals=[];off=0
    for block in pat:
        merged={}
        for n,v in zip(block,V[off:off+len(block)]):
            value=int(v[0]);merged[value]=merged.get(value,0)+n
        groups.append(tuple(merged.values()));vals.extend(merged);off+=len(block)
    if len(vals)==len(V):return None
    W=np.array(vals,dtype=np.int64).reshape(-1,1)
    ans=best_dual(E,tuple(specs(E,*key,tuple(groups),cmax)),W,D,p)
    if ans:assert not ans[0]
    return ans


def solve(E,key,pat,zero=(),distinct=False,p=0,cmax=3,limit=100000,seed=()):
    ex=set();stats=Counter();bad=[];cache=set();smallcache=set();ms=pat[0]+pat[1];k=len(ms)
    V,D=initspace(ms,zero,p);clauses=ClauseSet(k,p,ex)
    for forms,rhs in seed:
        if not p or rhs%p:clauses.add(forms,rhs%p if p else rhs)
    blocks,perms=blocks_perms(pat,zero);identity=tuple(range(k))
    data=tuple(specs(E,*key,pat,cmax))
    def visit(V,D):
        assert D>0 and vmax(V)+D<2**60
        rows=set(map(tuple,V.tolist()))
        for j in range(V.shape[1]-1):assert tuple(D*(i==j)for i in range(V.shape[1])) in rows
        if not p:ex.update(prime_factors(D))
        if V.shape[1]<=2:
            K=pointline_key(V,D,blocks,p)
            if K in smallcache:return
            smallcache.add(K)
        else:
            K=rref_space(V,D,identity,p)
            if K in cache:return
            cache.update(rref_space(V,D,pi,p)for pi in perms)
        stats['nodes']+=1
        if stats['nodes']>limit:raise RuntimeError('node limit')
        if forbidden(V,D,p,pat,distinct):stats['forbidden']+=1;return
        chosen=clauses.choose(V,D)
        if chosen is None:
            ans=best_dual(E,[s for s in data if sum(s[0])<=10],V,D,p)
            if ans is None and cmax>2:ans=best_dual(E,[s for s in data if sum(s[0])>10],V,D,p)
            if ans is None:
                merged=merged_point(E,key,pat,V,D,p,cmax)
                if merged:
                    _,eqs,ix,rhs,*_=merged
                    if not p:
                        ex.update(prime_factors(rhs))
                        for i in ix:
                            if i:
                                for v in eqs[i]:
                                    assert np.any(v);ex.update(prime_factors(gcd(*v.tolist())))
                    stats['merged_point']+=1;return
                bad.append((V.tolist(),D));stats['residual']+=1;return
            hs,eqs,ix,rhs,ns,ts,targets,Q,X=ans
            forms=[tuple(X[i,2:].tolist())+(int(X[i,:2].sum())-t,)for i in ix if i for t in targets]
            assert clauses.add(forms,rhs),(forms,rhs)
            stats['learned']+=1
            if not p:ex.update(prime_factors(rhs))
            chosen=clauses.choose(V,D);assert chosen is not None
        else:stats['reused']+=1
        hs,A,m,rhs=chosen
        if not p:
            for i in bits(m):
                z=gcd(*A[i].tolist())
                if z:ex.update(prime_factors(z))
        stats['certificates']+=1
        if not hs:stats['terminal']+=1
        for h in sorted(hs):
            W,DD=child(V,D,h,p,ex);visit(W,DD)
    visit(V,D)
    return dict(bad=bad,stats=dict(stats),exceptional=sorted(ex)),clauses.export()

def finite_fields(E,key,pat,zero,distinct,p,cmax,clauses,limit,max_assignments=35000000):
    ms=pat[0]+pat[1];k=len(ms);V,D=initspace(ms,zero,p);d=V.shape[1]-1
    assert D==1 and p<2**31 and (k+1)*(p-1)**2<2**62
    if p**d>max_assignments:return solve(E,key,pat,zero,distinct,p,cmax,limit,seed=clauses)[0]
    cfs=[]
    for forms,rhs in clauses:
        if rhs%p:
            fs=tuple(sorted(set(tuple(x%p for x in v)for v in forms)))
            if any(not any(v)for v in fs):continue
            cfs.append(np.array(fs,dtype=np.int64).reshape(-1,k+1))
    cfs.sort(key=len)
    blocks,_=blocks_perms(pat,zero);stats=Counter();bad=[];data=tuple(specs(E,*key,pat,cmax));chunk=8192
    for start in range(0,p**d,chunk):
        vals=np.arange(start,min(start+chunk,p**d),dtype=np.int64);ys=[]
        for j in range(d):ys.append(vals%p);vals//=p
        Y=np.column_stack(ys)if ys else np.zeros((len(vals),0),dtype=np.int64)
        X=(Y@V[:,:-1].T+V[:,-1])%p;stats['raw']+=len(X)
        ok=np.all(X!=1,axis=1);off=0
        for block in pat:
            ids=tuple(range(off,off+len(block)));off+=len(block)
            for i,n in zip(ids,block):
                if n>=2:ok &= X[:,i]!=0
                for j in ids:
                    if j<i:
                        ok &= (X[:,i]+X[:,j])%p!=0
                        if distinct:ok &= X[:,i]!=X[:,j]
        ok &= np.count_nonzero(np.diff(np.sort(X,axis=1),axis=1),axis=1)>=2
        for block in blocks:
            for i,j in zip(block,block[1:]):ok &= X[:,i]<=X[:,j]
        X=X[ok];stats['valid_orbits']+=len(X)
        for F in cfs:
            if not len(X):break
            if not len(F):X=X[:0];break
            ok=np.any((X@F[:,:-1].T+F[:,-1])%p==0,axis=1);X=X[ok]
        stats['clause_survivors']+=len(X)
        while len(X):
            x=X[0];W=x.reshape(-1,1);assert not forbidden(W,1,p,pat,distinct)
            ans=best_dual(E,[s for s in data if sum(s[0])<=10],W,1,p)
            if ans is None and cmax>2:ans=best_dual(E,[s for s in data if sum(s[0])>10],W,1,p)
            if ans is None:
                if merged_point(E,key,pat,W,1,p,cmax):stats['merged_point']+=1
                else:bad.append((W.tolist(),1));stats['residual']+=1
                X=X[1:];continue
            hs,eqs,ix,rhs,ns,ts,targets,Q,G=ans;assert not hs
            forms=[tuple(G[i,2:].tolist())+(int(G[i,:2].sum())-t,)for i in ix if i for t in targets]
            fs=tuple(sorted(set(tuple(z%p for z in v)for v in forms)));F=np.array(fs,dtype=np.int64).reshape(-1,k+1)
            ok=np.any((X@F[:,:-1].T+F[:,-1])%p==0,axis=1)if len(F)else np.zeros(len(X),dtype=bool)
            assert not ok[0];X=X[ok];cfs.append(F);stats['new_duals']+=1
        cfs.sort(key=len)
    return dict(bad=bad,stats=dict(stats),exceptional=[])


def run(E,key,pat,zero=(),distinct=False,cmax=3,limit=100000):
    t=time.monotonic();r,clauses=solve(E,key,pat,zero,distinct,cmax=cmax,limit=limit);fs={}
    if not r['bad']:
        for p in r['exceptional']:
            assert p<2**30
            fs[p]=finite_fields(E,key,pat,zero,distinct,p,cmax,clauses,limit)
    return dict(E=E,key=key,pat=pat,zero=zero,distinct=distinct,closed=not r['bad'] and all(not x['bad']for x in fs.values()),rational=r,fields=fs,seconds=round(time.monotonic()-t,2))

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--shape',type=int);ap.add_argument('--case',type=int);ap.add_argument('--pat',default='1;1,1,1,1,1');ap.add_argument('--zero',default='');ap.add_argument('--distinct',action='store_true');ap.add_argument('--cmax',type=int,default=3);ap.add_argument('--limit',type=int,default=100000);ap.add_argument('--require-closed',action='store_true');args=ap.parse_args()
    pat=tuple(tuple(map(int,s.split(',')))for s in args.pat.split(';'));zero=tuple(map(int,args.zero.split(',')))if args.zero else ()
    assert sorted(map(sum,pat))in([1,5],[3,3])
    sym=pat[0]==pat[1] and tuple(i for i in zero if i<len(pat[0]))==tuple(i-len(pat[0])for i in zero if i>=len(pat[0]))
    total=closed=0
    for i,E in enumerate(ES):
        if args.shape is not None and args.shape!=i:continue
        for j,key in enumerate(cases(E,sym)):
            if args.case is not None and args.case!=j:continue
            res=run(E,key,pat,zero,args.distinct,args.cmax,args.limit);res.update(shape=i,case=j);print(json.dumps(res),flush=True);total+=1;closed+=int(res['closed'])
    print('TOTAL',total,'CLOSED',closed,flush=True)
    if args.require_closed:assert total==closed
if __name__=='__main__':main()
