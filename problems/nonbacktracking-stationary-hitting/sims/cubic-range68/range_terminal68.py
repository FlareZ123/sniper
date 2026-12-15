"""Exact terminal gates for the five post-sieve profiles, plus X110 support reduction."""
from gates68 import *
from verify_triangle68 import main as verify_trivalent, verify

def modq(x,p):
    x=F(x); return x.numerator*pow(x.denominator,-1,p)%p

def twin(tup,p):
    s=scalars(*tup);X,b,a,Y,g,v0=tup
    ds,s0,Bc,K=[s[k] for k in ('ds','s0','Bc','K')]
    ci,c,L,Lam=[s[k] for k in ('ci','c','L','Lam')]
    D,U,Q,W,Cc=[s[k] for k in ('D','U','Q','W','Cc')]
    Go,co,go,gi=[s[k] for k in ('Go','co','go','gi')]
    A=s['A']; zeta=D-U-A; zmax=s0+ci/L**2
    C0=Lam*(D-U)-ci*zeta-1; eps=L*ds
    ro=(Go+b*c)*Cc-b*c*U; Sm=(X*C0+eps)/(b*c)
    assert isprime(p) and X>6 and s0>0 and ds>0 and zmax>0
    assert [val(x,p) for x in (go,c,ci,Lam,W)]==[-1,0,0,1,0]
    assert val(co,p)>=0 and min(val(x,p) for x in (D,U,Q,Cc))>=0
    assert ro>3*c*zmax and Sm>0
    M0=min((ro+3*c*zmax+co*Sm)/go,(ro+3*c*zmax)/(Go+b*c))
    kap=modq(Lam/p,p)*modq(p*go,p)*pow(modq(c,p),-2,p)%p
    assert kap>0
    lbound=(C0+ci*zeta)/(c*M0)
    lmin=kap+max(0,-(-(lbound-kap)//p))*p
    lmax=kap+(min(a,Y-a)-kap)//p*p
    beta=F(b,X); assert 4-5*beta>0
    fcap=(s0/9-(1-F(50,9*X))*ds)*F(9,2)/(K*(4-5*beta)**2)
    return s,lmin,lmax,fcap

T98=(98,21,1644,7672,7286,385);T110=(110,33,1854,6180,5584,595)
T138=(138,27,1674,8556,8205,350);T510=(510,329,42112,65280,37814,27465)
T4408=(4408,2945,24955,37352,20657,16694)

def check_residuals(rows):
    assert set(rows)=={T98,T110,T138,T510,T4408} and len(rows)==5
    s=scalars(*T138);p=17; assert isprime(p)
    z,r,gamma,alpha=map(lambda k:val(s[k],p),('go','co','c','ci'))
    e=2*gamma-z; vgi=val(s['gi'],p)
    assert z<r and vgi<min(alpha,e)
    j=-vgi
    assert val(s['W'],p)<-2*z+min(r,2*gamma+j)
    print('X138: full chosen diagonal + opposite edge valuation contradiction')
    for tup,p in [(T510,5261),(T4408,11)]:
        s,lmin,lmax,fcap=twin(tup,p);a,Y=s['a'],s['Y']
        assert 2*a+2*lmin-Y>fcap
        print('X%d: full columns >= %d > %d' %(s['X'],2*a+2*lmin-Y,fcap//1))
    s,lmin,lmax,fcap=twin(T98,523);X,b,a,Y,g,v0=T98
    assert lmax==1327
    m=F(5*b,X);rho=s['c']**2/(s['s0']*s['L']**2*s['go']);d=s['ds']/s['s0']
    assert m<2 and 8-m*m>0
    assert 2*(a-lmax)*(2-m)**2>(F(1,9)-(1-F(50,9*X))*d)*F(9,2)/rho
    print('X98: twin double-selection positive-sign Schur contradiction')
    # X110: p=7 forces a twin block; p=853 cannot have integral inverse.
    s,lmin,lmax,fcap=twin(T110,7);assert lmin==207 and 134<fcap<135
    assert lmin>fcap
    X,b,a,Y,g,v0=T110;p=853;assert isprime(p)
    assert [val(s[k],p) for k in ('go','c','Lam','co','ci')]==[-1,-1,-1,0,0]
    assert all(val(s[k],p)==0 for k in ('D','U','Q','W','Cc'))
    assert modq(s['go']/s['c'],p)==b
    assert modq(s['Lam']*s['go']/s['c']**2,p)==619==a*b%p
    assert modq(s['D']-s['U']-b*(s['Cc']-s['U']),p)==90
    assert (a-619)%p==382 and a<382+2*p
    # Paired-sign cap: all non-F row overlaps <=1234.
    d=s['ds']/s['s0']; rho=s['c']**2/(s['s0']*s['L']**2*s['go']);r=s['co']*v0/s['go'];q0=s['Bc']/s['s0'];beta=F(b,X)
    al,ga=F(119,125),F(99,1000);c1=2*al-al*al;c2=2*ga-ga*ga-2*r*al*ga
    assert c1>0 and c2>0 and 0<2*beta<1
    assert (2-2*beta)**2>2*(1-2*beta)**2
    q=1235;P=q*(2-2*beta)**2+(2*a-2*q)*(1-2*beta)**2;N=(Y-2*a+q)*(2*beta)**2
    assert d*(2-F(4,X))+rho*(c1*P+c2*N)>2
    cap=lambda n:(q0-d*(1-F(n,X)))/(rho*n*(1-beta)**2)
    assert q0>d>0 and rho>0 and cap(3)<1235 and cap(5)<382
    assert 3*a-3*382>Y-a
    verify_trivalent()
    # The only 4-cycle alternatives: no high chord, or exactly one high chord.
    assert cap(4)<4*a-2*382-Y==472
    H=[(0,1),(1,2),(2,3),(0,3)]
    cases=[(H+[(1,3)],[(0,2,382),(1,3,1235)],[(('P',[0,1,0,1]),-500000000),(('P',[1,1,1,2]),-500000000)],[0,0,361186591,0,925540638,564354048,8216994935,1000000000,2000000000]),
           (H+[(0,2)],[(0,2,1235),(1,3,382)],[(('P',[1,0,1,0]),-500000000),(('P',[1,1,2,1]),-500000000)],[0,361186591,0,925540638,0,8216994935,564354048,1000000000,2000000000])]
    for E,pairs,tests,mu in cases: assert verify(H,E,4,pairs,tests,mu)>0
    # 6-cycle: at most 1 high same-parity chord per parity; any endpoint of
    # high chord has opposite diameter excess <=619, hence diameter excess 0.
    assert a-382<2*p and a-1235<p and a-1235>=0
    for h in range(3):
        t=3 if h==0 else 1
        assert 6*a-6*382-p*(h+t)>Y
    # On a parity side of size m, high pairs form a matching. Variance bounds m.
    assert F(a-382+p,1)/(F(a*a,Y)-382)<14
    print('X110: nonintegral 853-pole; all active components cycles of even length 8..26; unresolved')

if __name__=='__main__':
    rows=[tuple(map(int,line.split())) for line in open(sys.argv[1])]
    assert len(rows)==246 and len(set(rows))==246
    cnt=Counter();res=[]
    for tup in rows:
        gate0,p=gate(*tup);cnt[gate0]+=1
        if gate0=='survive':res.append(tup)
    assert cnt==Counter({'W-pole':188,'diagonal-pole':36,'survive':5,'twin':3,'signed-star':4,'cover':8,'cross-deficit':2}),cnt
    print('Exact inherited gates:',dict(cnt))
    check_residuals(res)
