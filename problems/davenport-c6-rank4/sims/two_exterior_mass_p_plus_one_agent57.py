"""Finite checks for two-exterior mass p+1 exclusion (Agent57).
Analytic reductions in ../im-results/two-exterior-mass-p-plus-one-agent57.md.
The only actual-field grids are p=11,b=3/4 and p=13,b=4.
No claim of a bounded prime scan implying a uniform result.
"""
from itertools import product
from math import isqrt
T=tuple(range(4,16))
Q=(13,14,15)
def bit(w,t):return (w&t).bit_count()%2
def profile(E):
    U=[t for t in T if t not in E]
    G=[sum(bit(w,t)*(1-2*(t in Q)) for t in U) for w in range(16)]
    assert min(G)==0
    mins=tuple(min(G[w] for w in range(16) if bit(w,E[0])+2*bit(w,E[1])==j)
               for j in range(4))
    assert mins==(0,1,1,0)
    for w in range(1,16):
        W=sum(bit(w,t) for t in T)
        assert W in (6,8)
        assert W-2*sum(bit(w,t) for t in Q)>=2
    print("PROFILE",E,"gaps",G,"restriction minima",mins)
    return tuple(2-g for g in mins)
def prime_factors(x):
    x=abs(x);assert x
    return {p for p in range(2,x+1)
            if x%p==0 and all(p%d for d in range(2,isqrt(p)+1))}
def missing_even_counts(b):
    n,e=2*b+1,2*b-3
    d={}
    for j in range(2,n,2):
        for h in range(1,e):
            for p in prime_factors(e*j-h*n):
                if p>=11:d.setdefault(p,set()).add(j)
    return d
def grid(p,b,degs):
    n,e=2*b+1,2*b-3
    N=2*p-e
    n1,n2=p-1,N-(p-1)
    assert 2<=n1<p and 2<=n2<p and 2<=n<p
    beta=e*pow(n,-1,p)%p
    cols=[(mask,r,s) for mask,D in enumerate(degs)
          for r in range(D+1) for s in range(D+1-r)]
    assert len(cols)==18
    mat=[];counts=[];rhs=[]
    for j,u in product(range(n+1),range(n1+1)):
        v=(-u-beta*j)%p
        if v>n2:continue
        row=[(-1)**((mask&1)*(u+v)+(mask>>1)*j)*u**r*j**s%p
             for mask,r,s in cols]
        mat.append(row);counts.append((u,v,j))
        rhs.append(int((u,v,j) in ((0,0,0),(n1,n2,n))))
    assert sum(rhs)==2
    assert len(mat)=={(11,3):80,(11,4):80,(13,4):100}[p,b]
    return mat,rhs,counts
def witness(mat,rhs,p):
    """Row elimination carries an explicit sparse dual vector."""
    piv={};D=len(mat[0])
    for i,base in enumerate(mat):
        r=list(base)+[rhs[i]];w={i:1}
        for j in range(D):
            a=r[j]%p
            if not a:continue
            if j not in piv:
                inv=pow(a,-1,p)
                piv[j]=([x*inv%p for x in r],
                        {k:x*inv%p for k,x in w.items() if x%p})
                break
            v,other=piv[j]
            r=[(x-a*y)%p for x,y in zip(r,v)]
            for k,x in other.items():
                z=(w.get(k,0)-a*x)%p
                if z:w[k]=z
                elif k in w:del w[k]
        else:
            if r[-1]%p:
                assert all(sum(x*mat[k][j] for k,x in w.items())%p==0
                           for j in range(D))
                assert sum(x*rhs[k] for k,x in w.items())%p!=0
                return w,len(piv)
    raise AssertionError("unclosed modular grid")
def main():
    degs=profile((4,5))
    assert profile((4,8))==degs
    m3=missing_even_counts(3);m4=missing_even_counts(4)
    assert m3=={11:{6}},m3
    assert m4=={11:{4,8},13:{2,8},17:{2},31:{8}},m4
    exceptional=[]
    for b,m in ((3,m3),(4,m4)):
        for p,missing in sorted(m.items()):
            if b-len(missing)<3:exceptional.append((p,b))
    assert exceptional==[(11,3),(11,4),(13,4)],exceptional
    for p,b in exceptional:
        mat,rhs,counts=grid(p,b,degs)
        w,rank=witness(mat,rhs,p)
        print("CHUNK GRID PASS",p,b,"rows",len(mat),"columns",len(mat[0]),
              "rank",rank,"support",len(w),
              "dual",[(counts[i],x) for i,x in sorted(w.items())])
    print("PASS: both binary profiles, all exceptional primes, all three exact modular duals")
if __name__=="__main__":main()
