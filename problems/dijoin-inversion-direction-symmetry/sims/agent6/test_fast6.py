#!/usr/bin/env python3
"""Literal graph diagnostics for fast interval-nullity joint caps."""
from test_joint_kernel6 import *
from joint_fast6 import *

if __name__=='__main__':
    rng=random.Random(663112);tests=improved=0
    for n in range(1,5):
        O=tuple(1<<(i+n if i<n else i-n) for i in range(2*n))
        Ks=list(symgraphs(n))
        for _ in range(100 if n<4 else 45):
            d=rng.randrange(1,2*n+1);W=()
            while len(W)<d:W=basis((*W,rng.randrange(1,1<<(2*n))))
            Op=matrix(O,W,W);H=rand_form(Op,rng);r=d-rank(Op)
            *_,meta=profile(H);a,s,rho,kappa,sigma=meta
            coords={lin(x,W):x for x in range(1<<d)}
            for g in (1,2,3):
                actual=0
                for K in Ks:
                    U=tuple(coords[x] for x in inter(K,W));t=len(U);c=rank(matrix(H,U,U))
                    if c<=2*t-d+g-1:actual+=1
                old=one_sided(n,d,r,g,a,s)
                coarse=joint_coarse(n,d,r,g,a,s)
                exact=joint_interval_fixed(n,d,r,g,a,s,rho,kappa)
                new=joint_interval(n,d,r,g,a,s)
                assert actual<=min(interval_cap(n,d,r,g,a,a),old,coarse,exact,new),(n,d,r,g,meta,actual,old,coarse,exact,new)
                assert exact<=new
                tests+=1;improved+=int(new<old)
    print('fast inherited callback:',tests,'graph strata;',improved,'joint interval improvements over one-sided')
