#!/usr/bin/env python3
"""Exact graded primary profiles of cacti by p^N root-action states.

All coordinates are finite cyclic Z/p^e, e<=N, with actual commuting
root maps. Tensor, homogeneous relation quotient, and Smith basis change
are performed on local direct-sum states. No global monomial matrix.
A good-characteristic field run gives rational ranks (prime-support
 theorem); double N until all length-N axes are accounted for by free rank.
Python standard library only for transfer. SymPy only in literal tests.
"""
from collections import Counter, defaultdict
from dataclasses import dataclass
from functools import lru_cache
from itertools import product
import argparse, time


@dataclass(frozen=True)
class State:
    degree: tuple
    length: tuple
    # action[a][i] is sparse output on generator i, (row, coefficient)
    action: tuple


def valuation(n,p,limit):
    if n==0:return limit
    n=abs(n);e=0
    while e<limit and n%p==0:e+=1;n//=p
    return e


def prime(q):
    if q<2:return False
    d=2
    while d*d<=q:
        if q%d==0:return False
        d+=1
    return True


def good_prime(m,decor):
    # q>m suffices for the parity product. Avoid all nonzero coefficients.
    q=max(2,m+1)
    while not prime(q) or any(c and c%q==0 for caps in decor.values() for a,c in caps):q+=1
    return q


class Ring:
    def __init__(self,p,N,m,saturated=False):
        assert prime(p) and N>=1 and m>=2
        self.saturated=saturated;self.p=p;self.N=N;self.m=m;self.powers=[p**e for e in range(N+1)];self.mod=p**N

    def sparse(self,entries,length):
        return tuple(sorted((i,c%self.powers[length[i]]) for i,c in entries.items() if c%self.powers[length[i]]))

    def apply(self,S,a,v):
        out=defaultdict(int)
        for i,c in v:
            for j,d in S.action[a][i]:out[j]+=c*d
        return self.sparse(out,S.length)

    def power(self,S,a,v,k):
        for _ in range(k):
            v=self.apply(S,a,v)
            if not v:break
        return v

    def vertex(self,caps):
        deg=[];length=[]
        for d in range(self.m):
            e=min([self.N]+[valuation(c,self.p,self.N) for a,c in caps if a<=d and c])
            if e:deg.append(d);length.append(e)
        ind={d:i for i,d in enumerate(deg)}
        act=tuple(((ind[d+1],1),) if d+1 in ind else () for d in deg)
        return State(tuple(deg),tuple(length),(act,))

    def tensor(self,A,B):
        na=len(A.degree);nb=len(B.degree)
        pairs=[(i,j) for i in range(na) for j in range(nb)]
        degree=tuple(A.degree[i]+B.degree[j] for i,j in pairs)
        length=tuple(min(A.length[i],B.length[j]) for i,j in pairs)
        actions=[]
        for a in A.action:
            actions.append(tuple(self.sparse({u*nb+j:c for u,c in a[i]},length) for i,j in pairs))
        for a in B.action:
            actions.append(tuple(self.sparse({i*nb+v:c for v,c in a[j]},length) for i,j in pairs))
        return State(degree,length,tuple(actions))

    def edge_relations(self,S,a,b):
        out=[]
        for j in range(len(S.degree)):
            # h_m(X,Y) on every cyclic generator; all multiples are
            # automatically included because the actions commute.
            v=((j,1),);r=defaultdict(int)
            for k in range(self.m):
                w=self.power(S,b,self.power(S,a,v,k),self.m-1-k)
                for i,c in w:r[i]+=c
            v=self.sparse(r,S.length)
            if v:out.append(v)
        return out

    def triangle_saturation_relations(self,S):
        """Image of x^(m-1) G_(m-2)(x,y,z) on all generators."""
        out=[];r=self.m-2
        for i in range(len(S.degree)):
            v=self.power(S,0,((i,1),),self.m-1);z=defaultdict(int)
            if not v:continue
            # Terms of G with positive x-exponent vanish by x^m=0.
            for k in range(r+1):
                w=self.power(S,2,self.power(S,1,v,k),r-k)
                for j,c in w:z[j]+=c
            v=self.sparse(z,S.length)
            if v:out.append(v)
        return out

    def diagonal(self,n,cols):
        """DVR Smith over Z/p^N; return row map U, inverse V, lengths.

        U takes old coordinates to new. Every pivot is a power of p,
        globally minimum valuation in its remaining submatrix. Column
        clearing after the pivot column is zero off diagonal only clears
        the pivot row. Track U^{-1} by inverse column operations.
        """
        M=self.mod;p=self.p;N=self.N;nc=len(cols)
        a=[[0]*nc for _ in range(n)]
        for j,col in enumerate(cols):
            for i,c in col:a[i][j]=c%M
        U=[[int(i==j) for j in range(n)] for i in range(n)]
        V=[[int(i==j) for j in range(n)] for i in range(n)]
        lens=[N]*n;k=0
        while k<min(n,nc):
            best=N;loc=None
            for i in range(k,n):
                for j in range(k,nc):
                    if a[i][j]:
                        s=valuation(a[i][j],p,N)
                        if s<best:best=s;loc=(i,j)
                        if best==0:break
                if best==0:break
            if loc is None:break
            i,j=loc
            if i!=k:
                a[k],a[i]=a[i],a[k];U[k],U[i]=U[i],U[k]
                for row in V:row[k],row[i]=row[i],row[k]
            if j!=k:
                for row in a:row[k],row[j]=row[j],row[k]
            z=self.powers[best];unit=a[k][k]//z;u=pow(unit,-1,M)
            a[k]=[(c*u)%M for c in a[k]];U[k]=[(c*u)%M for c in U[k]]
            for row in V:row[k]=row[k]*unit%M
            assert a[k][k]==z
            for i in range(k+1,n):
                if not a[i][k]:continue
                assert a[i][k]%z==0
                c=a[i][k]//z
                a[i]=[(x-c*y)%M for x,y in zip(a[i],a[k])]
                U[i]=[(x-c*y)%M for x,y in zip(U[i],U[k])]
                for row in V:row[k]=(row[k]+c*row[i])%M
            for j in range(k+1,nc):
                assert a[k][j]%z==0
                a[k][j]=0
            lens[k]=best;k+=1
        return U,V,lens

    def quotient(self,S,relations,keep):
        """Homogeneous relation submodule stable under retained actions."""
        if not relations:
            return State(S.degree,S.length,tuple(S.action[a] for a in keep))
        by=defaultdict(list)
        for i,d in enumerate(S.degree):by[d].append(i)
        relby=defaultdict(list)
        for v in relations:
            if not v:continue
            d=S.degree[v[0][0]];assert all(S.degree[i]==d for i,c in v)
            relby[d].append(v)
        basis={};deg=[];lens=[]
        for d,inds in sorted(by.items()):
            ind={i:j for j,i in enumerate(inds)};n=len(inds)
            cols=[((j,self.powers[S.length[i]]),) for j,i in enumerate(inds) if S.length[i]<self.N]
            # Deduplicate columns before elimination; unlike rank-only
            # Smith, we retain the actual row basis and inverse.
            cols+=sorted(set(tuple((ind[i],c) for i,c in v) for v in relby[d]))
            U,V,L=self.diagonal(n,cols)
            new={}
            for j,e in enumerate(L):
                if e:new[j]=len(deg);deg.append(d);lens.append(e)
            basis[d]=(inds,ind,U,V,L,new)
        actions=[]
        for a in keep:
            act=[()] * len(deg)
            for d,(inds,ind,U,V,L,new) in basis.items():
                if d+1 not in basis:continue
                inds2,ind2,U2,V2,L2,new2=basis[d+1]
                for j,out_i in new.items():
                    # inverse basis gives a lift of the new generator
                    old=tuple((i,V[k][j]) for k,i in enumerate(inds) if V[k][j])
                    image=self.apply(S,a,old)
                    coords={ind2[i]:c for i,c in image}
                    out={out_j:sum(U2[k][i]*c for i,c in coords.items()) for k,out_j in new2.items()}
                    act[out_i]=self.sparse(out,lens)
            actions.append(tuple(act))
        return State(tuple(deg),tuple(lens),tuple(actions))

    def interval(self,e,l):
        return State(tuple(range(l)),(e,)*l,(tuple(((i+1,1),) if i+1<l else () for i in range(l)),))

    def independent(self,cols,allowed=None):
        """Independent columns and pivot rows modulo p, sparse elimination."""
        piv={};selected=[];rows=[];p=self.p
        for i,col in cols:
            v={j:c%p for j,c in col if c%p and (allowed is None or j in allowed)}
            while v:
                j=min(v);c=v[j]
                if j not in piv:
                    inv=pow(c,-1,p);piv[j]={k:a*inv%p for k,a in v.items()}
                    selected.append(i);rows.append(j);break
                for k,a in piv[j].items():
                    z=(v.get(k,0)-c*a)%p
                    if z:v[k]=z
                    elif k in v:del v[k]
        return selected,rows

    def field_split(self,S):
        """Exact graded barcode over F_p for a single nilpotent action."""
        by=defaultdict(list)
        for i,d in enumerate(S.degree):by[d].append(i)
        ranks={}
        for d,inds in by.items():
            cols=[(i,((i,1),)) for i in inds]
            for k in range(self.m):
                ranks[d,d+k]=len(self.independent(cols)[0])
                cols=[(i,self.apply(S,0,v)) for i,v in cols if v]
                if not any(v for i,v in cols):break
        out=Counter();r=lambda i,j:ranks.get((i,j),0)
        for d in by:
            for l in range(1,self.m+1):
                t=d+l-1;c=r(d,t)-r(d-1,t)-r(d,t+1)+r(d-1,t+1)
                assert c>=0
                if c:out[d,self.interval(1,l)]+=c
        assert sum(len(T.degree)*c for (d,T),c in out.items())==len(S.degree)
        return out

    def kernel(self,A,n):
        """Generators of ker(A:R_N^n -> R_N^rows), by DVR pivots.
        Track the actual column transformation W; no field-rank lift.
        """
        M=self.mod;N=self.N;p=self.p;a=[list(row) for row in A];nr=len(a)
        W=[[int(i==j) for j in range(n)] for i in range(n)];lens=[N]*n;k=0
        while k<min(n,nr):
            best=N;loc=None
            for i in range(k,nr):
                for j in range(k,n):
                    if a[i][j]:
                        s=valuation(a[i][j],p,N)
                        if s<best:best=s;loc=(i,j)
                        if best==0:break
                if best==0:break
            if loc is None:break
            i,j=loc
            if i!=k:a[k],a[i]=a[i],a[k]
            if j!=k:
                for row in a:row[k],row[j]=row[j],row[k]
                for row in W:row[k],row[j]=row[j],row[k]
            z=self.powers[best];u=pow(a[k][k]//z,-1,M);a[k]=[c*u%M for c in a[k]]
            for i in range(k+1,nr):
                c=a[i][k]//z
                if c:a[i]=[(x-c*y)%M for x,y in zip(a[i],a[k])]
            for j in range(k+1,n):
                c=a[k][j]//z
                if c:
                    a[k][j]=0
                    for row in W:row[j]=(row[j]-c*row[k])%M
            lens[k]=best;k+=1
        return [tuple((i,W[i][j]*self.powers[N-e]%M) for i in range(n) if W[i][j]*self.powers[N-e]%M)
                for j,e in enumerate(lens) if e]

    def full_interval_candidates(self,S):
        """Exact Hom-pairing search over R_N, not just coordinate axes.
        For each type (birth,length,order), solve section and retraction
        congruences, then select an invertible terminal pairing mod p.
        """
        by=defaultdict(list)
        for i,d in enumerate(S.degree):by[d].append(i)
        powmap={i:[{i:1}] for i in range(len(S.degree))}
        for i,arr in powmap.items():
            for k in range(self.m):arr.append(dict(self.apply(S,0,tuple(arr[-1].items()))))
        N=self.N;M=self.mod;p=self.p;selected=[]
        for s,src in sorted(by.items()):
            for l in range(1,self.m+1):
                t=s+l-1;target=by.get(t,[])
                if not target:continue
                # A nonzero unit pairing requires some length-e axis
                # in both endpoint groups (other orders pair to p).
                for e in sorted({S.length[i] for i in src}&{S.length[i] for i in target}):
                    scale=[self.powers[max(S.length[i]-e,0)] for i in src]
                    K=[[(powmap[i][l].get(j,0)*c*self.powers[N-S.length[j]])%M for i,c in zip(src,scale)] for j in by.get(t+1,[])]
                    vs=[]
                    for v in self.kernel(K,len(src)):
                        vv=self.sparse({src[i]:c*scale[i] for i,c in v},S.length)
                        if not vv:continue
                        image=self.power(S,0,vv,l-1)
                        if image:vs.append((vv,image))
                    if not vs:continue
                    scale2=[self.powers[max(e-S.length[j],0)] for j in target]
                    K2=[[(powmap[i][l].get(j,0)*c*self.powers[N-e])%M for j,c in zip(target,scale2)] for i in by.get(s-1,[])]
                    fs=[]
                    for f in self.kernel(K2,len(target)):
                        ff={target[j]:(c*scale2[j])%self.powers[e] for j,c in f if c*scale2[j]%self.powers[e]}
                        if ff:fs.append(ff)
                    if not fs:continue
                    # Evaluate all hom-pairings, select independent
                    # columns. Pivot rows index actual retractions.
                    cols=[]
                    for i,(v,image) in enumerate(vs):
                        col=tuple((j,c) for j,f in enumerate(fs) if (c:=sum(a*f.get(k,0) for k,a in image)%p))
                        if col:cols.append((i,col))
                    picks,_=self.independent(cols)
                    for i in picks:selected.append((s,e,l,vs[i][0]))
        return selected

    def split_intervals(self,S):
        """Extract certified constant-order intervals in batches. The
        remaining module is represented by its exact quotient action.
        Unit terminal pairings prove the simultaneous split (see proof).
        """
        out=Counter()
        while S.degree:
            by=defaultdict(list)
            for i,d in enumerate(S.degree):by[d,S.length[i]].append(i)
            powmap={i:[((i,1),)] for i in range(len(S.degree))}
            for i,arr in powmap.items():
                for k in range(self.m):arr.append(self.apply(S,0,arr[-1]))
            selected=[];rels=[]
            for (s,e),inds in sorted(by.items()):
                for l in range(1,self.m+1):
                    t=s+l-1;rows=set(by.get((t,e),()))
                    if not rows:continue
                    # Retraction coordinate at t must kill x^l of the
                    # immediately preceding grade. This suffices at all
                    # earlier grades by composition.
                    for i,d in enumerate(S.degree):
                        if d==s-1:rows.difference_update(j for j,c in powmap[i][l] if c)
                    if not rows:continue
                    cols=[(i,powmap[i][l-1]) for i in inds if not powmap[i][l]]
                    picks,_=self.independent(cols,rows)
                    for i in picks:
                        selected.append((s,e,l,i));rels.extend(powmap[i][:l])
            if not selected and len(S.degree)>2*self.m:
                # More expensive but exact Hom-space extraction when
                # the current coordinates do not expose intervals.
                full=self.full_interval_candidates(S)
                for s,e,l,v in full:
                    selected.append((s,e,l,-1))
                    for k in range(l):rels.append(self.power(S,0,v,k))
            if not selected:break
            old=sum(S.length)
            for s,e,l,i in selected:out[s,self.interval(e,l)]+=1
            S=self.quotient(S,rels,(0,))
            assert old-sum(S.length)==sum(e*l for s,e,l,i in selected)
        for (d,T),c in self.components(S).items():out[d,T]+=c
        return out

    def split(self,S):
        if len(S.action)==1 and self.N==1:return self.field_split(S)
        P=self.components(S)
        if len(S.action)!=1:return P
        out=Counter()
        for (d,T),c in P.items():
            for (e,U),b in self.split_intervals(T).items():out[d+e,U]+=c*b
        return out

    def components(self,S):
        """Literal direct-sum components of the action support; safe,
        not a claim of canonical indecomposable classification."""
        n=len(S.degree);parent=list(range(n))
        def find(i):
            while parent[i]!=i:parent[i]=parent[parent[i]];i=parent[i]
            return i
        for a in S.action:
            for i,col in enumerate(a):
                for j,c in col:
                    if c:parent[find(i)]=find(j)
        groups=defaultdict(list)
        for i in range(n):groups[find(i)].append(i)
        out=Counter()
        for inds in groups.values():
            # deterministic degree order; equal-degree ordering is literal
            inds.sort(key=lambda i:(S.degree[i],i));d0=min(S.degree[i] for i in inds)
            ind={i:j for j,i in enumerate(inds)}
            st=State(tuple(S.degree[i]-d0 for i in inds),tuple(S.length[i] for i in inds),
                     tuple(tuple(tuple((ind[j],c) for j,c in a[i]) for i in inds) for a in S.action))
            out[d0,st]+=1
        return out

    @lru_cache(maxsize=16384)
    def pair_step(self,A,B,a,b,keep):
        S=self.tensor(A,B);rels=self.edge_relations(S,a,b)
        return tuple(self.split(self.quotient(S,rels,keep)).items())

    @lru_cache(maxsize=16384)
    def saturated_triangle_step(self,A,B):
        S=self.tensor(A,B)
        rel=self.edge_relations(S,1,2)+self.edge_relations(S,0,2)+self.triangle_saturation_relations(S)
        return tuple(self.split(self.quotient(S,rel,(0,))).items())

    @lru_cache(maxsize=16384)
    def close_step(self,S,a,b,keep):
        return tuple(self.split(self.quotient(S,self.edge_relations(S,a,b),keep)).items())

    def join(self,P,Q,a,b,keep):
        out=Counter()
        for (d,A),mult in P.items():
            for (e,B),mul2 in Q.items():
                for (f,S),c in self.pair_step(A,B,a,b,keep):out[d+e+f,S]+=mult*mul2*c
        return out

    def saturated_triangle_join(self,P,Q):
        out=Counter()
        for (d,A),mult in P.items():
            for (e,B),mul2 in Q.items():
                for (f,S),c in self.saturated_triangle_step(A,B):out[d+e+f,S]+=mult*mul2*c
        return out

    def close(self,P,a,b,keep):
        out=Counter()
        for (d,S),mul in P.items():
            for (f,T),c in self.close_step(S,a,b,keep):out[d+f,T]+=mul*c
        return out

    def bare_block(self,P,n):
        def mul(a,b):
            c=Counter()
            for i,x in a.items():
                for j,y in b.items():c[i+j]+=x*y
            return c
        T=Counter(range(self.m-1));F=Counter(range(self.m-2));z=self.m-2
        if n==2:free=T;odd=None
        else:
            poly=Counter()
            for L in range(1,n-1):
                poly=mul(T,poly)
                if L%2:poly.update({d+z*(L//2):c for d,c in F.items()})
            shift=z*((n-1)//2)
            if n%2==0:poly[shift]+=1;odd=None
            else:odd=shift
            free=mul(T,poly)
        out=Counter()
        for (d,S),c in P.items():
            for e,b in free.items():out[d+e,S]+=c*b
            if odd is not None:
                rel=[]
                for i in range(len(S.degree)):
                    v=self.power(S,0,((i,1),),self.m-1)
                    v=self.sparse({j:(1 if self.saturated else self.m)*a for j,a in v},S.length)
                    if v:rel.append(v)
                for (e,T),b in self.split(self.quotient(S,rel,(0,))).items():out[d+odd+e,T]+=c*b
        return out

    def summary(self,P):
        out=defaultdict(Counter)
        for (shift,S),mult in P.items():
            for d,e in zip(S.degree,S.length):out[shift+d][e]+=mult
        return {d:dict(sorted(c.items())) for d,c in sorted(out.items())}


def rooted_blocks(n,blocks,root):
    """Verify a connected cactus given by bridge or cyclic vertex tuples;
    return ordered blocks incident below each root. Reject noncacti.
    """
    incident=defaultdict(list);edges=set()
    for i,B in enumerate(blocks):
        assert len(B)>=2 and len(B)==len(set(B)) and all(0<=v<n for v in B)
        for v in B:incident[v].append(i)
        E=[(B[0],B[1])] if len(B)==2 else list(zip(B,B[1:]+B[:1]))
        for u,v in E:
            e=tuple(sorted((u,v)));assert e not in edges;edges.add(e)
    seen={root};used=set();order=defaultdict(list)
    def visit(v):
        for i in incident[v]:
            if i in used:continue
            used.add(i);B=blocks[i];k=B.index(v);B=B[k:]+B[:k]
            assert all(u not in seen for u in B[1:]),'blocks do not form cactus'
            seen.update(B[1:]);order[v].append(B)
            for u in B[1:]:visit(u)
    visit(root);assert seen==set(range(n)) and len(used)==len(blocks)
    return order


def profile(n,blocks,m,p,N,decor=None,root=0,verbose=False,saturated=False):
    decor=decor or {}
    assert all(0<=v<n and all(0<=a<=m and isinstance(c,int) for a,c in caps) for v,caps in decor.items())
    R=Ring(p,N,m,saturated);order=rooted_blocks(n,blocks,root)
    if saturated:assert all(len(B) in (2,3) for B in blocks)
    def visit(v):
        P=R.split(R.vertex(decor.get(v,())))
        for B in order[v]:
            if all(not order[u] and not any(c and a<m for a,c in decor.get(u,())) for u in B[1:]):
                P=R.bare_block(P,len(B))
                if verbose:print('bare block',B,'states',len(P),'max axes',max((len(S.degree) for d,S in P),default=0),flush=True)
                continue
            for i,u in enumerate(B[1:]):
                Q=visit(u)
                if i==0:
                    P=R.join(P,Q,0,1,(0,) if len(B)==2 else (0,1))
                elif saturated:P=R.saturated_triangle_join(P,Q)
                else:P=R.join(P,Q,1,2,(0,2))
            if len(B)>2 and not saturated:P=R.close(P,0,1,(0,))
            if verbose:
                print('block',B,'states',len(P),'shapes',len(set(S for d,S in P)),
                      'max axes',max((len(S.degree) for d,S in P),default=0),flush=True)
        return P
    P=visit(root)
    ans=R.summary(P)
    # Bound cached state memory between independent p^N runs.
    R.pair_step.cache_clear();R.close_step.cache_clear();R.saturated_triangle_step.cache_clear()
    return ans


def exact(n,blocks,m,p,decor=None,root=0,verbose=False,use_saturation=True):
    decor=decor or {};q=good_prime(m,decor)
    sat=use_saturation and all(len(B) in (2,3) for B in blocks) and all(c%m==0 for caps in decor.values() for a,c in caps)
    qdecor={v:[(a,c//m) for a,c in caps] for v,caps in decor.items()} if sat else decor
    free={d:c.get(1,0) for d,c in profile(n,blocks,m,q,1,qdecor,root,verbose,sat).items()}
    vm=valuation(m,p,1000000) if sat else 0
    original_modp=profile(n,blocks,m,p,1,decor,root,verbose) if vm else {}
    N=1
    while True:
        A=profile(n,blocks,m,p,N,qdecor,root,verbose,sat)
        top={d:c.get(N,0) for d,c in A.items()}
        degrees=set(A)|set(free)
        assert all(top.get(d,0)>=free.get(d,0) for d in degrees)
        if verbose:print('precision',N,'top excess',sum(top.get(d,0)-free.get(d,0) for d in degrees),flush=True)
        if all(top.get(d,0)==free.get(d,0) for d in degrees):
            degrees |= set(original_modp)
            out={}
            for d in sorted(degrees):
                f=free.get(d,0);es={e+vm:c for e,c in A.get(d,{}).items() if e<N}
                if vm:
                    low=original_modp.get(d,{}).get(1,0)-f-sum(es.values())
                    assert low>=0
                    if low:es[vm]=low
                if f or es:out[d]=(f,es)
            return out,N
        N*=2


def literal(n,blocks,m,p,decor):
    """Independent global integer Smith test, small cases only."""
    from sympy import Matrix, ZZ
    from sympy.matrices.normalforms import smith_normal_form
    exps=list(product(range(m),repeat=n));rows=defaultdict(list);cols=defaultdict(set)
    for e in exps:rows[sum(e)].append(e)
    idx={d:{e:i for i,e in enumerate(rr)} for d,rr in rows.items()}
    rel=[]
    for B in blocks:
        E=[(B[0],B[1])] if len(B)==2 else list(zip(B,B[1:]+B[:1]))
        for u,v in E:
            col=[]
            for i in range(m):
                e=[0]*n;e[u]=i;e[v]=m-1-i;col.append((tuple(e),1))
            rel.append(col)
    for v,caps in decor.items():
        for a,c in caps:
            if c and a<m:
                e=[0]*n;e[v]=a;rel.append([(tuple(e),c)])
    for col in rel:
        d0=sum(col[0][0])
        for s in exps:
            d=d0+sum(s);v=defaultdict(int)
            for e,c in col:
                j=idx.get(d,{}).get(tuple(x+y for x,y in zip(e,s)))
                if j is not None:v[j]+=c
            v=tuple(sorted((j,c) for j,c in v.items() if c))
            if v:cols[d].add(v)
    out={}
    for d,rr in rows.items():
        a=Matrix.zeros(len(rr),len(cols[d]))
        for j,c in enumerate(sorted(cols[d])):
            for i,v in c:a[i,j]=v
        D=smith_normal_form(a,domain=ZZ)
        diag=[abs(int(D[i,i])) for i in range(min(D.shape)) if D[i,i]]
        es=Counter(valuation(t,p,1000000) for t in diag if t%p==0)
        if len(rr)>len(diag) or es:out[d]=(len(rr)-len(diag),dict(es))
    return out


def test():
    import random
    rng=random.Random(301211)
    cases=[(1,[]),(2,[(0,1)]),(3,[(0,1,2)]),(4,[(0,1,2,3)]),(4,[(0,1,2),(2,3)]),(5,[(0,1,2),(0,3,4)])]
    count=0
    for n,B in cases:
        for m in range(2,5):
            if m**n>400:continue
            for p in (2,3,5):
                for _ in range(3):
                    dec={v:[(rng.randrange(m+1),rng.choice((0,1,2,3,m,2*m,9,16)))] for v in range(n) if rng.random()<.5}
                    expected=literal(n,B,m,p,dec)
                    actual,N=exact(n,B,m,p,dec,root=rng.randrange(n))
                    assert actual==expected,(n,B,m,p,dec,actual,expected)
                    count+=1
    kcount=0
    for p,N in ((2,1),(2,2),(2,3),(3,2)):
        R=Ring(p,N,2);M=R.mod
        for _ in range(12):
            n=rng.randrange(1,4);nr=rng.randrange(4)
            A=[[rng.randrange(M) for _ in range(n)] for _ in range(nr)]
            expected={v for v in product(range(M),repeat=n) if all(sum(a*b for a,b in zip(row,v))%M==0 for row in A)}
            span={(0,)*n}
            for g in R.kernel(A,n):
                g=dict(g);span={tuple((v[i]+c*g.get(i,0))%M for i in range(n)) for v in span for c in range(M)}
            assert span==expected,(p,N,A,span,expected)
            kcount+=1
    print('PASS',count,'literal integer-Smith comparisons;',kcount,'exhaustive congruence-kernel spans')


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--test',action='store_true');ap.add_argument('--m',type=int,default=4);ap.add_argument('--p',type=int,default=2);ap.add_argument('--k',type=int,default=0);ap.add_argument('--triangle-only',action='store_true');ap.add_argument('--verbose',action='store_true');ap.add_argument('--no-saturation',action='store_true');a=ap.parse_args()
    if a.test:test();return
    from cactus_amplify_agent30 import graph
    n,edges,blocks,root=graph(a.k,a.triangle_only);t=time.monotonic()
    result,N=exact(n,blocks,a.m,a.p,root=root,verbose=a.verbose,use_saturation=not a.no_saturation)
    totals=Counter()
    for d,(fr,es) in result.items():totals.update(es)
    print('n',n,'m',a.m,'p',a.p,'precision',N,'free',sum(fr for fr,es in result.values()),'torsion counts',dict(sorted(totals.items())),flush=True)
    print('highest-grade primary profile',[(d,e) for d,(f,e) in result.items() if e and max(e)==max(totals,default=0)])
    print('elapsed',time.monotonic()-t)

if __name__=='__main__':main()
