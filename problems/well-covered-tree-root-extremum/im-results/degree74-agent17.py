from fractions import Fraction as Q

def log_unit(x):
    assert 1 <= x <= 2
    t=(x-1)/(x+1); n=44
    s=2*sum((t**(2*j+1)/Q(2*j+1) for j in range(n)),Q(0))
    return s,s+2*t**(2*n+1)/(Q(2*n+1)*(1-t*t))

def log_bounds(x):
    k=0
    while x>2: x/=2; k+=1
    while x<1: x*=2; k-=1
    a,b=log_unit(x); c,d=log_unit(Q(2))
    return a+min(k*c,k*d),b+max(k*c,k*d)

def bounds(b,rlo,rhi):
    l,u=Q(rlo),Q(rhi)
    assert l*(1+l)**b<1<u*(1+u)**b
    Llo=-log_bounds(u)[1]; Lhi=-log_bounds(l)[0]
    plo=l/(1+l); phi=u/(1+u)
    blo=log_bounds(Q(b))[0]/log_bounds(1/plo)[1]
    bhi=log_bounds(Q(b))[1]/log_bounds(1/phi)[0]
    elo=blo*(1-phi)/(1+b*phi)-1/Llo
    ehi=bhi*(1-plo)/(1+b*plo)-1/Lhi
    assert Q('1.352')<blo<bhi<Q('1.353')
    for dx,pmin,pmax in [('0.5','0.025','0.067'),('0.1','0.037','0.046')]:
        d=Q(dx); pmin=Q(pmin); pmax=Q(pmax)
        assert Lhi+d<log_bounds((1-pmin)/pmin)[0]
        assert Llo-d>log_bounds((1-pmax)/pmax)[1]
    assert Lhi+Q('.5')<Q('3.65') and Lhi+Q('.1')<Q('3.25')
    return Llo,Lhi,plo,phi,blo,bhi,elo,ehi

v74=bounds(74,'0.0433301435015525','0.0433301435015527')
v75=bounds(75,'0.0428841057239469','0.0428841057239470')
L,U,p,P,B,C,e,E=v74
assert Q('3.13890')<L<U<Q('3.13891')
assert Q('-.000232')<e<E<Q('-.000230')
assert Q('3.073')<74*p<74*P<Q('3.074')
assert L/74>Q('.0424')
assert Q(1)-1/C<Q(1)-1/v75[4]
# Uniform curvature, common to b=74,75.
lo=Q('1.352'); hi=Q('1.353'); k=Q('.01'); emax=Q('.000232')
assert log_bounds(Q(7))[1]<2 and lo*Q(7,8)>1 and (1-lo/2)/2<Q(1,4)
assert 1/Q('3.25')**2+Q('.037')*(lo*(1-Q('.046'))-1)>Q('.104')
assert 1/Q('3.65')**2+Q('.025')*(lo*(1-Q('.067'))-1)>Q('.08')
A=Q('.000714'); c=Q('.042'); D=Q('.00000304'); wmin=-Q('.000001346')
assert 74*P*emax<A and (1+74*P)*emax<Q('.000946')
assert -emax**2/(4*k)>wmin and emax*Q('.1')+k*Q('.1')**2<Q('.000124')
assert A*A/(4*c)<D
assert A*Q('.02')-c*Q('.02')**2<wmin and 2*c*Q('.02')>A
assert Q('.104')*Q('.1')>Q('.000946')
assert k*Q('.04')**2-emax*Q('.04')>D and 2*k*Q('.04')>emax
assert emax*74*Q('.046')/2<c
assert Q('.0424')/(73*Q('.046'))>Q('.012') and -c*Q('.012')**2<wmin
# Concavity and bad-state absorption.
wprime=Q('.002232')
assert (1+wmin)*(1-Q('3.25')*wprime)>Q('.992')
assert hi*(hi-1-lo*Q('.025'))*Q('3.65')<2*lo-1
assert hi*(hi-1-lo*Q('.037'))*Q('3.25')-(2*lo-1)*(1-Q('.046'))*Q('.992')+2*wprime+Q('3.25')*(2*k+wprime**2)<0
G=Q('.04')*Q('.5')**2-Q('.000946')*Q('.5')-Q('.000124')
assert G>0 and 1/(1+G)+Q('.001')<Q('.992')
assert k*Q('.1')**2-emax*Q('.1')>0
# Seed interval and derivative bound: exp(.05)<1/(1-.05).
for v in [v74,v75]:
    assert Q(1,24)<v[2]/(1-v[2])<v[3]/(1-v[3])<Q(1,23)
    assert log_bounds(Q(24,23))[1]<Q('.05')
    assert (v[3]/(1-v[3]))/(1-Q('.05'))<Q(1,19)
print('All exact degree-74 constants and strict exponent comparison passed.')
for b,v in [(74,v74),(75,v75)]:
    print(b,'alpha interval:',float(1-1/v[4]),float(1-1/v[5]))
# Independent replay of the b=75 scalar margins in the reviewed proof.
L,U,p,P,B,C,e,E=v75
assert Q('3.14925')<L<U<Q('3.14926')
assert Q('.04112')<p<P<Q('.04113')
assert Q('.000110')<e<E<Q('.000111')
assert Q('3.084')<75*p<75*P<Q('3.085') and L/75>Q('.04198')
assert L-Q('.01')>log_bounds((1-Q('.0416'))/Q('.0416'))[1]
emax=Q('.000111'); A=Q('.000344'); wmin=-Q('.00000032'); D=Q('.00000071')
assert 75*P*emax<A and (1+75*P)*emax<Q('.000455')
assert -emax**2/(4*k)>wmin and emax*Q('.1')+k*Q('.1')**2<Q('.000112')
assert A*A/(4*c)<D and A*Q('.01')-c*Q('.01')**2<wmin and 2*c*Q('.01')>A
assert Q('.104')*Q('.1')>Q('.000455')
assert k*Q('.02')**2-emax*Q('.02')>D and 2*k*Q('.02')>emax
assert 76*(L/75-Q('.0416')*Q('.01'))-U>0
assert 74*Q('.0416')<Q('3.08') and Q('.04198')-Q('3.08')*Q('.01')>emax/k
assert c*Q('.0084')>A
u=Q('.04198')-Q('3.08')*Q('.0084')
assert k*u*u-emax*u>D and 2*k*u>emax
wprime=Q('.002112')
assert (1+wmin)*(1-Q('3.25')*wprime)>Q('.993')
assert hi*(hi-1-lo*Q('.037'))*Q('3.25')-(2*lo-1)*(1-Q('.046'))*Q('.993')+2*wprime+Q('3.25')*(2*k+wprime**2)<0
G=Q('.04')*Q('.5')**2-Q('.000455')*Q('.5')-Q('.000112')
assert G>0 and 1/(1+G)+Q('.001')<Q('.992')
assert k*Q('.1')**2-emax*Q('.1')>0
print('All independent degree-75 review margins passed.')
