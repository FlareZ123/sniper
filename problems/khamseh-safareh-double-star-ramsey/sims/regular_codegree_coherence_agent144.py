"""Exact rational corroboration of arbitrary-valency projection and scalar margin.

No finite search is asserted to prove the universal theorem.
"""
from fractions import Fraction as F
from itertools import product, combinations_with_replacement
from random import Random


def matmul(a, b):
    bt = list(zip(*b))
    return [[sum(x*y for x,y in zip(row,col)) for col in bt] for row in a]


def ip(a,b):
    return sum(x*y for ra,rb in zip(a,b) for x,y in zip(ra,rb))


def comb(a,b,s=1,t=1):
    return [[s*x+t*y for x,y in zip(ra,rb)] for ra,rb in zip(a,b)]


def factorization(n,degrees,seed):
    assert n % 2 == 0 and sum(degrees)==n-1 and min(degrees)>0
    q=n-1
    rounds=list(range(q)); Random(seed).shuffle(rounds)
    cols=[[-1]*n for _ in range(n)]
    colors=[i for i,d in enumerate(degrees) for _ in range(d)]
    for r,color in zip(rounds,colors):
        pairs=[(q,r)]+[((r+j)%q,(r-j)%q) for j in range(1,n//2)]
        for u,v in pairs:
            assert cols[u][v]==-1
            cols[u][v]=cols[v][u]=color
    return cols


def clebsch_blowup(q):
    sets=[{1,2,4,8,15},{3,5,7,10,11},{6,9,12,13,14}]
    lookup={x:i for i,S in enumerate(sets) for x in S}
    n=16*q
    return [[-1 if u==v else (0 if u//q==v//q else lookup[u//q^v//q])
             for v in range(n)] for u in range(n)]


def verify_graph(cols):
    n=len(cols)
    As=[[[int(cols[u][v]==i) for v in range(n)] for u in range(n)] for i in range(3)]
    d=[sum(A[0]) for A in As]
    assert sum(d)==n-1 and min(d)>0
    assert all(sum(row)==di for A,di in zip(As,d) for row in A)
    sq=[matmul(A,A) for A in As]
    norms=[n*di for di in d]
    I=[[int(i==j) for j in range(n)] for i in range(n)]
    basis=[I]+As
    den=[n]+norms
    def proj(M):
        co=[F(ip(M,B),b) for B,b in zip(basis,den)]
        return [[sum(k*B[u][v] for k,B in zip(co,basis))
                 for v in range(n)] for u in range(n)]
    Ps=list(map(proj,sq))
    R=[comb(M,P,1,-1) for M,P in zip(sq,Ps)]
    m=min(sq[i][u][v] for i in range(3) for u in range(n)
          for v in range(u+1,n) if cols[u][v]!=i)
    Es=[]
    for i,j,k in ((0,1,2),(1,2,0),(2,0,1)):
        a,b,c=d[i],d[j],d[k]
        x=F(ip(sq[i],As[j]),n*b)
        xp=F(ip(sq[j],As[i]),n*a)
        y=F(ip(sq[j],As[k]),n*c)
        yp=F(ip(sq[k],As[j]),n*b)
        z=F(ip(sq[k],As[i]),n*a)
        zp=F(ip(sq[i],As[k]),n*c)
        AB=matmul(As[i],As[j]); BA=matmul(As[j],As[i])
        Jordan=comb(AB,BA,F(1,2),F(1,2))
        PJ=proj(Jordan); RJ=comb(Jordan,PJ,1,-1)
        comm=comb(AB,BA,1,-1)
        T=F(ip(Jordan,As[k]),n)
        assert T>=0 and b*x+a*xp+T==a*b and c*y+b*yp+T==b*c and a*z+c*zp+T==c*a
        E=T*T*(F(1,a)+F(1,b)+F(1,c))+T*(x+y+z-a-b-c-1)+a*b*c-a*b*z-a*c*y-b*c*x+a*y*z+b*x*z+c*x*y
        Es.append(E)
        assert ip(Ps[i],Ps[j])-ip(PJ,PJ)==-n*E
        assert RJ==comb(R[k],comb(R[i],R[j]),F(1,2),F(-1,2))
        assert n*E==ip(R[i],R[j])-ip(RJ,RJ)-F(ip(comm,comm),4)
        rs=comb(comb(R[0],R[1]),R[2])
        assert 4*n*E==ip(rs,rs)-2*sum(ip(v,v) for v in R)-ip(comm,comm)
    assert Es[0]==Es[1]==Es[2]
    if 8*m>=n:
        a,b,c=sorted(d)
        assert Es[0]>=(a*b-m*(a+b))*(8*m-n)
        if Es[0]==0:
            assert (n,m,d)==(16,2,[5,5,5])
        elif n!=16 or 8*m>n:
            assert Es[0]>0
    return (n,d,m,str(Es[0]))


def scalar_checks():
    count=0
    for a,b,c in combinations_with_replacement([F(i,8) for i in range(17,32)],3):
        D=a+b+c
        if D>=8: continue
        S=1/a+1/b+1/c
        t0=a*b-a-b
        assert t0>0
        for e in ((8-D)/2,8-D):
            if D<6+e: continue
            for t in (F(0),t0/3,t0*2/3,t0):
                bounds=[(F(1),a-(a+t)/b),(F(1),b-(b+t)/c),(F(1),c-(c+t)/a)]
                q0=S*t*t-t*(D-3+e)+a*b*c-a*b-a*c-b*c+D
                def q(i,j,k):
                    return (1/j+1/k)*t*t-t*(i-1+e+(j+k)/i)+j*k*(i-1)/i
                qs=[q0,q(a,b,c),q(b,c,a),q(c,a,b)]
                mapping=[0,1,3,1,2,2,3,0]
                for ix,bits in enumerate(product((0,1),repeat=3)):
                    x,y,z=[bound[bit] for bound,bit in zip(bounds,bits)]
                    val=S*t*t+t*(x+y+z-D-e)+a*b*c-b*c*x-a*c*y-a*b*z+a*y*z+b*x*z+c*x*y
                    assert val==qs[mapping[ix]]
                    assert val>=t0*(8-D-e)
                    if val==0:
                        assert (a,b,c,e,t)==(F(5,2),F(5,2),F(5,2),F(1,2),t0)
                    count+=1
    return count


if __name__=="__main__":
    fixtures=[(n,d,seed) for n,d in [(8,(2,2,3)),(10,(1,3,5)),(16,(4,5,6)),(20,(5,6,8)),(30,(8,9,12))] for seed in range(3)]
    for n,d,seed in fixtures:
        print("regular projection",verify_graph(factorization(n,d,seed)))
    for q in (1,2,3):
        print("Clebsch blowup",verify_graph(clebsch_blowup(q)))
    print("exact scalar corner evaluations",scalar_checks())
