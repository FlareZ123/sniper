#!/usr/bin/env python3
"""Exact all-odd construction and grouped-matching repair certificates.
No external solver. Fractions for affine inequalities; integers for finite s=5.
"""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from functools import lru_cache

MASKS = [(p,h) for p in combinations_with_replacement(range(4),4)
         for h in range(4)]
assert len(MASKS) == 140
PAIRS = list(combinations(range(4),2))
PAIR = ((1,3),((0,1),))
# Center has no ports, three leaves each attach to both roots of all neighbors.
STAR4 = ((0,3,3,3),((0,1),(0,2),(0,3)))
STAR10 = ((1,1,1,1,1,3,3,3,3,3),tuple((0,i) for i in range(1,10)))

@lru_cache(None)
def table(component, p, q, h):
    types,edges = component
    n=len(types)
    np=sum(x&1 for x in (p,q,h))
    nm=sum(x>>1 for x in (p,q,h))
    ext=[(np*(t&1)+nm*(t>>1),
          3*t.bit_count()-np*(t&1)-nm*(t>>1)) for t in types]
    out=[1000]*(n+1)
    for mask in range(1<<n):
        cost=sum(a[(mask>>i)&1] for i,a in enumerate(ext))
        cost+=sum(((mask>>i)^(mask>>j))&1 for i,j in edges)
        k=mask.bit_count()
        out[k]=min(out[k],cost)
    return tuple(out)

def affine_bound(ps,h,comps,rootcut,mass_a,mass_b,scale,thr,lam,s_a,s_b):
    roots=sum(x.bit_count() for x in (*ps,h))
    A=-15*s_a*lam-mass_a
    B=scale*rootcut+(lam-thr)*roots-15*s_b*lam-mass_b
    for a,b,tab in comps:
        v=min(scale*t+(lam-thr)*i for i,t in enumerate(tab))
        A+=a*v;B+=b*v
    return A,B

def candidates(comps,scale,thr):
    ls={F(0)}
    for _,_,tab in comps:
        for i,j in combinations(range(len(tab)),2):
            x=thr+F(scale*(tab[i]-tab[j]),j-i)
            if x>=0:ls.add(x)
    return sorted(ls)

def certify_odd():
    # s=8k+r; t=2k+r-2c matching pairs; q=3k+c four-vertex stars.
    # No P-root edges; H-root edge exactly when r=7.
    for r,c,eta,k0 in [(1,1,0,1),(3,2,0,1),(5,3,0,1),(7,3,1,0)]:
        assert 2*k0+r-2*c>=0 and 3*k0+c>=0
        for scale,thr in [(2,3),(1,0)]:
            count=0;worst=None
            for ps,h in MASKS:
                comps=[]
                for p,m in [(x,4) for x in ps]+[(h,2)]:
                    z=p.bit_count()
                    comps.append((8*m,r*m-2,(z,2-z)))
                for i,j in PAIRS:
                    comps.append((2,r-2*c,table(PAIR,ps[i],ps[j],h)))
                    comps.append((3,c,table(STAR4,ps[i],ps[j],h)))
                # Plus/minus H mass is 6(2t+3q),6(t+3q).
                pa,pb=78,6*(2*r-c)
                ma,mb=0,0
                if scale==1:
                    ma=pa*(h&1)+(144-pa)*(h>>1)
                    mb=pb*(h&1)+(18*r-pb)*(h>>1)
                vals=[]
                for lam in candidates(comps,scale,thr):
                    A,B=affine_bound(ps,h,comps,eta*(h in (1,2)),
                                     ma,mb,scale,thr,lam,8,r)
                    if A>=0:vals.append(A*k0+B)
                assert vals and max(vals)>=0,(r,scale,ps,h,vals)
                best=max(vals);worst=best if worst is None else min(worst,best)
                count+=1
            print('odd residue',r,'k>=',k0,'expansion' if scale==2 else 'mass',
                  'masks',count,'minimum bound',worst)

def certify_matching_defects():
    # Original all-plus matching family: classify *all* negative cuts at odd s.
    cases={((0,0,1,3),3):(4,12,1,((0,2),(1,2))),
           ((0,0,3,3),1):(4,10,1,((0,2),(0,3),(1,2),(1,3))),
           ((0,0,3,3),2):(2,12,-1,((0,2),(0,3),(1,2),(1,3))),
           ((0,2,3,3),0):(2,14,-1,((1,2),(1,3)))}
    for ps,h in MASKS:
        comps=[(m,-2,(p.bit_count(),2-p.bit_count()))
               for p,m in [(x,4) for x in ps]+[(h,2)]]
        comps += [(1,0,table(PAIR,ps[i],ps[j],h)) for i,j in PAIRS]
        rootcut=sum(x in (1,2) for x in (*ps,h))
        if (ps,h) not in cases:
            vals=[(A,B) for lam in candidates(comps,2,3)
                  for A,B in [affine_bound(ps,h,comps,rootcut,0,0,2,3,lam,1,0)]]
            assert any(A>=0 and 2*A+B>=0 for A,B in vals),(ps,h)
            continue
        lam,expect_a,expect_b,variable=cases[(ps,h)]
        assert affine_bound(ps,h,comps,rootcut,0,0,2,3,F(lam),1,0)==(0,-1)
        a,b=0,sum(x.bit_count() for x in (*ps,h))
        for coef,inter,tab in comps[:5]:
            costs=[2*x+(lam-3)*k for k,x in enumerate(tab)]
            inds=[k for k,x in enumerate(costs) if x==min(costs)]
            assert len(inds)==1
            a+=coef*inds[0];b+=inter*inds[0]
        for (i,j),(_,_,tab) in zip(PAIRS,comps[5:]):
            costs=[2*x+(lam-3)*k for k,x in enumerate(tab)]
            inds=[k for k,x in enumerate(costs) if x==min(costs)]
            if (i,j) in variable:assert inds==[0,2]
            else:
                assert len(inds)==1 and inds[0] in (0,2)
                a+=inds[0]
        assert (a,b)==(expect_a,expect_b)
        print('defect mask',ps,h,'lambda',lam,'fixed size',a,b,'variable',variable)
    print('all 136 other expansion masks certified; exactly four half-cut defect patterns')

def convolve(dp,tab,cap):
    out=[10**9]*(min(cap,len(dp)+len(tab)-2)+1)
    for i,x in enumerate(dp):
        for j,y in enumerate(tab):
            if i+j<=cap:out[i+j]=min(out[i+j],x+y)
    return out

def certify_s5():
    s=5
    for ps,h in MASKS:
        roots=sum(x.bit_count() for x in (*ps,h))
        cap=15*s-roots
        dp=[0]
        for p,m in [(x,4) for x in ps]+[(h,2)]:
            z=p.bit_count()
            for _ in range(m*s-2):dp=convolve(dp,(z,2-z),cap)
        for i,j in PAIRS:dp=convolve(dp,table(STAR10,ps[i],ps[j],h),cap)
        mass=60*(h&1)+30*(h>>1)
        assert all(2*x>=3*(roots+k) and x>=mass for k,x in enumerate(dp)),(ps,h)
    print('s=5, 484-edge upper: all 140 integer cut profiles pass')

if __name__=='__main__':
    certify_odd()
    certify_matching_defects()
    certify_s5()
    print('PASS: all odd s>=7 affine construction, exact matching defects, s=5 upper')
