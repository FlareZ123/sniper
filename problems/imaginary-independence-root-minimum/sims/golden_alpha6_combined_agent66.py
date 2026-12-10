"""Golden-specific combination of support/link bounds and the attachment screens.
Default replay recomputes all dependencies and the six-weight certificate.
"""
from runpy import run_path
from pathlib import Path
import sys
HERE=Path(__file__).resolve().parent

def combined(q,rows):
    L,C,EXT,M,T,EC,U,D,EXACT=(q[k]for k in ('L','C','EXT','M','T','EC','U','D','EXACT'))
    products=q['q']['products']
    lower,mincost,lower_hull=q['lower'],q['mincost'],q['lower_hull']
    allowed,cond_allowed=q['q']['allowed'],q['cond_allowed']
    core_impossible,pair_impossible=q['q']['core_impossible'],q['pair_impossible']
    # At (b,n)=(891,1755), the preceding exact support computation forces
    # 19 high vertices, independently of the golden clique polynomial.
    a=allowed(891,1755)
    assert 6*891//min(x[0]for x in a)<=42
    assert [m for m in range(19,43)if EC[6,891][m]<=1755]==[19]
    def candidates(b,n,golden=True):
        a=allowed(b,n)
        if not a:return []
        dmin=min(d for d,r,f in a);mmax=6*b//dmin
        # If m>42, a minimum-incidence high vertex has d<=6b/43.
        # Deleting it loses at most 5d other high vertices, and at most
        # n-L5[d] five-cliques remain. Bound their remaining high support.
        if mmax>42:
            large=42
            for d in range(1,6*b//43+1):
                rem=b-d;budget=n-L[5][d]
                if budget<max(d,L[6][rem]):continue
                if rem:
                    da=allowed(rem,budget)
                    if not da:continue
                    dm=6*rem//min(x[0]for x in da)
                    if dm<=42:
                        dm=max((i for i in range(dm+1) if EC[6,rem][i]<=budget),default=-1)
                        if dm<0:continue
                else:dm=0
                large=max(large,min(6*b//d,1+5*d+dm))
            mmax=min(mmax,large)
        if mmax>42:return [('unbounded',mmax)]
        survivors=[]
        for m in range(max(20,M[6][b]),mmax+1):
            if EC[6,b][m]>n:continue
            a=cond_allowed(b,n,m)
            if not a:continue
            if golden and b==892:
                a={k:p for k,p in a.items()if not(b-k[0]==891 and n-p<=1781)}
            no_core=False
            while a:
                dmin=min(d for d,r,f in a)
                if m*dmin>6*b:
                    a={};break
                no_core=core_impossible(b,n,m,dmin)
                if golden and m==20 and not any(r[4]==b and r[3]<=n and r[5]>=dmin for r in rows):no_core=True
                if not no_core:break
                new={k:p for k,p in a.items()if not k[2] and not (golden and b-k[0]==891 and n-p<=1781)}
                if new==a:break
                a=new
            if not a:continue
            aa={}
            for (d,r,f),p in a.items():aa[d,r]=min(p,aa.get((d,r),10**9))
            a=aa;dmin=min(d for d,r in a)
            if m*dmin>6*b:continue
            h0=lower({d:p for (d,r),p in a.items()if not r});h1=lower({d:p for (d,r),p in a.items()if r})
            pair_no=pair_impossible(b,n,m,dmin)
            if golden and m==20 and not any(r[4]==b and r[3]<=n and r[5]>=dmin for r in rows):pair_no=True
            for k in range(m+1):
                R=m-k
                if R and not h1:continue
                if k and not h0:continue
                low=max(R*h1[0][0]if R else 0,6*b-k*h0[-1][0]if k else 6*b)
                high=min(R*h1[-1][0]if R else 0,6*b-k*h0[0][0]if k else 6*b)
                if low>high:continue
                probes={low,high}|{R*x for x,y in h1 if low<=R*x<=high}|{6*b-k*x for x,y in h0 if low<=6*b-k*x<=high}
                best=min(mincost(h1,R,s)+mincost(h0,k,6*b-s)for s in probes)
                if best>5*n:continue
                if (k<=14 or 243*R>b) and pair_no:continue
                if k>=12 or (not no_core and (m>21 or EXT[m-18,b-729]<=n-1458)):
                    survivors.append((m,k,dmin,best))
        return survivors
    # Universal (not golden-specific) upper bound 1781 on five-cliques
    # forces the 19-vertex high support at b=891, by the old link test.
    assert candidates(891,1781,False)==[]
    for n in range(1756,1863):
        cand=[]
        for b in range(869,min(942,C[6][n])+1):
            if L[6][b]>n or lower_hull(b,n)>1:continue
            if b==891 and n<=1781:continue # universal Q19 classification + core19 exclusion
            s=candidates(b,n)
            if s:cand.append((b,s))
        if cand:
            print('first combined row',n,[(b,sorted(set((v[0],v[2]) if len(v)>2 else tuple(v) for v in s))) for b,s in cand],flush=True)
            return n,cand
        print('excluded order',n,flush=True)
    return 1863,[]

if __name__=='__main__':
    from golden_alpha6_core20_agent66 import replay
    q=run_path(str(HERE/'golden_alpha6_two_link_shadow_agent105.py'))
    rows=replay(int(sys.argv[1])if len(sys.argv)>1 else 4)
    from tempfile import TemporaryDirectory
    from subprocess import check_call,check_output
    with TemporaryDirectory() as tmp:
        exe=str(Path(tmp)/'six-dual')
        check_call(['g++','-O3','-std=c++17',str(HERE/'golden_alpha6_core19_six_weight_agent66.cpp'),'-o',exe])
        assert check_output([exe],text=True).strip()=='PASS 63163 31582 0'
    result=combined(q,rows)
    assert result[0]==1765 and [b for b,_ in result[1]]==[893]
    print('PASS combined lower bound',result[0])
