#!/usr/bin/env python3
"""Reconstruct the all-negative-ray denominator ledger independently.

Requires Python 3 and SymPy.  No coefficient-generator module is imported.
The field Q(f,h,b,a) retains the arbitrary negative-ray parameter h.
"""
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from pathlib import Path
import argparse,hashlib,json,time

def ledger_check():
    R,ff,hh,bb,aa=ring('f,h,b,a',QQ)
    F=R.to_field();f,h,b,a=F.gens
    X=b+f-h;u=b-h-1;q=b+1;Y=X*a/b;v0=(a+1)*q/u
    s=X+Y;d=u+a+1;e=v0+q
    t=1/s;w=1/d;v=1/e;rho=X/s
    eta=1/(rho/w+(1-rho)/v)
    Gi=1/(1-t-w);Go=1/(1-t-v);ci=1/(1-2*w)
    c=1/(1-w-v)
    A0=(1-2*t)*t/(1+eta)
    U=A0+(w-t)**2;D=(1-t-w)*(w+t-2*t*eta/(1+eta))
    Qrow=(1-t-w)*(rho+(1-rho)*w/(1-t))
    Cc=A0+(w-t)*(v-t)
    A=Qrow-X*U;delta=D-U;zeta=delta-A
    L=Gi+X*ci+a*c;lam=L-f*ci;eps=1-L*A
    zmax=zeta-(f-1)*ci/L**2
    C0=lam*delta-ci*zeta-1;ro=(Go+b*c)*Cc-b*c*U
    print('independent scalar construction complete',flush=True)
    f,h,b,a=ff,hh,bb,aa
    X=b+f-h;u=b-h-1;q=b+1;d=u+a+1
    S=X*(a+b);E0=(a+b)*u;E1=d*(b*u+a*q);E=E0+E1
    GiD=S*d-b*d-S;GoD=S*q*d-b*q*d-u*S
    ciD=d-2;cD=q*d-q-u;cN=q*d
    LD=GiD*ciD*cD
    LN=S*d*ciD*cD+X*d*GiD*cD+a*cN*GiD*ciD
    AD=d*d*S*S*(S-b)*E
    DL=(d-2)*(S*E-b*d*E0)*S*(S-b)
    AN=d*S*S*(S-b)*E-X*(S-b+a)*S*S*E+b*X*(S-2*b)*E0*d*d*(S-b)
    ZN=DL-AN;EN=LD*AD-LN*AN
    CN=(LN-f*d*GiD*cD)*DL-d*GiD*cD*ZN-LD*AD
    MM=LN*LN;MN=ZN*MM-(f-1)*d*LD*GiD*cD*AD
    CC=b*(S-2*b)*E1*q*d*d+(S-b*d)*(u*S-b*q*d)*E
    RON=S*q*d*CC*cD+b*cN*(S-b*d)*(u-q)*S*E*GoD
    P=RON*(S-b)*MM-f*cN*MN*q*GoD
    G=(((f+1)*b-f*X)*CN+(b-f)*EN)*MM-f*(f-1)*b*d*GiD*cD*MN
    checks=[('L',LN,LD,L),('delta',DL,AD,delta),('A',AN,AD,A),
            ('zeta',ZN,AD,zeta),('epsilon',EN,LD*AD,eps),
            ('C0',CN,LD*AD,C0),('zmax',MN,AD*LN**2,zmax),
            ('ro',RON,q*d*d*S*S*E*GoD*cD,ro)]
    names=[]
    for name,num,den,value in checks:
        # Equivalent to cross multiplication, with the exact quotient
        # checked first to avoid expanding an unnecessary common factor.
        assert num==den.exquo(value.denom)*value.numer,name
        names.append(name);print('ledger',name,'PASS',flush=True)
    # Clear the known common denominators term by term.  This uses the
    # independently reconstructed rational scalars above, and avoids an
    # unnecessary multivariate gcd of the complete P0 and G0 expressions.
    # Every exact division is itself checked by exquo.
    def clear_product(scale,*values):
        num=R.one;den=R.one
        for value in values:
            num*=value.numer;den*=value.denom
        return scale.exquo(den)*num
    pfactor=AD*q*GoD*cD*LN**2
    gf=AD*LD*LN**2
    pcheck=clear_product(pfactor,ro)-f*clear_product(pfactor,c,zmax)
    gcheck=(((f+1)*b-f*X)*clear_product(gf,C0)
            +(b-f)*clear_product(gf,eps)
            -b*f*(f-1)*clear_product(gf,ci,zmax))
    for name,lhs,rhs in [('P0',P,pcheck),('G0',G,gcheck)]:
        assert lhs==rhs,name
        names.append(name);print('ledger',name,'PASS',flush=True)
    return {'field':'Q(f,h,b,a)',
            'method':'exact cross multiplication and checked common-denominator clearing',
            'identities':names,'all_pass':True}

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,
        default=Path(__file__).with_name('cone-negative-rays63-ledger-output.json'))
    args=parser.parse_args();start=time.monotonic()
    result=ledger_check()
    result['source_sha256']=hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print('PASS all; elapsed',time.monotonic()-start,flush=True)
