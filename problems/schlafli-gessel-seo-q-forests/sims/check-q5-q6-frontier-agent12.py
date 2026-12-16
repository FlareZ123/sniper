"""Exact tropical certificates for q^5 << rho << q^6 and rho=c*q^6.
Requires SymPy. All signs use sparse integers and Fraction arithmetic.
No floating point or cached certificate data is needed.
"""
from fractions import Fraction as F
from functools import lru_cache
import sympy as sp
from sympy.polys.rings import ring
R,r,q,z=ring('r,q,z',sp.ZZ)
@lru_cache(None)
def h(n):
    a=R.one
    for j in range(1,n):a*=z+r*q**j+q**n
    return a
@lru_cache(None)
def det(rows,cols):
    if not rows:return R.one
    return sum((-1)**i*h(rows[0]+cols[i])*det(rows[1:],cols[:i]+cols[i+1:]) for i in range(len(rows)))

LO,HI=F(5),F(6)
C_SLOPE,C_INTERCEPT=F(3,2),F(4)
MID=(LO+HI)/2
DOMAINS=(((LO,F(0)),(MID,F(0)),(MID,C_SLOPE*MID+C_INTERCEPT),(LO,C_SLOPE*LO+C_INTERCEPT)),
         ((MID,F(0)),(HI,F(0)),(HI,C_SLOPE*HI+C_INTERCEPT),(MID,C_SLOPE*MID+C_INTERCEPT)))
EPS=F(1,100)

def value(a,v):return a[0]*v[0]+a[1]+a[2]*v[1]

def clip(poly,a):
    """Clip polygon by affine inequality a[0] B+a[1]+a[2] C >=0."""
    if not poly:return ()
    out=[]; u=poly[-1];fu=value(a,u)
    for v in poly:
        fv=value(a,v)
        if (fu<0)!=(fv<0):
            t=fu/(fu-fv)
            w=(u[0]+t*(v[0]-u[0]),u[1]+t*(v[1]-u[1]))
            if not out or out[-1]!=w:out.append(w)
        if fv>=0 and (not out or out[-1]!=v):out.append(v)
        u,fu=v,fv
    if len(out)>1 and out[0]==out[-1]:out.pop()
    return tuple(out)

def area(poly):
    return sum(u[0]*v[1]-u[1]*v[0] for u,v in zip(poly,poly[1:]+poly[:1]))

def reduce_terms(terms):
    """Exact upper envelope in B for each z-degree; preserve maximum values."""
    d={}
    for a,b,c in terms:
        lines=d.setdefault(c,{})
        if a not in lines or b>lines[a]:lines[a]=b
    out=[]
    for c,lines in d.items():
        hull=[]
        for a,b in sorted(lines.items()):
            while hull:
                x=F(hull[-1][1]-b,a-hull[-1][0])
                if hull[-1][2] is None or x>hull[-1][2]:break
                hull.pop()
            hull.append((a,b,x if hull else None))
        for i,(a,b,start) in enumerate(hull):
            if start is not None and start>HI:continue
            if i+1<len(hull) and hull[i+1][2]<LO:continue
            out.append((a,b,c))
    return tuple(sorted(out))

def envelope(terms,domains=DOMAINS):
    """All full-dimensional cells of max-affine envelope, exact rational."""
    terms=reduce_terms(terms)
    out=[]
    for a in terms:
        for dom in domains:
            P=dom
            for b in terms:
                if a==b:continue
                P=clip(P,tuple(x-y for x,y in zip(a,b)))
                if not P:break
            if len(P)>=3 and area(P)>0:out.append((a,P))
    assert sum(area(P) for a,P in out)==sum(area(P) for P in domains), ('coverage',len(terms))
    return out

def mul_terms(A,B):return reduce_terms(tuple(tuple(x+y for x,y in zip(a,b)) for a in A for b in B))

def tops(terms,v):
    if not terms:return None
    x,y=v;d=x.denominator*y.denominator
    X,Y=int(x*d),int(y*d)
    return F(max(a*X+b*d+c*Y for a,b,c in terms),d)

def mv(n,v):
    B,C=v
    return sum(max(C,B+j,F(n)) for j in range(1,n))

def tailmv(n,v):
    return 5*v[0]+n*(n-1)-15

def margin(v):return EPS*min(v[0]-LO,HI-v[0])

@lru_cache(None)
def getpoly(rows,cols,name=None):
    return dict(det(rows,cols))

CRIT=(9,74,19);BASE=(15,90,15)
refs={};polys={}

def check_sign(name,P):
    pos=reduce_terms([a for a,c in P.items() if c>0]);neg=reduce_terms([a for a,c in P.items() if c<0 and not(name=='D6' and a==CRIT)])
    cells=envelope(pos)
    ref=tuple(sorted(set(a for a,cell in cells)))
    worst=None;bad=[];eq=[]
    for a,cell in cells:
        for v in cell:
            den=value(a,v)
            if v[1]==0:assert tops([b for b in pos if b[2]==0],v)==den, ('z0',name,v,a)
            if neg:
                dif=tops(neg,v)-den
                if worst is None or dif>worst:worst=dif
                if dif+margin(v)>0:bad.append((v,dif,a))
                if dif==0:eq.append(v)
    print(name,'terms',len(P),'positive ref',len(ref),'cells',len(cells),'worst',worst,'bad',len(bad),'eq',sorted(set(eq))[:12],flush=True)
    if bad:print('BAD sign',bad[:20],flush=True)
    if neg:assert worst<=-F(1,2)
    refs[name]=ref;polys[name]=P
    return not bad

def check_critical(P):
    assert P[CRIT]==-1 and P[BASE]==1
    other=reduce_terms([a for a in P if a not in (CRIT,BASE)])
    for b in [LO,MID,HI]:
        v=(b,C_SLOPE*b+C_INTERCEPT)
        assert value(CRIT,v)==value(BASE,v)
        d=tops(other,v)-value(BASE,v)
        print('D6 top',v,'other margin',d,flush=True)
        assert d+margin(v)<=0
    assert BASE in refs['D6']

@lru_cache(None)
def combined(a,b):
    terms=mul_terms(refs[a],refs[b])
    cells=envelope(terms)
    return tuple(set((v,value(t,v)) for t,P in cells for v in P))

def cross(name,P,A,B,s,j,extra=F(0),cofactor_n=None):
    terms=reduce_terms(P)
    if not terms:return True
    worst=None;bad=[];eq=[]
    for v,refv in combined(A,B):
        n=2*j+s
        num=2*tops(terms,v)+(2*mv(cofactor_n,v) if cofactor_n is not None else 0)+extra
        diff=num-refv-tailmv(n,v)
        if worst is None or diff>worst:worst=diff;at=v
        if diff+margin(v)>0:bad.append((v,diff))
        if diff==0:eq.append(v)
    print(name,'terms',len(P),'hull',len(terms),'worst',worst,'at',at,'bad',len(bad),'eq',len(eq),flush=True)
    if bad:print('BAD cross',bad[:10],flush=True)
    if name=='s1 k5 exact j6':
        assert worst==0 and set(eq)=={(HI,F(13))}
    else:assert worst<0
    return not bad

def idx0(k):
    P=polys['D'+str(k)];terms=reduce_terms(P);bad=[];worst=None
    for v,refv in combined('N'+str(k-1),'N'+str(k)):
        diff=v[0]+2*tops(terms,v)-refv
        if worst is None or diff>worst:worst=diff;at=v
        if diff+margin(v)>0:bad.append((v,diff))
    print('idx0',k,'worst',worst,'at',at,'bad',len(bad),flush=True)
    if bad:print(bad[:10],flush=True)
    assert worst<0
    return not bad

if __name__=='__main__':
    valid=True
    refs['D0']=refs['N0']=((0,0,0),)
    for k in range(1,7):
        for s in [1,2]:
            name=('D' if s==1 else 'N')+str(k)
            P=getpoly(tuple(range(k)),tuple(range(s,s+k)),name)
            valid=check_sign(name,P) and valid
    check_critical(polys['D6'])
    print('signs valid',valid,flush=True)
    for s,start,kseq,prefix in [(1,6,range(6),'D'),(0,7,range(1,7),'N')]:
        for k in kseq:
            k0=k if s else k-1
            A=prefix+str(k0);B=prefix+str(k0+1)
            rows=tuple(range(0 if s else 1,k+1));cols=tuple(range(1,k+1 if s else k))
            for j in range(start,14):
                ok=True
                if j==start:
                    P=getpoly(rows,cols+(j+s,),f'border{s}_{k}_{j}')
                    ok=cross(f's{s} k{k} exact j{j}',P,A,B,s,j)
                else:
                    for i in rows:
                        P=getpoly(tuple(a for a in rows if a!=i),cols)
                        ok=cross(f's{s} k{k} j{j} cof{i}',P,A,B,s,j,cofactor_n=i+j+s) and ok
                valid=ok and valid
            for i in rows:
                P=getpoly(tuple(a for a in rows if a!=i),cols)
                ok=cross(f's{s} k{k} far cof{i}',P,A,B,s,14,cofactor_n=i+14+s)
                valid=ok and valid
    for k in range(1,7):valid=idx0(k) and valid
    for j in range(7,15):
        dif=max(v[0]+2*mv(j,v)-tailmv(2*j,v)+margin(v) for dom in DOMAINS for v in dom)
        print('idx0 direct',j,'bound',dif,flush=True)
        assert dif<0
    P=getpoly(tuple(range(6)),tuple(range(1,6))+(7,),'border1_5_6')
    lead=(15,95,16)
    assert P[lead]==1
    at=(HI,F(13))
    assert value(lead,at)==393
    assert tops([a for a in P if a!=lead],at)<393
    res=reduce_terms([a for a in P if a!=lead])
    ds=[]
    for v,refv in combined('D5','D6'):
        if v[0]==HI:ds.append(2*tops(res,v)-refv-tailmv(13,v))
    print('compact q6 residual border margin',max(ds),flush=True)
    assert max(ds)<=-2
    for name,lead0,w in [('D5',(10,50,10),240),('D6',BASE,375),('N6',(15,105,21),468)]:
        P0=polys[name]
        assert P0[lead0]==1 and value(lead0,at)==w
        omit=(lead0,CRIT) if name=='D6' else (lead0,)
        assert tops([a for a in P0 if a not in omit],at)<w
    print('ALL VALID',valid,flush=True)
    assert valid
