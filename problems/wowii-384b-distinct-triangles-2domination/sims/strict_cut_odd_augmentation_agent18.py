"""Odd-order strict-cut profiles with low-vertex augmentation.
SciPy proposes assignments; exact integer duals prove exclusions.
"""
from functools import lru_cache
from fractions import Fraction
from math import comb
from itertools import product, combinations
import sys
import numpy as np
from scipy.optimize import linear_sum_assignment


def C(n,r): return comb(n,r) if 0<=r<=n else 0

@lru_cache(None)
def edge_bound(c,s,z):
    return max(min(C(c,2),C(j,2)+(2*q+n+min(j,2)*q+min(j,1)*n)//2)
               for j in range(min(c,s)+1) for q in range(min(c-j,z)+1) for n in [c-j-q])

@lru_cache(None)
def own_bound(c,s,z):
    return max(min(C(c,2),C(j,2)+(q+(q if j else 0))//2)
               for j in range(min(c,s)+1) for q in range(min(c-j,z)+1))

@lru_cache(None)
def options(K,J,s,t,zs,zt,kind,strict,cap,margin,sat,marked):
    h=K+J
    if kind=='T3':
        return () if marked else ((1,2,0,3),)+(((1,1,1,2),) if not strict and margin==0 else ())
    if kind=='T4':
        return () if marked else ((2,2,0,6 if zs<=1 else 5 if zs==2 else 4),)
    result=[]
    for i in range(K):
        for c in range(i+strict,J+1):
            for l in range(3):
                # l=2 represents all actual l>=2; hence do not impose c+l>=3 or degree>=3 on it.
                if (l<2 and (i+c+l<3 or c+l<3)) or (i+l>=2)!=kind.startswith('H'):
                    continue
                if marked and (l<marked or c-i<margin): continue
                if kind=='HT' and c-i<2:continue
                effective_z=0 if strict and (kind=='HS' or c-i==1 or (sat and kind=='O')) else zt
                B=i*c+edge_bound(c,t,effective_z)
                if strict and kind.startswith('H'):
                    # A required tight opposite neighbor has <=2 own high neighbors
                    # and at most one remaining cross neighbor.
                    if c==0: continue
                    B=min(B,i*(c-1)+min(i,1)+edge_bound(c-1,t,0 if sat or kind=='HS' else max(0,zt-1))+min(c-1,2 if kind=='HT' else 1))
                U=min(C(i+c,2),B+own_bound(i,max(0,s-kind.startswith('H')),zs))+(min(l,cap) if c-i>=margin else 0)
                if U>=2: result.append((i,c,l,min(h+1,U)))
    return tuple(result)

def max_adj(p):
    return max(min(p,C(p,2)),3*(p-1)//2 if p>=2 else 0,2*p-4 if p>=2 else 0)


@lru_cache(None)
def pair_feasible(p,a,b,t,z):
    """Necessary pair-coverage inequality for p unblocked A-heavy vertices."""
    d=a+b-z
    if not 0<=d<=2:return False
    tied_max=6 if z<=1 else 5 if z==2 else 4
    for D in combinations(range(2,4),d):
        for Z in combinations([L for L in range(2,tied_max+1) if L not in D],z):
            available=[L for L in range(2,7) if L not in D+Z]
            high=min(t,2,2*(a-z))
            for r in range(p+1):
                f=p-r
                e=f if r==0 else 3*f//2 if r==1 else 2*f
                e=min(e,C(p,2))
                cap=high+sum(max(1,min(3,6-L+C(min(r,3),2))) for L in available)
                if r==2 and e==2*f:
                    # At equality each fragile vertex has both nonfragile vertices
                    # as its two own-side neighbors; high-label triple guards cover <=1 useful pair.
                    eqcap=high+sum(3 if L<=3 else 1 for L in available)
                    if C(p,2)<=max(e-1+cap,e+eqcap):return True
                elif C(p,2)<=e+cap:return True
    return False


def profiles(h,aug):
    K,J=(h+1)//2,h//2
    for a in range(min(4 if aug else 3,K)+1):
        for b in range(min(2,J,(4 if aug else 3)-a)+1):
            extra=max(p for p in range(K+1) if C(p,2)-max_adj(p)<=3*(5-a-b)+2)
            for s in range(min(2*b+extra,K-a)+1):
                for t in range(min(2*a,J-b)+1):
                    if s>2*b+max(p for p in range(K+1) if C(p,2)-max_adj(p)<=3*(5-a-b)+min(2,t,2*(2-b))): continue
                    if aug and s>2*b+2: continue
                    zmax=min(a,3 if aug and a+b<4 else 2)
                    if not aug and t>=2*a-1:zmax=min(zmax,1)
                    zs=[z for z in range(zmax+1) if any(pair_feasible(p,a,b,t,z) for p in range(max(0,s-2*b),min(s,2 if aug else s)+1))]
                    if not zs:continue
                    for z in zs:yield a,b,s,t,z


def assignment_bound(columns):
    types=list(dict.fromkeys(columns)); group=[types.index(col) for col in columns]
    h,g=len(columns),len(types)
    cost=np.array(columns,dtype=np.int64).T
    rows,cols=linear_sum_assignment(cost)
    assert list(rows)==list(range(h)) and len(set(cols))==h
    chosen=[group[j] for j in cols]
    lower=sum(types[c][i] for i,c in enumerate(chosen))
    return lower,types,group,chosen


def verify_dual(lower,types,group,chosen):
    h,g=len(group),len(types)
    edges=[[min(types[j][i]-types[c][i] for i in range(h) if chosen[i]==c)
            for j in range(g)] for c in range(g)]
    v=[0]*g
    for _ in range(g):
        for c in range(g):
            for j in range(g):v[j]=min(v[j],v[c]+edges[c][j])
    u=[types[c][i]-v[c] for i,c in enumerate(chosen)]
    assert all(u[i]+v[j]<=types[j][i] for i in range(h) for j in range(g))
    assert lower==sum(u)+sum(v[c] for c in group)


def prove(h,aug):
    K,J=(h+1)//2,h//2
    Qs=sorted([(m,n) for m in range(K+1) for n in range(J+1) if m+n<K],
              key=lambda q:(abs(q[0]-.32*K)+abs(q[1]-.32*J),q))
    Q=np.array([C(K,m)*C(J,n) for m,n in Qs],dtype=np.int64)
    # Counts of samples in which the guaranteed extra low vertex is addable.
    bonus=[np.array([C(K-1,m-1)*C(J-1,n-1) for m,n in Qs],dtype=np.int64),
           np.array([C(K-2,m-2)*C(J,n) for m,n in Qs],dtype=np.int64)]
    bcount=np.array([[C(n,m) for m in range(K+1)] for n in range(K+1)],dtype=np.int64)
    @lru_cache(None)
    def weights(S,T,s,t,zs,zt,kind,strict,cap,margin,sat,marked):
        own,cross=(np.array([n for m,n in Qs]),np.array([m for m,n in Qs])) if strict else (np.array([m for m,n in Qs]),np.array([n for m,n in Qs]))
        W=np.broadcast_to((h+1)*Q[:,None],(len(Qs),h)).copy()
        for i,c,l,U in options(S,T,s,t,zs,zt,kind,strict,cap,margin,sat,marked):
            D0=bcount[S-1,own]*bcount[T,cross]
            zero=bcount[S-1-i,own]*bcount[T-c,cross]
            one=i*np.where(own>0,bcount[S-1-i,own-1],0)*bcount[T-c,cross]+c*bcount[S-1-i,own]*np.where(cross>0,bcount[T-c,cross-1],0)
            w=D0 if l==2 else D0-zero-(one if l==0 else 0)
            W[:,U-2]=np.minimum(W[:,U-2],w)
        W=np.minimum.accumulate(W[:,::-1],axis=1)[:,::-1]
        return W
    worst=None;fail=[];counts=[0,0];test=0;worst_sample=None;solved_samples={}
    for a,b,s,t,z in profiles(h,aug):
        sizes=[a,b,s,t,K-a-s,J-b-t]
        # D: one augmentable low. C: no D under any max high cut.
        cases=[(0,[],1)] if aug else []
        if not aug:
            # Matching case: both marked low-triangle endpoints have l>=1.
            for i,j in product((2,4),(3,5)):
                if sizes[i] and sizes[j]: cases.append((0,[(i,1,1),(j,1,1)],1))
            # A unique B vertex may have two crossing low attachments.
            # Its two attachments permit a K-set after replacing it in B, so s<=2b+2.
            if s<=2*b+2 and t:
                # Double vertex is heavy (l>=2); the crossing triangle's B endpoint can be it or elsewhere.
                for i,j in product((2,4),(3,5)):
                    if sizes[i] and sizes[j]:
                        if j==3: cases.append((1,[(i,1,1),(3,2,2)],2))
                        if sizes[3]>(j==3): cases.append((1,[(i,1,1),(j,1,1),(3,2,2)],2))
        for double,marks,bonus_mult in cases:
          for q in range(max(0,t-2*(a-z)),min(t,2*z)+1):
           for marktypes in product(('HS','HT'),repeat=sum(i==3 for i,l,cap in marks)):
            qt=marktypes.count('HT');qs=marktypes.count('HS')
            if qt>q or qs>t-q:continue
            A_cap=2 if aug else 1;B_cap=1
            A_margin=0 if aug else 1;B_margin=0 if aug else 2
            specs=[(K,J,s,t,z,0,'T3',0,A_cap,A_margin,False),(J,K,t,s,0,z,'T3',1,B_cap,B_margin,t==2*a and a>0),
                   (K,J,s,t,z,0,'H',0,A_cap,A_margin,False),(J,K,t,s,0,z,'HS',1,B_cap,B_margin,t==2*a and a>0),
                   (K,J,s,t,z,0,'O',0,A_cap,A_margin,False),(J,K,t,s,0,z,'O',1,B_cap,B_margin,t==2*a and a>0)]
            remaining=sizes[:]
            for i,l,cap in marks:remaining[i]-=1
            assert min(remaining)>=0
            W=[(weights(*sp,0),remaining[i]) for i,sp in enumerate(specs) if i not in (0,3) and remaining[i]]
            bspec=specs[3]
            for k,kind in [(q-qt,'HT'),(t-q-qs,'HS')]:
                if k:W.append((weights(*bspec[:6],kind,*bspec[7:],0),k))
            if a-z:W.append((weights(*specs[0],0),a-z))
            if z:W.append((weights(K,J,s,t,z,0,'T4',0,A_cap,A_margin,False,0),z))
            markiter=iter(marktypes)
            for i,l,cap in marks:
                sp=specs[i]
                if i==3:sp=sp[:6]+(next(markiter),)+sp[7:]
                W.append((weights(*sp[:-3],cap,sp[-2],sp[-1],l),1))
            best=None;success=False
            order=sorted(range(len(Qs)),key=lambda i:(-solved_samples.get(i,0),i))
            for qi in order:
                cols=[tuple(map(int,v[qi])) for v,k in W for _ in range(k)]
                lower,types,group,chosen=assignment_bound(cols)
                n=lower+bonus_mult*int(bonus[aug][qi]);d=int(Q[qi]);test+=1
                if best is None or n*best[1]>best[0]*d:best=(n,d,Qs[qi])
                if n>K*d:
                    verify_dual(lower,types,group,chosen)
                    v=Fraction(n,d)
                    if worst is None or v<worst:worst=v;worst_sample=(a,b,s,t,z,q,double,marks,marktypes,Qs[qi])
                    counts[double]+=1;solved_samples[qi]=solved_samples.get(qi,0)+1
                    success=True;break
            if not success:fail.append((a,b,s,t,z,q,double,marks,marktypes,round(best[0]/best[1],7),best[2]))
    print(f'h={h} aug={aug} branch counts={counts} fail={len(fail)} tests={test} min={worst} worst={worst_sample}',flush=True)
    print('FAIL',fail,flush=True)
    return fail

if __name__=='__main__':
    for h in map(int,sys.argv[1:] or [41]):
        fail=prove(h,1)
        if not fail:fail=prove(h,0)
        if fail:print(f'INCOMPLETE h={h}',flush=True)
        else:print(f'PASS h={h}',flush=True)
