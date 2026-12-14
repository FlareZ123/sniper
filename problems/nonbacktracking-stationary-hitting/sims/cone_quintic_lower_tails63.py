#!/usr/bin/env python3
"""Exact analytic reduction for arbitrary lower-degree quintic complements.

See q1-cone-quintic-lower-reduction-agent63.md.  No private-neighbor
assumption is used.  This script proves the zero-ray b>=36 tail, seven
fixed-b opposite-degree tails, their exact integrality reductions, and
the deletion of the incompatible negative-unit b=16 ray.  Five boundary
profiles are handed to the separate cone_quintic_fixed63.py pole checker.
Requires Python 3 and SymPy; all computations are exact.
"""
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
from math import gcd,comb
from pathlib import Path
import json,hashlib,argparse

def fingerprint(p):
    raw=''.join(','.join(map(str,m))+':'+str(c)+'\n' for m,c in sorted(p.items()))
    return hashlib.sha256(raw.encode('ascii')).hexdigest()

def polynomials(f,h):
    """Integer numerator ledger specialized only to X=b+f-h, u=b-h-1."""
    R,b,a=ring('b,a',ZZ)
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

def forced_polynomials(h):
    f=5;R,b,z=ring('b,z',ZZ);g=2+z
    den=b*(f-2*h-2)-(f-h)*(h+1)
    an=b*((g+1)*(b-h-1)+b+1)
    out=[]
    for p in polynomials(f,h):
        mb,ma=p.degrees();cs={j:{} for j in range(ma+1)}
        for (i,j),c in p.items():cs[j][i]=c
        def base(j):
            v=R.zero
            for i in range(mb,-1,-1):v=v*b+cs[j].get(i,0)
            return v
        v=base(ma);dn=den
        for j in range(ma-1,-1,-1):v=v*an+base(j)*dn;dn*=den
        out.append((ma,v))
    return out

def shift_b(p,B):
    out={}
    for (i,j),c in p.items():
        for k in range(i+1):out[(k,j)]=out.get((k,j),0)+c*comb(i,k)*B**(i-k)
    return {m:c for m,c in out.items() if c}

def at_b(p,b):
    out={}
    for (i,j),c in p.items():out[j]=out.get(j,0)+c*b**i
    return {j:c for j,c in out.items() if c}

def shift_g(p,t):
    out={}
    for j,c in p.items():
        for k in range(j+1):out[(k,)]=out.get((k,),0)+c*comb(j,k)*t**(j-k)
    return {m:c for m,c in out.items() if c}

def certificate(p):
    dim=len(next(iter(p)))
    ans={'terms':len(p),'minimum':min(p.values()),
         'constant':p.get((0,)*dim,0),
         'degrees':tuple(max(m[j] for m in p) for j in range(dim)),
         'sha256':fingerprint(p)}
    assert ans['minimum']>0 and ans['constant']>0
    return ans

def congruence(h,b):
    X=b+5-h;u=b-h-1;q=b+1;D0=X*u-b*q;x=gcd(X,b)
    assert D0>0 and D0%x==0
    M=D0//x;cc=u+q;delta=gcd(u,M)
    out={'m':-h,'b':b,'X':X,'u':u,'q':q,'D0':D0,'M':M,
         'g_coefficient':u,'constant':cc}
    if cc%delta:
        out['compatible']=False;return out
    period=M//delta
    residue=0 if period==1 else ((-cc//delta)*pow(u//delta,-1,period))%period
    out.update(compatible=True,g_residue=residue,g_period=period)
    return out

def profile(h,b,g):
    f=5;X=b+f-h;u=b-h-1;q=b+1;D0=X*u-b*q
    N=(g+1)*u+q
    if b*N%D0 or X*N%D0:return None
    a=b*N//D0;Y=X*N//D0;v0=Y-1-g;d=u+a+1;e=v0+q;s=X+Y
    if not(0<a<Y and 0<b<X and 2<=g<Y-1 and min(d,e)>2 and d<e):return None
    if X*f%2 or Y*g%2:return None
    assert X*a==Y*b and u*v0==(a+1)*q
    return dict(m=-h,X=X,f=f,b=b,a=a,p=a+1,Y=Y,g=g,d=d,e=e,s=s)

def run():
    cache={h:forced_polynomials(h) for h in (0,1)}
    global_tail={'f':5,'m':0,'bmin':36,'gmin':2,'certificates':{}}
    for name,(ma,p) in zip(('positivity','row_contradiction'),cache[0]):
        item=certificate(shift_b(p,36));item['a_degree']=ma
        global_tail['certificates'][name]=item
    assert [(v['terms'],v['minimum'],v['degrees']) for v in global_tail['certificates'].values()]==[(640,1,(39,15)),(714,5,(41,16))]
    tails=[];boundary=[]
    for h,b,G in [(0,25,13),(0,27,8),(0,29,6),(0,31,5),(0,33,4),(0,35,3),(1,20,5)]:
        row={'f':5,'m':-h,'b':b,'gmin':G,'certificates':{},'congruence':congruence(h,b),'below_cutoff_profiles':[]}
        for name,(ma,p) in zip(('positivity','row_contradiction'),cache[h]):
            item=certificate(shift_g(at_b(p,b),G-2));item['a_degree']=ma
            row['certificates'][name]=item
        for g in range(2,G):
            p=profile(h,b,g)
            if p:row['below_cutoff_profiles'].append(p);boundary.append(p)
        tails.append(row)
    assert [(r['m'],r['b'],r['g']) for r in boundary]==[(0,25,2),(0,25,9),(-1,20,2),(-1,20,3),(-1,20,4)]
    assert [(r['X'],r['b'],r['p']) for r in boundary]==[(30,25,36),(30,25,96),(24,20,126),(24,20,156),(24,20,186)]
    preliminary=[(0,b) for b in range(3,24,2)]+[(1,b) for b in range(10,20,2)]+[(-1,2),(-1,6)]
    rays=[congruence(h,b) for h,b in preliminary]
    empty=[v for v in rays if not v['compatible']]
    assert len(rays)==18 and [(v['m'],v['b']) for v in empty]==[(-1,16)]
    rays=[v for v in rays if v['compatible']];assert len(rays)==17
    # The selected class has X=20,u=14,q=17 at this empty ray.
    # Hence b1=4 divides a and d0=14 divides a+1, which is impossible.
    assert gcd(16//gcd(20,16),14//gcd(14,17))==2
    asymptotic=[]
    for h in (-1,0,1):
        P,G=polynomials(5,h);R=P.ring;b,a=R.gens;X=b+5-h
        lp=sum((c*b**i for (i,j),c in P.items() if j==15),R.zero)
        lg=sum((c*b**i for (i,j),c in G.items() if j==16),R.zero)
        assert lp==b*(b+1)**4*X**4
        assert lg==(5-h)*(b-h-1)*(b+1)**3*X**4*(b-5*(5-h))
        asymptotic.append({'h':h,'m':-h,'G_sign_threshold_b':5*(5-h)})
    for v in rays:
        h=-v['m'];b=v['b']
        assert (5-h)*(b-h-1)*(b+1)**3*(b+5-h)**4*(b-5*(5-h))<0
    return {'all_pass':True,'global_zero_tail':global_tail,
            'fixed_b_tails':tails,'boundary_profiles':boundary,
            'empty_ray':empty[0],'unbounded_families':rays,
            'unbounded_family_count':17,'leading_coefficient_checks':asymptotic,
            'boundary_gate_dependency':'cone_quintic_fixed63.py'}

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,
        default=Path(__file__).with_name('cone-quintic-lower-tails63-output.json'))
    args=parser.parse_args();result=run()
    result['source_sha256']=hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({'all_pass':True,'boundary_profiles':len(result['boundary_profiles']),
                      'unbounded_families':result['unbounded_family_count']}))
