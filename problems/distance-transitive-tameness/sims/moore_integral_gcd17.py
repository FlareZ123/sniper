import sympy as S
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from moore_pair_gcd17 import candidate_pairs,poly
from time import time
R,w,t=ring('w,t',QQ)
Rt,T=ring('t',QQ)

def integer_candidates(s,d):
    a=s-1;B=s*t;k=s*(t+1);out=[]
    maxj=(a-(d%2))//(d//2)
    if maxj<1:return out
    for j in range(1,maxj+1):
        p0,p=R.one,w-j+2*a
        for i in range(2,d+1):p0,p=p,(w-j)*p-4*(k if i==2 else B)*p0
        E=R.from_dict({(ex[0]//2,ex[1]):co for ex,co in p.items() if ex[0]%2==0})
        O=R.from_dict({(ex[0]//2,ex[1]):co for ex,co in p.items() if ex[0]%2==1})
        res=E.resultant(O)
        if res.is_zero:raise Exception('identity',s,d,j)
        if res.ring.ngens==2:
            assert all(ex[0]==0 for ex in res)
            res=Rt.from_dict({(ex[1],):co for ex,co in res.items()})
        for f,e in res.factor_list()[1]:
            if f.degree()!=1:continue
            rr=-f.get((0,),0)/f.get((1,),0)
            if rr.denominator==1 and rr>=s:out.append((j,int(rr)))
    return out

def weights(s,d,t0):
    p=poly(s,d,t0);y=p.gens[0];B=s*t0;k=s*(t0+1);a=s-1
    p0,tail=S.Integer(1),y
    for i in range(2,d):p0,tail=tail,S.expand(y*tail-B*p0)
    facs=p.factor_list()[1];rows=[]
    for f,e in facs:
        if e!=1 or f.degree()>2:return None
        w0=S.rem(S.Poly(tail,y)*S.invert(p.diff(),f),f)
        if w0.degree()>0:return None
        rows.append((f,w0.as_expr()))
    assert sum(f.degree()*w0 for f,w0 in rows)==1
    return rows

def check_mult(s,d,t0,rows):
    from math import lcm,gcd
    a=s-1;B=s*t0;k=s*(t0+1);ell=t0+1
    K=k*B**(d-1);n0=1+sum(k*B**i for i in range(d-1))
    L=lcm(*(int(w0.q) for f,w0 in rows))
    ok=[]
    for C in S.divisors(K):
        if not 2<=C<=ell:continue
        n=n0+K//C
        D=L//gcd(L,n)
        for r in S.divisors(C):
            if r>=2 and (r-1)%D==0:ok.append((C,r,n))
    return L,ok

if __name__=='__main__':
    import sys
    first=int(sys.argv[1]);last=int(sys.argv[2]);dmax=int(sys.argv[3]);st=time();total=0;good=[];weight_hits=[];candidates=0
    for s in range(first,last+1):
        for d in range(3,dmax+1):
            a=s-1
            A=candidate_pairs(s,d);I=integer_candidates(s,d)
            total+=16*a+max(0,(a-d%2)//(d//2))
            ts=sorted(set(t0 for j,t0 in A+I));candidates+=len(ts)
            for t0 in ts:
                rows=weights(s,d,t0)
                if rows is None:continue
                L,ok=check_mult(s,d,t0,rows)
                print('WEIGHTS',s,d,t0,'rows',rows,'L',L,'survives',ok,flush=True)
                weight_hits.append((s,d,t0))
                if ok:good.append((s,d,t0,ok))
        print('s',s,'total tests',total,'candidate t count',candidates,'time',round(time()-st,2),flush=True)
    print('weight hits',weight_hits,'survivors',good,flush=True)
    if (first,last,dmax)==(2,50,13):
        assert total==220085 and candidates==12
        assert weight_hits==[(2,4,3)] and not good
