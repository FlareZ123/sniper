#!/usr/bin/env python3
"""Exact B=1 clipped near-interval construction, with optional color expansion.
No solver or floating point. The split small stream is certified by a second
regular bipartite detachment with a joined pair of exceptional label clones.
"""
from collections import defaultdict
import argparse

def matching_decompose(adj,degree):
    n=len(adj)
    for _ in range(degree):
        match=[-1]*n
        def aug(i,seen):
            for j,cnt in adj[i].items():
                if cnt and j not in seen:
                    seen.add(j)
                    if match[j]<0 or aug(match[j],seen):
                        match[j]=i; return True
            return False
        for i in range(n): assert aug(i,set())
        edges=[]
        for j,i in enumerate(match):
            assert i>=0 and adj[i][j]>0
            adj[i][j]-=1; edges.append((i,j))
        yield edges
    assert all(not any(row.values()) for row in adj)

def detach(tab,colsizes,rowsizes,ell,expand):
    assert ell>=0 and set(tab)==set(colsizes)
    assert all(len(vec)==len(rowsizes) and min(vec)>=0 and sum(vec)==ell*colsizes[key] for key,vec in tab.items())
    assert [sum(vec[j] for vec in tab.values()) for j in range(len(rowsizes))]==[ell*z for z in rowsizes]
    if not expand or ell==0: return []
    left=[]; right=[]; offsets={}; roff=[]
    for key,b in colsizes.items(): offsets[key]=len(left); left.extend([key]*b)
    for j,a in enumerate(rowsizes): roff.append(len(right)); right.extend([j]*a)
    N=len(left); assert N==len(right)
    lused=defaultdict(int); rused=[0]*len(rowsizes)
    adj=[defaultdict(int) for _ in range(N)]
    for key,vec in tab.items():
        for j,num in enumerate(vec):
            while num:
                li=offsets[key]+lused[key]//ell; ri=roff[j]+rused[j]//ell
                cnt=min(num,ell-lused[key]%ell,ell-rused[j]%ell)
                adj[li][ri]+=cnt; lused[key]+=cnt; rused[j]+=cnt; num-=cnt
    result=[]
    for edges in matching_decompose(adj,ell):
        A={key:[0]*len(rowsizes) for key in tab}
        for i,j in edges: A[left[i]][right[j]]+=1
        assert all(sum(vec)==colsizes[key] for key,vec in A.items())
        assert [sum(vec[j] for vec in A.values()) for j in range(len(rowsizes))]==rowsizes
        result.append(A)
    return result

def split_stream(colors,e,W,g,Q):
    """Split e virtual columns into W early and e-W late, each proper per color.
    Degree-e label clones, plus one joined clone: W from label 0 and e-W
    from label g. Add dummy label/color edges to regularize, then decompose.
    Returns a pair of grouped per-color vectors with exact prescribed quotas.
    """
    # Make exact e-degree clones of row labels and one joined residual clone.
    # Keep edges individually labeled by their original row label; real pairs
    # can have parallel edges at the joined clone, tracked by a queue.
    B=len(colors); normal=[]; by_label=[]
    for j in range(g+1):
        count=Q if j<g else e-2
        by_label.append(list(range(len(normal),len(normal)+count)))
        normal.extend([j]*count)
    special=len(normal); normal.append(-1)
    A=len(normal); N=max(A,B)
    adj=[defaultdict(int) for _ in range(N)]
    labels=defaultdict(list); used=[0]*(g+1)
    for c,vec in enumerate(colors):
        assert sum(vec)<=e
        for j,num in enumerate(vec):
            for _ in range(num):
                p=used[j]//e
                i=by_label[j][p] if p<len(by_label[j]) else special
                if i==special: assert j in (0,g)
                adj[i][c]+=1; labels[i,c].append(j); used[j]+=1
    assert used==[e*Q+W]+[e*Q]*(g-1)+[e*(e-1)-W]
    ldef=[e-sum(row.values()) for row in adj]
    rdef=[e]*N
    for row in adj:
        for j,cnt in row.items(): rdef[j]-=cnt
    assert min(ldef+rdef)>=0 and sum(ldef)==sum(rdef)
    j=0
    for i,di in enumerate(ldef):
        while di:
            while not rdef[j]: j+=1
            x=min(di,rdef[j]); adj[i][j]+=x; labels[i,j].extend([-1]*x); di-=x; rdef[j]-=x
    early=[[0]*(g+1) for _ in colors]; late=[[0]*(g+1) for _ in colors]
    num_early=0
    for edges in matching_decompose(adj,e):
        actual=[(i,c,labels[i,c].pop()) for i,c in edges]
        special_label=next(j for i,c,j in actual if i==special)
        assert special_label in (0,g)
        early_flag=special_label==0; num_early+=early_flag
        table=early if early_flag else late
        for i,c,j in actual:
            if j>=0: table[c][j]+=1
    assert num_early==W
    assert [sum(v[j] for v in early) for j in range(g+1)]==[W*(Q+1)]+[W*Q]*(g-1)+[W*(e-2)]
    assert [sum(v[j] for v in late) for j in range(g+1)]==[(e-W)*Q]*g+[(e-W)*(e-1)]
    assert all(sum(v)<=W for v in early) and all(sum(v)<=e-W for v in late)
    assert all([a+b for a,b in zip(u,v)]==w for u,v,w in zip(early,late,colors))
    return early,late

def construct(g,r,d,e,expand=False):
    q=r-d; Q=q-1; D=d+1; C=g-1; m=g*r+e; L=m+1; n=q*m+r
    W=d*e-g*r; H=g*D+1; M=L-H; t=q*L+H
    assert g>=2 and 1<=e<r and q>=1 and 0<W<=e
    assert M==g*Q+e and t==n+d*(g-1)+g+1
    assert (d*e+r-1)//r==g+1
    O=lambda k,i:('O',k,i); E=lambda k:('E',k); S=lambda k:('S',k)
    Se=lambda k:('Se',k); Sl=lambda k:('Sl',k)
    v=[m-(k+1)*m//r for k in range(q)]; x=[(k+1)*e%r for k in range(q)]
    assert v[-1]==H and x[-1]==r-W
    sizes={'I':r}; starts={'I':0}
    for k in range(q):
        for i in range(1,g): sizes[O(k,i)]=r; starts[O(k,i)]=k*L+i*D
        sizes[E(k)]=r; starts[E(k)]=k*L+v[k]
        sizes[Se(k)]=W; starts[Se(k)]=k*L+g*D
        if e-W: sizes[Sl(k)]=e-W; starts[Sl(k)]=k*L+H
    assert sum(sizes.values())==n
    w=[r]*g+[e]; rs=[j*D for j in range(g)]+[C*D+1]; re=[q*L+(j+1)*D for j in range(g)]+[t]
    assert all(b-a==n+1 for a,b in zip(rs,re))
    R={key:[b*z for z in w] for key,b in sizes.items()}
    holes=defaultdict(int); rowholes=[0]*(g+1); colors={} if expand else None
    def record(c,A,h=None):
        if h is None:h={}
        rows=[0]*(g+1)
        for key,vec in A.items():
            assert starts[key]<=c<starts[key]+L
            assert min(vec)>=0 and sum(vec)+h.get(key,0)==sizes[key]
            holes[key]+=h.get(key,0)
            for j,num in enumerate(vec):
                assert not num or rs[j]<=c<re[j]
                rows[j]+=num; R[key][j]-=num
                assert R[key][j]>=0,(g,r,d,e,key,j,R[key][j],c)
        for j,num in enumerate(rows):
            cap=w[j] if rs[j]<=c<re[j] else 0
            assert num<=cap; rowholes[j]+=cap-num
        assert sum(rows)>0
        if expand:
            assert c not in colors; colors[c]={k:list(z) for k,z in A.items()}
    # Initial overlap, D-1 colors, e holes each color; each large label r holes.
    cap=[e]*(D-1); deficits=[[0]*g for _ in cap]
    for j in range(g):
        rem=r
        for z in range(D-1):
            a=min(rem,cap[z]); deficits[z][j]=a; cap[z]-=a; rem-=a
        assert rem==0
    assert sum(cap)==W
    for k in range(q+1):
        for i in range(g):
            ages={i:'I' if k==0 else E(k-1)}
            if k<q:
                for j in range(1,i+1): ages[i-j]=O(k,j)
            if k>0:
                for j in range(i+1,g): ages[g+i-j]=O(k-1,j)
            assert sorted(ages)==list(range(0 if k<q else i,i+1 if k==0 else g))
            for z,c in enumerate(range(k*L+i*D,k*L+(i+1)*D)):
                A={key:[0]*(g+1) for key in ages.values()}
                if k==0:
                    cum=0
                    for j,key in sorted(ages.items()):
                        if i==C and z>0: cum+=deficits[z-1][j]
                        A[key][j]=r-cum; A[key][j+1]+=cum
                else:
                    for j,key in ages.items():
                        shift=e if i<=j else 0
                        if j==i and z==0: shift-=W
                        A[key][j]=r-shift; A[key][j+1]=shift
                    A[Se(k-1)]=[0]*(g+1); A[Se(k-1)][i+(z==0)]=W
                    if e-W: A[Sl(k-1)]=[0]*(g+1); A[Sl(k-1)][i]=e-W
                record(c,A)
        # Single extra color at offset gD; the early/late small streams meet here.
        c=k*L+g*D
        if k<q:
            A={key:[0]*(g+1) for key in ages.values()}
            for j,key in ages.items(): A[key][j]=r
            A[Se(k)]=[0]*(g+1); A[Se(k)][g]=W
            if k>0 and e-W:
                A[Sl(k-1)]=[0]*(g+1); A[Sl(k-1)][g]=e-W
            record(c,A)
        else:
            A={E(k-1):[0]*g+[W]}
            if e-W: A[Sl(k-1)]=[0]*g+[e-W]
            record(c,A,{E(k-1):r-W})
    assert rowholes==[r]*g+[e]
    # Merge the two small column streams only inside each common residual segment.
    merged={key:list(vec) for key,vec in R.items() if not (isinstance(key,tuple) and key[0] in ('Se','Sl'))}
    for k in range(q):
        assert R[Se(k)]==[W*(Q+1)]+[W*Q]*(g-1)+[W*(e-2)]
        if e-W: assert R[Sl(k)]==[(e-W)*Q]*g+[(e-W)*(e-1)]
        merged[S(k)]=[e*Q+W]+[e*Q]*(g-1)+[e*(e-1)-W]
    merged_sizes={key:(e if isinstance(key,tuple) and key[0]=='S' else sizes[key]) for key in merged}
    residual_holes=defaultdict(int); remaining={key:list(vec) for key,vec in merged.items()}
    for k in range(q):
        X='I' if k==0 else E(k-1); Y=E(k); os=[O(k,i) for i in range(1,g)]; sk=S(k)
        groups=[X,Y]+os+[sk]; vp=L if k==0 else v[k-1]; xp=r if k==0 else x[k-1]
        P=v[k]-H; J=vp-v[k]; T=L-vp
        assert P>=0 and J in (g,g+1) and T>=0 and P+J+T==M
        h={X:xp,Y:r-x[k],sk:e,**{key:r for key in os}}
        assert sum(h.values())==J*r
        tx=list(merged[X]) if k==0 else [r*(q-k)]*(g-1)+[r*(q-k-1),e*(q-k)+W]
        ty=[m+r*k]+[r*k]*(g-1)+[e*k]
        target={X:tx,Y:ty,**{key:list(merged[key]) for key in os+[sk]}}
        assert all(min(vec)>=0 for vec in target.values())
        assert [sum(vec[j] for vec in target.values()) for j in range(g+1)]==[z*M for z in w]
        assert all(sum(target[key])==merged_sizes[key]*(J+(P if key!=Y else 0)+(T if key!=X else 0))-h[key] for key in groups)
        u=Q-k; z=W-r+x[k]; zt=0 if k==0 else r-xp
        assert r*P==m*u+z and r*T==m*k+zt
        pre={key:[merged_sizes[key]*u]*g+[0] for key in [X]+os+[sk]}
        tail={key:[merged_sizes[key]*k]*g+[0] for key in [Y]+os+[sk]}
        for i,key in enumerate(os,1):
            j0=C-i; pre[key][j0+1]+=z
            if k>0: tail[key][j0]-=r; tail[key][j0+1]+=r+zt
        if k==0:
            f=max(0,z); pre[sk][0]+=f; pre[X][0]+=z-f
        else:
            pre[X][0]+=z; tail[Y][0]+=zt+r; tail[Y][C]-=r
        for tab,ell in ((pre,P),(tail,T)):
            for key,vec in tab.items(): vec[-1]=merged_sizes[key]*ell-sum(vec[:-1])
        pc=detach(pre,{key:merged_sizes[key] for key in pre},w,P,expand)
        tc=detach(tail,{key:merged_sizes[key] for key in tail},w,T,expand)
        ov={key:[target[key][j]-pre.get(key,[0]*(g+1))[j]-tail.get(key,[0]*(g+1))[j] for j in range(g+1)]+[h[key]] for key in groups}
        jc=detach(ov,{key:merged_sizes[key] for key in groups},w+[r],J,expand)
        for key in groups:
            residual_holes[key]+=h[key]
            for j,num in enumerate(target[key]): remaining[key][j]-=num
        if expand:
            # Split the small stream over every residual color using exact regular graph matchings.
            allc=[{key:vec[:g+1] for key,vec in tab.items()} for tab in pc+jc+tc]
            assert len(allc)==M
            ee,ll=split_stream([tab[sk] for tab in allc],e,W,g,Q)
            for off,tab in enumerate(allc):
                del tab[sk]; tab[Se(k)]=ee[off]
                if e-W: tab[Sl(k)]=ll[off]
                hh={key:sizes[key]-sum(vec) for key,vec in tab.items()}
                record(k*L+H+off,tab,hh)
    assert all(not any(vec) for vec in remaining.values())
    assert all(residual_holes[key]+holes[key]==sizes[key] for key in sizes if key in residual_holes) if not expand else True
    assert all(residual_holes[S(k)]==e for k in range(q))
    if expand:
        assert set(colors)==set(range(t))
        assert all(not any(vec) for vec in R.values())
        assert all(holes[key]==sizes[key] for key in sizes)
        assert rowholes==[r]*g+[e]
    return t

if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--rmax',type=int,default=30); ap.add_argument('--gmax',type=int,default=20); ap.add_argument('--expand',action='store_true'); a=ap.parse_args()
    count=0
    for r in range(3,a.rmax+1):
        for d in range(1,r):
            for e in range(1,r):
                for g in range(2,min(a.gmax,(d*e-1)//r)+1):
                    if not 0<d*e-g*r<=e: continue
                    try: construct(g,r,d,e,a.expand)
                    except Exception: print('FAILED',g,r,d,e,flush=True); raise
                    count+=1
    print('PASS',count,'B=1 clipped parameter quadruples; expanded=',a.expand)
