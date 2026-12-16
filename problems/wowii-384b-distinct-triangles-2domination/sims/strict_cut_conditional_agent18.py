"""Class-conditioned exact even strict-cut profile certificates.
Run Python 3 with numpy and scipy. Floating assignment proposals are
verified by integer dual inequalities; failed proposals prove nothing.
Default K=15,14 proves h=30,28 exclusions.
"""
from functools import lru_cache
from fractions import Fraction
from math import comb
from itertools import product
import numpy as np
from scipy.optimize import linear_sum_assignment


def C(n,r): return comb(n,r) if 0<=r<=n else 0

def assignment_bound(columns):
    types=list(dict.fromkeys(columns)); group=[types.index(col) for col in columns]
    h,g=len(columns),len(types)
    cost=np.array(columns,dtype=np.int64).T
    rows,cols=linear_sum_assignment(cost)
    assert list(rows)==list(range(h)) and len(set(cols))==h
    chosen=[group[j] for j in cols]
    edges=[[min(types[j][i]-types[c][i] for i in range(h) if chosen[i]==c)
            for j in range(g)] for c in range(g)]
    v=[0]*g
    for _ in range(g):
        for c in range(g):
            for j in range(g): v[j]=min(v[j],v[c]+edges[c][j])
    u=[types[c][i]-v[c] for i,c in enumerate(chosen)]
    assert all(u[i]+v[j]<=types[j][i] for i in range(h) for j in range(g))
    lower=sum(u)+sum(v[c] for c in group)
    assert lower==sum(types[c][i] for i,c in enumerate(chosen))
    return lower

# six classes arranged A-tight, A-heavy, A-ordinary, B-tight, B-heavy, B-ordinary

def labels_for(K,mode):
    h=2*K
    return tuple(range(1,h+1)) if mode==0 else (0,*range(2,h+1)) if mode==1 else (2,*range(2,h+1))

@lru_cache(None)
def local_options(K,a,b,s,t,kind,L,W,mode):
    # own side A, opposite B; local options array neighbor vector + l + triangle bound.
    A=(a,s,K-a-s); B=(b,t,K-b-t); idx='THO'.index(kind)
    cap=list(A); cap[idx]-=1
    assert cap[idx]>=0
    h=2*K
    opts=[]
    if kind=='H' and not W: opts.append((0,0,0,0,0,0,2,h+1))
    # Enumerate internal and cross counts by category.
    for iT,iH,iO in product(*(range(v+1) for v in cap)):
        i=iT+iH+iO
        if kind!='H' and i>1: continue
        if kind=='T' and i!=1: continue
        # tight-tight own adjacency impossible when own side saturated from opposite H groups
        if kind=='T' and iT and t==2*a and a>=2: continue
        for cT,cH,cO in product(*(range(v+1) for v in B)):
            c=cT+cH+cO
            if c<=i: continue
            if kind=='T' and c!=2: continue
            if kind=='H' and cT==0: continue # heavy must touch opposite tight
            if s==2*b and b and cT != (kind=='H'): continue
            if t==2*a and a and kind=='T' and (cT or cO): continue
            if a==1 and kind=='T' and cH!=t: continue
            if kind=='T' and cH<max(0,t-2*(a-1)):continue
            # across edges to own neighbor set: apply row/column caps jointly
            # ordinary and tight own neighbors cannot reach opposite tight when saturated.
            if s==2*b and b:
                xT=cT*min(1,iH)
            else:
                xT=cT*min(1,i)
            # own tight cross budget in c_nonT: cap 2 or only heavy when t==2a
            xN=(iH+iO)*(cH+cO)+iT*(min(2,cH) if t==2*a and a else min(2,cH+cO))
            # an opposite tight has exactly one further cross neighbor besides center
            cross=xT+xN
            # edges between opposite neighbors: exact heavy count, nonheavy deg<=1
            non=cT+cO
            ecross=C(cH,2)+(non if cH else non//2)
            # own neighbors have consumed their own internal degree except heavy
            eown=C(iH,2)
            for l in range(2):
                if l<L: continue
                if kind=='T':
                    if l:continue
                else:
                    if i+c+l<3 or c+l<3 or (i+l>=2)!=(kind=='H'): continue
                if W and (c<2 or c+l!=3 or cH<2): continue
                u=min(C(i+c,2),cross+ecross+eown)+l
                opts.append((iT,iH,iO,cT,cH,cO,l,u))
    return np.array(opts,dtype=np.int64).reshape(-1,8)

@lru_cache(None)
def arrays(K,a,b,s,t,kind,L,W,mode):
    op=local_options(K,a,b,s,t,kind,L,W,mode)
    N=[a,s,K-a-s,b,t,K-b-t];N['THO'.index(kind)]-=1
    # precompute binomial tables indexed by sampled count, options
    zero=[];one=[];base=[]
    for j in range(6):
        n=N[j]; kmax=n+1 if j=='THO'.index(kind) else n
        zero.append(np.array([[C(n-int(d),k) for d in op[:,j]] for k in range(kmax+1)],dtype=np.int64))
        one.append(np.array([[int(d)*C(n-int(d),k-1) for d in op[:,j]] for k in range(kmax+1)],dtype=np.int64))
        base.append([C(n,k) for k in range(kmax+1)])
    return op,zero,one,base

@lru_cache(None)
def col(K,a,b,s,t,kind,L,W,mode,choice):
    op,z,o,bs=arrays(K,a,b,s,t,kind,L,W,mode)
    D=1
    sizes=(a,s,K-a-s,b,t,K-b-t)
    for n,k in zip(sizes,choice):D*=C(n,k)
    B=1
    for j in range(6):B*=bs[j][choice[j]]
    if not len(op): return ((2*K+1)*D,)* (2*K)
    zero=np.ones(len(op),dtype=np.int64);one=np.zeros(len(op),dtype=np.int64)
    for j in range(6):
        zz=z[j][choice[j]];oo=o[j][choice[j]]
        one=one*zz+zero*oo;zero=zero*zz
    success=B-np.where(op[:,6]<2,zero,0)-np.where(op[:,6]==0,one,0)
    assert np.min(success)>=0 and np.max(success)<=B
    # For every exact/low label x, minimum success over options supporting x.
    maxU=2*K+1
    best=np.full(maxU+1,(2*K+1)*D,dtype=np.int64)
    np.minimum.at(best,np.minimum(op[:,7],maxU),success)
    best=np.minimum.accumulate(best[::-1])[::-1]
    return tuple(map(int,best[list(labels_for(K,mode))]))


def bound(K,a,b,s,t,mode,cols,choice,cert=True):
    D=1
    sizes=(a,s,K-a-s,b,t,K-b-t)
    for n,k in zip(sizes,choice):D*=C(n,k)
    columns=[]
    for i,L,W in cols:
        side=i%2; kind='THO'[i//2]
        if side==0: columns.append(col(K,a,b,s,t,kind,L,W,mode,choice))
        else: columns.append(col(K,b,a,t,s,kind,L,W,mode,choice[3:]+choice[:3]))
    if cert: low=assignment_bound(columns)
    else:
        cost=np.array(columns,dtype=np.int64).T
        r,c=linear_sum_assignment(cost);low=int(cost[r,c].sum())
    return Fraction(low,D)


def search(K,a,b,s,t,mode,mod,ref=None,quick=False):
    sizes=(a,s,K-a-s,b,t,K-b-t)
    # unrefined or fixed swap witness profile
    if ref is None:
        remaining=[a,b,s,t,K-a-s,K-b-t]
        for i in mod:remaining[i]-=1
        cols=tuple([(i,0,0) for i in range(6) for _ in range(remaining[i])]+[(i,1,0) for i in mod])
    else: cols=ref
    choices=list(product(*(range(n+1) for n in sizes)))
    # Tight centers have few D-neighbors, while D-tight helps few centers.
    # Test small H+O subsets in roughly one-third sampling regime first.
    choices.sort(key=lambda c:(c[0]+c[3],abs(sum(c)-.35*(2*K)),abs(c[1]-.5*s)+abs(c[4]-.5*t),abs(sum(c[:3])-sum(c[3:]))))
    if quick: choices=choices[:1000]
    best=Fraction(-1); opt=None
    for choice in choices:
        v=bound(K,a,b,s,t,mode,cols,choice,False)
        if v>best:best=v;opt=choice
        if v>K:
            assert bound(K,a,b,s,t,mode,cols,choice,True)==v
            return v,choice,len(choices)
    assert opt is not None
    assert bound(K,a,b,s,t,mode,cols,opt,True)==best
    return best,opt,len(choices)

@lru_cache(None)
def compressed(K,a,b,s,t,kind,L,W,mode):
    op=local_options(K,a,b,s,t,kind,L,W,mode)
    return tuple(sorted(set((int(sum(row[:3])),int(sum(row[3:6])),int(row[6]),int(row[7])) for row in op)))

@lru_cache(None)
def side_col(K,a,b,s,t,kind,L,W,mode,m,n):
    D=C(K,m)*C(K,n);B=C(K-1,m)*C(K,n)
    V=[(2*K+1)*D]*(2*K+2)
    for i,c,l,u in compressed(K,a,b,s,t,kind,L,W,mode):
        w=B
        if l<2:w-=C(K-1-i,m)*C(K-c,n)
        if l==0:w-=i*C(K-1-i,m-1)*C(K-c,n)+c*C(K-1-i,m)*C(K-c,n-1)
        for j in range(min(2*K+1,u)+1):V[j]=min(V[j],w)
    return tuple(V[i] for i in labels_for(K,mode))

def side_search(K,a,b,s,t,mode,mod,ref=None):
    if ref is None:
        remaining=[a,b,s,t,K-a-s,K-b-t]
        for i in mod:remaining[i]-=1
        cols=tuple([(i,0,0) for i in range(6) for _ in range(remaining[i])]+[(i,1,0) for i in mod])
    else:cols=ref
    choices=sorted([(m,n) for m in range(1,K) for n in range(1,K)],key=lambda p:(abs(sum(p)-.36*(2*K)),abs(p[0]-p[1])))
    best=Fraction(-1);opt=None
    for m,n in choices:
        D=C(K,m)*C(K,n);columns=[]
        for i,L,W in cols:
            side=i%2;kind='THO'[i//2]
            if side==0:columns.append(side_col(K,a,b,s,t,kind,L,W,mode,m,n))
            else:columns.append(side_col(K,b,a,t,s,kind,L,W,mode,n,m))
        cost=np.array(columns,dtype=np.int64).T
        rr,cc=linear_sum_assignment(cost); low=int(cost[rr,cc].sum());v=Fraction(low,D)
        if v>best:best=v;opt=(m,n)
        if v>K:
            assert assignment_bound(columns)==low
            return v,(m,n)
    return best,opt
def cases(K):
    for a in range(4):
        for b in range(4-a):
            for s in range(min(2*b,K-a)+1):
                for t in range(min(2*a,K-b)+1):
                    sizes=[a,b,s,t,K-a-s,K-b-t]
                    for mode in range(3):
                        mods=[[]] if mode==0 else [[i,j] for i in [2,4] for j in [3,5]]
                        for mod in mods:
                            remaining=sizes[:]
                            for i in mod: remaining[i]-=1
                            if min(remaining)<0: continue
                            yield a,b,s,t,mode,mod




def prove(K):
    ncases=0;method=[0,0];bad=[];worst=None
    for a,b,s,t,mode,mod in cases(K):
        if (a,b,s,t)>(b,a,t,s):continue
        ncases+=1
        v,ch=side_search(K,a,b,s,t,mode,mod)
        how='side'
        if v<=K:
            v,ch,_=search(K,a,b,s,t,mode,mod,quick=True);how='class'
        if v<=K:
            bad.append(((a,b,s,t,mode,mod),v,ch));continue
        method[how=='class']+=1
        assert v>K
        item=(v,(a,b,s,t,mode,mod),ch,how)
        if worst is None or item[0]<worst[0]:worst=item
    print('K=',K,'profiles=',ncases,'side/class=',method,'unresolved=',len(bad),'worst=',worst,flush=True)
    for item in bad:print('UNRESOLVED',item,flush=True)
    return bad

if __name__=='__main__':
    import sys
    for K in map(int,sys.argv[1:] or [15,14]):
        bad=prove(K)
        if K in (15,14):assert not bad
    print('PASS: each reported exclusion has an exact integer dual certificate.',flush=True)
