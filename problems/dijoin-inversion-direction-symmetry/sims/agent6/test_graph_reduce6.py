from collections import Counter
from test_joint_kernel6 import basis,rank,span,inter,form,matrix,polar,orth,symgraphs,subspaces,rand_form,profile
from graph_reduce6 import graph_fiber,graph_reduce,sym_counts
from tight import G,SG
import random

# Canonical C=span{x_i (i<p), y_i (p<=i<s)}; reduced ambient coordinates i>=s.
checks=0
for n in range(1,5):
    O=tuple(1<<(i+n if i<n else i-n) for i in range(2*n))
    Ks=list(symgraphs(n))
    for s in range(n+1):
        N=n-s;mask=(1<<N)-1
        for c in range(s+1):
            p=s-c;C=tuple(1<<i for i in range(p))+tuple(1<<(i+n) for i in range(p,s))
            CO=orth(O,C)
            def red(v):return ((v>>s)&mask)|(((v>>(n+s))&mask)<<N)
            vals=Counter()
            for K in Ks:
                j=len(inter(K,C));Kp=basis(red(v) for v in inter(K,CO));assert len(Kp)==N
                l=len(inter(Kp,tuple(1<<(i+N) for i in range(N))))
                vals[j,l,Kp]+=1
            for (j,l,Kp),v in vals.items():
                assert v==graph_fiber(n,s,c,j,l),(n,s,c,j,l,Kp,v,graph_fiber(n,s,c,j,l))
                checks+=1
            assert sum(vals.values())==SG(n)
            for j in range(p+1):
                for l in range(N+1):
                    exp=G(N,l)*SG(N-l)*graph_fiber(n,s,c,j,l)
                    assert sum(v for (jj,ll,Kp),v in vals.items() if jj==j and ll==l)==exp
print('exact fiber classes',checks,flush=True)
# Literal graph bad counts for h with a common radical.
rng=random.Random(606223);test=improved=0
for n in range(1,5):
    O=tuple(1<<(i+n if i<n else i-n) for i in range(2*n));Ks=list(symgraphs(n))
    for _ in range(70 if n<4 else 30):
        d=rng.randrange(1,2*n+1);W=()
        while len(W)<d:W=basis((*W,rng.randrange(1,1<<(2*n))))
        H=rand_form(matrix(O,W,W),rng);r=d-rank(polar(H));*_,meta=profile(H);a,s,rho,kappa,sigma=meta
        coords={v:i for i,v in enumerate([0])} # use explicit coordinate map
        from test_joint_kernel6 import lin
        coords={lin(i,W):i for i in range(1<<d)}
        for g in (1,2,3):
            actual=0
            for K in Ks:
                U=tuple(coords[v] for v in inter(K,W));t=len(U)
                actual+=int(rank(matrix(H,U,U))<=2*t-d+g-1)
            v=graph_reduce(n,d,r,g,a,s)
            assert actual<=v,(n,d,r,g,a,s,actual,v)
            test+=1
print('literal bad-graph bounds',test,flush=True)
