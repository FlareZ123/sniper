#!/usr/bin/env python3
"""Exact aggregate construction for 2 <= ceil(de/r) < g.
All arithmetic is integral. Block detachment by perfect matchings is a
separate theorem; --expand also constructs and checks individual colors.
"""
from collections import defaultdict
from itertools import product
import argparse


def construct(g,r,d,e,expand=False):
    q=r-d; b=(d*e+r-1)//r; p=g-b; C=g-1
    assert 1<=e<r and 1<=q and 2<=b<g
    a=r+e; m=g*r+e; L=m+1; n=q*m+r; D=d+1
    x=b*r-d*e; delta=e-x
    s=[i*d+max(0,i-p) for i in range(g+1)]
    H=s[-1]; h0=L-H; t=q*L+H
    assert 0<=x<r and H<=L and t==n+d*(g-1)+b
    sizes={'I':r}; starts={'I':0}; O=lambda k,i:('O',k,i); S=lambda k:('S',k); E=lambda k:('E',k)
    v=[m-(k+1)*m//r for k in range(q)]
    xk=[((k+1)*e)%r for k in range(q)]
    assert v[-1]==H and xk[-1]==x
    for k in range(q):
        for i in range(1,g): sizes[O(k,i)]=r; starts[O(k,i)]=k*L+s[i]
        sizes[S(k)]=e; starts[S(k)]=k*L+H
        sizes[E(k)]=r; starts[E(k)]=k*L+v[k]
    assert sum(sizes.values())==n
    w=[r]*C+[a]
    assert sum(w)==m
    ends=[q*L+s[j+1] for j in range(g)]
    assert all(ends[j]-s[j] in (n,n+1) for j in range(g))
    Q={key:[size*wj for wj in w] for key,size in sizes.items()}
    # color records, only materialized if requested; count-level checks always run
    colors={} if expand else None
    hole_total=defaultdict(int); row_holes=[0]*g
    def boundary(c,active,alloc,holes=None):
        if holes is None: holes={}
        by=[0]*g
        for key in active:
            vals=alloc[key]
            assert all(y>=0 for y in vals)
            assert sum(vals)+holes.get(key,0)==sizes[key]
            assert starts[key]<=c<starts[key]+L
            for j,val in enumerate(vals):
                assert val==0 or s[j]<=c<ends[j]
                by[j]+=val; Q[key][j]-=val
                assert Q[key][j]>=0
            hole_total[key]+=holes.get(key,0)
        for j in range(g):
            cap=w[j] if s[j]<=c<ends[j] else 0
            assert 0<=by[j]<=cap
            row_holes[j]+=cap-by[j]
        assert sum(by)>0
        if expand:
            assert c not in colors; colors[c]={k:list(z) for k,z in alloc.items()}
    # Greedy allocation of r aggregate missing incidences for each long small label.
    deficits=[[0]*g for _ in range(D)]
    rem=[e]*D
    for j in range(p,C):
        left=r
        for z in range(D):
            take=min(left,rem[z]); deficits[z][j]=take; rem[z]-=take; left-=take
        assert left==0
    for k in range(q+1):
        for i in range(g):
            # r-sized active groups labeled by ages
            ages={}
            if k==0: ages[i]='I'
            else: ages[i]=E(k-1)
            if k<q:
                for j in range(1,i+1): ages[i-j]=O(k,j)
            if k>0:
                for j in range(i+1,g): ages[g+i-j]=O(k-1,j)
            assert sorted(ages)==list(range(0 if k<q else i, i+1 if k==0 else g))
            for z,c in enumerate(range(k*L+s[i],k*L+s[i+1])):
                alloc={key:[0]*g for key in ages.values()}; holes={}
                if k==0:
                    cum=0
                    for j,key in sorted(ages.items()):
                        if i==C and j<C: cum+=deficits[z][j]
                        elif i!=C: cum=0
                        if i==C and j<C:
                            alloc[key][j]=r-cum; alloc[key][j+1]=cum
                        else: alloc[key][j]=r
                else:
                    alloc[S(k-1)]=[0]*g; alloc[S(k-1)][i]=e
                    for j,key in ages.items():
                        if i<=j<C:
                            alloc[key][j]=r-e; alloc[key][j+1]=e
                        else: alloc[key][j]=r
                    if c==t-1:
                        key=E(q-1); alloc[key][C]-=x; holes[key]=x
                boundary(c,list(alloc),alloc,holes)
    assert row_holes==[0]*p+[r]*(b-1)+[a]
    # Save the exact remaining pair demands. E groups are split across two segments.
    remQ={key:list(vals) for key,vals in Q.items()}
    def quota_y(k):
        return [r*k+(r if j<p else 0)+(d*e if j==0 else 0)+(e if j==p else 0) for j in range(C)]+[a*k+x]
    def quota_x(k):
        if k==0: return list(Q['I'])
        return [r*(q-k)]*C+[a*(q-k)-x]
    # Given an aggregate nonnegative table with margins ell*group sizes, detach
    # into ell color matrices using a regular bipartite multigraph. This exact
    # implementation uses augmenting-path matchings on cloned vertices.
    def detach(tab,colsizes,rowsizes,ell):
        assert ell>=0
        assert all(sum(tab[key])==ell*colsizes[key] for key in tab)
        assert [sum(tab[key][j] for key in tab) for j in range(len(rowsizes))]==[ell*z for z in rowsizes]
        assert all(y>=0 for v0 in tab.values() for y in v0)
        if not expand or ell==0: return None
        left=[]; right=[]
        for key,b0 in colsizes.items(): left.extend([key]*b0)
        for j,a0 in enumerate(rowsizes): right.extend([j]*a0)
        N=len(left); assert N==len(right)
        # Group-edge lists split into ell-stubs on each endpoint clone.
        offsets={}; cur=0
        for key,b0 in colsizes.items(): offsets[key]=cur; cur+=b0
        roff=[]; cur=0
        for a0 in rowsizes: roff.append(cur); cur+=a0
        lused=defaultdict(int); rused=[0]*len(rowsizes)
        adj=[defaultdict(int) for _ in range(N)]
        for key,vec in tab.items():
            for j,num in enumerate(vec):
                while num:
                    li=offsets[key]+lused[key]//ell; ri=roff[j]+rused[j]//ell
                    cnt=min(num,ell-lused[key]%ell,ell-rused[j]%ell)
                    adj[li][ri]+=cnt; lused[key]+=cnt; rused[j]+=cnt; num-=cnt
        result=[]
        for _ in range(ell):
            match=[-1]*N
            def aug(i,seen):
                for j,cnt in adj[i].items():
                    if cnt and j not in seen:
                        seen.add(j)
                        if match[j]<0 or aug(match[j],seen): match[j]=i; return True
                return False
            for i in range(N): assert aug(i,set())
            A={key:[0]*len(rowsizes) for key in colsizes}
            for j,i in enumerate(match):
                assert i>=0 and adj[i][j]>0; adj[i][j]-=1; A[left[i]][right[j]]+=1
            assert all(sum(A[key])==colsizes[key] for key in A)
            assert [sum(A[key][j] for key in A) for j in range(len(rowsizes))]==rowsizes
            result.append(A)
        return result
    for k in range(q):
        X='I' if k==0 else E(k-1); Y=E(k)
        ordinary=[O(k,i) for i in range(1,g)]; sk=S(k)
        groups=[X,Y]+ordinary+[sk]
        vp=L if k==0 else v[k-1]; xp=r if k==0 else xk[k-1]
        P=v[k]-H; J=vp-v[k]; T=L-vp
        assert P>=0 and J in (g,g+1) and T>=0 and P+J+T==h0
        holes={X:xp,Y:r-xk[k],sk:e,**{key:r for key in ordinary}}
        assert sum(holes.values())==J*r
        targets={X:quota_x(k),Y:quota_y(k),**{key:list(Q[key]) for key in ordinary+[sk]}}
        assert all(y>=0 for vec in targets.values() for y in vec)
        assert [sum(targets[key][j] for key in groups) for j in range(g)]==[h0*wj for wj in w]
        assert all(sum(targets[key])==sizes[key]*(J+(P if key!=Y else 0)+(T if key!=X else 0))-holes[key] for key in groups)
        # two clean blocks with signed correction to a single cyclic permutation
        def clean(ell,u,z,extra):
            assert r*ell==m*u+z
            tab={}
            for i,key in enumerate([extra]+ordinary):
                tab[key]=[r*u]*C+[a*u]
                tab[key][(-i)%g]+=z
            tab[sk]=[e*u]*C+[e*ell-C*e*u]
            ans=detach(tab,{key:sizes[key] for key in tab},w,ell)
            return tab,ans
        if k==0:
            u=q-1; zp=delta; zt=0
        else:
            u=q-k-1; zp=xk[k]-x; zt=r-xp
        pre,precols=clean(P,u,zp,X)
        tail,tailcols=clean(T,k,zt,Y)
        over={key:[targets[key][j]-pre.get(key,[0]*g)[j]-tail.get(key,[0]*g)[j] for j in range(g)]+[holes[key]] for key in groups}
        overcols=detach(over,{key:sizes[key] for key in groups},w+[r],J)
        for key in groups:
            hole_total[key]+=holes[key]
            for j,num in enumerate(targets[key]): remQ[key][j]-=num
        if expand:
            for lo,arr,isover in [(k*L+H,precols,False),(k*L+v[k],overcols,True),(k*L+vp,tailcols,False)]:
                for off,tab in enumerate(arr or []):
                    c=lo+off; assert c not in colors
                    colors[c]={key:vals[:g] for key,vals in tab.items()}
                    for key,vals in tab.items(): assert starts[key]<=c<starts[key]+L
    assert all(y==0 for vec in remQ.values() for y in vec)
    assert all(hole_total[key]==sizes[key] for key in sizes)
    if expand:
        assert set(colors)==set(range(t))
        sums={key:[0]*g for key in sizes}
        for c,A in colors.items():
            by=[0]*g
            for key,vec in A.items():
                assert starts[key]<=c<starts[key]+L and sum(vec)<=sizes[key]
                for j,num in enumerate(vec):
                    assert num>=0 and (not num or s[j]<=c<ends[j])
                    sums[key][j]+=num; by[j]+=num
            assert all(by[j]<=(w[j] if s[j]<=c<ends[j] else 0) for j in range(g))
            assert sum(by)>0
        assert all(sums[key]==[sizes[key]*wj for wj in w] for key in sizes)
    return t

if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--rmax',type=int,default=10); ap.add_argument('--gmax',type=int,default=10); ap.add_argument('--expand',action='store_true'); a=ap.parse_args()
    count=0
    for r in range(3,a.rmax+1):
        for d in range(1,r):
            for e in range(1,r):
                b=(d*e+r-1)//r
                if b<2: continue
                for g in range(b+1,a.gmax+1):
                    try: construct(g,r,d,e,a.expand)
                    except Exception: print('FAILED',g,r,d,e,flush=True); raise
                    count+=1
    print('PASS',count,'mixed-band parameter quadruples; expanded=',a.expand)
