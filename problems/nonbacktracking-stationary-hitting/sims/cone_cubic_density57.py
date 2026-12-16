"""All-order cubic cross-density 3/4 certificate. Agent 57.
Exact QQ polynomial arithmetic; requires SymPy. No floating-point tests.
"""
from sympy.polys.rings import ring
from sympy.polys.domains import QQ

def certify(small):
    r,x,y,z=ring('x,y,z',QQ)
    if small:
        m=r(3); x=x+4
    else:
        m=4+y
    X=4*m+x; b=X-m; a=b/10+z
    u=X-4; q=b+1; d=u+a+1
    S=X*(a+b); E0=(a+b)*u; E1=d*(b*u+a*q); E=E0+E1
    GiD=S*d-b*d-S; GoD=S*q*d-b*q*d-u*S; ciD=d-2; cD=q*d-q-u; cN=q*d
    LD=GiD*ciD*cD
    LN=S*d*ciD*cD+X*d*GiD*cD+a*cN*GiD*ciD
    AD=d*d*S*S*(S-b)*E
    DL=(d-2)*(S*E-b*d*E0)*S*(S-b)
    AN=d*S*S*(S-b)*E-X*(S-b+a)*S*S*E+b*X*(S-2*b)*E0*d*d*(S-b)
    ZN=DL-AN
    EN=LD*AD-LN*AN
    CN=(LN-3*d*GiD*cD)*DL-d*GiD*cD*ZN-LD*AD
    M=LN*LN
    MN=ZN*M-2*d*LD*GiD*cD*AD
    CC=b*(S-2*b)*E1*q*d*d+(S-b*d)*(u*S-b*q*d)*E
    RON=S*q*d*CC*cD+b*cN*(S-b*d)*(u-q)*S*E*GoD
    P=RON*(S-b)*M-3*cN*MN*q*GoD
    G=((4*b-3*X)*CN+(b-3)*EN)*M-6*b*d*GiD*cD*MN
    expected=(450,441) if small else (5620,5665)
    for (name,p),n in zip([('positive cross deficits',P),('density contradiction',G)],expected):
        vals=list(p.values())
        assert len(vals)==n and min(vals)>0 and p.get((0,0,0),0)>0
        print('m=3' if small else 'm>=4',name,'terms',n,'minimum',min(vals),'constant',p[(0,0,0)])
if __name__=='__main__':
    certify(False)
    certify(True)
    print('PASS: all-order cubic b>=3X/4 excluded')
