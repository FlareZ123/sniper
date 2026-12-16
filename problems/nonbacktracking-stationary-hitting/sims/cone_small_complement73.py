"""Exact divisor search for class-complement obstructions, using no graph census.

Modes: cycle (X<=30), cubic1 (all X, b=1), tri4_1 (all X, b=1,
triangle-free degree four), girth14 (girth>=5, f>=3, X<=14).
See q1-cone-small-complement-agent73.md for analytic size bounds and pole lemmas.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import gcd,isqrt,prod
import sympy as S
from sympy.ntheory.modular import crt
from cone_cycle_sparse_certificate73 import bezout_const,factors,numden,val,p,simultaneous_gate,real_gate
INF=float('inf')

@lru_cache(None)
def scalars(X,f,b):
    u=X-1-f;q=b+1;a=p-1;Y=S.Rational(X,b)*a;s=X+Y
    t=1/s;w=1/(u+p);v=u/(q*(u+p));h=X/s;eta=1/(h/w+(1-h)/v)
    G=1/(1-t-w);Go=1/(1-t-v);c=1/(1-w-v);ci=1/(1-2*w);co=1/(1-2*v)
    A0=(1-2*t)*t/(1+eta);U=A0+(w-t)**2;D=(1-t-w)*(w+t-2*t*eta/(1+eta));Q=(1-t-w)*(h+(1-h)*w/(1-t));W=A0+(v-t)**2;Uio=A0+(w-t)*(v-t)
    return tuple(S.cancel(k) for k in (Go,c,co,ci,G,U,D,Q,W,Uio))

def feasible(X,f,b,k):
    u=X-1-f;q=b+1;a=k-1
    if k<2 or k*q%u or X*a%b:return False
    Y=X*a//b;v0=k*q//u;d=u+k;e=v0+q
    return min(d,e)>=4 and a<Y and b<X and Y>=v0+3 and max(d,e)<X+Y and d!=e and X*u%2==0 and Y*v0%2==0

def evals(X,f,b,k):return tuple(F(ex.subs(p,k)) for ex in scalars(X,f,b))

def pole_gate(kind,X,f,b,k,V,primes):
    Go,c,co,ci,G,U,D,Q,W,_=V;u=X-1-f;v0=k*(b+1)//u;a=k-1;Lam=G+(u+1)*ci+a*c
    for ell in primes:
        z=val(Go,ell);r=min(val(b*c+v0*co,ell),val(co,ell));gam=val(c,ell);al=val(ci,ell)
        m0=min(val(U,ell),val(D,ell),val(Q,ell))
        if kind=='cubic':
            C=max(val(Lam,ell),al,val(Lam-ci,ell) if ell==2 else al);j=m0+al-C
        else:
            C=al if kind=='private' else val(Lam,ell)
            j=m0+min(val(G,ell),al,val(a*c,ell))-C
        if z<r and 2*gam-z>C and -2*z+min(r,2*gam+j)>val(W,ell):return ell
    return None

def crossstar(X,f,b,k,V,primes):
    assert b==1
    Go,c,co,ci,G,U,D,Q,W,Uio=V;a=k-1
    for ell in primes:
        m=-val(Go,ell)
        if m<=0 or val(c,ell)!=-m or min(val(G,ell),val(ci,ell),val(co,ell))<=-m or val(W,ell)>=m:continue
        res=lambda x:x.numerator*pow(x.denominator,-1,ell)%ell
        C=res(ell**m*c);gg=res(ell**m*Go);H=(gg+C)%ell
        if a*C*gg*H%ell:return ell
    return None

def projected_star4(X,f,b,k,V):
    assert f==4 and b==1 and X>=8
    Go,c,co,ci,G,U,D,Q,W,_=V;u=X-1-f;v0=k*(b+1)//u;a=k-1
    A=Q-X*U;Z=D-U-A;L=G+X*ci+a*c;H=Go+b*c+2*v0*co;Lp=L-c*c*a/H
    assert Lp>0
    d=1/Lp-A;sw=Z-f*ci/Lp**2
    if sw<=0:return True
    return sw*F(X-9,2*X-9)>sw-d

def polyval(poly,x,mod=None):
    z=0
    for a in poly.all_coeffs():
        z=z*x+int(a)
        if mod:z%=mod
    return z

def polyroots_mod_prime(poly,l):
    cs=[int(k)%l for k in poly.all_coeffs()]
    while cs and cs[0]==0:cs.pop(0)
    assert cs
    if len(cs)==1:return []
    if len(cs)==2:return [(-cs[1]*pow(cs[0],-1,l))%l]
    if l==2:return [x for x in range(l) if polyval(poly,x,l)==0]
    A,B,C=cs;d=(B*B-4*A*C)%l
    roots=sorted({int((-B+z)*pow(2*A,-1,l)%l) for z in S.sqrt_mod(d,l,all_roots=True)})
    assert len(roots)==(1 if d==0 else 2 if pow(d,(l-1)//2,l)==1 else 0)
    assert all(polyval(poly,r,l)==0 for r in roots)
    return roots

@lru_cache(None)
def setup(kind,X,f,b):
    vv=scalars(X,f,b);pairs=[numden(g) for g in vv];(gn,J),(cn,cd),(on,od),(cin,cid),(gin,gid),(un,ud),(dn,dd),(qn,qd),(wn,wd),_=pairs
    lam=S.cancel(vv[4]+(X-f)*vv[3]+(p-1)*vv[1]);lan,lad=numden(lam);lbn,lbd=numden(lam-vv[3]);pairs.extend([(lan,lad),(lbn,lbd)])
    if kind=='cubic_lift':fs=[gn,cd,od,cin,cid,ud,dd,qd,wn,lan]
    elif kind=='cubic':fs=[gn,cd,od,cin,cid,ud,dd,qd,wn,lan,lbn]
    else:fs=[gn,cd,od,cin if kind=='private' else lan,cid,gid,ud,dd,qd,wn]
    cs=[bezout_const(J,k) for k in fs];fac=[factors(C) for C in cs];primes=set().union(*(set(fa) for fa in fac),{2} if kind=='cubic_lift' else set());powers={}
    for ell in sorted(primes):
        if kind=='cubic_lift':
            g,c,o,ci,cd,ud,dd,qd,w,la=[fa.get(ell,0) for fa in fac]
            K=max(ud,dd,qd);R=max(c,o);CC=max(ci+int(ell==2),la);j=K+cd+CC
            cap=max(g,c,o,ci,cd,ud,dd,qd,w,la,g+R,g+2*c+CC,g+(w+max(R,2*c+j))//2)
        elif kind=='cubic':
            g,c,o,ci,cd,ud,dd,qd,w,la,lb=[fa.get(ell,0) for fa in fac]
            if ell!=2:lb=0
            K=max(ud,dd,qd);R=max(c,o);CC=max(ci,la,lb);j=K+cd+CC
            cap=max(g,c,o,ci,cd,ud,dd,qd,w,la,lb,g+R,g+2*c+CC,g+(w+max(R,2*c+j))//2)
        else:
            g,c,o,ca,cd,gd,ud,dd,qd,w=[fa.get(ell,0) for fa in fac]
            B=max(gd,cd,c);K=max(ud,dd,qd);R=max(c,o);j=K+B+ca
            cap=max(g,c,o,ca,cd,gd,ud,dd,qd,w,g+R,g+2*c+ca,g+(w+max(R,2*c+j))//2)
        if cap:powers[ell]=cap
    return pairs,J,fs,fac,powers

def prune(kind,X,f,b):
    pairs,J,fs,fac,powers=setup(kind,X,f,b);u=X-1-f;q=b+1
    M1=b//gcd(b,X);M2=u//gcd(u,q);assert gcd(M1,M2)==1
    r0,M=map(int,crt([M1,M2],[1,0])) if M1*M2>1 else (0,1);assert M==M1*M2
    allowed={}
    for l,cap in powers.items():
        vconst={f:fa.get(l,0) for f,fa in zip(fs,fac)};content=min(val(int(co),l) for co in J.all_coeffs());J0=J.exquo_ground(l**content);me=val(M,l)
        if me:
            jv=val(polyval(J0,r0),l)
            if jv<me:
                if jv+content>cap:return J,{},r0,M,False
                allowed[l]=[jv+content];continue
        exps=set()
        if content<=cap and (not me or polyval(J0,r0,l)!=0):exps.add(content)
        if cap<content:return J,{},r0,M,False
        if cap==content:
            if not exps:return J,{},r0,M,False
            allowed[l]=sorted(exps);continue
        roots=polyroots_mod_prime(J0,l)
        def plimits(poly,r,E,e):
            v=polyval(poly,r,l**E)
            if v:z=val(v,l);return z,z
            hi=vconst.get(poly,INF)
            if e<=hi:hi=INF
            return E,hi
        def exclude(r,E,e):
            def lim(idx):
                A,B=pairs[idx];al,ah=plimits(A,r,E,e);bl,bh=plimits(B,r,E,e)
                return al-bh,ah-bl
            (_,z)=lim(0);z=min(z,plimits(pairs[0][0],r,E,e)[1]-e)
            gam,_=lim(1);co,_=lim(2);ci,chi=lim(3);gi,_=lim(4);_,la=lim(10);_,lb=lim(11)
            C=max(chi+int(l==2),la) if kind=='cubic_lift' else max(chi,la,lb if l==2 else chi) if kind=='cubic' else chi if kind=='private' else la
            if not (z<min(gam,co) and 2*gam-z>C):return False
            m0=min(lim(j)[0] for j in (5,6,7));w=lim(8)[1];j=m0+(ci if kind in ('cubic','cubic_lift') else min(gam,ci,gi))-C
            return -2*z+min(min(gam,co),2*gam+j)>w
        mod=l
        for E in range(1,cap-content+1):
            e=content+E;roots=[r for r in roots if (r-r0)%(l**min(me,E))==0 and not exclude(r,E,e)]
            if not roots:break
            if E>=me:exps.add(e)
            if E==cap-content:break
            out=[];der=J0.diff();too_many=False
            for r in roots:
                v=polyval(J0,r,mod*l)//mod;d=polyval(der,r,l)
                if d:out.append(r+mod*((-v*pow(d,-1,l))%l))
                elif v%l==0:
                    if E<me:out.append(r+mod*((r0-r)//mod%l))
                    elif l*len(roots)>50000:too_many=True;break
                    else:out.extend(r+mod*k for k in range(l))
            if too_many:exps.update(range(e+1,cap+1));break
            roots=out;mod*=l
        if not exps:return J,{},r0,M,False
        allowed[l]=sorted(exps)
    return J,allowed,r0,M,True

_SQMOD=64*9*5*7*11*13
_SQUARE=bytearray(_SQMOD)
for _r in range(_SQMOD):_SQUARE[_r*_r%_SQMOD]=1

def candidates(X,f,b,J,allowed,r0,M):
    cs=J.all_coeffs();assert 2<=len(cs)<=3
    A,B,C=map(int,([0]+cs) if len(cs)==2 else cs);assert A>=0 and B>0
    j0=polyval(J,r0,M) if M>1 else 0;groups=[[],[]];sizes=[1,1]
    for l,es in sorted(allowed.items(),key=lambda t:-len(t[1])):
        k=int(sizes[1]<sizes[0]);groups[k].append((l,es));sizes[k]*=len(es)
    def vals(g):
        out=[1]
        for l,es in g:out=[v*l**i for v in out for i in es]
        return out
    left,right=map(vals,groups);maps={};out=[];np=0;dmin=4*A+2*B+C;delta0=B*B-4*A*C
    for x in left:
        g=gcd(x,M)
        if j0%g:continue
        mm=M//g;rr=(j0//g*pow(x//g,-1,mm))%mm if mm>1 else 0
        if mm not in maps:
            mp={}
            for y in right:mp.setdefault(y%mm,[]).append(y)
            maps[mm]=mp
        if A:
            kx=4*A*x
            for y in maps[mm].get(rr,[]):
                delta=kx*y+delta0
                if delta<0 or not _SQUARE[delta%_SQMOD]:continue
                rt=isqrt(delta)
                if rt*rt!=delta or (rt-B)%(2*A):continue
                k=(rt-B)//(2*A)
                if k<2 or k%M!=r0:continue
                assert polyval(J,k)==x*y
                np+=1
                if feasible(X,f,b,k):out.append(k)
        else:
            for y in maps[mm].get(rr,[]):
                d=x*y
                if d<dmin or (d-C)%B:continue
                k=(d-C)//B
                if k%M!=r0:continue
                np+=1
                if feasible(X,f,b,k):out.append(k)
    return np,sorted(out)

MODES={'cycle':(5,30,'private'),'cubic1':(6,30,'cubic'),'tri4_1':(8,53,'tri'),'girth14':(10,14,'private')}
EXPECTED={'cubic1':[12,8122360,1719206,27,25,24,1,0],
          'tri4_1':[46,134160800,12247640,62,55,53,1,1],
          'girth14':[16,947062,84194,30,22,22,0,0]}
def run(mode,lo=None,hi=None):
    lo0,hi0,kind=MODES[mode];lo=lo0 if lo is None else lo;hi=hi0 if hi is None else hi
    total=[0]*8;rem=[]
    for X in range(lo,hi+1):
        ff=[2] if mode=='cycle' else [3] if mode=='cubic1' else [4] if mode=='tri4_1' else range(3,isqrt(X-1)+1)
        for f in ff:
            if X*f%2 or X<f+2:continue
            for b in ([1] if mode in ('cubic1','tri4_1') else range(1,X)):
                u=X-1-f;q=b+1
                if b*q>=X*u or q==u or gcd(b//gcd(b,X),u//gcd(u,q))>1:continue
                if mode=='cycle' and (b<2 or X>=7*b):continue
                total[0]+=1;J,allowed,r0,M,ok=prune(kind,X,f,b);raw=prod(v+1 for v in setup(kind,X,f,b)[4].values());new=prod(len(es) for es in allowed.values()) if ok else 0;total[1]+=raw;total[2]+=new
                np,pp=candidates(X,f,b,J,allowed,r0,M) if ok else (0,[]);total[3]+=np;total[4]+=len(pp);left=[]
                for k in pp:
                    V=evals(X,f,b,k);den=V[0].denominator;primes=[ell for ell in allowed if den%ell==0]
                    for ell in primes:
                        while den%ell==0:den//=ell
                    assert den==1
                    if pole_gate(kind,X,f,b,k,V,primes):total[5]+=1;continue
                    if (mode=='cycle' and simultaneous_gate(X,b,k,V,primes)) or (mode in ('cubic1','tri4_1') and crossstar(X,f,b,k,V,primes)):total[6]+=1;continue
                    if (mode=='cycle' and real_gate(X,b,k,V)) or (mode=='tri4_1' and projected_star4(X,f,b,k,V)):total[7]+=1;continue
                    rem.append((X,f,b,k));left.append(k)
                print(X,f,b,'divisors',raw,new,'candidates',np,len(pp),'left',left,flush=True)
    if (lo,hi)==(lo0,hi0):
        assert not rem
        if mode in EXPECTED:assert total==EXPECTED[mode]
    print('TOTAL',mode,total,'remaining',rem,flush=True);return total,rem

if __name__=='__main__':
    import sys
    run(sys.argv[1] if len(sys.argv)>1 else 'cubic1',int(sys.argv[2]) if len(sys.argv)>2 else None,int(sys.argv[3]) if len(sys.argv)>3 else None)
