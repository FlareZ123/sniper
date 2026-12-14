"""Independent exact rational reconstruction of the denominator ledger."""
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
import time,json

def ledger_check():
    R,ff,bb,aa=ring('f,b,a',QQ)
    F=R.to_field();f,b,a=F.gens
    X=b+f-1;u=b-2;q=b+1;Y=X*a/b;v0=(a+1)*q/u
    s=X+Y;d=u+a+1;e=v0+q
    t=1/s;w=1/d;v=1/e;h=X/s;eta=1/(h/w+(1-h)/v)
    Gi=1/(1-t-w);Go=1/(1-t-v);ci=1/(1-2*w)
    co=1/(1-2*v);c=1/(1-w-v)
    A0=(1-2*t)*t/(1+eta)
    U=A0+(w-t)**2;D=(1-t-w)*(w+t-2*t*eta/(1+eta))
    Qrow=(1-t-w)*(h+(1-h)*w/(1-t));Cc=A0+(w-t)*(v-t)
    A=Qrow-X*U;delta=D-U;zeta=delta-A
    L=Gi+X*ci+a*c;lam=L-f*ci;eps=1-L*A
    zmax=zeta-(f-1)*ci/L**2
    C0=lam*delta-ci*zeta-1;ro=(Go+b*c)*Cc-b*c*U
    print('independent scalar construction complete',flush=True)
    P0=ro-f*c*zmax
    G0=((f+1)*b-f*X)*C0+(b-f)*eps-b*f*(f-1)*ci*zmax
    f,b,a=ff,bb,aa
    X=b+f-1;u=b-2;q=b+1;d=u+a+1
    S=X*(a+b);E0=(a+b)*u;E1=d*(b*u+a*q);E=E0+E1
    GiD=S*d-b*d-S;GoD=S*q*d-b*q*d-u*S
    ciD=d-2;cD=q*d-q-u;cN=q*d
    LD=GiD*ciD*cD;LN=S*d*ciD*cD+X*d*GiD*cD+a*cN*GiD*ciD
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
            ('ro',RON,q*d*d*S*S*E*GoD*cD,ro),
            ('P0',P,AD*q*GoD*cD*LN**2,P0),
            ('G0',G,AD*LD*LN**2,G0)]
    names=[]
    for name,num,den,value in checks:
        # Cross multiplication against the independently reduced scalar.
        # No numerical specialization or floating-point cancellation.
        assert num*value.denom-den*value.numer==R.zero,name
        names.append(name);print('ledger',name,'PASS',flush=True)
    return {'field':'Q(f,b,a)','method':'exact polynomial cross multiplication',
            'identities':names,'all_pass':True}

if __name__=='__main__':
    result=ledger_check()
    print(json.dumps(result,indent=2))
