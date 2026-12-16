"""Exact rational diagnostics for terminal-anchor and variable-density construction.
The asymptotic theorem is analytic; these tests check only finite constructions.
"""
from fractions import Fraction as F
from math import isqrt, sqrt


def construct(n, rho, c):
    assert len(c)==n and all(rho<=x<=1 for x in c)
    assert all(c[i]<=c[i+1] for i in range(n-1))
    a=[{} for _ in range(n)]
    b=[{} for _ in range(n)] # b[j][t]
    for i in range(n):
        a[i][i]=b[i][i]=F(1)
        remain=1-rho
        for t in range(i+1,n):
            if not remain:break
            mass=remain if t==n-1 else min(remain,c[i])
            a[i][t]=mass;remain-=mass
        for j in range(i+1,n):b[j][i]=max(c[i],1-(j-i)*c[i])
    return a,b


def check(a,b,rho,anchors=True):
    n=len(a);pairs=0;triples=0
    for i in range(n):
        assert sum(a[i].values())<=2-rho
        for j in range(i,n):
            cov=sum(min(w,b[j].get(t,0)) for t,w in a[i].items() if t<=j)
            assert cov>=1,(n,rho,i,j,cov)
            pairs+=1
            if i<j:assert b[j].get(i,0)>=rho
    if anchors:
        for j in range(n):
            pref=[F(0)]
            for t in range(j+1):pref.append(pref[-1]+b[j].get(t,0))
            for l in range(j):
                for i in range(l+1):
                    assert b[l].get(i,0)-rho>=1-(pref[l+1]-pref[i]),(n,rho,i,l,j)
                    triples+=1
    return max(sum(v.values()) for v in b),pairs,triples


def quantized_c(n,rho,den=2**20):
    out=[]
    for i in range(1,n+1):
        M=n+1-i
        # smallest integer z with 4*M*z^2 >= den^2
        z=isqrt(den*den//(4*M))
        if 4*M*z*z<den*den:z+=1
        out.append(max(rho,F(z,den)))
    return out


def extend(a,b,rho):
    assert 0<rho<1
    n=len(a);delta=1-rho
    m=(delta/rho).__ceil__()
    assert m<=n
    newa=[{0:F(1)}]+[{t+1:w for t,w in row.items()} for row in a]
    newa[0].update({t:delta/m for t in range(1,m+1)})
    newb=[{0:F(1)}]
    for j,col in enumerate(b,1):
        v={t+1:w for t,w in col.items()};v[0]=1-delta*min(j,m)/m;newb.append(v)
    return newa,newb


def main():
    cases=pairs=triples=extensions=0
    for n in (1,2,3,7,16,32,63,100):
        for rho in map(F,('0','1/10','1/4','1/2','3/4','1')):
            a,b=construct(n,rho,quantized_c(n,rho))
            v,p,t=check(a,b,rho,n<=32);cases+=1;pairs+=p;triples+=t
            N=n+1;r=float(rho)
            V=sqrt(N) if r<=1/(2*sqrt(N)) else r*N+1/(4*r)
            assert float(v)<=V+3+n/(2**20)+1e-10,(n,rho,v,V)
            if 0<rho<1:
                m=((1-rho)/rho).__ceil__()
                if n*rho>=m:
                    aa,bb=extend(a,b,rho)
                    vv,p,t=check(aa,bb,rho,n<=32)
                    assert vv<=v+rho,(n,rho,v,vv)
                    extensions+=1;pairs+=p;triples+=t
    print(f'{cases} constructions, {extensions} affine extensions, {pairs} covered cells, {triples} anchor inequalities: PASS')

if __name__=='__main__':main()
