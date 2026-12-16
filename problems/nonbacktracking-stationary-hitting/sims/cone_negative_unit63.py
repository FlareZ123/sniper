#!/usr/bin/env python3
"""Exact Agent63 negative-unit ray certificate.

Read q1-cone-negative-unit-ray-agent63.md for analytic hypotheses and scope.
Dependencies: Python 3 and SymPy only. No imports from other repository
research scripts; no solver, network, floating point or graph catalogue.
The default replay proves the universal bound, eight fixed-degree cutoffs,
and all 4,676,148 divisor checks with the one exact real-gate exclusion.
"""
from sympy.polys.rings import ring
from sympy.polys.domains import QQ,ZZ
from math import gcd,isqrt,prod
from fractions import Fraction as Q
from pathlib import Path
import hashlib,json,argparse,time

def fingerprint(p):
    data=''.join(','.join(map(str,m))+':'+str(c)+'\n' for m,c in sorted(p.items()))
    return hashlib.sha256(data.encode('ascii')).hexdigest()

def polynomials(f):
    if f is None:
        R,f,b,a=ring('f,b,a',ZZ)
    else:
        R,b,a=ring('b,a',ZZ)
    X=b+f-1;u=b-2;q=b+1;d=u+a+1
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
    return P,G

def certify(f,bmin,gmin=2):
    P,G=polynomials(f)
    R,x,z=ring('x,z',ZZ)
    b=bmin+x;g=gmin+z
    den=(f-4)*b-2*f+2
    anum=b*((g+2)*b-2*g-1)
    out={"f":f,"bmin":bmin,"gmin":gmin,"substitution":"b=bmin+x, g=gmin+z, a=b*((g+2)*b-2*g-1)/((f-4)*b-2*f+2)"}
    for name,p in [('positivity',P),('row_contradiction',G)]:
        ma=max(j for i,j in p);mb=max(i for i,j in p)
        # Homogeneous Horner evaluation: every denominator is cleared by
        # exactly den**ma, preserving the sign because den>0.
        grouped={j:{} for j in range(ma+1)}
        for (i,j),coef in p.items():grouped[j][i]=coef
        def pb(j):
            ans=R.zero
            for i in range(mb,-1,-1):ans=ans*b+grouped[j].get(i,0)
            return ans
        poly=pb(ma);dpk=den
        for j in range(ma-1,-1,-1):
            poly=poly*anum+pb(j)*dpk
            dpk*=den
        vals=list(poly.values())
        item={"a_degree":ma,"source_terms":len(p),"terms":len(vals),"minimum":str(min(vals)),"constant":str(poly.get((0,0),0)),"negative":sum(v<0 for v in vals),"sha256":fingerprint(poly)}
        out[name]=item
        print("cutoff",f,name,item["terms"],item["negative"],flush=True)
    return out

def cubic_bound():
    PP,GG=polynomials(None)
    R,x,y,z=ring('x,y,z',ZZ)
    f=5+x;b=f**3+y;g=2+z
    den=(f-4)*b-2*f+2
    anum=b*((g+2)*b-2*g-1)
    out={"substitution":"f=5+x, b=f^3+y, g=2+z, a=b*((g+2)b-2g-1)/((f-4)b-2f+2)","coefficients":{}}
    for name,p in [('positivity',PP),('row_contradiction',GG)]:
        F,B,A=p.ring.gens
        common=(B+F-1)*(A+B)*(A+B-1)**3
        if name=='positivity':common*= (B+1)**2
        p=p.exquo(common)
        mf,mb,ma=p.degrees();print(name,'reduced terms',len(p),'degrees',p.degrees(),flush=True)
        grouped={j:{} for j in range(ma+1)}
        for (i,k,j),coef in p.items():grouped[j][(i,k)]=coef
        def pb(j):
            ans=R.zero
            for k in range(mb,-1,-1):
                cc=R.zero
                for i in range(mf,-1,-1):cc=cc*f+grouped[j].get((i,k),0)
                ans=ans*b+cc
            return ans
        poly=pb(ma);dpk=den
        for j in range(ma-1,-1,-1):
            poly=poly*anum+pb(j)*dpk
            dpk*=den
        vals=list(poly.values())
        item={'terms':len(poly),'min':min(vals),'constant':poly.get((0,0,0),0),'negative':sum(v<0 for v in vals),'a_degree':ma,'degrees':poly.degrees(),'sha256':fingerprint(poly)}
        out['coefficients'][name]=item
        print('uniform',name,item['terms'],item['negative'],flush=True)
        assert item['negative']==0 and item['constant']>0
    return out

def geometry_bound():
    P,G=polynomials(None)
    R,f,y,z=ring('f,y,z',ZZ)
    b=f**2+y;den=(f-1)*(f-2)
    anum=b*(y+f-2)+z*den
    R2,x,yy,v,zz=ring('x,y,v,z',ZZ)
    ff=5+x;Y=ff**5+v
    out={}
    for name,p in [('positivity',P),('row_contradiction',G)]:
        F,B,A=p.ring.gens;common=(B+F-1)*(A+B)*(A+B-1)**3
        if name=='positivity':common*=(B+1)**2
        p=p.exquo(common)
        mf,mb,ma=p.degrees();print(name,'start',len(p),flush=True)
        grouped={j:{} for j in range(ma+1)}
        for (i,k,j),coef in p.items():grouped[j][(i,k)]=coef
        def pb(j):
            ans=R.zero
            for k in range(mb,-1,-1):
                cc=R.zero
                for i in range(mf,-1,-1):cc=cc*f+grouped[j].get((i,k),0)
                ans=ans*b+cc
            return ans
        poly=pb(ma);dpk=den
        for j in range(ma-1,-1,-1):
            poly=poly*anum+pb(j)*dpk;dpk*=den
        print(name,'geometry terms',len(poly),'degrees',poly.degrees(),flush=True)
        # Reduce y powers modulo y^2=f^5+v, then shift f=5+x.
        groups={0:{},1:{}}
        for (i,j,k),coef in poly.items():groups[j%2][(i,j//2,k)]=coef
        result=R2.zero
        for parity,terms in groups.items():
            mf=max(i for i,j,k in terms);mY=max(j for i,j,k in terms);mz=max(k for i,j,k in terms)
            part=R2.zero
            for j in range(mY,-1,-1):
                coeff=R2.zero
                for k in range(mz,-1,-1):
                    c=R2.zero
                    for i in range(mf,-1,-1):c=c*ff+terms.get((i,j,k),0)
                    coeff=coeff*zz+c
                part=part*Y+coeff
            result+=part*(yy if parity else 1)
        vals=list(result.values())
        item={'terms':len(result),'min':min(vals),'negative':sum(c<0 for c in vals),'constant':result.get((0,0,0,0),0),'sha256':fingerprint(result),'degrees':result.degrees()}
        print('geometry',name,item['terms'],item['negative'],flush=True);out[name]=item
        if item['negative']:
            print('negative examples',[(m,c) for m,c in result.items() if c<0][:10],flush=True)
    return out

def factors(n):
    n=abs(int(n));out={}
    assert n>0
    p=2
    while p*p<=n:
        while n%p==0:out[p]=out.get(p,0)+1;n//=p
        p+=1 if p==2 else 2
    if n>1:out[n]=out.get(n,0)+1
    return out

def val(n,p):
    if n==0:return 1000000
    if isinstance(n,Q):return val(n.numerator,p)-val(n.denominator,p)
    n=abs(n);v=0
    while n%p==0:n//=p;v+=1
    return v

def cap(f,b):
    X=b+f-1;u=b-2;q=b+1
    x=gcd(X,b);X1=X//x;b1=b//x
    g0=gcd(u,q);d0=u//g0;e0=q//g0;h=gcd(X1,e0)
    if gcd(b1,d0)>1:return None
    A=b1*e0//h;B=X1*d0//h;C=-X1*e0//h
    F2=2*B-C-2*A;FL=(X1-b1)*(d0+e0)+X1*e0
    assert gcd(A,B)==1
    ex=factors(4*abs(C*F2*FL**2))
    return {'f':f,'b':b,'X':X,'u':u,'q':q,'A':A,'B':B,'C':C,'F2':F2,'FL':FL,'cap':ex}

def divisors(ex):
    ds=[1]
    for p,e in sorted(ex.items()):ds=[d*p**j for d in ds for j in range(e+1)]
    return ds

def census(f,b):
    data=cap(f,b)
    if data is None:return {'f':f,'b':b,'incompatible':True}
    X,u,q,A,B,C=[data[k] for k in ('X','u','q','A','B','C')]
    roots=[];feas=[]
    ds=divisors(data['cap'])
    for J in ds:
        disc=(A+B+C)**2+4*B*(A*J-C)
        rt=isqrt(disc)
        if rt*rt!=disc:continue
        for r in set((rt,-rt)):
            num=A+B+C+r
            if num%(2*B):continue
            e=num//(2*B)
            if e*q<=0 or e*u%q:continue
            d=e*u//q;a=d-u-1
            if a<=0 or X*a%b:continue
            Y=X*a//b;v0=e-q;g=Y-1-v0;s=X+Y
            if s*e-s-e!=J:continue
            item={k:v for k,v in zip(('J','a','Y','v0','g','d','e','s'),(J,a,Y,v0,g,d,e,s))}
            roots.append(item)
            if min(d,e)<=2 or d==e or not (0<a<Y and 0<b<X) or not (2<=g<Y-1) or X*f%2 or Y*g%2:continue
            feas.append(item)
    data.update(divisors=len(ds),roots=roots,feasible=feas)
    return data

def real_margins(f,b,a):
    X=b+f-1;u=b-2;q=b+1;Y=Q(X*a,b);v0=Q((a+1)*q,u)
    s=X+Y;d=u+a+1;e=v0+q
    t=Q(1,s);w=Q(1,d);v=Q(1,e);h=Q(X,s)
    eta=1/(h/w+(1-h)/v)
    Gi=1/(1-t-w);Go=1/(1-t-v);ci=1/(1-2*w)
    co=1/(1-2*v);c=1/(1-w-v)
    A0=(1-2*t)*t/(1+eta)
    U=A0+(w-t)**2
    D=(1-t-w)*(w+t-2*t*eta/(1+eta))
    Qrow=(1-t-w)*(h+(1-h)*w/(1-t))
    Cc=A0+(w-t)*(v-t)
    A=Qrow-X*U;delta=D-U;zeta=delta-A
    L=Gi+X*ci+a*c;lam=L-f*ci;eps=1-L*A
    zmax=zeta-(f-1)*ci/L**2
    C0=lam*delta-ci*zeta-1;ro=(Go+b*c)*Cc-b*c*U
    P=ro-f*c*zmax
    G=((f+1)*b-f*X)*C0+(b-f)*eps-b*f*(f-1)*ci*zmax
    return P,G

CUTOFFS={5:22,6:48,7:91,8:155,9:243,10:360,11:510,12:697}
EXPECTED={5:(5,1548,0),6:(19,16506,0),7:(20,21910,0),
          8:(70,187252,1),9:(99,200316,0),10:(171,497922,0),
          11:(122,627676,0),12:(338,3123018,0)}

def finite_exhaustion():
    result=[]
    for f,B in CUTOFFS.items():
        bmin=f+2+(f*(f-2)+f+f//2-1)//(f+f//2)
        row={'f':f,'bmin':bmin,'excluded_from_b':B,'compatible_pairs':0,
             'divisors':0,'feasible_profiles':[],'pairs':[]}
        for b in range(bmin,B):
            if (b+f-1)*f%2:continue
            data=census(f,b)
            if 'cap' not in data:continue
            row['compatible_pairs']+=1;row['divisors']+=data['divisors']
            row['pairs'].append(data)
            for item in data['feasible']:
                row['feasible_profiles'].append(dict(f=f,b=b,**item))
        actual=(row['compatible_pairs'],row['divisors'],len(row['feasible_profiles']))
        assert actual==EXPECTED[f],(f,actual,EXPECTED[f])
        print('finite',f,actual,flush=True)
        result.append(row)
    feasible=[p for row in result for p in row['feasible_profiles']]
    assert len(feasible)==1
    p=feasible[0]
    assert (p['f'],p['b'],p['a'],p['Y'],p['g'])==(8,77,2574,2808,129)
    P,G=real_margins(p['f'],p['b'],p['a'])
    assert P==Q(2648486986889119007122401215717265355211047,
                7691448666643551328996365882865853964671026800)
    assert G==Q(2683262584074163481808647800922736249116595407,
                3736818552040811467446933385748452497764659142070)
    assert P>0 and G>0
    p['positive_cross_margin']=str(P);p['row_contradiction_margin']=str(G)
    return {'rows':result,'compatible_pairs':sum(x['compatible_pairs'] for x in result),
            'divisors':sum(x['divisors'] for x in result),'raw_cap_residuals':feasible,
            'final_residuals':[]}

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--mode',choices=('all','uniform','cubic','cutoffs','finite'),default='all')
    parser.add_argument('--json',type=Path)
    args=parser.parse_args()
    out={'certificate':'Agent63 negative-unit ray','arithmetic':'exact integers and rationals',
         'source_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}
    if args.mode in ('all','uniform'):
        out['uniform_bound']={'coefficients':geometry_bound()}
        expected={'positivity':(18640,1,(97,1,19,15)),
                  'row_contradiction':(22066,1,(103,1,20,16))}
        for name,(terms,mn,degrees) in expected.items():
            item=out['uniform_bound']['coefficients'][name]
            assert (item['terms'],item['min'],item['degrees'])==(terms,mn,degrees)
            assert item['negative']==0 and item['constant']>0
    if args.mode=='cubic':out['cubic_bound']=cubic_bound()
    if args.mode in ('all','cutoffs'):
        out['cutoffs']=[]
        for f,B in CUTOFFS.items():
            data=certify(f,B)
            assert (data['positivity']['terms'],data['row_contradiction']['terms'])==(1020,1071)
            assert QQ(data['positivity']['minimum'])==1
            assert QQ(data['row_contradiction']['minimum'])==f-1
            for key in ('positivity','row_contradiction'):
                assert data[key]['negative']==0 and QQ(data[key]['constant'])>0
            out['cutoffs'].append(data)
    if args.mode in ('all','finite'):out['finite_exhaustion']=finite_exhaustion()
    if args.json:args.json.write_text(json.dumps(out,indent=2,sort_keys=True)+'\n')
    print('PASS',args.mode,flush=True)

if __name__=='__main__':main()

