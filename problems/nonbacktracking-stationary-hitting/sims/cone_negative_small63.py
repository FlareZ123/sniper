#!/usr/bin/env python3
"""Exclude the new private-neighbor negative-ray fibers h>=2, f<=12.

See q1-cone-negative-low-degree-agent63.md for hypotheses and inherited
inputs.  This script does not repeat h=1.  It proves twelve uniform real
cutoffs, exhausts 11,385,014 exact divisors in 1,690 new parameter triples,
and rejects the sole feasible profile by the inherited p=23 pole inequality.
Requires Python 3 and SymPy; all arithmetic is exact.
"""
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
from math import gcd,isqrt,prod,comb
from fractions import Fraction as Q
from pathlib import Path
import hashlib,json,argparse,time

FIBERS=[(f,h) for f in range(7,13) for h in range(2,(f-3)//2+1)]
CUTOFFS={(7,2):46,(8,2):104,(9,2):186,(9,3):83,
         (10,2):297,(10,3):192,(11,2):440,(11,3):331,
         (11,4):137,(12,2):621,(12,3):507,(12,4):320}
EXPECTED={(7,2):(10,13032,0),(8,2):(79,175640,0),
          (9,2):(57,124126,0),(9,3):(15,52536,0),
          (10,2):(186,1339718,1),(10,3):(86,375416,0),
          (11,2):(202,1291168,0),(11,3):(136,559812,0),
          (11,4):(40,164842,0),(12,2):(400,2392756,0),
          (12,3):(242,2760474,0),(12,4):(237,2135494,0)}

def fingerprint(p):
    data=''.join(','.join(map(str,m))+':'+str(c)+'\n' for m,c in sorted(p.items()))
    return hashlib.sha256(data.encode('ascii')).hexdigest()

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

def fiber_polynomials(f,h):
    R,b,z=ring('b,z',ZZ);g=2+z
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

def shifted(p,B):
    out={};mx=p.degrees()[0];powers=[B**i for i in range(mx+1)]
    for (i,j),c in p.items():
        for k in range(i+1):
            key=(k,j);out[key]=out.get(key,0)+c*comb(i,k)*powers[i-k]
    return {m:c for m,c in out.items() if c}

def private_bmin(f,h):
    pack=(f*(f-2)+f+f//2-1)//(f+f//2)
    geometry=f+h+1+pack
    positivity=(f-h)*(h+1)//(f-2*h-2)+1
    return max(geometry,positivity)

def cutoff(f,h):
    pp=fiber_polynomials(f,h)
    lo=(f-h)*(h+1)//(f-2*h-2)+1;hi=f**3
    def passes(B):
        return all(min(shifted(p,B).values())>0 for _,p in pp)
    assert passes(hi),(f,h,hi)
    while lo<hi:
        mid=(lo+hi)//2
        if passes(mid):hi=mid
        else:lo=mid+1
    assert lo==CUTOFFS[(f,h)]
    out={'f':f,'h':h,'bmin':private_bmin(f,h),'cutoff':lo,'certificates':{}}
    for name,(ma,p) in zip(('positivity','row_contradiction'),pp):
        q=shifted(p,lo)
        item={'a_degree':ma,'terms':len(q),'minimum':min(q.values()),'constant':q.get((0,0),0),'degrees':tuple(max(m[i] for m in q) for i in range(2)),'sha256':fingerprint(q)}
        assert item['minimum']>0 and item['constant']>0
        out['certificates'][name]=item
    print('cutoff',f,h,'bmin',out['bmin'],'B',lo,flush=True)
    return out

def factors(n):
    n=abs(int(n));out={};assert n>0;p=2
    while p*p<=n:
        while n%p==0:out[p]=out.get(p,0)+1;n//=p
        p+=1 if p==2 else 2
    if n>1:out[n]=out.get(n,0)+1
    return out

def cap(f,h,b):
    X=b+f-h;u=b-h-1;q=b+1
    if X*f%2:return None
    if X*u-b*q<=0:return None
    x=gcd(X,b);X1=X//x;b1=b//x
    g0=gcd(u,q);d0=u//g0;e0=q//g0;eta=gcd(X1,e0)
    if gcd(b1,d0)>1:return None
    assert b1*e0%eta==0 and X1*d0%eta==0 and h*X1*e0%eta==0
    A=b1*e0//eta;B=X1*d0//eta;C=-h*X1*e0//eta
    F2=2*B-C-2*A;FL=(X1-b1)*(d0+e0)+h*X1*e0
    assert gcd(A,B)==1 and B>A and C<0 and F2>0 and FL>0
    ex={2:2}
    for n,mul in [(abs(C),1),(F2,1),(FL,2)]:
        for p,k in factors(n).items():ex[p]=ex.get(p,0)+mul*k
    assert prod(p**k for p,k in ex.items())==4*abs(C*F2*FL**2)
    return {'f':f,'h':h,'b':b,'X':X,'u':u,'q':q,'A':A,'B':B,'C':C,'F2':F2,'FL':FL,'cap':ex,'divisor_count':prod(k+1 for k in ex.values())}

def plan(cutoffs):
    rows=[]
    for cf in cutoffs:
        f,h=cf['f'],cf['h'];pairs=[]
        for b in range(cf['bmin'],cf['cutoff']):
            p=cap(f,h,b)
            if p:pairs.append(p)
        row={'f':f,'h':h,'bmin':cf['bmin'],'cutoff':cf['cutoff'],'compatible_pairs':len(pairs),'divisors':sum(p['divisor_count'] for p in pairs),'max_divisors':max((p['divisor_count'] for p in pairs),default=0),'pairs':pairs}
        rows.append(row)
        print('plan',f,h,row['compatible_pairs'],row['divisors'],row['max_divisors'],flush=True)
    return rows


def divisors(ex):
    ds=[1]
    for p,k in sorted(ex.items()):ds=[d*p**j for d in ds for j in range(k+1)]
    return ds

def enumerate_pair(data):
    f,h,b,X,u,q,A,B,C=[data[k] for k in ('f','h','b','X','u','q','A','B','C')]
    roots=[];feasible=[];ds=divisors(data['cap'])
    assert len(ds)==data['divisor_count']
    for J in ds:
        disc=(A+B+C)**2+4*B*(A*J-C)
        rt=isqrt(disc)
        if rt*rt!=disc:continue
        for rr in set((rt,-rt)):
            num=A+B+C+rr
            if num%(2*B):continue
            e=num//(2*B)
            if e<=0 or e*u%q:continue
            d=e*u//q;a=d-u-1
            if a<=0 or X*a%b:continue
            Y=X*a//b;v0=e-q;g=Y-1-v0;s=X+Y
            if s*e-s-e!=J:continue
            assert A*s==B*e-C and u*v0==(a+1)*q
            item={k:v for k,v in zip(('J','a','Y','v0','g','d','e','s'),(J,a,Y,v0,g,d,e,s))}
            roots.append(item)
            if min(d,e)<=2 or d==e or not(0<a<Y and 0<b<X) or not(2<=g<Y-1) or X*f%2 or Y*g%2:continue
            feasible.append(item)
    data['roots']=roots;data['feasible']=feasible
    return data

def real_margins(f,h,b,a):
    X=b+f-h;u=b-h-1;q=b+1;Y=Q(X*a,b);v0=Q((a+1)*q,u)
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

def finite_exhaustion(rows):
    all_feasible=[];residual=[]
    for row in rows:
        row['feasible_profiles']=[]
        for p in row['pairs']:
            enumerate_pair(p)
            for v in p['feasible']:
                item=dict(f=p['f'],h=p['h'],b=p['b'],**v)
                pp,gg=real_margins(item['f'],item['h'],item['b'],item['a'])
                item['positive_cross_margin']=str(pp);item['row_contradiction_margin']=str(gg)
                item['excluded_by_real_gate']=pp>0 and gg>0
                all_feasible.append(item);row['feasible_profiles'].append(item)
                if not item['excluded_by_real_gate']:residual.append(item)
        assert (row['compatible_pairs'],row['divisors'],len(row['feasible_profiles']))==EXPECTED[(row['f'],row['h'])]
        print('finite',row['f'],row['h'],row['compatible_pairs'],row['divisors'],'feasible',len(row['feasible_profiles']),flush=True)
    assert len(all_feasible)==len(residual)==1
    item=residual[0]
    assert tuple(item[k] for k in ('f','h','b','a','Y','g','d','e','s','J'))==(10,2,20,50,70,6,68,84,98,8050)
    # A17's private-neighbor unit-spoke case says: if p|J and p does
    # not divide s or de-d-e, then v_p(J) <= v_p(e-2).  This is the
    # case S=0,Lc=0 in Section 2 of the primitive-divisor manuscript.
    def valuation(n,p):
        assert n!=0;v=0
        while n%p==0:n//=p;v+=1
        return v
    p=23;d,e,s,J=[item[k] for k in ('d','e','s','J')]
    vv={'J':valuation(J,p),'s':valuation(s,p),
        'e_minus_2':valuation(e-2,p),
        'de_minus_d_minus_e':valuation(d*e-d-e,p)}
    assert vv=={'J':1,'s':0,'e_minus_2':0,'de_minus_d_minus_e':0}
    assert vv['J']>vv['e_minus_2']
    item['pole_rejection']={'prime':p,'valuations':vv,
        'required_inequality':'v_p(J)<=v_p(e-2) when v_p(s)=v_p(de-d-e)=0'}
    item['excluded_by_private_pole']=True
    pairs=sum(x['compatible_pairs'] for x in rows)
    nd=sum(x['divisors'] for x in rows)
    assert (pairs,nd)==(1690,11385014)
    return {'rows':rows,'compatible_pairs':pairs,'divisors':nd,
            'feasible_profiles':all_feasible,'residuals':[],'all_pass':True}

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--mode',choices=('plan','all'),default='all')
    parser.add_argument('--output',type=Path,
        default=Path(__file__).with_name('cone-negative-small63-output.json'))
    args=parser.parse_args();start=time.monotonic()
    cs=[cutoff(f,h) for f,h in FIBERS];rows=plan(cs)
    result={'cutoffs':cs}
    if args.mode=='all':result['exhaustion']=finite_exhaustion(rows)
    else:result['plan']=rows
    result['source_sha256']=hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    result['all_pass']=args.mode=='all' and result['exhaustion']['all_pass']
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    if args.mode=='all':print('RESIDUALS',result['exhaustion']['residuals'],flush=True)
    print('elapsed',time.monotonic()-start,flush=True)
