#!/usr/bin/env python3
"""Exact small alphabet local certificates, independent of long cycle theorem."""
import sympy as S, itertools, math
from functools import reduce,lru_cache
from math import prod
from sun_uniform_common111 import T,z,comp,product
from sun_uniform_pair111 import strip_int
from verify_moment_profiles111 import bezout,egcd,scale,add,mul,lean_list

def coeff(p):return list(reversed([int(a) for a in p.all_coeffs()]))

def check(t,r,l=3):
    E=4*(t-1);B=list(T(t)**l);R=[]
    def strip(p):
        p=S.Poly(p,z,domain=S.ZZ)
        if p.is_zero:return p
        c=p.content()
        if strip_int(c,E)==1:p=p.primitive()[1]
        # Unsafe integer contents are retained, never divided.
        for f in [z]+[S.cyclotomic_poly(j,z) for j in range(1,E+1)]:
            f=S.Poly(f,z,domain=S.ZZ)
            while not p.is_zero:
                h,rem=S.div(p,f,domain=S.ZZ)
                if not rem.is_zero:break
                p=h
        return p if p.LC()>0 else -p
    for a in comp(r,l):
        if max(a)>t:continue
        A=[T(t-x) for x in a];U=product(A).applyfunc(S.expand);W=S.zeros(2)
        for i,x in enumerate(a):
            if x==r:continue
            ratio=prod(t+r-j for j in range(x))*prod(t-j for j in range(x,r-1))
            C=A.copy();C[i]=T(t-x+r)
            W+=z**(r*i)*ratio*product(C)
        R.append((a,U,W.applyfunc(S.expand)))
    @lru_cache(None)
    def det(inds):return S.Poly(S.Matrix([list(R[i][1]) for i in inds]).det(method='domain-ge'),z)
    G=0;es=[];terms=[]
    for inds in itertools.combinations(range(len(R)),5):
        cs=[(-1)**i*det(inds[:i]+inds[i+1:]) for i in range(5)]
        g=reduce(S.gcd,cs)
        if g.is_zero:continue
        cs=[c.exquo(g).as_expr() for c in cs]
        assert all(S.expand(sum(c*R[i][1][j] for c,i in zip(cs,inds)))==0 for j in range(4))
        W=[S.expand(sum(c*R[i][2][j] for c,i in zip(cs,inds))) for j in range(4)]
        for i,j in [(1,2),(1,3),(0,1),(0,2),(0,3),(2,3)]:
            p=strip(W[i]*B[j]-B[i]*W[j])
            if p.is_zero or p in es:continue
            if p.degree()==0 and strip_int(p.LC(),E)==1:return [([1],coeff(p))],int(p.LC())
            for k,q in enumerate(es):
                out=bezout(coeff(p),coeff(q))
                if out is None:continue
                C,u,v=out;H,x,y=egcd(G,C)
                if H==G:continue
                terms=[(scale(a,x),b) for a,b in terms]+[(scale(u,y),coeff(p)),(scale(v,y),coeff(q))]
                G=H
                if strip_int(G,E)==1:
                    check=[]
                    for a,b in terms:check=add(check,mul(a,b))
                    assert check==[G]
                    print('PASS',t,r,l,'Bezout constant',G,'terms',len(terms),flush=True)
                    return terms,G
            es.append(p)
        if len(es)>=30:break
    raise RuntimeError((t,r,l,G))

if __name__=='__main__':
    with open('SunSmallBlockGenerated111.lean','w') as f:
        f.write('import SunMomentCert111\nopen Lean.Grind SunMomentCert111\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\nnamespace SunSmallBlockGenerated111\n')
        for t in (3,4):
            for r in range(2,t+2):
                arr,C=check(t,r)
                tag=f'c{t}_{r}'
                f.write(f'def {tag} : List (List Int × List Int) := [\n')
                f.write(',\n'.join('  ('+lean_list(a)+', '+lean_list(b)+')' for a,b in arr))
                f.write('\n]\n')
                f.write(f'theorem {tag}_checked : certOK {tag} {C} = true := by decide\n')
                f.write(f'theorem {tag}_identity {{F : Type}} [CommRing F] (z : F) : evalCert z {tag} = (@Int.cast F Ring.intCast {C}) := by\n  exact cert_sound z {tag} {C} {tag}_checked\n')
                f.write(f'#print axioms {tag}_identity\n')
        f.write('end SunSmallBlockGenerated111\n')
