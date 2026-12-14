"""Exact coefficient checks for the all-order cubic Fourier bound and theta."""
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
r,x,y,z=ring('x,y,z',QQ)
f=2
floor=QQ(71,2)
for side in ('lo','hi'):
    l=x+floor if side=='lo' else x
    upar=y+floor if side=='hi' else y
    X=l+upar; b=QQ(10,61)*l+QQ(2,3)*upar; a=b/5+z
    u=X-1-f; q=b+1; d=u+a+1
    S=X*(a+b); E0=(a+b)*u; E1=d*(b*u+a*q); E=E0+E1
    GiD=S*d-b*d-S; GoD=S*q*d-b*q*d-u*S; ciD=d-2; cD=q*d-q-u; cN=q*d
    LD=GiD*ciD*cD; LN=S*d*ciD*cD+X*d*GiD*cD+a*cN*GiD*ciD
    AD=d*d*S*S*(S-b)*E
    DL=(d-2)*(S*E-b*d*E0)*S*(S-b)
    AN=d*S*S*(S-b)*E-X*(S-b+a)*S*S*E+b*X*(S-2*b)*E0*d*d*(S-b)
    ZN=DL-AN; EN=LD*AD-LN*AN
    SN=ZN*LN*LN-f*d*LD*GiD*cD*AD
    P=X*X*EN*LN-20*SN
    N=r.zero
    for mon,c in P.items():
        if c<0:
            assert mon[2]==15
            N+=r.from_dict({(mon[0],mon[1],0):-c})
    Ppos=P+z**15*N
    M=z**14*N*X**3
    ratio=min(Ppos.get(m,0)/c for m,c in M.items())
    assert len(P)==3035 and len(N)==45 and ratio==QQ(1,60)
    B=Ppos-QQ(1,60)*M
    assert all(c>=0 for c in B.values()) and B.get((0,0,0),0)>0
    print(side,'Fourier terms',len(P),'negative',len(N),'ratio',ratio,flush=True)
    coD=q*d-2*u;GD=GoD*cD*u*coD
    GN=S*q*d*cD*u*coD+b*q*d*GoD*u*coD+(a+1)*q*q*d*GoD*cD
    D0=AD*LD*LD*GD*cN*cN
    P=(a*b*(X-b)+X**3)*D0-X*b*cD*cD*SN*GN
    assert len(P)==10340 and all(c>0 for c in P.values()) and P.get((0,0,0),0)>0
    print(side,'theta terms',len(P),'strict positivity certificate passed',flush=True)
