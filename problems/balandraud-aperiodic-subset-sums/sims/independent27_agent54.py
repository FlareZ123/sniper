#!/usr/bin/env python3
"""Independent exact audit of six low-cardinality BGGH exponent-27 rows.
All numerical bounds use integers or fractions, no solver or floating point.
Conditional on the minimum-counterexample saturation and subgroup minimality.
"""
from fractions import Fraction as R
from functools import lru_cache
from math import factorial, isqrt, gcd

ROWS=((5,1,1,21),(5,1,1,22),(5,1,1,31),(6,1,1,38),(6,2,0,38),(6,2,0,39))
F=lambda n: 1+(n+1)**2//4

def layers(n,c):
    n=max(0,n); c=max(1,c); q,s=divmod(n,c)
    return 1+(c-s)*(F(q)-1)+s*(F(q+1)-1)

def transpose(p):
    return 1+sum(F(sum(x>=i for x in p))-1 for i in range(1,max(p,default=0)+1))

def powers(M,start=3):
    while start<M:
        yield start; start*=3

def acap(M,N,m):
    return max(a for a in range(min(m,N-1)+1) if F(a)<N and F(a)*(M//N)<F(m))
acap=lru_cache(None)(acap)

def credit(M,N,NN,a,aa,z):
    z=min(M//NN,z)
    return max(M//N*F(a)+(N-F(a))*(NN//N)*z,M//NN*F(aa)+(NN-F(aa))*z)

def line_exclusion(M,m):
    D=0;t=M//3
    while t>1:D+=1;t//=3
    dmax=26*(D//3)+(0,2,8)[D%3]+1
    bad=[];tested=0
    for a in range(acap(M,3,m)+1):
        for n3 in range((m-a)//3+1):
            for n2 in range((m-a-3*n3)//2+1):
                n1=m-a-3*n3-2*n2; w=n2+2*n3
                if w<=1 or w>dmax-a or n1+n2+n3>=M//3:continue
                tested+=1
                p=[3]*n3+[2]*n2+[1]*n1
                opts=[]
                if n3:opts.append((2,[1]+p[1:]))
                if a and n2:opts.append((2,p[:n3]+p[n3+1:]))
                if not a and n2>=2:opts.append((4,p[:n3]+p[n3+2:]))
                def works(b,rem):
                    if credit(M,3,3,a,a,transpose(rem))<min(F(m),M):return False
                    for NN in powers(M,9):
                        for aa in range(a,acap(M,NN,m)+1):
                            # This line's largest occupancy bounds every lifted coset.
                            c=min(NN,max(p)*NN//3)
                            if credit(M,3,NN,a,aa,layers(m-aa-b,c))<min(F(m),M):return False
                    return True
                if not any(works(b,p2) for b,p2 in opts):bad.append((a,n1,n2,n3))
    assert not bad,(M,m,bad)
    return tested

@lru_cache(None)
def duplicate_bounds(M,m):
    E={3:1};partial=None
    for N in powers(M,9):
        gp=max(N//J-1+ej for J,ej in E.items())
        params=[]
        for a in range(acap(M,N,m)+1):
            g=max(N-F(a),gp)
            def passes(k):
                for NN in powers(M,N):
                    cap=min([NN]+[NN//J+ej for J,ej in E.items()])
                    for aa in range(a,acap(M,NN,m)+1):
                        if credit(M,N,NN,a,aa,layers(m-aa-2*k,cap))<min(F(m),M):return False
                return True
            ell=max([0]+[k for k in range(1,g+1) if passes(k)])
            params.append((a,g,ell))
        if all(g==ell for a,g,ell in params):
            E[N]=max(max(a-1,0)+g-1 for a,g,ell in params)
            continue
        # All t nonorigin N-cosets have at most (g-1) max(1,t/ell) excess.
        def permitted(a,g,ell,t):
            return not ell or m-a-t <= (0 if t==0 else (g-1 if t<=ell else (g-1)*t//ell))
        E[N]=max(max(a-1,0)+m-a-t for a,g,ell in params for t in range(m-a+1) if permitted(a,g,ell,t))
        partial=(N,tuple(params));break
    return E,partial

# Independent conservative trigonometric cost and exponential evaluation.
SCALE=10**8;V=10**36
@lru_cache(None)
def costs(r):
    # Machin arctan alternating interval, elementary cosine upper bound.
    atan=lambda q,k:sum((R((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(k)),R(0))
    pi=R(314159,100000)
    assert 16*atan(5,6)-4*atan(239,3)>pi
    result=[]
    for j in range(r):
        x=pi*min(j,r-j)/r
        y=sum(((-1)**i*x**(2*i)/factorial(2*i) for i in range(7)),R(0))
        assert 0<y<=1
        # -2 log y >= 4 sum z^(2i+1)/(2i+1).
        # Fixed-point downward rounding after each multiplication.
        B=10**18;z=int(B*(1-y)/(1+y));p=z;su=0
        for i in range(180):
            su+=p//(2*i+1);p=p*z*z//(B*B)
        result.append(4*su*SCALE//B)
    return tuple(result)

@lru_cache(None)
def exp_upper(n,den=SCALE):
    # e^x >= sum_{k=0}^{50} x^k/k!, exact reciprocal upper bound.
    x=R(max(0,n),den);p=R(1);total=p
    for k in range(1,51):p=p*x/k;total+=p
    return (V*total.denominator+total.numerator-1)//total.numerator

def parts(total,cap,count):
    if total==0:yield ();return
    if count==0 or cap==0 or total>cap*count:return
    lo=(total+count-1)//count
    for x in range(min(total,cap),lo-1,-1):
        for tail in parts(total-x,x,count-1):yield (x,)+tail


def full_profile_excluded(M,m,r,a,p,E):
    H=M//r;fa=F(a)
    def cap(N):return min([N]+[N//J+b for J,b in E.items() if J<=N])
    def test(chosen,rem):
        g=sum(x-1 for x in chosen);k=len(chosen)
        # Exact period of each internal sum is either trivial, all H,
        # or a subgroup of a known intermediate order R.
        B=min(H,fa+g)
        for R in powers(H):
            G=max(0,g-E.get(R,m),sum((x+R-1)//R-1 for x in chosen))
            A=max((fa+R-1)//R,layers(a-acap(M,R,m),cap(R)))
            B=min(B,R*(A+G))
        B=max(fa,B)
        if r*B<min(F(m),M):return False
        rem=sorted(rem,reverse=True);n=sum(rem)
        Y=min(r,transpose(rem))
        for s in powers(r):
            c=max(0,m-acap(M,H*s,m)-2*k,n-sum(rem[:s-1]))
            q=min(cap(H*s),sum(rem[:s]))
            Y=min(Y,s*layers(c,q))
        return r*fa+(B-fa)*Y>=min(F(m),M)
    if test([],p):return True
    # Prefix of largest bins and all possible trimmed last bins.
    rem=list(p);chosen=[]
    for i,x in enumerate(p):
        if x<2:break
        rem[i]-=2
        for d in range(2,x+1):
            if test(chosen+[d],rem):return True
        chosen.append(x)
    return False


def collision_min(p,hcosets):
    q,s=divmod(p,hcosets)
    return hcosets*q*(q-1)+2*s*q


def types(D,u,v):
    # Count characters directly from the three cyclic factor sizes.
    sizes=[27]*u+[9]*v+[3]*(D-3*u-2*v)
    from itertools import product
    from collections import Counter
    out=Counter();K=3**len(sizes)
    for z in product(*(range(s) for s in sizes)):
        r=max((s//gcd(s,x) for s,x in zip(sizes,z)),default=1)
        if r==1:continue
        h=K if all(x%3==0 for x in z) else K//3
        out[r,h]+=1
    assert sum(out.values())==3**D-1
    return [(r,h,n//(r-r//3)) for (r,h),n in sorted(out.items())]


def profile_floors(M,m,r,h,E,partial):
    H=M//r;single=costs(r);units=[t for t in range(1,(r+1)//2) if gcd(t,r)==1]
    vectors=[tuple(sorted(single[1:]))]+[tuple(sorted(single[j]+single[(t*j)%r] for j in range(1,r))) for t in units]
    best=[10**20]*len(vectors);ct=[0]*4
    cap=min([H]+[H//N+b for N,b in E.items() if N<=H])
    for a in range(acap(M,H,m)+1):
        for p in parts(m-a,cap,r-1):
            ct[0]+=1
            if any(max(0,a-H//N)+sum(max(0,x-H//N) for x in p)>b for N,b in E.items() if N<=H):continue
            # Exact convex pair count, stronger than the global Cauchy bound.
            if sum(collision_min(x,H//h) for x in (a,)+p)>h-1:continue
            ct[1]+=1
            # Only evaluate expensive slices if at least one cost could improve.
            values=[sum(x*y for x,y in zip(p,c)) for c in vectors]
            if all(x>=y for x,y in zip(values,best)):continue
            ct[2]+=1
            if full_profile_excluded(M,m,r,a,p,E):continue
            ct[3]+=1
            best=[min(x,y) for x,y in zip(best,values)]
    return best,ct


def run(row):
    D,u,v,m=row;M=3**D;d=min(F(m)-1,M-1)
    assert d<M
    tested=line_exclusion(M,m)
    E,partial=duplicate_bounds(M,m)
    print('ROW',row,'line profiles',tested,'duplicates',E,'partial',partial,flush=True)
    orbitmass=0;allmax=True
    for r,h,n in types(D,u,v):
        Ls,ct=profile_floors(M,m,r,h,E,partial)
        L=Ls[0];P=[max(2*L,x) for x in Ls[1:]]
        if L>=10**20:U=0;maxok=True
        else:
            maxok=(exp_upper(L)*(M-1)**2<V or exp_upper(L)*d*(M-1)<V*(M-d))
            U=max(2*sum(exp_upper(max(x,2*y-x),2*SCALE) for y in P) for x in [2*L]+P)
        print('  ',r,h,n,'profiles',ct,'floors',Ls,'maxok',maxok,'mass',U,flush=True)
        allmax &= maxok;orbitmass+=n*U
    print('  RESULT', 'MAX' if allmax else 'ORBIT' if orbitmass*d<V*(M-d) else 'OPEN', 'mass numerator',orbitmass*d,'threshold',V*(M-d),flush=True)
    assert allmax or orbitmass*d<V*(M-d),row

if __name__=='__main__':
    for row in ROWS:run(row)
    print('PASS: six low-cardinality rows independently excluded')
