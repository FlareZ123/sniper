"""Exact rational certificate checker for degree-priority matched-edge repairs."""
from fractions import Fraction as F
from functools import lru_cache as cache
D=36
C=12
DEN=10**9

@cache(None)
def h(d,p,r,j):
    z,t=1-2*p,1-p
    k=d-r-2*j
    assert k>=0
    return (z if r else t)*z**j*t**k*(1+(2*j+r)*p/z+k*p/t)

@cache(None)
def H(d,p,r):
    return max(h(d,p,r,j) for j in range((d-r)//2+1))

@cache(None)
def eligible(d,j,p):
    return h(d,p,0,j)-H(d,p,1)-3*j*p*(1-2*p)**(d-1)>0

@cache(None)
def pairprob(i,j,e,k,p):
    z,t=1-2*p,1-p
    res=[]
    for c in range(1,min(i-2*j,e-2*k)+1):
        a,b=i-c-2*j,e-c-2*k
        A=z**j*t**a; B=z**k*t**b
        A1=A*p*(2*j/z+a/t); B1=B*p*(2*k/z+b/t)
        res.append(t*t*(t**c*A1*B1+(c*p*t**(c-1)*A*B if c>=2 else 0)))
    assert res
    return min(res)

def profiles(i,e):
    # Each matching block is one of six unordered pair types or a singleton.
    a,b=i-1,e-1
    for co in range(min(a,b)+1):
        ao,bo=a-co,b-co
        for ab in range(min(ao,bo)+1):
            for ac in range(min(ao-ab,co)+1):
                for bc in range(min(bo-ab,co-ac)+1):
                    ra,rb,rc=ao-ab-ac,bo-ab-bc,co-ac-bc
                    for aa in range(ra//2+1):
                        for bb in range(rb//2+1):
                            for cc in range(rc//2+1):
                                sa,sb,sc=ra-2*aa,rb-2*bb,rc-2*cc
                                ja,jb=aa+ac+cc,bb+bc+cc
                                jp=aa+bb+cc+ab+ac+bc
                                yield ao,bo,co,sa,sb,sc,ja,jb,jp,ab

@cache(None)
def paircost(i,e,p):
    z,t=1-2*p,1-p
    if e>D:
        return 2*p+H(i,p,1)+H(e,p,1),None
    if e>C:
        # Positive geometric times positive affine is log-concave in j:
        # its minimum on 0..floor(L/2) is attained at an endpoint.
        raw=2*p+H(i,p,1)+H(e,p,1)
        g=raw-z*min(z**j*t**(L-2*j)*p*(2*j/z+(L-2*j)/t)
                   for L in range(e-1,i+e-1) for j in (0,L//2))
        gc=raw-z*min(z**j*t**(L-2*j)*(p+t*p*(2*j/z+(L-2*j)/t))
                    for L in range(e-2,i+e-3) for j in (0,L//2))
        return g,min(g,gc)
    a,b=i-1,e-1
    Aval=[(z**j*t**(a-2*j),z**j*t**(a-2*j)*p*(2*j/z+(a-2*j)/t)) for j in range(a//2+1)]
    Bval=[(z**j*t**(b-2*j),z**j*t**(b-2*j)*p*(2*j/z+(b-2*j)/t)) for j in range(b//2+1)]
    @cache(None)
    def P0(s,j):return t**s*z**j
    @cache(None)
    def odds(total,single):return p*(single/t+(total-single)/z)
    g=gc=F(0)
    for ao,bo,co,sa,sb,sc,ja,jb,jp,ab in profiles(i,e):
        X,Y,Z=odds(ao,sa),odds(bo,sb),odds(co,sc)
        P00=P0(sa+sb+sc,jp)
        A0,A1=Aval[ja]; B0,B1=Bval[jb]
        Psave=P00*(X+Y+Z+X*Y-ab*(p/z)**2)
        val=2*p+p*(A0+B0)+z*(A0+A1+B0+B1-Psave)
        g=max(g,val)
        if sc>=1:gc=max(gc,val)
    assert 0<gc<=g<=2
    return g,gc

def verify(q,a,beta,A,p,ints):
    beta,A,p=map(F,(beta,A,p))
    assert 4<=q<=18 and a>=0 and 0<=beta<=1 and A>=0 and 0<p<F(1,2)
    ds=list(range(3,D+2));n=len(ds)
    assert len(ints)==3*n+2 and all(type(v)==int and v>=0 for v in ints)
    x=[F(v,DEN) for v in ints]
    l,Q,L,W,theta=x[:n],x[n],x[n+1],x[n+2:2*n+2],x[2*n+2:]
    assert l[-1]==W[-1]==theta[-1]==0
    assert all(W[k]>=W[k+1] and theta[k]>=theta[k+1] for k in range(n-1))
    types=[(d,j) for d in ds[:-1] for j in range(d//2+1) if d-2*j>0 and eligible(d,j,p)]
    for k,(i,j) in enumerate(types):
        for e,hj in types[k:]:
            assert (i-2*j+e-2*hj)*W[e-3]<=pairprob(i,j,e,hj,p),(q,'pair',i,j,e,hj)
    s=lambda d:1-4*(d<=q)
    for d in ds:
        for j in range(d//2+1) if d<=D else (0,):
            cost=p+(h(d,p,0,j) if d<=D else H(d,p,0))
            credit=d*W[d-3] if d<=D and eligible(d,j,p) else 0
            assert l[d-3]+Q*s(d)+j*theta[d-3]>=cost-credit,(q,'unmatched',d,j)
    for i in ds:
        for e in range(i,D+2):
            lhs=l[i-3]+l[e-3]+Q*(s(i)+s(e))-L
            g,gc=paircost(i,e,p)
            assert lhs>=g+W[i-3]+W[e-3],(q,'ordinary',i,e)
            if gc is not None:
                assert lhs>=gc+W[i-3]+W[e-3]+theta[e-3],(q,'complete',i,e)
    bound=A+beta*l[0]+sum(l[1:-1])+3*A*Q-(q+a-A)*L+2*A*W[0]
    assert bound<q+a,(q,a,beta,A,p,float(bound))
    return bound

def generate(q,a,beta,A,p):
    # SciPy only proposes rational witnesses. Verify accepts them using
    # exact Fraction arithmetic, never the solver's status alone.
    import numpy as np
    from scipy.optimize import linprog
    from math import floor,ceil
    beta,A,p=map(F,(beta,A,p))
    ds=list(range(3,D+2));n=len(ds);w=n+2;theta=w+n
    c=np.array([float(beta)]+[1]*(n-2)+[0,float(3*A),-float(q+a-A),float(2*A)]+[0]*(2*n-1))
    rows=[];rhs=[];caps={};ceiling=F(1);old=[]
    for d in ds[:-1]:
        new=[(d,j) for j in range(d//2+1) if d-2*j>0 and eligible(d,j,p)]
        for i,j in new:
            for e,k in old+new:
                ceiling=min(ceiling,pairprob(i,j,e,k,p)/(i-2*j+e-2*k))
        old+=new;caps[d]=ceiling
    for k,d in enumerate(ds):
        if k+1<n:
            for off in (w,theta):
                row=np.zeros(3*n+2);row[off+k+1]=1;row[off+k]=-1
                rows.append(row);rhs.append(0.)
        for j in range(d//2+1) if d<=D else (0,):
            row=np.zeros(3*n+2);row[k]=-1;row[n]=-(1-4*(d<=q))
            if d<=D:
                row[w+k]=-d if eligible(d,j,p) else 0;row[theta+k]=-j
            rows.append(row);rhs.append(-float(p+(h(d,p,0,j) if d<=D else H(d,p,0))))
    for i,d in enumerate(ds):
        for j,e in enumerate(ds[i:],i):
            row=np.zeros(3*n+2);row[i]-=1;row[j]-=1;row[n]=-(2-4*((d<=q)+(e<=q)));row[n+1]=1
            row[w+i]+=1;row[w+j]+=1
            g,gc=paircost(d,e,p)
            rows.append(row);rhs.append(-float(g))
            if gc is not None:
                row=row.copy();row[theta+j]+=1;rows.append(row);rhs.append(-float(gc))
    bounds=[(0,None)]*(n-1)+[(0,0),(0,None),(0,None)]+[(0,float(caps[d])) for d in ds[:-1]]+[(0,0)]+[(0,None)]*(n-1)+[(0,0)]
    result=linprog(c,A_ub=np.array(rows),b_ub=np.array(rhs),bounds=bounds,method='highs')
    assert result.success,result.message
    x=result.x
    ints=[max(0,floor(u*DEN-5)) for u in x]
    for k in range(n-1):ints[k]=ceil(max(0,x[k])*DEN)+1000
    ints[n]=ceil(x[n]*DEN)+10
    for off in (w,theta):
        for k in range(1,n):ints[off+k]=min(ints[off+k-1],ints[off+k])
    for k,d in enumerate(ds[:-1]):ints[w+k]=min(ints[w+k],int(caps[d]*DEN))
    return ints

CASES=[(5,0,'61/100','0',36),(6,0,'35/100','0',33),(7,0,'17/100','0',30),(8,0,'6/100','0',28),(12,0,'6/100','0',22),(13,0,'16/100','0',21),(14,0,'26/100','0',20),(15,0,'39/100','0',20),(16,0,'53/100','0',19),(17,0,'69/100','0',18),(18,0,'86/100','0',18)]
CASES += [(q,2,'1',str(F(2,M)),p) for q,M,p in [(5,4,35),(6,5,31),(7,7,29),(8,9,27),(9,10,25),(10,10,24),(11,8,22),(12,6,21),(13,5,20),(14,4,20),(15,3,19),(16,3,19),(17,3,18),(18,2,18)]]
CASES += [(q,1,'1',str(F(1,M)),p) for q,M,p in [(15,20,19),(16,6,19),(17,3,18),(18,2,18)]]

def main():
    import argparse,json
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--replay',help='verify a saved JSON certificate without scipy')
    parser.add_argument('--output',default='matched_dual150.json')
    args=parser.parse_args()
    targets=[(q,a,F(beta),F(A),F(P,100)) for q,a,beta,A,P in CASES]
    if args.replay:
        with open(args.replay) as f:records=json.load(f)
        assert [(q,a,F(b),F(A),F(p)) for q,a,b,A,p,x in records]==targets
    else:records=[]
    for idx,(q,a,beta,A,p) in enumerate(targets):
        ints=records[idx][-1] if args.replay else generate(q,a,beta,A,p)
        bound=verify(q,a,beta,A,p,ints)
        print(q,a,str(beta),str(A),str(p),str(bound),float(bound),flush=True)
        if not args.replay:
            records.append([q,a,str(beta),str(A),str(p),ints])
            with open(args.output,'w') as f:json.dump(records,f,separators=(',',':'))
    print('PASS',len(targets),'strict exact rational bounds')
if __name__=='__main__':main()
