"""Exact checks for the MP closed-strip regularity proof (Python + SymPy).
All polynomial identities checked over QQ(i); no root tolerance or sampling.
"""
from functools import lru_cache
from itertools import combinations
from math import prod
import argparse
import sympy as sp

x=sp.Symbol('x'); I=sp.I; Q=sp.Rational; K=sp.QQ_I

def poly(f):return sp.Poly(f,x,domain=K)
ZERO=poly(0); ONE=poly(1)

@lru_cache(None)
def mp(n,b,s,c):
    if n<0:return ZERO
    if n==0:return ONE
    if n==1:return poly(x+b*c/s)
    j=n-1
    return poly(x+(j+b)*c/s)*mp(j,b,s,c)-mp(j-1,b,s,c).mul_ground(j*(j+2*b-1)/(4*s*s))

@lru_cache(None)
def W(D,b,s,c):
    if not D:return ONE
    m=len(D)
    # determinant by subset dynamic programming, no division by a polynomial
    mat=[[mp(d,b,s,c).shift(I*Q(m-1-2*j,2)) for d in D] for j in range(m)]
    states={0:ONE}
    for row in mat:
        nxt={}
        for mask,v in states.items():
            for j in range(m):
                if mask>>j&1:continue
                sign=(-1)**((mask>>(j+1)).bit_count())
                z=v*row[j]; z=z if sign==1 else -z
                k=mask|(1<<j)
                nxt[k]=nxt.get(k,ZERO)+z
        states=nxt
    w=states[(1<<m)-1].mul_ground(I**(m*(m-1)//2))
    if len(set(D))!=len(D):assert w.is_zero
    else:
        assert w.degree()==sum(D)-m*(m-1)//2
        assert w.LC()==prod(D[j]-D[i] for j in range(m) for i in range(j))
        assert all(sp.im(a)==0 for a in w.all_coeffs())
    return w

def complement(D):return tuple(sorted(D[-1]-j for j in set(range(D[-1]+1))-set(D)))
def good(D):return all(d%2==j%2 for j,d in enumerate(D))

def check_duality(maxd):
    count=0; boundary=0; strip=0
    for s,c in [(Q(1),Q(0)),(Q(3,5),Q(4,5)),(Q(4,5),Q(-3,5))]:
        for d in range(maxd+1):
            for N in [d+Q(1,3),d+Q(2)]:
                b=(1-N)/2; b2=(N-d)/2
                for m in range(1,d+2):
                    for d0 in combinations(range(d),m-1):
                        D=d0+(d,); E=complement(D)
                        p=W(D,b,s,c); q=W(E,b2,s,c).shift(0)
                        assert p.monic()==poly(q.as_expr().subs(x,-x)).monic(),(D,N,s,c)
                        count+=1
                        # Exact boundary test via common real roots of the two parts.
                        if good(D):
                            z=p.shift(I/2)
                            rr=sp.Poly.from_list([sp.re(a) for a in z.all_coeffs()],x,domain=sp.QQ)
                            ii=sp.Poly.from_list([sp.im(a) for a in z.all_coeffs()],x,domain=sp.QQ)
                            g=sp.gcd(rr,ii)
                            assert g.count_roots(-sp.oo,sp.oo)==0,(D,N,s,c,g)
                            boundary+=1
                        # Exact closed-strip root counts for low degree only.
                        if d<=3 and p.degree()>0:
                            pr=sp.Poly(p.as_expr(),x,domain=sp.QQ)
                            # Monic polynomial Cauchy root bound; vertical sides outside all roots.
                            R=2+max(abs(a/pr.LC()) for a in pr.all_coeffs())
                            nz=pr.count_roots(-R-I/2,R+I/2)
                            assert (nz==0)==good(D),(D,N,s,c,nz)
                            strip+=1
        print('duality/boundary/strip',s,c,count,boundary,strip,flush=True)
    return count,boundary,strip

R=K.frac_field(x); RX=R.gens[0].numer

def rf(f):return R.from_sympy(f)
def A(b,s,c):return rf((s-I*c)*(b-I*x))
def C(b,s,c):return rf((s+I*c)*(b+I*x))
def shift(f,r):
    p=RX+K.convert(I*r)
    return R.field.new(f.numer.compose(RX,p),f.denom.compose(RX,p))

def Bstep(g,D,b,s,c):
    k=len(D); wm=rf(W(D[:-1],b,s,c).as_expr()); wk=rf(W(D,b,s,c).as_expr())
    u=b+Q(k-1,2)
    return rf(I)*(A(u,s,c)*shift(wm,-Q(1,2))*shift(g,Q(1,2))-C(u,s,c)*shift(wm,Q(1,2))*shift(g,-Q(1,2)))/wk

def Fstep(f,D,b,s,c):
    wm=rf(W(D[:-1],b,s,c).as_expr());wk=rf(W(D,b,s,c).as_expr())
    return rf(I)*(shift(wk,Q(1,2))*shift(f,-Q(1,2))-shift(wk,-Q(1,2))*shift(f,Q(1,2)))/wm

def check_factorization():
    count=0
    for s,c in [(Q(1),Q(0)),(Q(3,5),Q(4,5))]:
        for b in [Q(1,5),Q(3,2)]:
            for D in [(1,),(2,),(1,2),(1,3),(2,3),(1,2,4)]:
                for n in range(6):
                    if n in D:continue
                    f=rf(mp(n,b,s,c).as_expr());g=f
                    for j in range(1,len(D)+1):g=Fstep(g,D[:j],b,s,c)
                    assert g==rf(W(D+(n,),b,s,c).as_expr()),(D,n,b,s,c)
                    count+=1
                    for j in range(len(D),0,-1):g=Bstep(g,D[:j],b,s,c)
                    assert g==rf(prod(2*s*(n-e) for e in D))*f,(D,n,b,s,c,g)
                    count+=1
            print('factorization',s,c,b,count,flush=True)
    return count

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-d',type=int,default=5)
    p.add_argument('--skip-factors',action='store_true');p.add_argument('--factors-only',action='store_true')
    args=p.parse_args();total=0
    if not args.factors_only:total+=sum(check_duality(args.max_d))
    if not args.skip_factors:total+=check_factorization()
    print('PASS',total)
