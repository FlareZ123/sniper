"""Exact finite certificate for sharp clique-bridge-tree Kemeny bound.
The manuscript proves the remaining D>=100 and q>=5D ranges analytically.
Only Python standard library is needed; no float, external solver, or input file.
"""
from fractions import Fraction as Q
from functools import lru_cache


def coeff(D):
    z=Q(1,D)
    s=1-2*z
    r=1-z-Q(1,D+1)
    t=D*r+s
    A=Q(D,D+1)+(D-1)*s*s/(t*(t+1))
    den=D*D-D-1
    rho=(1-z+(D-2)*A)/den
    lam=(D+1)*rho-A
    return A,rho,lam


def upper_ok(D,q,k,rhs):
    """U(D,q,k)<rhs, checked by exact clearing of the positive sqrt."""
    b=Q(1,max(D,q-1)-2)
    u=2-Q(q*q,q*(q-1)+k)+Q(q-2,q*q)+2*b*b*Q(q-1,q)
    d=rhs-u
    return d>0 and d*d>8*b*b*Q((q-1)*(q-2),q**3)


def partitions(n,q,lo=0):
    """All nondecreasing nonnegative q-tuples of sum n, entries >=lo."""
    if q==1:
        if n>=lo: yield (n,)
        return
    for a in range(lo,n//q+1):
        for p in partitions(n-a,q-1,a):
            yield (a,)+p


def solve(A,b):
    """Exact Gauss-Jordan, no nonzero-pivot assumption beyond invertibility."""
    n=len(b)
    H=[list(map(Q,A[i]))+[Q(b[i])] for i in range(n)]
    for i in range(n):
        j=next(j for j in range(i,n) if H[j][i])
        H[i],H[j]=H[j],H[i]
        v=H[i][i];H[i]=[x/v for x in H[i]]
        for j in range(n):
            if j!=i and H[j][i]:
                v=H[j][i];H[j]=[x-v*y for x,y in zip(H[j],H[i])]
    return [h[-1] for h in H]


@lru_cache(None)
def local(deg,a,v):
    """Cross-energy gap at target v!=a, for Dirac source a in the clique.
    Degree classes among intermediate vertices are interchangeable by symmetry.
    Solve only one node per class, with multiplicities in the Laplacian rows.
    """
    assert a!=v
    q=len(deg)
    others={}
    for i,d in enumerate(deg):
        if i not in (a,v): others[d]=others.get(d,0)+1
    types=[deg[a]]+sorted(others)
    mult=[1]+[others[d] for d in types[1:]]
    h=len(types)
    x=Q(1,deg[v])
    def ports(mod):
        c=[1/(1-Q(1,d)-x+mod*x) for d in types]
        L=[[Q(0) for _ in range(h)] for _ in range(h)]
        for i in range(h):
            L[i][i]=c[i]
            for j in range(h):
                if i==j: continue
                C=1/(1-Q(1,types[i])-Q(1,types[j]))
                L[i][i]+=mult[j]*C;L[i][j]-=mult[j]*C
        f=solve(L,[1]+[0]*(h-1))
        p=[c[i]*f[i] for i in range(h)]
        assert min(p)>=0 and sum(m*u for m,u in zip(mult,p))==1
        return p
    p,pp=ports(0),ports(1)
    g=sum(m*u*w for m,u,w in zip(mult,p,pp))-x
    assert g>=0
    return g


def block(deg,a,augmented):
    e=sum(local(deg,a,v) for v in range(len(deg)) if v!=a)
    return e+(1-Q(1,deg[a]) if augmented else 0)


def certificate():
    analytic_tests=exceptions=profiles=roots=leaf_roots=0
    worst=None
    for D in range(3,100):
        A,rho,lam=coeff(D)
        assert Q(D,D+1)<=A<1 and A<=D*rho<1
        assert Q(1,D)<lam<Q(2,5)
        assert A+rho>1
        for q in range(3,5*D):
            # k=1 leaf: exact value A_{q-1} if a is the bridge endpoint.
            if q>=D+1:
                leaf=coeff(q-1)[0]
                rhs=rho*q-lam
                assert leaf==rhs if q==D+1 else leaf<rhs
                # The root block has no incoming bridge: all source choices.
                if not upper_ok(D,q,1,rhs+1-Q(1,q-1)):
                    deg=(q-1,)*(q-1)+(q,)
                    for a in (0,q-1):
                        assert block(deg,a,False)<rhs,(D,q,'root leaf',a)
                        leaf_roots+=1
            base=max(0,D-q+1)
            k=max(2,q*base) # if q<=D, q*base>=3, else start at 2
            while True:
                rhs=rho*q+lam*(k-2)
                analytic_tests+=1
                if upper_ok(D,q,k,rhs): break
                exceptions+=1
                # Coarse analytic U was too weak: exact list of bridge-degree
                # profiles, exploiting symmetry only, all admissible sources.
                for b in partitions(k,q,base):
                    profiles+=1
                    deg=tuple(q-1+u for u in b)
                    for a in range(q):
                        if a and deg[a]==deg[a-1]: continue
                        aug=b[a]>0
                        val=block(deg,a,aug)
                        gap=rhs-val
                        assert gap>0,(D,q,k,b,a,val,rhs)
                        roots+=1
                        if worst is None or gap<worst[0]: worst=(gap,D,q,k,b,a)
                k+=1
    print('PASS analytic comparisons',analytic_tests,'finite exceptional pairs',exceptions,
          'degree profiles',profiles,'root choices',roots,'root leaf cases',leaf_roots)
    print('minimum strict finite slack',worst)


if __name__=='__main__': certificate()
