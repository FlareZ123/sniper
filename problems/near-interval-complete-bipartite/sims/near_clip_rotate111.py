#!/usr/bin/env python3
"""Higher clipped offsets with cyclic rotations; exact aggregate tables."""
from collections import defaultdict
import argparse
from near_clip_one111 import detach, matching_decompose

def split_stream(colors,e,x,g,Q,B):
    early=e-x; late=x
    # Q+B-1 full label-0 clones, Q others, e-2B small clones;
    # join the remaining early label-0 and late small-label edges.
    counts=[Q+B-1]+[Q]*(g-1)+[e-2*B]
    clone=[]; normal=[]
    for j,cnt in enumerate(counts):
        clone.append(list(range(len(normal),len(normal)+cnt))); normal.extend([j]*cnt)
    sp=len(normal); normal.append(-1)
    N=max(len(colors),len(normal)); adj=[defaultdict(int) for _ in range(N)]
    labs=defaultdict(list); used=[0]*(g+1)
    for c,vec in enumerate(colors):
        assert sum(vec)<=e
        for j,num in enumerate(vec):
            for _ in range(num):
                p=used[j]//e; i=clone[j][p] if p<len(clone[j]) else sp
                assert i!=sp or j in (0,g)
                adj[i][c]+=1; labs[i,c].append(j); used[j]+=1
    assert used==[e*Q+e*B-x]+[e*Q]*(g-1)+[e*(e-2*B)+x]
    ld=[e-sum(v.values()) for v in adj]; rd=[e]*N
    for v in adj:
        for j,num in v.items():rd[j]-=num
    assert min(ld+rd)>=0 and sum(ld)==sum(rd)
    j=0
    for i,di in enumerate(ld):
        while di:
            while not rd[j]:j+=1
            z=min(di,rd[j]); adj[i][j]+=z; labs[i,j].extend([-1]*z); di-=z; rd[j]-=z
    A=[[0]*(g+1) for _ in colors]; C=[[0]*(g+1) for _ in colors]; ne=0
    for edges in matching_decompose(adj,e):
        es=[(i,c,labs[i,c].pop()) for i,c in edges]
        label=next(j for i,c,j in es if i==sp); assert label in (0,g)
        ne+=label==0; tab=A if label==0 else C
        for i,c,j in es:
            if j>=0:tab[c][j]+=1
    assert ne==early
    assert [sum(v[j] for v in A) for j in range(g+1)]==[early*(Q+B)]+[early*Q]*(g-1)+[early*(e-2*B)]
    assert [sum(v[j] for v in C) for j in range(g+1)]==[late*(Q+B-1)]+[late*Q]*(g-1)+[late*(e-2*B+1)]
    assert all(sum(v)<=early for v in A) and all(sum(v)<=late for v in C)
    assert all([a+b for a,b in zip(u,v)]==w for u,v,w in zip(A,C,colors))
    return A,C

def construct(g,r,d,e,expand=False):
    q=r-d; Q=q-1; D=d+1; C=g-1; m=g*r+e; L=m+1; n=q*m+r
    W=d*e-g*r; B=(W+e-1)//e; x0=e*B-W; H=g*D+B; M=L-H; t=q*L+H
    assert 2<=B<=g-1 and r*(B-1)<W<=e*B and W+e-r<=e*(e-g-B)
    assert q>=2 and e>=2*B+1 and M==g*Q+e+1-B
    assert t==n+d*(g-1)+g+B and 0<=x0<e
    O=lambda k,i:('O',k,i); E=lambda k:('E',k); S=lambda k:('S',k)
    Se=lambda k:('Se',k); Sl=lambda k:('Sl',k)
    v=[m-(k+1)*m//r for k in range(q)]; x=[(k+1)*e%r for k in range(q)]
    assert v[-1]==H and x[-1]==r*B-W
    sizes={'I':r}; starts={'I':0}
    for k in range(q):
        for i in range(1,g):sizes[O(k,i)]=r;starts[O(k,i)]=k*L+i*D
        sizes[E(k)]=r;starts[E(k)]=k*L+v[k]
        sizes[Se(k)]=e-x0;starts[Se(k)]=k*L+g*D
        if x0:sizes[Sl(k)]=x0;starts[Sl(k)]=k*L+g*D+1
    assert sum(sizes.values())==n
    w=[r]*g+[e]; rs=[j*D for j in range(g)]+[C*D+B]; re=[q*L+(j+1)*D for j in range(g)]+[t]
    assert all(b-a==n+1 for a,b in zip(rs,re))
    R={key:[a*z for z in w] for key,a in sizes.items()}; holes=defaultdict(int); rowholes=[0]*(g+1)
    colors={} if expand else None
    def record(c,A,h=None):
        if h is None:h={}
        rows=[0]*(g+1)
        for key,vec in A.items():
            assert starts[key]<=c<starts[key]+L and min(vec)>=0 and sum(vec)+h.get(key,0)==sizes[key]
            holes[key]+=h.get(key,0)
            for j,num in enumerate(vec):
                assert not num or rs[j]<=c<re[j]
                rows[j]+=num;R[key][j]-=num
                assert R[key][j]>=0,(key,j,c,R[key][j])
        for j,num in enumerate(rows):
            cap=w[j] if rs[j]<=c<re[j] else 0
            assert num<=cap;rowholes[j]+=cap-num
        assert sum(rows)>0
        if expand:
            assert c not in colors;colors[c]=A
    cap=[e]*(D-B); deficits=[[0]*g for _ in cap]
    for j in range(g):
        rem=r
        for a in range(D-B):
            z=min(rem,cap[a]);cap[a]-=z;deficits[a][j]=z;rem-=z
        assert rem==0
    assert sum(cap)==e-x0
    for k in range(q+1):
        for i in range(g):
            ages={i:'I' if k==0 else E(k-1)}
            if k<q:
                for j in range(1,i+1):ages[i-j]=O(k,j)
            if k>0:
                for j in range(i+1,g):ages[g+i-j]=O(k-1,j)
            assert sorted(ages)==list(range(0 if k<q else i,i+1 if k==0 else g))
            for z,c in enumerate(range(k*L+i*D,k*L+(i+1)*D)):
                A={key:[0]*(g+1) for key in ages.values()}
                if k==0:
                    cum=0
                    for j,key in sorted(ages.items()):
                        if i==C and z>=B:cum+=deficits[z-B][j]
                        A[key][j]=r-cum;A[key][j+1]=cum
                else:
                    early=e-x0 if z<B else 0;late=x0 if z<B-1 else 0
                    for j,key in ages.items():
                        shift=e if i<=j else 0
                        if j==i:shift-=early+late
                        A[key][j]=r-shift;A[key][j+1]=shift
                    A[Se(k-1)]=[0]*(g+1);A[Se(k-1)][i]=e-x0-early;A[Se(k-1)][i+1]=early
                    if x0:
                        A[Sl(k-1)]=[0]*(g+1);A[Sl(k-1)][i]=x0-late;A[Sl(k-1)][i+1]=late
                record(c,A)
        for a in range(B):
            c=k*L+g*D+a
            if k<q:
                A={key:[0]*(g+1) for key in ages.values()}
                for j,key in ages.items():A[key][(j-a)%g]=r
                A[Se(k)]=[0]*g+[e-x0]
                if x0:
                    if a:A[Sl(k)]=[0]*g+[x0]
                    elif k:A[Sl(k-1)]=[0]*g+[x0]
                record(c,A)
            else:
                z=e-x0 if a==0 else e;A={E(k-1):[0]*g+[z]}
                if a==0 and x0:A[Sl(k-1)]=[0]*g+[x0]
                record(c,A,{E(k-1):r-z})
    assert rowholes==[r]*g+[e]
    assert holes[E(q-1)]==x[-1]
    merged={key:list(vec) for key,vec in R.items() if not (isinstance(key,tuple) and key[0] in ('Se','Sl'))}
    for k in range(q):
        assert R[Se(k)]==[(e-x0)*(Q+B)]+[(e-x0)*Q]*(g-1)+[(e-x0)*(e-2*B)]
        if x0:assert R[Sl(k)]==[x0*(Q+B-1)]+[x0*Q]*(g-1)+[x0*(e-2*B+1)]
        merged[S(k)]=[e*Q+W]+[e*Q]*(g-1)+[e*(e-B)-W]
    ms={key:(e if isinstance(key,tuple) and key[0]=='S' else sizes[key]) for key in merged}
    rem={key:list(vec) for key,vec in merged.items()}; residual_holes=defaultdict(int)
    def labels(j):return [(j-a)%g for a in range(B)]
    NC=set(labels(C));assert 0 not in NC
    for k in range(q):
        X='I' if k==0 else E(k-1);Y=E(k);os=[O(k,i) for i in range(1,g)];sk=S(k)
        groups=[X,Y]+os+[sk];vp=L if k==0 else v[k-1];xp=r if k==0 else x[k-1]
        P=v[k]-H;J=vp-v[k];T=L-vp
        assert P>=0 and J in (g,g+1) and T>=0 and P+J+T==M
        h={X:xp,Y:r-x[k],sk:e,**{key:r for key in os}}
        assert sum(h.values())==r*J
        tx=list(merged[X]) if k==0 else [r*(q-k-(j in NC)) for j in range(g)]+[e*(q-k)+W]
        ty=[m+r*k]+[r*k]*(g-1)+[e*k]
        target={X:tx,Y:ty,**{key:list(merged[key]) for key in os+[sk]}}
        assert all(min(vec)>=0 for vec in target.values())
        assert [sum(vec[j] for vec in target.values()) for j in range(g+1)]==[z*M for z in w]
        assert all(sum(target[key])==ms[key]*(J+(P if key!=Y else 0)+(T if key!=X else 0))-h[key] for key in groups)
        u=Q-k;z=W-r*B+x[k];zt=0 if k==0 else r-xp
        assert r*P==m*u+z and r*T==m*k+zt
        pre={key:[ms[key]*u]*g+[0] for key in [X]+os+[sk]};tail={key:[ms[key]*k]*g+[0] for key in [Y]+os+[sk]}
        if k==0:
            f=W+e-r;assert f>=0
            for i,key in enumerate(os,1):
                j=C-i
                for l in labels(j):pre[key][l]-=r
                pre[key][j]+=r;pre[key][j+1]+=f
            for l in NC:pre[X][l]-=r
            pre[X][C]+=r;pre[sk][0]+=f
        else:
            pre[X][0]+=z
            for i,key in enumerate(os,1):
                j=C-i;pre[key][j+1]+=z
                for l in labels(j):tail[key][l]-=r
                tail[key][j+1]+=r*B+zt
            for l in NC:tail[Y][l]-=r
            tail[Y][0]+=r*B+zt
        for tab,ell in ((pre,P),(tail,T)):
            for key,vec in tab.items():vec[-1]=ms[key]*ell-sum(vec[:-1])
        pc=detach(pre,{key:ms[key] for key in pre},w,P,expand);tc=detach(tail,{key:ms[key] for key in tail},w,T,expand)
        ov={key:[target[key][j]-pre.get(key,[0]*(g+1))[j]-tail.get(key,[0]*(g+1))[j] for j in range(g+1)]+[h[key]] for key in groups}
        jc=detach(ov,{key:ms[key] for key in groups},w+[r],J,expand)
        for key in groups:
            residual_holes[key]+=h[key]
            for j,num in enumerate(target[key]):rem[key][j]-=num
        if expand:
            allc=[{key:vec[:g+1] for key,vec in tab.items()} for tab in pc+jc+tc];assert len(allc)==M
            ee,ll=split_stream([tab[sk] for tab in allc],e,x0,g,Q,B)
            for off,tab in enumerate(allc):
                del tab[sk];tab[Se(k)]=ee[off]
                if x0:tab[Sl(k)]=ll[off]
                record(k*L+H+off,tab,{key:sizes[key]-sum(vec) for key,vec in tab.items()})
    assert all(not any(vec) for vec in rem.values())
    if expand:
        assert set(colors)==set(range(t)) and all(not any(vec) for vec in R.values())
        assert all(holes[key]==sizes[key] for key in sizes) and rowholes==[r]*g+[e]
    else:
        assert all(residual_holes[key]+holes[key]==sizes[key] for key in sizes if key in residual_holes)
        assert all(residual_holes[S(k)]==e for k in range(q))
    return t

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--rmax',type=int,default=30);ap.add_argument('--gmax',type=int,default=20);ap.add_argument('--expand',action='store_true');a=ap.parse_args()
    count=0;bs=defaultdict(int)
    for r in range(4,a.rmax+1):
        for d in range(1,r):
            for e in range(1,r):
                for g in range(3,min(a.gmax,(d*e-1)//r)+1):
                    W=d*e-g*r;B=(W+e-1)//e
                    if not(2<=B<=g-1 and r*(B-1)<W<=e*B and W+e-r<=e*(e-g-B)):continue
                    try:construct(g,r,d,e,a.expand)
                    except Exception:print('FAILED',g,r,d,e,B,flush=True);raise
                    count+=1;bs[B]+=1
    print('PASS',count,'rotating clipped cases; B distribution',dict(bs),'expanded=',a.expand)
