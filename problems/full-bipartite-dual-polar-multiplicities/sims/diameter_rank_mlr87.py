#!/usr/bin/env python3
"""Exact polynomial signs for unconditional dual-polar diameter rank MLR.
Requires SymPy. No finite rank truncation is used as a proof premise.
Variables: x=Q, y=a, z auxiliary (Q^(s+1) or Q^k).
"""
from collections import defaultdict
from fractions import Fraction
from math import comb
from sympy.polys.rings import ring
from sympy.polys.fields import field
from sympy.polys.domains import ZZ

R,x,y,z=ring('x,y,z',ZZ)
delta=x-y; b=x*y
P0=(1-x*x)*(1-x**3); P1=(1-x**3)*(1-x**4)
C=y*y; C1=y*y*x
H=5*P0; N=H*delta+4*C  # M=delta+4c/5=N/H
D=[R.one,delta]; P=[R.one]
for j in range(1,13): P.append(P[-1]*(1-x**j))
for j in range(2,13): D.append(delta*D[-1]+b*(1-x**(j-1))*D[-2])
Z=delta*N+b*H
ps={'M<=Q':x*H-N,
    'r9>=M':D[9]*H-N*(1-x**9)*D[8],
    'r10>=M':D[10]*H-N*(1-x**10)*D[9],
    'F9(M)>=M':H*(delta*Z+b*(1-x**10)*N)-N*(1-x**11)*Z}

# G_m and d_s-d_(s+m), affine in r=d_s/d_(s-1).
# r is supplied as rn/rd; rd=0,rn=1 extracts the slope.
def g_poly(m,rn,rd):
    DD=[rd,rn]; PP=[R.one,R.one]
    for j in range(1,m+1):
        fac=1-z*x**(j-1)
        prevfac=1 if j==1 else 1-z*x**(j-2)
        DD.append(delta*DD[-1]+b*prevfac*DD[-2]); PP.append(PP[-1]*fac)
    def num(j): return DD[j]*PP[-1].exquo(PP[j])
    diff=num(1)-num(m+1)
    es=sum(num(j) for j in range(1,m+1)); ep=sum(num(j) for j in range(m))
    return P0*(P1+C1)*diff+C*(P1*es-(P1+C1)*ep),diff

for m in [2,3]:
    gs,ds=g_poly(m,R.one,R.zero); g,d=g_poly(m,N,H)
    ps[f'G{m}_slope']=gs;ps[f'G{m}_atM']=g
    ps[f'd{m}_slope']=ds;ps[f'd{m}_atM']=d

# Exact rational expressions, with all original denominators positive.
F,xf,yf,zf=field('x,y,z',ZZ)
cf=yf*yf/((1-xf**2)*(1-xf**3)); c1f=yf*yf*xf/((1-xf**3)*(1-xf**4))
sigf=1/(1+c1f)
df=[F.one,(xf-yf)/(1-xf)]
for j in range(2,13): df.append(((xf-yf)*df[-1]+xf*yf*df[-2])/(1-xf**j))
def ef(s,m): return sum(df[i] for i in range(max(0,s),max(0,s+m)))
def rpoly(v):
    p=R.from_dict(dict(v.numer.items())); den=R.from_dict(dict(v.denom.items()))
    # Cancellation can reverse the denominator's sign convention. All
    # original denominators are nonvanishing along a path to the origin.
    denvalue=den.evaluate([(x,ZZ(0)),(y,ZZ(0)),(z,ZZ(0))])
    assert denvalue!=0
    return p if denvalue>0 else -p

for m in [2,3]:
    for s in range(2,9):
        v=df[s]-df[s+m]
        ps[f'small-d{m}-{s}']=rpoly(v)
        ps[f'small-G{m}-{s}']=rpoly(v+cf*(sigf*ef(s,m)-xf*ef(s-1,m)))
rb=cf*xf**9
ps['edge-even-2']=rpoly(1-df[2]-cf*xf**4-rb)
ps['edge-even-3']=rpoly(1-df[3]-cf*xf**4*(1+df[1])-rb*df[1])
ps['edge-odd-2']=rpoly(df[1]-df[3]-cf*xf**4*(1+df[1])-rb*df[1])
ps['edge-odd-3']=rpoly(df[1]-df[4]-cf*xf**4*(1+df[1]+df[2])-rb*(df[2]+cf*xf**5)-rb*rb*xf**2)

# Finite t cases: J numerator over P_(t+m) P_hmax prod_(2<=i<=hmax+2)(1-z*x^i).
def j_num(t,m,shift,commonL):
    hmax=commonL//2;V=R.one
    for i in range(2,hmax+3): V*=1-z*x**i
    ans=R.zero;wp=R.one
    for h in range((t+m)//2+1):
        en=R.zero
        for s in range(max(0,t+1-2*h),max(0,t+m+1-2*h)):
            en+=D[s]*P[commonL].exquo(P[s])
        if h: wp*=1-z*x**(h+shift+1)
        ans+=y**(2*h)*z**h*x**(shift*h+h*(h-1))*P[hmax].exquo(P[h])*V.exquo(wp)*en
    return ans

def c_pair(j): return y*y*z*x**j,(1-z*x**(j+2))*(1-z*x**(j+3))
def finite(t,m,refine=False):
    j0=j_num(t,m,0,t+m);j1=j_num(t-1,m,1,t+m)
    cn,cd=c_pair(0);c1n,c1d=c_pair(1)
    bn,bd=c1d,c1d+c1n  # sigma>=1/(1+c_(k+1))
    if refine:
        c2n,c2d=c_pair(2);c3n,c3d=c_pair(3)
        p=c2d*(c3d+c3n);q=p+c2n*c3d
        bn,bd=q*c1d,q*c1d+p*c1n
    return (cd*bd+cn*bn)*j1-cd*bd*j0

# Homogenized polynomial substitution, exactly over ZZ.
def subst_homog(f,var,num,den):
    i=R.gens.index(var); d=f.degree(var)
    if d<=0: return f
    powersn=[R.one];powersd=[R.one]
    for j in range(d):
        powersn.append(powersn[-1]*num);powersd.append(powersd[-1]*den)
    g=R.zero
    for mon,c in f.items():
        e=mon[i]; m=list(mon);m[i]=0
        g+=R.term_new(tuple(m),c)*powersn[e]*powersd[d-e]
    return g

# Every box has rational endpoints l(x),u(x); 0<=v<=1 interpolates.
def certificate(f,box='lag',s=10,strict=False):
    if box=='lag': ln,ld,un,ud=R.zero,R.one,x*(1+2*x),1+3*x
    elif box=='adj':
        ln,ld=R.zero,R.one
        un,ud=x*(1+6*x+5*x*x-4*x**3),1+8*x+14*x*x-3*x**3-5*x**4+x**5
    elif box=='da': ln,ld,un,ud=x,1+2*x,x,R.one
    elif box=='dQ': ln,ld,un,ud=x,1+2*x,x*(1+2*x),1+3*x
    else: raise ValueError(box)
    g=subst_homog(f,y,ln*ud*(1-y)+un*ld*y,ld*ud)
    if g.degree(z)>0: g=g.compose(z,x**s*z)
    assert g
    lows=[min(mon[i] for mon in g) for i in range(3)]
    g=R.from_dict({tuple(mon[i]-lows[i] for i in range(3)):c for mon,c in g.items()})
    ds=tuple(g.degree(v) for v in (x,y,z))
    # x=u/(2(1+u)), y=v/(1+v), z=w/(1+w), clear denominators.
    for i,d in enumerate(ds):
        out=defaultdict(int)
        for mon,c in g.items():
            v=mon[i]; mult=c*(2**(d-v) if i==0 else 1)
            for k in range(v,d+1):
                mm=list(mon);mm[i]=k
                out[tuple(mm)]+=mult*comb(d-v,k-v)
        g=R.from_dict({m:c for m,c in out.items() if c})
    assert g and all(c>0 for c in g.values())
    if strict: assert g.get(ds,0)>0
    return ds,len(g)


def laurent(nmax):
    L=[{0:R.one},{-1:y,0:1-y,1:y}]
    for n in range(2,nmax+1):
        p,h=L[-1],L[-2]
        L.append({k:(1-y)*p.get(k,R.zero)+y*x**(n-1)*(p.get(k-1,R.zero)+p.get(k+1,R.zero))+y*(1-x**(n-1))*(1+y*x**(n-2))*h.get(k,R.zero) for k in range(-n,n+1)})
    return L


def adj_signs(L):
    HH=P0*(1-delta-x**4); NN=P0*b+C*(1-x**4); ZZ0=delta*NN+b*HH
    ans={'edge':rpoly(df[1]-df[2]-cf*xf**2*(1+xf)),
         's2':rpoly(df[2]-df[3]-cf*df[1]),'M<=Q':x*HH-NN,
         'r3':D[3]*HH-NN*(1-x**3)*D[2],
         'r4':D[4]*HH-NN*(1-x**4)*D[3],
         'F3':HH*(delta*ZZ0+b*(1-x**4)*NN)-NN*(1-x**5)*ZZ0}
    for n,k in [(2,1),(3,0)]:
        p=lambda j,h:L[j].get(h,R.zero)-L[j].get(h+2,R.zero)
        ans[f'except-{n}-{k}']=p(n+1,k+1)*p(n,k)-p(n+1,k)*p(n,k+1)
    return ans


def identities(L):
    f=lambda n:(1-y)*(L[n][1]-L[n].get(3,R.zero))-y*(L[n][0]-L[n][2])
    assert f(2)==y*(x-(1+x)*y-(1-x)*y*y)
    assert subst_homog(f(3),y,x,1+x)==x**4*(2-x*x)
    assert subst_homog(f(4),y,x,1+x)==x**4*(x**6-x**5-2*x**3+x*x+2*x+2)
    # Exact iterated rational envelope for the adjacent threshold.
    n,d=x,1+2*x-x*x
    for _ in range(3): n,d=x*d,(1+x)*d+(1-x)*n
    assert n*(1+8*x+14*x*x-3*x**3-5*x**4+x**5)==d*x*(1+6*x+5*x*x-4*x**3)
    # Envelope U=Q(1+2Q)/(1+3Q): c/(1+c1)>d1.
    n,d=x*(1+2*x),1+3*x
    h=n*n*d*(1-x**4)-(x*d-n)*(1+x)*((1-x**3)*(1-x**4)*d*d+n*n*x)
    assert h==x**4*(1+x)*(1+2*x+7*x**3-3*x**4-x**5-6*x**6-9*x**7)
    # Tail budgets for a and Q derivatives; exact geometric sums.
    assert Fraction(3,8)-Fraction(549,2048)==Fraction(219,2048)
    assert Fraction(3,8)-Fraction(1087,4096)==Fraction(449,4096)
    m=14
    assert Fraction(7*(m*m+2*m+3)+39*(m+1),2**(m-1))==Fraction(1087,4096)
    # Series of the limiting root, through Q^11.
    ap=x-x*x+3*x**3-10*x**4+36*x**5-139*x**6+560*x**7-2328*x**8+9912*x**9-43008*x**10+189489*x**11
    cutoff=12
    def trunc(f): return R.from_dict({m:c for m,c in f.items() if m[0]<cutoff})
    W=[]
    for k in (0,1):
        w=R.one
        for h in (1,2):
            term=trunc(ap**(2*h)*x**(k*h+h*(h-1)))
            for i in range(1,h+1):
                for j in (i,i+k+1): term=trunc(term*sum(x**r for r in range(0,cutoff,j)))
            w+=term
        W.append(w)
    assert not trunc((1-ap)*W[1]-(1-x)*W[0])

def diagnostics():
    F0=Fraction
    params={(F0(1,q),F0(1,E)) for q in range(2,13) for E in range(2,19)}
    params|={(F0(i,20),F0(j,50)) for i in range(1,11) for j in range(1,26)}
    count=0;successes=0;formula=0
    for Q,a in sorted(params):
        U=Q*(1+2*Q)/(1+3*Q)
        L=[{0:F0(1)},{-1:a,0:1-a,1:a}]
        for n in range(2,19):
            p,h=L[-1],L[-2]
            L.append({k:(1-a)*p.get(k,0)+a*Q**(n-1)*(p.get(k-1,0)+p.get(k+1,0))+a*(1-Q**(n-1))*(1+a*Q**(n-2))*h.get(k,0) for k in range(-n,n+1)})
        S=[{k:row[k]-row.get(k+2,0) for k in range(n+1)} for n,row in enumerate(L)]
        # Independent shifted weight identity for the diameter law.
        CC=[F0(1),(1-a)/(1-Q)]; PP=[F0(1)];AA=[F0(1)]
        for n in range(1,19):
            if n>=2:CC.append(((1-a)*CC[-1]+a*CC[-2])/(1-Q**n))
            PP.append(PP[-1]*(1-Q**n));AA.append(AA[-1]*a*Q**(n-1)/(1-Q**n))
        for n in range(19):
            for k in range(n+1):
                w=F0(1);B0=F0(0)
                for h in range((n-k)//2+1):
                    B0+=w*CC[n-k-2*h]
                    w*=a*a*Q**(k+2*h)/((1-Q**(h+1))*(1-Q**(k+h+2)))
                assert S[n][k]==PP[n]*AA[k]*B0
                formula+=1
        for m in range(1,8):
            test=(1-a)*S[m+1][1]-a*S[m+1][0]
            if a>=U: assert test<0
            if m==1: assert (test>=0)==(Q-(1+Q)*a-(1-Q)*a*a>=0)
            if test>=0: successes+=1
            for n in range(1,19-m):
                for k in range(n+1):
                    det=S[n+m][k+1]*S[n][k]-S[n+m][k]*S[n].get(k+1,0)
                    if (m>=2 and a<=U and (n,k)!=(1,0)) or (test>=0 and (n,k)!=(1,0)):
                        assert det>0
                    elif test>=0: assert det>=0
                    count+=1
    return len(params),formula,count,successes

if __name__=='__main__':
    total=0;ns=0
    def check(name,p,**kwargs):
        global total,ns
        ds,n=certificate(p,**kwargs);print(name,ds,n,flush=True);total+=n;ns+=1
    L=laurent(14)
    for name,p in adj_signs(L).items(): check('adj-'+name,p,box='adj',strict=name.startswith('except-'))
    for name,p in ps.items(): check(name,p)
    for m in [2,3]:
        for t in range(1,9):
            if t>=2: check(f'central-{m}-{t}',finite(t,m,refine=(m==3 and t==3)).compose(z,R.one))
            check(f'noncentral-{m}-{t}',finite(t,m),s=1)
    K=1+y
    for n in range(2,15):
        K*=1+y*x**(n-1)
        f=(1-y)*(L[n][1]-L[n].get(3,R.zero))-y*(L[n][0]-L[n][2])
        check(f'da-{n}',-8*(f.diff(y)*K-f*K.diff(y))-3*x*K*K,box='da')
        check(f'dQ-{n}',8*(f.diff(x)*K-f*K.diff(x))-3*y*K*K,box='dQ')
    identities(L)
    print('certificates, positive nonzero coefficients:',ns,total)
    print('exact identities: PASS')
    print('supplementary diagnostics (parameters, formula identities, minors, successful lag tests):',diagnostics())
