#!/usr/bin/env python3
"""Exact witnesses for the two-clique prescribed shifted-factor theorem.
Template is rational; all checks use integer or rational arithmetic.
"""
from functools import lru_cache
from math import factorial, lcm
import sympy as sp

X,L=sp.symbols('X L')
Q=sp.Rational

def poly(x): return sp.Poly(x,X,domain=sp.QQ)
def bipoly(x): return sp.Poly(x,X,L,domain=sp.QQ)

def submasks(mask):
    s=mask
    while True:
        yield s
        if not s: break
        s=(s-1)&mask

def mu(k): return (-1)**(k-1)*factorial(k-1)

def heat(p,c=Q(1,2)):
    out=p
    for k in range(1,p.degree()//2+1):
        out+=(c/2)**k/factorial(k)*p.diff((X,2*k))
    return out

def palette(a,d):
    allmask=(1<<d)-1
    return [sum((-1)**T.bit_count()*a[S|T] for T in submasks(allmask^S))
            for S in range(1<<d)]

def template(d):
    hd=heat(poly(X**d),-Q(1,2))
    den=16
    full=(1<<d)-1
    while True:
        intervals=hd.intervals(eps=Q(1,den))
        assert len(intervals)==d and all(m==1 for _,m in intervals)
        t=[-(l+r)/2 for (l,r),_ in intervals]
        t[0]=-sum(t[1:])
        if len(set(t))<d:
            den*=2
            continue
        pp=poly(sp.prod(X+t[i] for i in range(1,d)))
        base=poly(X+t[0])*heat(pp)
        cols=[heat(pp.exquo(poly(X+t[j]))) for j in range(1,d)]
        mat=sp.Matrix([[p.nth(k) for p in cols] for k in range(d-1)])
        target=poly(X**d)-base
        assert target.degree()<=d-2
        c=list(mat.inv()*sp.Matrix([target.nth(k) for k in range(d-1)]))
        assert base+sum((u*p for u,p in zip(c,cols)),poly(0))==poly(X**d)
        beta=[Q(2,2**S.bit_count()) for S in range(full+1)]
        for j in range(1,d):beta[1|(1<<j)]=1-c[j-1]
        weights=palette(beta,d)
        if min(weights)>0 and min(c)>0:
            return t,beta,c,min(weights)
        den*=2

def derivative_lattice(d,t,beta):
    # All intersections not involving row 0. Offsets give nested palettes mod B.
    rest=((1<<d)-1)^1
    fixed={}
    for S in submasks(rest):
        if not S:continue
        off=(S&-S).bit_length()-2
        if S.bit_count()==1:
            i=(S&-S).bit_length()-1
            fixed[S]=bipoly(X+L*t[i]+off)
        else:
            fixed[S]=bipoly(X+L**2*(beta[S]-1)+off)
    @lru_cache(None)
    def R(S):
        if not S:return bipoly(1)
        bit=S&-S
        return sum((mu(T.bit_count()+1)*fixed[T|bit]*R(S^(T|bit))
                    for T in submasks(S^bit)),bipoly(0))
    # k+1 distinct k-subsets for each k, omitting one from the first k+1 rows.
    gs={}
    for k in range(d-1):
        U=(1<<(k+2))-2
        for i in range(1,k+2):
            S=U^(1<<i)
            C=((1<<d)-1)^S
            gs[C]=mu(C.bit_count())*R(S)
    mon=[(k,p-k) for p in range(d-1) for k in range(p+1)]
    assert len(gs)==len(mon)
    cs=list(gs)
    mat=sp.Matrix([[gs[C].coeff_monomial(X**k*L**ell) for C in cs]
                   for k,ell in mon])
    inv=mat.inv()
    B=lcm(*(int(sp.denom(x)) for x in inv))
    reps={m:{C:int(B*inv[j,i]) for j,C in enumerate(cs) if inv[j,i]}
          for i,m in enumerate(mon)}
    for (k,ell),r in reps.items():
        assert sum((u*gs[C] for C,u in r.items()),bipoly(0))==bipoly(B*X**k*L**ell)
    pairs=[1|(1<<j) for j in range(1,d)]
    assert all(C in gs for C in pairs)
    return R,gs,B,reps,pairs

def evaluate(P,t,beta,R,gs,B,reps,pairs,l):
    d=P.degree()
    full=(1<<d)-1
    M=l*l
    a=[int(M*v) for v in beta]
    for S in range(1,full+1):
        if not S&1:
            off=(S&-S).bit_length()-2
            a[S]+=off
            if S.bit_count()==1:a[S]+=int(l*t[S.bit_length()-1])
    a[1]=M+int(P.nth(d-1))+d*(d-1)//2-sum(a[1<<i]-M for i in range(1,d))
    # Exact baseline full polynomial from partition recurrence on row 0.
    def evalpoly(f):return poly(f.as_expr().subs(L,l))
    Rvals={S:evalpoly(R(S)) for S in submasks(full^1)}
    G={C:mu(C.bit_count())*Rvals[full^C] for C in range(1,full+1,2) if C!=1}
    base=sum((mu(C.bit_count())*poly(X+a[C]-M)*Rvals[full^C]
              for C in range(1,full+1,2)),poly(0))
    target=P-base
    assert target.degree()<=d-2
    mat=sp.Matrix([[G[C].nth(k) for C in pairs] for k in range(d-1)])
    delta=mat.inv()*sp.Matrix([target.nth(k) for k in range(d-1)])
    real=a.copy()
    for C,v in zip(pairs,delta):real[C]+=v
    if min(palette(real,d))<=0:return None
    for C in pairs:a[C]=int(sp.floor(real[C]+Q(1,2)))
    E=target-sum(((a[C]-int(M*beta[C]))*G[C] for C in pairs),poly(0))
    # Repair modulo B using a unimodular basis obtained from nested offsets.
    U=sp.Matrix([[(-poly(X**(j-1)*(X+1)**(d-1-j))).nth(k)
                  for j in range(1,d)] for k in range(d-1)])
    assert abs(U.det())==1
    for j,C in enumerate(pairs):
        assert all(int(G[C].nth(k)-U[k,j])%B==0 for k in range(d-1))
    vec=U.inv()*sp.Matrix([int(E.nth(k))%B for k in range(d-1)])
    repair={C:int(v)%B for C,v in zip(pairs,vec)}
    E-=sum((v*G[C] for C,v in repair.items()),poly(0))
    for k in range(d-1):
        z=int(E.nth(k))
        assert z%B==0
        z//=B
        sign=-1 if z<0 else 1
        z=abs(z)
        for ell in range(d-1-k):
            if ell==d-2-k:digit=z
            else:z,digit=divmod(z,l)
            for C,u in reps[k,ell].items():
                repair[C]=repair.get(C,0)+sign*digit*u
    for C,v in repair.items():a[C]+=v
    n=palette(a,d)
    if min(n)<=0:return None
    assert sum(n)==2*M
    assert all(a[C]==sum(n[C|T] for T in submasks(full^C)) for C in range(full+1))
    final=sum((mu(C.bit_count())*poly(X+a[C]-M)*Rvals[full^C]
               for C in range(1,full+1,2)),poly(0))
    assert final==P
    # Independent old-color partial matching DP, derived from actual class counts.
    dp=[0]*(full+1)
    dp[0]=1
    for S,v in enumerate(n):
        if not S:continue
        falling=[1]
        for j in range(S.bit_count()):falling.append(falling[-1]*(v-j))
        ndp=dp.copy()
        for mask,cnt in enumerate(dp):
            if not cnt:continue
            free=S&~mask
            T=free
            while T:
                ndp[mask|T]+=cnt*falling[T.bit_count()]
                T=(T-1)&free
        dp=ndp
    rook=[0]*(d+1)
    for mask,v in enumerate(dp):rook[mask.bit_count()]+=v
    for y in range(d+1):
        falling=[1]
        for j in range(d):falling.append(falling[-1]*(y-j))
        actual=sum(rook[k]*falling[d-k] for k in range(d+1))
        assert actual==P.eval(y+M), (d,y,actual,P.eval(y+M))
    return M,min(n),max(abs(v) for v in repair.values())

def solve(P):
    d=P.degree()
    assert d>=2 and P.LC()==1 and all(v.q==1 for v in P.all_coeffs())
    t,beta,c,slack=template(d)
    R,gs,B,reps,pairs=derivative_lattice(d,t,beta)
    div=B*lcm(*(int(sp.denom(x)) for x in [*t,*beta]))
    l=max(2,div)
    l=((l+div-1)//div)*div
    while True:
        ans=evaluate(P,t,beta,R,gs,B,reps,pairs,l)
        if ans:return l,B,ans
        l*=2

if __name__=='__main__':
    import sys,time
    cases=[X**2+X+1,X**3-2,X**4+X+1,X**5-X+1,(X**2+1)**3,
           X**7+X**2+3,X**8+X+2,X**9-X**4+1,X**10+X**3+1]
    for expr in cases:
        p=poly(expr)
        if len(sys.argv)>1 and p.degree()!=int(sys.argv[1]):continue
        start=time.monotonic()
        l,B,(M,smallest,maxrepair)=solve(p)
        print(f'd={p.degree()} L_digits={len(str(l))} B_digits={len(str(B))} N_digits={len(str(2*M))} min_class_digits={len(str(smallest))} repair_digits={len(str(maxrepair))} PASS {time.monotonic()-start:.2f}s',flush=True)
