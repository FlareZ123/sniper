"""Exact independent matrix checks and sparse-SRG arithmetic census.

No numerical tolerance, external solver, or assertion of SRG realizability.
The matrix fixtures corroborate the universal prose identity; they do not
replace its proof.
"""
from fractions import Fraction as F
import random


def mul(a, b):
    bt = list(zip(*b))
    return [[sum(x*y for x, y in zip(row, col)) for col in bt] for row in a]


def dot(a, b):
    return sum(x*y for ra, rb in zip(a, b) for x, y in zip(ra, rb))


def add(a, b, sa=1, sb=1):
    return [[sa*x+sb*y for x, y in zip(ra, rb)] for ra, rb in zip(a, b)]


def factorization(n, seed):
    assert n % 6 == 4
    q = n-1
    perm = list(range(q))
    random.Random(seed).shuffle(perm)
    d = q//3
    a = [[-1]*n for _ in range(n)]
    for i, t in enumerate(perm):
        col = i//d
        edges = [(q,t)] + [((t-j)%q,(t+j)%q) for j in range(1,n//2)]
        for x,y in edges:
            assert x!=y and a[x][y]==-1
            a[x][y]=a[y][x]=col
    assert all(a[x][y]>=0 for x in range(n) for y in range(n) if x!=y)
    return a


def clebsch(blowup):
    sets = [{1,2,4,8,15},{3,5,7,10,11},{6,9,12,13,14}]
    assert set.union(*sets)==set(range(1,16))
    for S in sets:
        assert {x^y for x in S for y in S if x<y}==set(range(1,16))-S
    inner = factorization(blowup, 144) if blowup>1 else [[-1]]
    n=16*blowup
    a=[[-1]*n for _ in range(n)]
    for x in range(n):
        for y in range(x+1,n):
            i,ii=divmod(x,blowup)
            j,jj=divmod(y,blowup)
            c=inner[ii][jj] if i==j else next(k for k,S in enumerate(sets) if i^j in S)
            a[x][y]=a[y][x]=c
    return a


def verify(col):
    n=len(col); d=(n-1)//3
    assert 3*d+1==n and d>0
    assert all(row.count(-1)==1 and row.count(0)==row.count(1)==row.count(2)==d for row in col)
    assert all(col[x][y]==col[y][x] and (col[x][y]==-1)==(x==y)
               for x in range(n) for y in range(n))
    mats=[[[int(col[x][y]==c) for y in range(n)] for x in range(n)] for c in range(3)]
    sq=[mul(a,a) for a in mats]
    def mean(M,c):
        return F(dot(M,mats[c]),n*d)
    p,q,r=mean(sq[0],1),mean(sq[1],2),mean(sq[2],0)
    pairs=[p+mean(sq[1],0),q+mean(sq[2],1),r+mean(sq[0],2)]
    assert len(set(pairs))==1
    K=pairs[0]; w=d-K
    assert w>=0
    means=[[mean(M,c) for c in range(3)] for M in sq]
    assert means==[[w-1-p+r,p,K-r],[K-p,w-1+p-q,q],[r,K-q,w-1+q-r]]
    R=[[[F(sq[i][x][y])- (d if x==y else means[i][col[x][y]])
          for y in range(n)] for x in range(n)] for i in range(3)]
    for rr in R:
        assert all(rr[x][x]==0 for x in range(n))
        assert all(dot(rr,a)==0 for a in mats)
    E=K*K-K*(p+q+r)+p*q+p*r+q*r-K*w+w*w-w
    m=min(sq[c][x][y] for x in range(n) for y in range(x+1,n)
          for c in range(3) if c!=col[x][y])
    noncomm=False
    for i,j,k in [(0,1,2),(1,2,0),(2,0,1)]:
        ab=mul(mats[i],mats[j]); ba=list(map(list,zip(*ab)))
        comm=add(ab,ba,1,-1)
        cn=dot(comm,comm)
        noncomm |= cn>0
        jordan=add(ab,ba,F(1,2),F(1,2))
        jm=[mean(jordan,c) for c in range(3)]
        assert jm[k]==w
        assert jm[i]==means[i][j] and jm[j]==means[j][i]
        residual=[[
            jordan[x][y]-(0 if x==y else jm[col[x][y]])
            for y in range(n)] for x in range(n)]
        assert residual==add(R[k],add(R[i],R[j]),F(1,2),-F(1,2))
        assert n*d*E==dot(R[i],R[j])-dot(residual,residual)-F(cn,4)
        rs=add(add(R[0],R[1]),R[2])
        variance=sum(dot(rr,rr) for rr in R)
        assert 4*n*d*E==dot(rs,rs)-2*variance-cn
        if 8*m>=n:
            assert E>=8*m-n
            if n>=16:
                lb=F((n-16)**2,576)+(8*m-n)
                assert E>=lb and variance>=4*n*d*lb
            if n>16 or 8*m>n:
                assert dot(R[i],R[j])>0
    return (n,m,E,noncomm)


def srg_census():
    result=[]; visited=0
    for n in range(2,4753):
        for d in range(7*n//24+1,(n-1)//3+1):
            for r in range(1,5):
                visited+=1
                t,rem=divmod(d*(n-d+r),d+r*(n-1))
                if rem or t<=0:
                    continue
                mu=d-r*t; lam=mu+r-t
                if 8*mu<=n or lam<0:
                    continue
                assert d*(d-lam-1)==(n-d-1)*mu
                f,rem=divmod(d+(n-1)*r,r+t)
                if rem or n>f*(f+3)//2:
                    continue
                result.append((n,d,lam,mu,r,t,f))
    assert result==[(154,51,8,21,2,15,21),(205,68,15,26,3,14,40),
                    (460,153,32,60,3,31,45),(676,225,54,85,4,35,75),
                    (1027,342,81,130,4,53,78)],result
    assert all(3*d==n-1 and n<2500 for n,d,*_ in result)
    print("SRG PARAMETER CENSUS PASS:",visited,"triples;",result)


def main():
    rows=[verify(factorization(n,seed)) for n in [4,10,16,22,28] for seed in range(4)]
    assert any(row[3] for row in rows), "must test genuinely noncommuting factors"
    c=verify(clebsch(1)); assert c[:3]==(16,2,F(0))
    b=verify(clebsch(4)); assert b[0:2]==(64,8) and b[2]>0
    print("MATRIX IDENTITY PASS:",len(rows)+2,"fixtures; noncommuting",sum(row[3] for row in rows),
          "; equality",c,"; Clebsch blowup",b)
    srg_census()


if __name__=="__main__":
    main()
