"""Exact small-state diagnostic for the weighted greedy variance-drift theorem.
All identities use fractions; asymptotic spectral/concentration claims are proofs,
not consequences of this finite test. Literal weights credited to Agent 11.
"""
from fractions import Fraction as Q
from itertools import combinations
from functools import lru_cache
from math import factorial, prod


def literal(n):
    r=n//2;R=r*(r+1);den=12*n*R**2
    E=[]
    for i in range(-r,r+1):
        for j in range(-r,r+1):
            h=-i-j
            if abs(h)>r:continue
            a,b,v=sorted(map(abs,(i,j,h)));w=a*b
            z=2*R*(r-1)*(r+2)+2*n*(3*R+2)*v+21*R*v*v-6*n*v**3+6*(n*v-R)*w
            E.append((frozenset((i+r,n+j+r,2*n+h+r)),Q(z,den)))
    return E


def affine(n,k):
    return [(frozenset(a*n+(x+a*y)%n for a in range(k)),Q(1,n)) for x in range(n) for y in range(n)]


def test(n,k,E):
    V=frozenset(range(k*n));C=max(w*n for _,w in E)
    assert all(len(e&f)<=1 for (e,_),(f,_) in combinations(E,2))
    assert all(sum(w for e,w in E if v in e)==1 for v in V)
    base=[Q(n)]
    for i in range(n-k+1):
        base.append(base[-1]*(1-Q(k,n-i)))
    for i,b in enumerate(base):
        assert b==Q(n*prod(n-i-j for j in range(k)),prod(n-j for j in range(k)))
    maxm=n-k+1 # last baseline at maxm is zero, use earlier indices in product
    @lru_cache(None)
    def states(U):
        F=tuple((e,w) for e,w in E if e<=U)
        W=sum((w for _,w in F),Q(0));D={v:sum((w for e,w in F if v in e),Q(0)) for v in U}
        return F,W,D
    @lru_cache(None)
    def exact_paths(U,r):
        if r==0:return Q(1)
        return sum((w*exact_paths(U-e,r-1) for e,w in states(U)[0]),Q(0))
    # Greedy prefix distribution, and path expectation weighted by normalized products.
    P={V:Q(1)};Z={V:Q(1)};drifts=vars_=paths=diffs=0
    Rvals=[Q(1)];first=[];second=[]
    for i in range(maxm):
        R=sum(Z.values());assert R==Rvals[-1]
        assert R==exact_paths(V,i)/prod(base[:i]);paths+=1
        QP={};QZ={};dd1=Q(0);dd2=Q(0)
        for U,z in Z.items():
            F,W,D=states(U);ni=n-i;mu=W/ni
            assert len(U)==k*ni and sum(D.values())==k*W
            d={v:D[v]-mu for v in U};var=sum((v*v for v in d.values()),Q(0));B=sum((w*w for _,w in F),Q(0))
            zz=W/base[i]-1;dd1+=z*zz
            if W:
                # Exact total lost mass and conditional centered increment.
                vals=[]
                for e,w in F:
                    Wnext=states(U-e)[1];loss=W-Wnext
                    assert loss==sum(D[v] for v in e)-(k-1)*w
                    r= Wnext-(1-Q(k,ni))*W
                    assert r==-sum(d[v] for v in e)+(k-1)*w
                    vals.append((e,w,r))
                ER=sum(w*r for e,w,r in vals)/W
                assert ER==(-var+(k-1)*B)/W;drifts+=1
                Es=sum(w*sum(d[v] for v in e) for e,w in F)/W
                Es2=sum(w*sum(d[v] for v in e)**2 for e,w in F)/W
                assert Es==var/W
                # Cauchy bound for incidence Gram; sharper literal compression is analytic.
                assert Es2<=k*max(D.values())*var/W;vars_+=1
                if i+1<len(base) and base[i+1]:dd2+=z*(zz*zz+(1+zz)*ER/base[i+1])
                for e,w,r in vals:
                    U2=U-e;QP[U2]=QP.get(U2,Q(0))+P.get(U,Q(0))*w/W
                    QZ[U2]=QZ.get(U2,Q(0))+z*w/base[i]
            elif i+1<len(base) and base[i+1]:dd2+=z*zz*zz
        first.append(dd1)
        if i+1<len(base) and base[i+1]:second.append(dd2)
        P,Z=QP,QZ
        Rvals.append(sum(Z.values()))
    for i,d in enumerate(first):assert Rvals[i+1]-Rvals[i]==d;diffs+=1
    for i,d in enumerate(second):assert Rvals[i+2]-2*Rvals[i+1]+Rvals[i]==d;diffs+=1
    return drifts,vars_,paths,diffs


def main():
    totals=[0]*4
    for n,k,E in [(5,3,literal(5)),(7,3,literal(7)),(5,2,affine(5,2)),(5,3,affine(5,3)),(5,4,affine(5,4))]:
        vals=test(n,k,E);print(n,k,vals);totals=[a+b for a,b in zip(totals,vals)]
    print('PASS:',totals,'(variance drifts, Gram bounds, normalized path identities, finite difference identities)')

if __name__=='__main__':main()
