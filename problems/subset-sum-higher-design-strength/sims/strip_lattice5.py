"""All-p rational digit-strip certificate; imports the earlier exact lattice core.
Requires SymPy for polynomial sign certificates on rational-leading resonant branches.
"""
from affine_lattice5 import *
from strip_symbolic5 import rational_cut

def max_d_any(c,h,e,flip,co,d0,step,D0,E,stats):
    n,al,be,ga,kl=co
    V=ga.absup()+kl.absup()+F(E,D0)
    if Q.n==1:
        a=5*al.a*step;b=5*(al.a*d0+be.a)
        den=lcm(a.denominator,b.denominator)
        A=int(a*den);B=int(b*den);g=gcd(A,den)
        rem=B%g
        if rem:
            gap=F(min(rem,g-rem),5*den)
            return floor(V/gap),None
        # All nonzero distances to 5Q are at least g/den. Exact zero
        # distances have their own symbolic, all-U sign certificate.
        cut=rational_cut(c,h,e,flip,verbose=True)
        stats['symbolic_branches']+=1
        return max(floor(V*5*den/g),cut-1),cut
    S=100*n*c**4
    L0=S*(al-al.conj())*ga;L1=S*(al-al.conj())*kl
    assert L0.a.denominator==L0.b.denominator==1
    assert (c*L1.a).denominator==(c*L1.b).denominator==1
    assert L0.b!=0 and (-(L1.b/L0.b)<=0 or (L1.b/L0.b).denominator!=1)
    lo,hi=L0.bounds();fl=floor(lo);assert floor(hi)==fl
    gap0=min(lo-fl,fl+1-hi);assert gap0>0
    ucut=max(1,ceil(2*L1.absup()/gap0))
    H=1+(L0-L0.conj()).absup()+(L1-L1.conj()).absup()
    gap=min(gap0/2,1/(c*c*ucut*ucut*H))
    err=S*((al-al.conj()).absup()*E+(be-be.conj()).absup()*V+V*V/D0)
    return min(floor(err/gap),10**31*c**45*(1+abs(e))**9),None

def test_any_branch(c,h,e,flip,stats):
    d0=(-e*pow(h,-1,c))%c;step=c
    if c%2:
        if d0%2==0:d0+=c
        step*=2
    assert d0%2
    co=coeff(c,h,e,flip);n,al,be,ga,kl=co
    b_eff=max(2,cd(c*c,n));X=1+cd(abs(e),c)
    Dmin=max(2049,c+1);D0=max(Dmin,128*b_eff*X)
    err=2500*b_eff*b_eff*(isqrt(b_eff-1)+1)*X**3
    dmax,cut=max_d_any(c,h,e,flip,co,d0,step,D0,err,stats)
    for d in range(d0+step*cd(Dmin-d0,step),D0,step):
        if not possible_prime(d):continue
        j=(h*d+e)//c;assert (h*d+e)%c==0
        if not 1<=j<=d-2:continue
        stats['small_shapes']+=1;test_shape(d,j,flip,stats)
    if dmax<D0:return dmax
    scale=1<<(2*dmax.bit_length()+32)
    ml=F(isqrt(Q.n*scale*scale),scale)
    slope=5*(al.a+al.b*ml)*step
    intercept=5*((al.a+al.b*ml)*d0+be.a+be.b*ml)
    app_err=5*(abs(al.b)*dmax+abs(be.b))/scale
    q=lcm(slope.denominator,intercept.denominator)
    a=int(slope*q);b=int(intercept*q);assert slope*q==a and intercept*q==b
    B=((1,a%q),(0,q))
    gl,gh=ga.bounds(scale);kl0,kl1=kl.bounds(scale)
    vlow=gl+min(0,kl0);vhigh=gh+max(0,kl1)
    D=D0
    while D<=dmax:
        upper=min(2*D-1,dmax)
        if cut is not None and D<cut<=upper:upper=cut-1
        klo=cd(D-d0,step);khi=(upper-d0)//step
        if klo<=khi:
            vl=vlow-F(err,D);vh=vhigh+F(err,D)
            L=5*vl/(upper if vl>=0 else D)-app_err
            H=5*vh/(D if vh>=0 else upper)+app_err
            rlo=-b-floor(q*H);rhi=-b-ceil(q*L)
            bands=[(rlo,rhi)]
            if cut is not None and D>=cut:
                bands=[(rlo,min(rhi,-b-1)),(max(rlo,-b+1),rhi)]
            for lo,hi in bands:
                if lo>hi:continue
                stats['rectangles']+=1
                B=gauss(B,max(1,hi-lo),max(1,khi-klo))
                assert abs(B[0][0]*B[1][1]-B[0][1]*B[1][0])==q
                for k,r in lattice_rect(B,klo,khi,lo,hi):
                    stats['lattice_points']+=1
                    d=d0+step*k;z5,rem=divmod(a*k-r,q);assert rem==0
                    A=2*d*d-2*d+1;L0=4*d-3
                    if (gcd(A,L0)*z5)%5:continue
                    stats['actual_grid']+=1
                    if not possible_prime(d):continue
                    j,rem=divmod(h*d+e,c);assert rem==0
                    if not 1<=j<=d-2:continue
                    stats['possible_prime']+=1;test_shape(d,j,flip,stats,z5)
        D=upper+1
    return dmax

def main(cvals,emax):
    for c in cvals:
        total=Counter();mx=0;shapes=0;start=time.monotonic()
        for h,e,flip in product(range(1,c),range(-emax,emax+1),(0,1)):
            if gcd(h,c)!=1 or gcd(e,c)!=1:continue
            # Covered by the earlier signed residue theorem when c<=128.
            if c<=128 and e+flip*c in (-1,1):continue
            stats=Counter();dmax=test_any_branch(c,h,e,flip,stats)
            shapes+=1;mx=max(mx,dmax);total.update(stats)
        print('TOTAL',c,'shapes',shapes,'dmax',mx,dict(total),'seconds',round(time.monotonic()-start,3),flush=True)

if __name__=='__main__':main(list(map(int,sys.argv[2:])) or list(range(2,17)),int(sys.argv[1]) if len(sys.argv)>1 else 24)
