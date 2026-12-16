"""Exact bounded certificate for Croft orientation persistence.

Python standard library only. Integer intervals have denominator SCALE=10^P.
Every arithmetic operation rounds outwards. Pi is enclosed independently by
Machin's formula and alternating arctangent series. Sine/cosine use interval
Taylor polynomials with an explicit one-unit remainder bound for |x|<=1.

The analytic one-switch and Legendre-reduction theorems remain paper inputs.
This program verifies their finite hypotheses, not a theorem about all K or j.
An output certificate can be passed back as --input; no mpmath is used here.
"""
import argparse
import hashlib
import json
from fractions import Fraction
from math import factorial, gcd
from time import monotonic

SCALE=None
TRIG_TERMS=None


def ceildiv(a,b):
    assert b>0
    return -((-a)//b)


class I:
    __slots__=('lo','hi')
    def __init__(self,lo,hi=None):
        self.lo=int(lo); self.hi=int(lo if hi is None else hi)
        assert self.lo<=self.hi
    @classmethod
    def integer(cls,a):return cls(a*SCALE)
    @classmethod
    def rational(cls,a,b):
        assert b>0
        return cls(a*SCALE//b,ceildiv(a*SCALE,b))
    def __add__(self,other):
        other=asI(other)
        return I(self.lo+other.lo,self.hi+other.hi)
    __radd__=__add__
    def __neg__(self):return I(-self.hi,-self.lo)
    def __sub__(self,other):return self+-asI(other)
    def __rsub__(self,other):return asI(other)+-self
    def __mul__(self,other):
        other=asI(other)
        v=[self.lo*other.lo,self.lo*other.hi,self.hi*other.lo,self.hi*other.hi]
        return I(min(v)//SCALE,ceildiv(max(v),SCALE))
    __rmul__=__mul__
    def __truediv__(self,other):
        other=asI(other)
        if other.hi<0:return (-self)/(-other)
        assert other.lo>0,('division interval includes zero',other.lo,other.hi)
        v=[(a*SCALE,b) for a in [self.lo,self.hi] for b in [other.lo,other.hi]]
        return I(min(a//b for a,b in v),max(ceildiv(a,b) for a,b in v))
    def __rtruediv__(self,other):return asI(other)/self
    def pair(self):return [str(self.lo),str(self.hi)]


def asI(x):return x if isinstance(x,I) else I.integer(x)


def atan_reciprocal(q):
    """Alternating series; omitted term is <1/SCALE, with its known sign."""
    total=I(0);k=0;power=q
    while True:
        d=(2*k+1)*power
        if d>SCALE:
            total+=I(0,1) if k%2==0 else I(-1,0)
            return total,k
        term=I.rational(1,d)
        total+=term if k%2==0 else -term
        power*=q*q;k+=1


def pi_interval():
    a,na=atan_reciprocal(5);b,nb=atan_reciprocal(239)
    p=16*a-4*b
    assert 3*SCALE<p.lo<p.hi<4*SCALE
    return p,{'atan5_terms':na,'atan239_terms':nb}


def sincos(x):
    """Polynomial interval evaluation; uniform Lagrange remainder <=1/SCALE."""
    assert -SCALE<=x.lo<=x.hi<=SCALE,('trig outside certified range',x.pair())
    x2=x*x
    ts=x;tc=I.integer(1)
    ss=ts;cc=tc
    for k in range(1,TRIG_TERMS):
        ts=-(ts*x2)/((2*k)*(2*k+1))
        tc=-(tc*x2)/((2*k-1)*(2*k))
        ss+=ts;cc+=tc
    return ss+I(-1,1),cc+I(-1,1)


def phi(K,rho,pi):
    s=pi/(K-rho);e=rho*s
    si,co=sincos(s);se,ce=sincos(e)
    assert si.lo>0
    return co/si*se-I.rational(K,2)*(ce-co)


def comparison(K,h,j,m,n,pi):
    s=pi*I.rational(j,n);e=pi*I.rational(h,n);t=pi/(m*n)
    ss,cs=sincos(s);se,ce=sincos(e);st,ct=sincos(t)
    sq,cq=sincos(t*I.rational(K,2))
    assert min(ss.lo,st.lo,cq.lo)>0
    g0=cs/ss*se-I.rational(K,2)*(ce-cs)
    gt=cs/ss*se-(sq/cq/st)*(ce*ct-cs)
    return g0,gt


def common_cf(lo,hi,count):
    """Exact common CF prefix of two rational enclosure endpoints."""
    left=Fraction(lo,SCALE);right=Fraction(hi,SCALE);terms=[]
    for pos in range(count):
        a=left.numerator//left.denominator
        b=right.numerator//right.denominator
        assert a==b,('insufficient root enclosure for CF prefix',pos,a,b)
        terms.append(a)
        # Root lies strictly between endpoints. A zero endpoint remainder would
        # require a one-sided convention; conservatively reject instead.
        left-=a;right-=a
        assert left>0 and right>0
        left,right=1/right,1/left
    return terms


def main():
    global SCALE,TRIG_TERMS
    if not __debug__:
        raise RuntimeError('Certificate verification requires Python assertions; do not use -O.')
    ap=argparse.ArgumentParser()
    ap.add_argument('--input',required=True)
    ap.add_argument('--output',required=True)
    ap.add_argument('--convergents',type=int,default=100)
    args=ap.parse_args()
    assert args.convergents>=4
    started=monotonic()
    with open(args.input) as f:inp=json.load(f)
    P=inp['precision'];assert isinstance(P,int) and 50<=P<=1000
    SCALE=10**P
    TRIG_TERMS=1
    while factorial(2*TRIG_TERMS)<=SCALE:TRIG_TERMS+=1
    assert factorial(2*TRIG_TERMS)>SCALE
    pi,pi_meta=pi_interval()
    cases=[];seen=set();checked=excluded=survived=0
    digest=hashlib.sha256()
    for seed in inp['cases']:
        K=seed['K'];assert isinstance(K,int) and K>=5 and K%2==1 and K not in seen;seen.add(K)
        lo=int(seed['root_lower_int']);hi=int(seed['root_upper_int'])
        assert 0<lo<hi<SCALE
        f_lo=phi(K,I(lo),pi);f_hi=phi(K,I(hi),pi)
        assert f_lo.hi<0<f_hi.lo,('root endpoints not certified',K,f_lo.pair(),f_hi.pair())
        cf=common_cf(lo,hi,args.convergents+1)
        p0,p1,q0,q1=0,1,1,0
        lower_count=0;local_excluded=0;fallback=[]
        for pos,a in enumerate(cf):
            h=a*p1+p0;j=a*q1+q0
            assert gcd(h,j)==1
            if pos:
                assert abs(h*q1-p1*j)==1
            if pos==args.convergents:
                first_omitted=[h,j]
                break
            if pos%2==0:
                assert lo*j-h*SCALE>0 # strictly below the certified root
            else:
                assert h*SCALE-hi*j>0 # strictly above the certified root
            if pos%2==0 and 0<h<j:
                lower_count+=1
                n=K*j-h
                assert gcd(j,n)==1 and 4*j<n and 0<h<j
                inv=pow(j,-1,n)
                for raw,sigma in [(inv,1),(n-inv,-1)]:
                    m=raw if raw>=3 else raw+n
                    i=(m*j-sigma)//n
                    assert m>=3 and n>=3 and 0<i and 2*i<m and m*j-n*i==sigma
                    checked+=1
                    # Error lower >= necessary-bound upper, using only integers:
                    # (lo/SCALE - h/j) >= 4*K*pi_hi^2/(3*SCALE^2*m^2*n^2).
                    delta_num=lo*j-h*SCALE
                    left=3*SCALE*m*m*n*n*delta_num
                    right=4*K*pi.hi*pi.hi*j
                    record=[K,pos,h,j,m,n,i,sigma]
                    if left>=right:
                        excluded+=1;local_excluded+=1;record.append('CF-bound-excluded')
                    else:
                        g0,gt=comparison(K,h,j,m,n,pi)
                        assert g0.hi<0 and gt.hi<0,('uncertified candidate',record,g0.pair(),gt.pair())
                        survived+=1;record.append('negative-initial-comparison')
                        fallback.append({'h':str(h),'j':str(j),'m':str(m),'n':str(n),'i':str(i),'sigma':sigma,
                                         'g0_interval_int':g0.pair(),'g_interval_int':gt.pair()})
                    digest.update((json.dumps(record,separators=(',',':'))+'\n').encode())
            p0,p1,q0,q1=p1,h,q1,j
        case={'K':K,'root_lower_int':str(lo),'root_upper_int':str(hi),
              'phi_at_lower_interval_int':f_lo.pair(),'phi_at_upper_interval_int':f_hi.pair(),
              'cf_prefix_including_first_omitted':cf,'checked_convergents':args.convergents,
              'checked_lower_convergents':lower_count,'excluded_by_exact_cf_inequality':local_excluded,
              'first_omitted_convergent':[str(x) for x in first_omitted],
              'certified_j_strict_upper_bound':str(first_omitted[1]),'exact_fallbacks':fallback}
        cases.append(case)
    assert cases
    bound=min(int(c['certified_j_strict_upper_bound']) for c in cases)
    out={'status':'PASS_EXACT_BOUNDED_CERTIFICATE','precision':P,'scale':'10^'+str(P),
         'pi_interval_int':pi.pair(),'pi_construction':'16*atan(1/5)-4*atan(1/239)',**pi_meta,
         'trig_terms':TRIG_TERMS,'trig_remainder_bound_units':1,
         'K_values':[c['K'] for c in cases],'checked_convergents_per_K':args.convergents,
         'checked_lower_convergent_residue_cases':checked,'excluded_by_exact_cf_inequality':excluded,
         'excluded_by_exact_negative_initial_comparison':survived,
         'uniform_certified_j_strict_upper_bound':str(bound),
         'reconstructed_case_transcript_sha256':digest.hexdigest(),'cases':cases,
         'scope':'Given paper one-switch and lower-convergent necessity theorems, persistence holds for every hard-regime instance with listed K and j below its stated omitted-convergent denominator. Not an all-K or all-j claim; no full Lean claim.',
         'seconds':monotonic()-started}
    with open(args.output,'w') as f:json.dump(out,f,indent=2)
    print(json.dumps({k:v for k,v in out.items() if k not in ['cases','K_values']},indent=2))


if __name__=='__main__':main()
