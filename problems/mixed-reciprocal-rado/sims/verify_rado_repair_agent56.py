"""Exact repaired arities 18 and 19; imports the earlier residue verifier."""
from verify_rado_residue_agent56 import check_sparse,residuals,means,seeds,cert_table
from math import lcm,isqrt
from fractions import Fraction as F


def prime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))


def possible_means(k,l,b,d):
    Q=k*b; N=k*l*b-1
    small=tuple(range(1,b))+tuple(range(b+1,b+d+1))
    assert l>max(small) and Q+d<=N
    D=lcm(*small); out=set()
    for y in small:
        def gen(r,lo,t):
            if Q*r<=t*D<=N*r: out.add((t,F(r,D)))
            if t==1: return
            for x in small:
                if x>=lo and r>D//x: gen(r-D//x,x,t-1)
        gen(D//y,y+1,l)
    return out


def certify(k,l,b,d,pins):
    Q=k*b; N=k*l*b-1
    poss=possible_means(k,l,b,d)
    for t,r in sorted(poss):
        assert F(t)/r==Q+d
        gap=r-F(t-1,Q)
        assert gap>0
        U=min(N,int(1/gap))
        for x in range(Q,min(Q+d,U+1)):
            p=pins[x]
            assert prime(p) and x%p==0 and p>t and r.denominator%p!=0
            assert U//p-(Q-1)//p==1
            print('repair',k,l,b,d,'t,r,Q,U,x,p',t,r,Q,U,x,p,flush=True)
    print('states',k,l,sorted(poss),flush=True)


if __name__=='__main__':
    certify(3046,18,13,2,{39598:1523,39599:5657})
    certify(2749,19,11,1,{30239:2749})
    for l in (18,19):
        assert not check_sparse(l,{(3046,18):13,(2749,19):11,(43,19):5})
        residuals.cache_clear(); means.cache_clear(); seeds.cache_clear(); cert_table.cache_clear()
