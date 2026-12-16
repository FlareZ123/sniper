#!/usr/bin/env python3
"""Thirteen highest A=0 divided Newton support levels: exact certificate.
All-index local quotient identities via the upper-row degree <=2k theorem.
Finite low-slack residual uses exact signed Kronecker packing, no sampling.
Dependency: SymPy.  Run with python3 from any directory.
"""
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from functools import lru_cache
from itertools import product, permutations
from math import comb, factorial
from time import monotonic

R,B=ring('B',QQ); C=1+B
S,b,z=ring('B,z',QQ); c=1+b
MAX=6
Z=(R.zero,)*(MAX+1); O=(R.one,)+Z[1:]
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def mul(a,b): return tuple(sum((a[j]*b[i-j] for j in range(i+1) if a[j] and b[i-j]),a[0].ring.zero) for i in range(len(a)))
def scale(a,x): return tuple(y*x for y in a)
def inv(a):
    assert a[0]==1,a[0]
    out=[a[0]]
    for i in range(1,len(a)): out.append(-sum((a[j]*out[i-j] for j in range(1,i+1)),a[0].ring.zero))
    return tuple(out)
@lru_cache(None)
def qp(n):return tuple(R(comb(n,k)) if 0<=k<=n else R.zero for k in range(MAX+1))
@lru_cache(None)
def gauss(n,k):
    if not 0<=k<=n:return Z
    if k==0 or k==n:return O
    return add(gauss(n-1,k-1),mul(qp(k),gauss(n-1,k)))
def kernel(n):
    g=[O]
    for h in range(1,min(n,MAX)+1):g.append(mul(mul(g[-1],qp(h-1)),sub(qp(h),O)))
    out=[]
    for u in range(n+1):
        row=[Z]*(2*n+1);G=[O]*(u+1)
        for l in range(u-1,-1,-1):G[l]=mul(G[l+1],add(O,scale(sub(qp(l),O),B)))
        for l in range(u+1):
            a=scale(mul(mul(gauss(u,l),G[l]),qp(comb(l,2))),B**l)
            for h in range(min(l,u-l,MAX)+1):
                d=mul(mul(mul(a,g[h]),gauss(l,h)),gauss(u-l,h))
                for t in range(l+1):
                    v=u-h+t;w=mul(mul(d,gauss(l,t)),qp((u-h)*(l-t)))
                    row[v]=add(row[v],w)
        out.append(row)
    return out

def normalized_upper(n):
    K=kernel(n)
    for u in range(n+1):
        for v in range(2*n+1):
            a=[]
            for k,x in enumerate(K[u][v]):
                if not x:a.append(R.zero);continue
                e=3*k+v-2*u;f=u-v
                x=x*(C**max(e,0))*(B**max(f,0))
                d=C**max(-e,0)*B**max(-f,0)
                x=x.exquo(d)
                a.append(x)
            K[u][v]=tuple(a)
    for u in range(n+1):
        for i in range(u):
            if not any(K[u][i]):continue
            ratio=mul(K[u][i],inv(K[i][i]))
            for v in range(i,min(2*i+1,2*n+1)):K[u][v]=sub(K[u][v],mul(ratio,K[i][v]))
        assert all(not any(x) for x in K[u][:u])
        assert K[u][u][0]==1
    return K

def sb(x,k):
    if k<0:return S.zero
    a=S.one
    for j in range(k):a*=x-j
    return a/QQ(factorial(k))
def lift(x):return S.from_dict({(i,0):v for (i,),v in x.items()})
def shift(p,n):return p.compose(z,z+n)
def newton_interp(vals):
    # vals polynomials in B; Newton expansion in z.
    a=S.zero
    for k in range(len(vals)):
        a+=lift(vals[0])*sb(z,k)
        vals=[y-x for x,y in zip(vals,vals[1:])]
    return a

def row_interpolate(J,maxd):
    coeff={}
    for k in range(MAX+1):
        for d in range(maxd+1):
            # [t^d] sum_j Jtilde_(u,u+j) t^j / (1+t)^u, with r->C^3 r.
            vals=[]
            for u in range(2*k+1):
                value=R.zero
                for j in range(d+1):
                    if u+j>=len(J[u]):continue
                    h=d-j
                    a=1 if h==0 else ((-1)**h*comb(u+h-1,h) if u>0 else 0)
                    value+=a*J[u][u+j][k]
                vals.append(value)
            coeff[k,d]=newton_interp(vals)
    result={}
    for d in range(maxd+1):
        result[d]=tuple(sum((coeff[k,j]*sb(z,d-j) for j in range(d+1)),S.zero) for k in range(MAX+1))
    return result

def zero(t):return (S.zero,)*(t+1)
def one(t):return (S.one,)+(S.zero,)*t
@lru_cache(None)
def jentry(n,d,t):
    if d<0:return zero(t)
    if d>max(UPPER):raise ValueError(d)
    return tuple(shift(a,n) for a in UPPER[d][:t+1])
@lru_cache(None)
def detJ(rows,cols,t):
    l=len(rows);total=sum(cols)-sum(rows);dp={0:one(t)}
    for u in rows:
        out={}
        for mask,a in dp.items():
            for i,v in enumerate(cols):
                d=v-u
                if mask>>i&1 or d<0 or d>total:continue
                x=mul(a,jentry(u,d,t))
                if not any(x):continue
                nm=mask|1<<i
                out[nm]=(sub if (mask>>(i+1)).bit_count()%2 else add)(out.get(nm,zero(t)),x)
        dp=out
    return dp.get((1<<l)-1,zero(t))
@lru_cache(None)
def w(n,d,t):
    a=one(t)
    for h in range(d):
        x=z+n+h
        q=tuple(sb(x,k)*c**(3*k) for k in range(t+1))
        g=(S.one,)+tuple(b*q[k] for k in range(1,t+1))
        factor=tuple(sb(x,k)*c**(3*k)/QQ(k+1) for k in range(t+1))
        a=mul(a,mul(mul(q,g),factor))
    return a

def composition(n,k):
    if k==0:
        if n==0:yield ()
    elif k==1:yield (n,)
    else:
        for i in range(n+1):
            for tail in composition(n-i,k-1):yield (i,)+tail

def templates(K,D):
    # Connected active blocks: d_i (common lowering), a_i,b_i (displacements).
    # min(a_i,b_i)=0; positive total at every position.  Gap between adjacent
    # Z indices <= max(d_i+a_i,d_i+b_i), or both upper minors split.
    if K==D==0:
        yield (0,),(0,),(0,),(0,)
        return
    for l in range(1,K+D+1):
        for ds in composition(K,l):
            for dis in composition(D,l):
                if any(d+e==0 for d,e in zip(ds,dis)):continue
                for mask in product(*[(0,1) if e else (0,) for e in dis]):
                    aa=tuple(e if m else 0 for e,m in zip(dis,mask));bb=tuple(e if not m else 0 for e,m in zip(dis,mask))
                    if aa>bb:continue # transpose symmetry
                    for gaps in product(*(range(1,d+e+1) for d,e in zip(ds[:-1],dis[:-1]))):
                        rows=[0]
                        for g in gaps:rows.append(rows[-1]+g)
                        U=tuple(x+d+a for x,d,a in zip(rows,ds,aa));V=tuple(x+d+b for x,d,b in zip(rows,ds,bb));A=tuple(x+d for x,d in zip(rows,ds))
                        if any(any(y<=x for x,y in zip(T,T[1:])) for T in (U,V,A)):continue
                        yield tuple(rows),U,V,ds

def quotient(rows,U,V,ds,t):
    a=mul(detJ(rows,U,t),detJ(rows,V,t))
    for x,d in zip(rows,ds):a=mul(a,w(x,d,t));a=mul(a,inv(jentry(x,0,t)))
    return a

def coeff_cone(poly,base):
    # Try ordinary coefficients after z -> z+base; if needed exact Newton
    # coefficients in nonnegative integer z-base.  Convert using evaluation
    # at degree+1 points, which is an identity proof for this polynomial.
    p=shift(poly,base)
    if all(v>=0 for v in p.values()):return True,'monomial',len(p)
    deg=p.degree(z)
    vals=[p.evaluate(z,QQ(i)) for i in range(deg+1)]
    count=0
    for k in range(deg+1):
        if any(v<0 for v in vals[0].values()):
            return False,('Newton',k,vals[0]),0
        count+=len(vals[0]);vals=[y-x for x,y in zip(vals,vals[1:])]
    return True,'Newton',count

def exception_bound(E,k,d,rows,U,V,ds,j,minimum,p):
    # The manuscript groups the excluded translations exactly with k=0
    # (and k=2 when two disjoint bad singleton lowerings coexist).
    if k==1 and d==0 and rows==(0,) and j>=3:
        assert minimum==1
        return 2
    if E==5 and k==1 and j==4:
        if rows==(0,) and d in (1,2):
            assert U==(1,) and V==(d+1,) and minimum==d+1
            return minimum+1
        if d==2 and rows==(0,1) and ds==(0,1) and (U,V) in (((0,2),(1,3)),((0,3),(1,2))):
            assert minimum==1
            return 2
    if E==6 and k==d==0 and j==6:
        assert all(all(v>=0 for v in p.evaluate(z,QQ(u)).values()) for u in (0,1))
        return 3
    return minimum

def check_family(E,Dmax):
    count=0;terms=0;modecounts={};excluded=0
    for k in range(E):
        for d in range(Dmax+1):
            for rows,U,V,ds in templates(k,d):
                t=E-k;minimum=max(0,*[a-2*x for x,a in zip(rows,U)],*[a-2*x for x,a in zip(rows,V)])
                a=quotient(rows,U,V,ds,t)
                for j,p in enumerate(a):
                    bound=exception_bound(E,k,d,rows,U,V,ds,j,minimum,p)
                    excluded+=bound!=minimum
                    ok,mode,n=coeff_cone(p,bound)
                    assert ok,(E,k,d,rows,U,V,ds,j,minimum,bound,mode)
                    modecounts[mode]=modecounts.get(mode,0)+1;terms+=n;count+=1
            print('checked group',E,k,d,'cumulative',count,flush=True)
    print('PASS local family',E,Dmax,count,'quotient coefficients;',terms,'nonzero cone terms;',modecounts,'restricted translations',excluded,flush=True)
    return count,terms

def exact_det(K,U,V):
    out=Z;m=len(U)
    for perm in permutations(range(m)):
        a=O
        for i,j in enumerate(perm):
            a=mul(a,K[U[i]][V[j]])
            if not any(a):break
        if sum(perm[i]>perm[j] for i in range(m) for j in range(i+1,m))%2:out=sub(out,a)
        else:out=add(out,a)
    return out

def lists_of_sum(c):
    from itertools import combinations
    for m in range(1,c+2):
        if m*(m-1)//2>c:break
        for A in combinations(range(c+1),m):
            if sum(A)==c:yield A

def check_grouped_pivots():
    K=kernel(6)
    terms=0
    for a,b0 in [(2,2),(3,4),(4,6)]:
        for k,x in enumerate(K[a][b0]):
            exponent=3*k+b0-2*a
            p=(x*C**max(exponent,0)).exquo(B**(b0-a)*C**max(-exponent,0))
            assert all(v>=0 for v in p.values()),(a,b0,k,p)
            terms+=len(p)
    for k,x in enumerate(exact_det(K,(1,2),(1,2))):
        e=3*k-3
        p=(x*C**max(e,0)).exquo(C**max(-e,0))
        assert all(v>=0 for v in p.values()),(k,p)
        terms+=len(p)
    print('PASS grouped K22,K34,K46 and leading K[1,2] normalization,',terms,'nonzero coefficients',flush=True)

def configure_order(k):
    global MAX,Z,O
    MAX=k;Z=(R.zero,)*(MAX+1);O=(R.one,)+Z[1:]
    qp.cache_clear();gauss.cache_clear()

def check_small():
    # Delta+2e<=12 and e>=3. For each target relative level e the
    # only missing slack is c<3e+delta. Earlier B<=8 is global.
    # All orientations, including unequal mixed up/down, are enumerated.
    configure_order(9)
    N=20
    raw=kernel(N)
    for u,row in enumerate(raw):
        for a in row:
            for p in a:
                assert all(v>=0 and int(v)==v and i<=u for (i,),v in p.items())
    M=max(sum(int(v) for p in a for v in p.values()) for row in raw for a in row)
    # c<=17 => order <=6. Sum of row indices <=20 < stride.
    mmax=6;stride=21
    width=(factorial(mmax)*M**mmax).bit_length()+2
    modulus=1<<(width*stride*(MAX+1));mask=modulus-1
    packed=[[sum(int(v)<<(width*(stride*k+i)) for k,p in enumerate(a) for (i,),v in p.items()) for a in row[:N+1]] for row in raw]
    del raw
    @lru_cache(maxsize=200000)
    def determinant(U,V):
        if not U:return 1
        if len(U)==1:return packed[U[0]][V[0]]
        # Split at a cut if either cross rectangle has zero support.
        for i in range(1,len(U)):
            if 2*U[i-1]<V[i] or U[i]>2*V[i-1]:
                return (determinant(U[:i],V[:i])*determinant(U[i:],V[i:]))&mask
        # Laplace with cached subminors.  Row 0 has small support often.
        return sum((-1 if j&1 else 1)*packed[U[0]][v]*determinant(U[1:],V[:j]+V[j+1:]) for j,v in enumerate(V) if packed[U[0]][v])&mask
    def digit(x,i):
        if i:x=(x+(1<<(width*i-1)))>>(width*i)
        a=x&((1<<width)-1)
        return a-(1<<width) if a>=1<<(width-1) else a
    @lru_cache(None)
    def sums(c0):return tuple(lists_of_sum(c0))
    allcases=allcoeff=0;minv=None
    for delta in range(7):
        E=(12-delta)//2;cases=count=0;localmin=None
        for c0 in range(max(0,9-delta),3*E+delta):
            for A in sums(c0):
                m=len(A)
                assert m<=mmax
                for offsets in composition(delta,m):
                    if any(d>a for a,d in zip(A,offsets)):continue # infeasible aligned support
                    for orient in product(*[(0,1) if d else (0,) for d in offsets]):
                        U=tuple(a+d*t for a,d,t in zip(A,offsets,orient));V=tuple(a+d*(1-t) for a,d,t in zip(A,offsets,orient))
                        if any(any(y<=x for x,y in zip(T,T[1:])) for T in (U,V)):continue
                        Dminus=sum(U)-c0
                        if sum(U)<9:continue
                        assert max(U+V)<=N and sum(U)<stride
                        levels=[e for e in range(3,E+1) if delta+2*e>=8 and c0<3*e+delta]
                        if not levels:continue
                        det=determinant(U,V);cases+=1
                        for e in levels:
                            rdegree=Dminus+e
                            assert rdegree<=MAX
                            for b0 in range(9,sum(U)+1):
                                v=digit(det,stride*rdegree+b0)
                                assert v>=0,(delta,e,A,U,V,b0,v)
                                count+=1;localmin=v if localmin is None else min(localmin,v)
        allcases+=cases;allcoeff+=count
        if localmin is not None:minv=localmin if minv is None else min(minv,localmin)
        print('PASS finite residual delta',delta,'E',E,cases,'pairs',count,'coefficients, minimum',localmin,flush=True)
    print('PASS COMPLETE LOW-SLACK RESIDUAL',allcases,'pairs',allcoeff,'coefficients, minimum',minv,'width',width,'stride',stride,flush=True)

def main():
    start=monotonic();J=normalized_upper(12);print('normalized exact rows in',monotonic()-start,flush=True)
    global UPPER
    UPPER=row_interpolate(J,8);print('interpolated',monotonic()-start,flush=True)
    # Redundant extra rows are useful regression checks, not premises.
    Jtest=normalized_upper(14)
    for u in (13,14):
        for d in UPPER:
            for k,p in enumerate(UPPER[d]):
                a=p.evaluate(z,QQ(u));v=Jtest[u][u+d][k]
                assert a==v,(u,d,k,a,v)
    print('PASS 126 extra normalized row checks',flush=True)
    check_grouped_pivots()
    count=terms=0
    for E,D in [(6,0),(5,2),(4,4),(3,6)]:
        n,t=check_family(E,D);count+=n;terms+=t
    print('PASS ALL LOCAL CERTIFICATES',count,'coefficients',terms,'nonzero cone terms',flush=True)
    check_small()
    print('PASS THIRTEENTH SUPPORT CERTIFICATE; elapsed',monotonic()-start,flush=True)

if __name__=='__main__':main()
