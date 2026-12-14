#!/usr/bin/env python3
"""Prove b < f**3 for every negative cone ray by exact coefficients.

This checks a universal polynomial identity; it performs no degree census.
Requires Python 3 and SymPy.  See q1-cone-negative-rays-agent63.md for the
graph-theoretic hypotheses, the analytic contradiction and the order bound.
"""
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
from pathlib import Path
import json,hashlib,time,argparse

EXPECTED = {
    'positivity': (304660, (87,87,24,15),
        '93d2e66c1f4f57d28805b3c5812f466425764905901e6c1974bd40b733236ed6'),
    'row_contradiction': (376686, (92,92,25,16),
        'df6eff2a7ba385cef0ee0a0dda285579a65719fac15a3ce4824543f0ec850c48'),
}

def fingerprint(p):
    raw=''.join(','.join(map(str,m))+':'+str(c)+'\n' for m,c in sorted(p.items()))
    return hashlib.sha256(raw.encode('ascii')).hexdigest()

def polynomials():
    """Integer numerator ledger specialized only to X=b+f-h, u=b-h-1."""
    R,f,h,b,a=ring('f,h,b,a',ZZ)
    X=b+f-h;u=b-h-1;q=b+1;d=u+a+1
    S=X*(a+b);E0=(a+b)*u;E1=d*(b*u+a*q);E=E0+E1
    GiD=S*d-b*d-S;GoD=S*q*d-b*q*d-u*S;ciD=d-2;cD=q*d-q-u;cN=q*d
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
    common=X*(a+b)*d**3
    return P.exquo(common*q*q),G.exquo(common)

def uniform_bound():
    PP,GG=polynomials()
    R,x,y,z,w=ring('x,y,z,w',ZZ)
    # Every hypothetical profile with b >= f**3 lies in this orthant:
    # h >= 1, f >= 2*h+3, and a > 3*b/f.
    h=1+x;f=2*h+3+y;b=f**3+z;anum=3*b+f*w;den=f
    out={}
    for name,p in [('positivity',PP),('row_contradiction',GG)]:
        mf,mh,mb,ma=p.degrees()
        print(name,'source',len(p),p.degrees(),flush=True)
        grouped={j:{} for j in range(ma+1)}
        for (i,k,l,j),coef in p.items():grouped[j][(i,k,l)]=coef
        def pb(j):
            ans=R.zero
            for l in range(mb,-1,-1):
                bc=R.zero
                for k in range(mh,-1,-1):
                    hc=R.zero
                    for i in range(mf,-1,-1):hc=hc*f+grouped[j].get((i,k,l),0)
                    bc=bc*h+hc
                ans=ans*b+bc
            return ans
        poly=pb(ma);dpk=den
        for j in range(ma-1,-1,-1):
            poly=poly*anum+pb(j)*dpk;dpk*=den
            print(name,'step',j,'terms',len(poly),flush=True)
        vals=list(poly.values())
        item={'terms':len(poly),'min':min(vals),'negative':sum(c<0 for c in vals),'constant':poly.get((0,0,0,0),0),'degrees':poly.degrees(),'sha256':fingerprint(poly),'a_degree':ma}
        assert item['min']>0 and item['constant']>0,name
        assert (item['terms'],item['degrees'],item['sha256'])==EXPECTED[name],name
        print(name,item,flush=True);out[name]=item
    out['all_pass']=True
    return out

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,
        default=Path(__file__).with_name('cone-negative-rays63-output.json'))
    args=parser.parse_args()
    start=time.monotonic();result=uniform_bound()
    result['source_sha256']=hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print('PASS all; elapsed',time.monotonic()-start,flush=True)
