#!/usr/bin/env python3
"""Exact uniform third-origin-band certificate. Requires SymPy."""
import sympy as s
from functools import lru_cache
from itertools import product
from math import comb, factorial, lcm, prod
import os, importlib.util
from collections import defaultdict
from random import Random
from fractions import Fraction

A,B,C,X,m,k,i,n=s.symbols('A B C X m k i n')
logs={(2,3):s.Symbol('L23'),(2,2):s.Symbol('L22'),(3,4):s.Symbol('L34'),(3,3):s.Symbol('L33'),(3,2):s.Symbol('L32'),(4,5):s.Symbol('L45'),(4,4):s.Symbol('L44'),(5,6):s.Symbol('L56')}
lgvars=tuple(logs.values()); vrs=(X,k,m)+lgvars
K=[{} for _ in range(5)]
for (ell,j),L in logs.items():
    d=2*ell-j
    for a in range(1,j): K[d][(a,j-a)]=comb(j,a)*L

def mulxy(F,G):
    R={}
    for (a,b),f in F.items():
        for (c,d),g in G.items():
            R[a+c,b+d]=R.get((a+c,b+d),0)+f*g
    return {k:s.expand(v) for k,v in R.items() if v!=0}

G=[{(0,0):s.Integer(1)}]
for d in range(1,5):
    R={}
    for j in range(1,d+1):
        for ab,coef in mulxy(K[j],G[d-j]).items(): R[ab]=R.get(ab,0)+s.Rational(j,d)*coef
    G.append({ab:s.expand(coef) for ab,coef in R.items()})
offsets=[sorted(set(b-a for a,b in g)) for g in G]

@lru_cache(None)
def h(d,off,shift):
    return s.Poly(sum(coef*X**a*s.prod(k+shift-j for j in range(a)) for (a,b),coef in G[d].items() if b-a==off),*vrs,domain=s.QQ)

@lru_cache(None)
def power_sum(power,lo,hi_shift):
    return s.Poly((s.bernoulli(power+1,m+hi_shift+1)-s.bernoulli(power+1,lo))/(power+1),m,domain=s.QQ)

def sum_rows(P,lo,hi_shift):
    res={}
    for ex,coef in P.terms():
        e=list(ex); kp=e[1]; e[1]=0
        for (mp,),v in power_sum(kp,lo,hi_shift).terms():
            ef=e.copy();ef[2]+=mp; ef=tuple(ef);res[ef]=res.get(ef,0)+coef*v
    return s.Poly.from_dict(res,vrs,domain=s.QQ)

def compositions(d,l):
    if l==1:
        if d>=1: yield (d,)
        return
    for j in range(1,d-l+2):
        for t in compositions(d-j,l-1): yield (j,)+t

def logdet(d):
    out=s.Poly(0,*vrs,domain=s.QQ)
    terms=0
    for l in range(1,d+1):
        for ds in compositions(d,l):
            for os in product(*(offsets[j] for j in ds)):
                if sum(os)!=0: continue
                sh=[0]
                for o in os:sh.append(sh[-1]+o)
                f=s.Poly(1,*vrs,domain=s.QQ)
                for dd,oo,ss in zip(ds,os,sh):f*=h(dd,oo,ss)
                out+=sum_rows(f,-min(sh),1-max(sh))*s.Rational((-1)**(l+1),l)
                terms+=1
    print('logdet',d,terms,len(out.terms()),flush=True)
    return out

@lru_cache(None)
def inv(d,rs,cs):
    # Paths crossing below zero have a zero falling-factorial factor.
    if d==0:return s.Poly(int(rs==cs),*vrs,domain=s.QQ)
    out=s.Poly(0,*vrs,domain=s.QQ)
    for l in range(1,d+1):
        for ds in compositions(d,l):
            for os in product(*(offsets[j] for j in ds)):
                if sum(os)!=cs-rs:continue
                sh=[rs]
                for o in os:sh.append(sh[-1]+o)
                if max(sh)>1:continue
                f=s.Poly(1,*vrs,domain=s.QQ)
                for dd,oo,ss in zip(ds,os,sh): f*=h(dd,oo,ss)
                out+=f*(-1)**l
    res={}
    for ex,c in out.terms():
        e=list(ex);e[2]+=e[1];e[1]=0;e=tuple(e);res[e]=res.get(e,0)+c
    return s.Poly.from_dict(res,vrs,domain=s.QQ)

complement_sets=[(0,1),(-1,1),(-1,0),(-2,1)]
weights=[0,1,2,2]

def complement_coeff(d,rows,cols):
    z=s.Poly(0,*vrs,domain=s.QQ)
    for j in range(d+1):
        z+=inv(j,rows[0],cols[0])*inv(d-j,rows[1],cols[1])
        z-=inv(j,rows[0],cols[1])*inv(d-j,rows[1],cols[0])
    return z

def compute_universal():
    L2=logdet(2); L4=logdet(4)
    det=[s.Poly(1,*vrs,domain=s.QQ),s.Poly(0,*vrs,domain=s.QQ),L2,s.Poly(0,*vrs,domain=s.QQ),L4+L2*L2*s.Rational(1,2)]
    ans={}
    for a,b in product(range(4),repeat=2):
        d=4-weights[a]-weights[b]
        v=s.Poly(0,*vrs,domain=s.QQ)
        for j in range(d+1):
            if not det[j].is_zero:v+=det[j]*complement_coeff(d-j,complement_sets[b],complement_sets[a])
        ans[a,b]=v.as_expr()*(-1)**(weights[a]+weights[b])
        print('border',a,b,d,len(v.terms()),flush=True)
    return ans

@lru_cache(None)
def sum_i_pow(p):
    if p==0:return n-1
    return s.expand((s.bernoulli(p+1,n)-s.bernoulli(p+1,1))/(p+1))

def explicit_logs():
    U=1+A-B
    factors=[None]+[s.expand((U*s.prod(i-j for j in range(d))+B*s.prod(n-j for j in range(d)))/s.factorial(d)) for d in range(1,6)]
    ls=[None]
    for d in range(1,6):
        ls.append(s.expand(factors[d]-sum(s.Rational(j,d)*ls[j]*factors[d-j] for j in range(1,d))))
    ret={}; full={}
    for d in range(1,6):
        lp=s.Poly(ls[d],i,n)
        poly=s.Poly(s.expand(sum(coef*n**q*sum_i_pow(p) for (p,q),coef in lp.terms())),n)
        full[d]=poly
        for (dd,j),L in logs.items():
            if dd==d:ret[L]=poly.nth(j)
        print('explicit log',d,poly.degree(),flush=True)
    return ret,full

Cpoly=1+A+B
u,v,p2,p3,q2,q3=s.symbols('u v p2 p3 q2 q3')
R=(p2+q2-u-v)/2
Dm=m*(m*m-1)
c=m*(m-1)/2;T=m*(m-1)*(m-2)/3
D=(A*A+A+B*B-B)/2; E=-(A*A+A*B+A+B*B-B)/2
F=(A**3+A*A*B+A*B*B+B**3)/2+(3*A*A-3*B*B+A+B)/4
I=[1,u,(u*u+p2)/2,(u*u-p2)/2];J=[1,v,(v*v+q2)/2,(v*v-q2)/2]
rowmult=[Dm,m*m-1,m-1,m+1]

@lru_cache(None)
def cpow(j):
    assert j>=0
    return s.Poly(Cpoly**j,A,B,m,domain=s.QQ)

def calc_Q2():
    ans=compute_universal(); ls,full=explicit_logs()
    result=0
    for a,b in product(range(4),repeat=2):
        H=s.Poly(ans[a,b],X,m,*lgvars,domain=s.QQ)
        z=s.Poly(0,A,B,m,domain=s.QQ)
        for (xp,mp,*ll),coef in H.terms():
            v0=s.Poly(coef*m**mp,A,B,m,domain=s.QQ)*cpow(6+weights[a]-xp)
            for L,e in zip(lgvars,ll):
                if e:v0*=s.Poly(ls[L],A,B,m,domain=s.QQ)**e
            z+=v0
        z=z*s.Poly(rowmult[a],A,B,m,domain=s.QQ)
        result+=z.as_expr()*I[a]*J[b]
        print('A2 contribution',a,b,len(z.terms()),flush=True)
    result+=s.expand(R*(Dm*(Cpoly**7*c*(D-Cpoly/2)/Cpoly + Cpoly**7*T*F/Cpoly**2-Cpoly**7*T*E**2/Cpoly**3 +Cpoly**7*(m-1)*E*(u+v)/Cpoly)+ Cpoly**8*(m*m-1)*u*v))
    result+=s.expand(Dm*(Cpoly**8*R**2/2+Cpoly**6*(full[2].nth(3)*(p3+q3)+full[2].nth(2)*(p2+q2)+full[2].nth(1)*(u+v))))
    result=s.Poly(result,A,B,m,u,v,p2,p3,q2,q3,domain=s.QQ)
    print('Q2 total terms',len(result.terms()),'degrees',result.degree_list(),flush=True)
    return result

scale=(1,1,2,6,2,6)
def prepare(P):
    global groups,D
    raw=[(e,s.Rational(c)/prod(a**b for a,b in zip(scale,e[3:]))) for e,c in P.terms()]
    D=lcm(*(int(c.q) for e,c in raw)); groups=defaultdict(dict)
    for e,c in raw:groups[e[3:]][e[:3]]=int(c*D)
    print('denominator',D,'groups',len(groups),flush=True)

def add(a,b,mult=1):
    for e,c in b.items():
        n=a.get(e,0)+mult*c
        if n:a[e]=n
        elif e in a:del a[e]
    return a

def mul(a,b):
    out={}
    for x,c in a.items():
        for y,d in b.items():
            e=tuple(i+j for i,j in zip(x,y));out[e]=out.get(e,0)+c*d
    return {e:c for e,c in out.items() if c}

def comps(n,t):
    if t==0:
        if n==0:yield ()
    elif t==1:yield (n,)
    else:
        for i in range(n+1):
            for e in comps(n-i,t-1):yield (i,)+e

def poscomps(n,t):
    if n>=t:
        for e in comps(n-t,t):yield tuple(i+1 for i in e)

def patterns():
    for t in range(1,5):
        for w in product((1,2,3),repeat=t):
            if w>tuple(3-x if x<3 else 3 for x in w):continue
            sides=[(r,k) for r,x in enumerate(w) for k in (0,1) if x & (1<<k)]
            h=len(sides)
            if h>4:continue
            for degree in range(h,5):
                for ex in poscomps(degree,h):
                    if all(x==3 for x in w) and ex>tuple(ex[i^1] for i in range(h)):continue
                    yield w,sides,ex

def cert(w,sides,ex,shift):
    t=len(w); zdim=t+1; zero=(0,)*zdim; one={zero:1}
    z=[{tuple(int(i==j) for i in range(zdim)):1,zero:shift[j]} for j in range(zdim)]
    z=[{e:c for e,c in x.items() if c} for x in z]
    m={zero:t}
    for x in z:add(m,x)
    mp=[one]
    for j in range(9):mp.append(mul(mp[-1],m))
    sums={}
    for r in range(t):
        p={zero:r};ell={zero:t-r}
        for j in range(r+1):add(p,z[j])
        for j in range(r+1,zdim):add(ell,z[j])
        lm=ell.copy();add(lm,one,-1)
        twoLm=add({},lm,2);add(twoLm,one)
        sums[r,0]=ell
        sums[r,1]=mul(ell,add(add({},p,2),lm))
        sums[r,2]=mul(ell,add(add(add({},mul(p,p),6),mul(p,lm),6),mul(lm,twoLm)))
    mons=[{} for _ in range(6)]
    for e in product(*(range(v+1) for v in ex)):
        d=sum(e)
        if not 1<=d<=3:continue
        ss={side for (r,side),v in zip(sides,e) if v}
        if len(ss)!=1:continue
        side=next(iter(ss)); r=max(r for (r,side),v in zip(sides,e) if v)
        for k,idx in ((1,side),(2,2+2*side),(3,3+2*side)):
            if d>k:continue
            num=scale[idx]*factorial(k);den=factorial(k-d)*prod(factorial(v) for v in e)*factorial(k-d+1)
            assert num%den==0
            mons[idx][e]=add({},sums[r,k-d],num//den)
    @lru_cache(None)
    def moment_product(ks,es):
        if not sum(ks):return one if not sum(es) else {}
        j=next(j for j,k in enumerate(ks) if k); kk=list(ks);kk[j]-=1;kk=tuple(kk)
        out={}
        for e,poly in mons[j].items():
            if all(x<=y for x,y in zip(e,es)):
                sub=moment_product(kk,tuple(y-x for x,y in zip(e,es)))
                if sub:add(out,mul(poly,sub))
        return out
    result=defaultdict(dict)
    for k,g in groups.items():
        zpoly=moment_product(k,ex)
        if not zpoly:continue
        powers={j:mul(zpoly,mp[j]) for j in set(e[2] for e in g)}
        for (a,b,j),c in g.items():add(result[a,b],powers[j],c)
    negative=[(ab,e,c) for ab,p in result.items() for e,c in p.items() if c<0]
    return negative,sum(map(len,result.values())),result

def increment_form(Q):
    g=defaultdict(dict)
    for e,c0 in Q.terms():g[e[3:]][e[:3]]=c0
    base=[m*(m-1)/2]*2+[m*(m-1)*(2*m-1)/6,m*m*(m-1)**2/4]*2
    Dvars=s.symbols('du dv dp2 dp3 dq2 dq3')
    f=sum(s.Poly.from_dict(coef,(A,B,m),domain=s.QQ).as_expr()*s.prod((x+y)**e for x,y,e in zip(Dvars,base,key)) for key,coef in g.items())
    return s.Poly(f,A,B,m,*Dvars,domain=s.QQ)

def main():
    Q=calc_Q2()
    assert Q.degree_list()==(8,8,9,2,2,2,1,2,1)
    assert len(Q.terms())==4017
    assert all(sum(x*y for x,y in zip(e[3:],(1,1,2,3,2,3)))<=4 for e,c0 in Q.terms())
    assert Q==s.Poly(Q.as_expr().xreplace({u:v,v:u,p2:q2,q2:p2,p3:q3,q3:p3}),*Q.gens,domain=s.QQ)
    P=increment_form(Q); prepare(P)
    base=s.Poly(P.as_expr().subs({x:0 for x in P.gens[3:]}),A,B,m,domain=s.QQ)
    base4=s.Poly(base.as_expr().subs(m,m+4),A,B,m,domain=s.QQ)
    assert all(c0>=0 for c0 in base4.coeffs())
    print('base m>=4',len(base4.terms()),flush=True)
    patterns0=list(patterns()); assert len(patterns0)==59
    checked=terms=0
    for w,sides,ex in patterns0:
        t=len(w)
        for sh in comps(max(0,4-t),t+1):
            neg,n,res=cert(w,sides,ex,sh)
            assert not neg,(w,ex,sh,neg[:3]); checked+=1; terms+=n
    assert (checked,terms)==(254,851220)
    print('PASS m>=4',checked,terms,flush=True)
    C3=s.Poly(Cpoly**3,A,B,domain=s.QQ)
    def smallcheck(poly):
        quo,rem=s.div(s.Poly(poly,A,B,domain=s.QQ),C3)
        assert rem.is_zero and all(c0>=0 for c0 in quo.coeffs())
        return len(quo.terms())
    checked=1; terms=smallcheck(base.as_expr().subs(m,3))
    for w,sides,ex in patterns0:
        t=len(w)
        if t>3:continue
        for sh in comps(3-t,t+1):
            _,_,res=cert(w,sides,ex,sh)
            poly=sum(p.get((0,)*(t+1),0)*A**ab[0]*B**ab[1] for ab,p in res.items())
            terms+=smallcheck(poly);checked+=1
    assert (checked,terms)==(110,2304)
    print('PASS m=3',checked,terms,flush=True)
    path=os.path.join(os.path.dirname(__file__),'check-local-origin-bands-agent7.py')
    spec=importlib.util.spec_from_file_location('direct',path); direct=importlib.util.module_from_spec(spec); spec.loader.exec_module(direct)
    den,QQ=Q.clear_denoms();fun=s.lambdify(Q.gens,QQ.as_expr(),'math');rng=Random(7123);count=0
    for mm in range(2,7):
        for zz in range(10):
            I=tuple(sorted(rng.sample(range(0,mm+5),mm)));J=tuple(sorted(rng.sample(range(0,mm+5),mm)))
            a,b=rng.randint(-2,4),rng.randint(-2,4)
            if 1+a+b==0:a+=1
            cc=mm*(mm-1)//2; got=direct.direct(I,J,a,b,cc+2)[-1]
            val=Fraction(fun(a,b,mm,sum(I),sum(J),sum(i*i for i in I),sum(i**3 for i in I),sum(j*j for j in J),sum(j**3 for j in J)),int(den))
            pred=val*Fraction(direct.vd(I)*direct.vd(J),prod(factorial(k) for k in range(mm)))*Fraction(1+a+b)**(cc-6)/(mm*(mm*mm-1))
            assert got==pred,(mm,I,J,a,b,got,pred);count+=1
    print('PASS',count,'independent direct evaluations',flush=True)

if __name__=='__main__':main()
