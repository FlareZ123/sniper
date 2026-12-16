#!/usr/bin/env python3
"""Finite q-adic triangular solver for the normalized edge recurrence."""
from edge106 import sop, parameters
from fractions import Fraction as F
from functools import lru_cache
from collections import defaultdict
from math import ceil,isqrt
import sys,json,csv
from pathlib import Path
from subprocess import run

def C2(n): return n*(n-1)//2
def parity(n): return -1 if n%2 else 1

def base_exp(r,n):
    d,L,M,D,*_=parameters(r)
    s=n%d
    return ceil(F(r*n*n+((2-r)*d-r)*n-2*L*s*(s-1)+2*d*d*L,2*d*L))

def enorm(r,n):
    d=r+2;L=d*r-1;H=r*(r+1)//2-1
    return ceil(F(r*r*n*n-2*H*n,2*L))

def fraction(r,n):
    d=r+2;L=d*r-1;H=r*(r+1)//2-1
    return F(enorm(r,n))-F(r*r*n*n-2*H*n,2*L)

def base_packed(r,T,K,q=None):
    """Only n<T; evaluate Y by the exact corner formula at adequate precision."""
    exe=Path(__file__).with_name('base22')
    if not exe.is_file():
        raise FileNotFoundError("Build base22 with g++ -O3 -std=c++17 base22.cpp -lgmpxx -lgmp -o base22")
    if exe.is_file():
        P=max(base_exp(r,n) for n in range(T))+K
        if q is None:p,v=0,1
        else:
            p=next(x for x in range(2,q+1) if q%x==0);v=0;z=q
            while z%p==0:v+=1;z//=p
            assert z==1
        rows=run([str(exe),str(r),str(T-1),str(P),str(p),str(v),str(K)],capture_output=True,text=True,check=True).stdout.splitlines()
        assert len(rows)==T
        return [tuple(map(int,a.split(','))) if q is None else int(a) for a in rows]
def gauss_poly(a,b,K):
    if b<0 or b>a:return (0,)*K
    return _gauss_poly(min(b,a-b,K-1),min(max(b,a-b),K-1),K)
@lru_cache(None)
def _gauss_poly(b,c,K):
    x=[1]+[0]*(K-1)
    for i in range(1,b+1):
        for j in range(i,K):x[j]+=x[j-i]
        for j in range(K-1,c+i-1,-1):x[j]-=x[j-c-i]
    return tuple(x)
@lru_cache(None)
def gprod(a,b,c,d,K):
    x=gauss_poly(a,b,K);y=gauss_poly(c,d,K)
    return tuple(sum(x[i]*y[j-i] for i in range(j+1)) for j in range(K))

def groups(r):
    d,L,M,D,c0,gamma,eta=parameters(r);den=2*d*L
    S=sop(r);top=[(j,a,b,c) for (j,a,b),c in S.items() if a==M]
    assert len(top)==1 and top[0][0]==d and abs(top[0][-1])==1
    _,_,btop,sgn=top[0];b0=F(btop)+C2(M)-c0*D*(D-1)
    G=-b0+gamma*D*D+eta*D
    assert (G*den).denominator==1
    # (delta0, quadratic coefficients A,B,C, k0, maximum v, sign-at-v=0,
    #  gaussian a-1,t,u). The sign multiplies (-1)^(v*(1-(r-1)*d)).
    yield M,0,0,int(G*den),D,0,sgn*parity(M-1+D+(r-1)*D),0,0,0
    for (j0,a,b),c in S.items():
        if a==0:continue
        for t in range(a):
            j=j0+t;u=d*a-r*j;assert u>=0
            k0=D-j;delta0=r*u+M-a
            common=(b+t*(t+1)//2-C2(M)-btop)*den-r*L*(j*(j-1)-D*(D-1))
            # G(v) = common + choose(v,2)*den + 2L*u*(k0-dv)
            #      + r*(k0-dv)^2 + ((2-r)d-r)*(k0-dv)
            A=den//2+r*d*d
            B=-den//2-2*L*u*d-2*r*k0*d-((2-r)*d-r)*d
            C=common+2*L*u*k0+r*k0*k0+((2-r)*d-r)*k0
            sign=c*sgn*parity(t+j+(r-1)*k0-(M-1+D))
            vmax=u
            if a==M:
                h=M-1-t
                assert k0-d*u==-L*h and (A*u+B)*u+C==C2(h)*den and sign*parity(u*(1-(r-1)*d))==parity(h)
                vmax-=1
            if vmax>=0:yield delta0,A,B,C,k0,vmax,sign,a-1,t,u

def poly_min(A,B,C,lo,hi):
    assert lo<=hi
    candidates=[lo,hi]
    if A>0:
        f=(-B)//(2*A)
        candidates.extend(max(lo,min(hi,v)) for v in (f,f+1))
    return min((A*v+B)*v+C for v in candidates)

def cost_segments(r,T,g,subtract=0,vmax=None):
    d=r+2
    delta0,A,B,C,k0,maxv,*_=g
    delta0-=subtract
    if vmax is not None:maxv=min(vmax,maxv)
    if maxv<0:return
    b=(T+k0)//d
    # cost (delta(v)*m + Gamma(v)) * den at minimal valid m
    lo=0;hi=min(maxv,b)
    if lo<=hi:yield A,B-2*d*r*T,C+2*d*delta0*T,lo,hi
    lo=max(0,b+1);hi=maxv
    if lo<=hi:yield A-2*d*d*r,B+2*d*(delta0*d+r*k0),C-2*d*delta0*k0,lo,hi

def group_bounds(r,T=None):
    d,L,M,D,*_=parameters(r);den=2*d*L
    T=T or (L+1 if r>=3 else 2*L)
    # Iterate until the exact global minimum is at least 1.
    while True:
        low=den;Cnum=None;ng=0;np=0
        for g in groups(r):
            ng+=1;np+=g[5]+1
            for A,B,C,lo,hi in cost_segments(r,T,g):low=min(low,poly_min(A,B,C,lo,hi))
            for A,B,C,lo,hi in cost_segments(r,T,g,1):
                v=poly_min(A,B,C,lo,hi);Cnum=v if Cnum is None else min(Cnum,v)
        if low>=den:break
        T*=2
    print('group bounds',r,'T',T,'C',F(Cnum,den),'groups',ng,'paths',np,flush=True)
    return T,F(Cnum,den)

def build_group(r,K,T=None):
    d,L,M,D,*_=parameters(r);den=2*d*L
    T,C=group_bounds(r,T)
    N=max(T,ceil(L*(K-C))+D+1)
    rows=[{} for _ in range(N+1)]
    efrac=[int(fraction(r,n)*den) for n in range(N+D+1)]
    active=0;active_groups=0;active_v=0
    for g0 in groups(r):
        delta0,A,B,C0,k0,maxv,sg,a,b,u=g0
        vmax=min(maxv,(N+k0)//d)
        used=False
        for Aa,Bb,Cc,lo,hi in cost_segments(r,T,g0,vmax=vmax):
            if poly_min(Aa,Bb,Cc,lo,hi)>=(K+1)*den:continue
            for v in range(lo,hi+1):
                if (Aa*v+Bb)*v+Cc>=(K+1)*den:continue
                active_v+=1;used=True
                k=k0-d*v;delta=delta0-r*v;gn=(A*v+B)*v+C0
                assert delta>0 and k<=D
                sign=sg*parity(v*(1-(r-1)*d))
                lo_m=max(T,-k);hi_m=min(N,((K+1)*den-1-gn)//(2*d*delta))
                for m in range(lo_m,hi_m+1):
                    n=m+k;assert n>=0
                    en=2*d*delta*m+gn+efrac[n]-efrac[m]
                    assert en%den==0
                    e=en//den;assert e>=1
                    if e>=K:continue
                    assert n<=N
                    z=rows[m].setdefault(n,[0]*K)
                    for j,c in enumerate(gprod(a,b,u,v,K-e)):z[j+e]+=sign*c
                    active+=1
        active_groups+=used
    for m in range(T,N+1):
        for h in range(1,min(M-1,m//L)+1):
            e=C2(h)
            if e>=K:break
            n=m-L*h;z=rows[m].setdefault(n,[0]*K)
            for j,c in enumerate(gauss_poly(M-1,h,K-e)):z[e+j]+=parity(h)*c
    sparse=[[(n,tuple((j,-c) for j,c in enumerate(pol) if c)) for n,pol in row.items() if any(pol)] for row in rows]
    print('group active',r,'N',N,'K',K,'groups',active_groups,'v',active_v,'entries',active,'rows',sum(map(len,sparse)),flush=True)
    return T,C,N,sparse

def solve_formal(r,K,base=None,system=None):
    d,L,M,D,*_=parameters(r)
    T,C,N,rows=system or build_group(r,K)
    base=base or base_packed(r,T,K)
    x=[list(a) for a in base]+[[0]*K for _ in range(N+1-T)]
    # Ascending precision first, then ascending index. All constant terms
    # come from edge h=1, with strictly smaller index.
    for j in range(K):
        for m in range(T,N+1):
            s=0
            for n,p in rows[m]:
                for e,c in p:
                    if e>j:break
                    assert e>0 or n<m
                    s+=c*x[n][j-e]
            x[m][j]=s
    return T,C,N,x

def solve_numeric(r,K,q,base=None,system=None):
    d,L,M,D,*_=parameters(r)
    T,C,N,rows=system or build_group(r,K)
    base=base or base_packed(r,T,K,q)
    mod=q**K;qp=[q**j for j in range(K)]
    numrows=[[(n,sum(c*qp[j] for j,c in p)%mod) for n,p in row] for row in rows]
    x=base+[0]*(N+1-T)
    # K iterations of Gauss-Seidel. Same-precision edge coefficients only
    # occur at strictly lower indices; other entries cost >=1.
    for prec in range(1,K+1):
        modulus=q**prec
        for m in range(T,N+1):
            x[m]=sum(c*x[n] for n,c in numrows[m])%modulus
    return T,C,N,x

def threshold(r,T,C,ell,t):
    L=r*(r+2)-1;t0=max(0,ceil(F(T-ell,L)))
    K=max(t0-1,-F(ell,L)-C)
    return t+1-K

def leading(c):
    return next(((i,x) for i,x in enumerate(c) if x),None)

def cert_formal(r,K,system=None):
    T,C,N,x=solve_formal(r,K,system=system);L=r*(r+2)-1
    vals=[];fails=[]
    for ell in range(L):
        t=(N-ell)//L;n=ell+t*L
        a=leading(x[n])
        if a is None or a[0]+fraction(r,n)+1>=threshold(r,T,C,ell,t):fails.append((ell,t,a,threshold(r,T,C,ell,t)))
        vals.append(a)
    print('FORMAL',r,'K',K,'fails',fails,'max',max(a[0] for a in vals if a),'coeff',sorted(set(a[1] for a in vals if a)),flush=True)
    return (T,C,N,x,vals,fails)

def cert_numeric(r,K,q,p,v,system=None):
    T,C,N,x=solve_numeric(r,K,q,system=system);L=r*(r+2)-1
    vals=[];fails=[]
    for ell in range(L):
        t=(N-ell)//L;n=ell+t*L
        a=x[n];e=0
        if a:
            while a%p==0:a//=p;e+=1
            res=F(e,v)+fraction(r,n)
        else:res=None
        if res is None or res>=threshold(r,T,C,ell,t):fails.append((ell,t,res,threshold(r,T,C,ell,t)))
        vals.append(res)
    print('NUMERIC',r,q,'K',K,'fails',fails,'max',max(a for a in vals if a is not None),flush=True)
    return T,C,N,x,vals,fails

def prime_power_divisors(c):
    n=abs(c);p=2;out=[]
    while p*p<=n:
        v=0
        while n%p==0:n//=p;v+=1;out.append((p,v))
        p+=1
    if n>1:out.append((n,1))
    return out

def vp(a,p):
    assert a!=0
    e=0
    while a%p==0:e+=1;a//=p
    return e

def certify(r,K):
    sys=build_group(r,K)
    T,C,N,x,_,fails=cert_formal(r,K,sys)
    assert not fails
    L=r*(r+2)-1;d=r+2;den=2*d*L
    # Full formal early interval and asymptotic values. For v>vp(c),
    # formal leading term wins; for all other prime powers we replay.
    allform=[leading(c) for c in x];assert all(a is not None for a in allform)
    base=[allform[ell+((N-ell)//L)*L] for ell in range(L)]
    early={n:a for n,a in enumerate(allform) if a!=base[n%L]}
    exceptional=sorted({pv for _,c in allform for pv in prime_power_divisors(c)})
    corrections={}
    for p,v in exceptional:
        _,_,_,nums,_,fails=cert_numeric(r,K,p**v,p,v,sys)
        assert not fails
        assert all(nums),(r,p,v,'precision insufficient for some early dimension')
        vals=[vp(a,p)-v*f[0]-vp(f[1],p) for a,f in zip(nums,allform)]
        for n,(delta,f) in enumerate(zip(vals,allform)):
            if v>vp(f[1],p):assert delta==0,(r,n,p,v,delta,f)
        tail=[vals[ell+((N-ell)//L)*L] for ell in range(L)]
        changes={n:c for n,c in enumerate(vals) if c!=tail[n%L]}
        corrections[f'{p}^{v}']={'tail':{ell:c for ell,c in enumerate(tail) if c},'early':changes}
        # Optional independent direct high-degree evaluator cross-check.
        if r==7 and p==2 and v==1:
            try:
                rows=list(csv.reader(open('r7p2.csv')))
            except FileNotFoundError:rows=[]
            for i,row in enumerate(rows):
                assert int(row[0])==i
                assert vp(nums[i],2)+base_exp(r,i)==int(row[1]),(i,nums[i],row)
            if rows:print('direct rank 7 p=2 comparisons:',len(rows),flush=True)
    print('CERTIFIED',r,'exceptions',exceptional,'early',len(early),'numeric corrections',sum(len(a['early'])+len(a['tail']) for a in corrections.values()),flush=True)
    return {'rank':r,'period':L,'precision':K,'T':T,'C':str(C),'N':N,'formal_tail':base,'formal_early':early,'corrections':corrections}

if __name__=='__main__':
    result=[]
    defaults=["7:12","8:15","9:15","10:18","11:20","12:20","13:22","14:22","15:24","16:25","17:26","18:28","19:29","20:32"]
    for arg in sys.argv[1:] or defaults:
        r,K=map(int,arg.split(':'));result.append(certify(r,K))
        with open('certified22.json','w') as f:json.dump(result,f,indent=2)
