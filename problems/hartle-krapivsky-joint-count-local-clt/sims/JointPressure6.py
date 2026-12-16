"""Exact rational jets of the analytic pressure exp(g)=alpha+c dot grad(g).
Python standard library only. Order types by k ascending, l descending.
"""
from fractions import Fraction as Q
from math import factorial


def jets(K=2, delta=Q(0), uniform=False, R=3):
    types=[(k,l) for k in range(1,K+1) for l in range(k-1,-1,-1)]
    d=len(types); zero=(0,)*d
    def e(typ): return tuple(int(t==typ) for t in types)
    def plus(*vecs): return tuple(map(sum,zip(*vecs)))
    def neg(v): return tuple(-x for x in v)
    def add(P,Qp,scale=Q(1)):
        S=P.copy()
        for m,v in Qp.items():
            S[m]=S.get(m,Q(0))+scale*v
            if not S[m]: del S[m]
        return S
    def mul(P,Qp):
        S={}
        for m,a in P.items():
            for n,b in Qp.items():
                k=plus(m,n)
                if sum(k)<=R: S[k]=S.get(k,Q(0))+a*b
        return {k:v for k,v in S.items() if v}
    def deriv(P,i):
        return {tuple(x-int(j==i) for j,x in enumerate(m)):v*m[i] for m,v in P.items() if m[i]}
    def exponential(P):
        S={zero:Q(1)}; term=S
        for k in range(1,R+1):
            term={m:v/k for m,v in mul(term,P).items()}; S=add(S,term)
        return S
    def monoms(r,n=d):
        if n==1: yield (r,); return
        for i in range(r,-1,-1):
            for rest in monoms(r-i,n-1): yield (i,)+rest
    def exp_linear(v):
        S={}
        for r in range(R+1):
            for m in monoms(r):
                a=Q(1)
                for x,j in zip(v,m): a*=Q(x**j,factorial(j))
                if a: S[m]=a
        return S
    a,lam=(Q(1),Q(1)) if uniform else (1+delta,2+delta)
    b=lambda k: Q(1) if uniform else k+delta
    e1,e2=e((1,0)),e((2,1)); alpha=exp_linear(e1); exp2=exp_linear(e2)
    c=[]; A=[[Q(0)]*d for _ in range(d)]
    for i,(k,l) in enumerate(types):
        if k==1:
            P={m:v*a/lam for m,v in add(exp2,alpha,Q(-1)).items()}
        else:
            u=plus(e1,e((k+1,l+1)),neg(e((k,l))))
            v=plus(e2,e((k,l-1)),neg(e((k,l))))
            P={m:v*b(k)/lam for m,v in add(exp_linear(u),alpha,Q(-1)).items()}
            if l: P=add(P,add(exp_linear(v),exp2,Q(-1)),a*l/lam)
        c.append(P)
        for j,t in enumerate(types): A[j][i]=P.get(e(t),Q(0))
    assert all(A[i][i]<0 and all(A[j][i]==0 for j in range(i)) for i in range(d))
    g={}
    for r in range(1,R+1):
        # With g only lower-degree, the residual gives RHS in degree r.
        residual=add(alpha,exponential(g),Q(-1))
        for i in range(d): residual=add(residual,mul(c[i],deriv(g,i)))
        rhs={m:v for m,v in residual.items() if sum(m)==r}
        # Solve (I-L_r)g_r = rhs by lexicographically descending monomials.
        for m in monoms(r):
            diag=1-sum(m[i]*A[i][i] for i in range(d))
            v=rhs.get(m,Q(0))/diag
            if not v: continue
            g[m]=v
            for i in range(d):
                if not m[i]: continue
                for j in range(i+1,d):
                    if not A[j][i]: continue
                    new=tuple(x-int(k==i)+int(k==j) for k,x in enumerate(m))
                    rhs[new]=rhs.get(new,Q(0))+m[i]*A[j][i]*v
    residual=add(alpha,exponential(g),Q(-1))
    for i in range(d): residual=add(residual,mul(c[i],deriv(g,i)))
    assert not residual, residual
    return types,g


if __name__=='__main__':
    types,g=jets()
    expected={(3,0,0):Q(-1,810),(2,1,0):Q(1,3780),(2,0,1):Q(4,315),
              (1,2,0):Q(-67,11340),(1,1,1):Q(-139,113400),(1,0,2):Q(-1951,113400),
              (0,3,0):Q(5029,1386000),(0,2,1):Q(-22471,24948000),
              (0,1,2):Q(2207,891000),(0,0,3):Q(52051,8316000)}
    assert {m:v for m,v in g.items() if sum(m)==3}==expected
    print('types', types)
    for m in sorted(g, key=lambda m:(sum(m),tuple(-i for i in m))):
        mult=1
        for i in m: mult*=factorial(i)
        print(m, 'Taylor',g[m], 'cumulant',g[m]*mult)
    for K in (1,2,3):
        for delta,uniform in [(Q(-9,10),False),(Q(0),False),(Q(7,3),False),(Q(0),True)]:
            jets(K,delta,uniform,3)
    print('12 parameter/cutoff exact PDE residual checks passed')
