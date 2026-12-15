"""Exact integer certificate for A85's fixed-seven overlap bound."""
from math import comb
from collections import defaultdict

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def diffs(v):
    out=[]
    while v:
        out.append(v[0])
        v=[y-x for x,y in zip(v,v[1:])]
    return out

lam={j:j*j*(j+1)//2 for j in range(1,7)}
def s(j,l):
    return max(j,l)+(j==l)
def d(j,l):
    m=min(j,l)
    return j*(j-1) if j==l else m*max(j,l)-m*(m+1)//2

lin=defaultdict(int)
for j in range(1,5):
    for l in range(1,5):
        for p in range(1,5-s(j,l)):
            lin[p]+=lam[j]*d(j,l)
for j in range(1,5):
    for l in range(j,5):
        for p in range(1,5-s(j,l)):
            lin[j]+=lam[p]*(d(j,l)//2 if j==l else d(j,l))
assert [lin[j] for j in range(1,7)]==[138,11,0,0,0,0]
Dg={j:sum(d(j,l) for l in range(1,5) if s(j,l)<=4) for j in range(1,5)}
assert list(Dg.values())==[6,11,17,14]
conn=sum(lam[j]*(C(Dg[j],2)+sum(d(j,l)*(Dg[l]-1)
    for l in Dg if s(j,l)<=4)) for j in Dg)
assert conn==17634
lin3=2*lam[1]+lam[2]
const3=(lam[1]+2*lam[2])+(2*lam[1]+lam[3])+(lam[1]+lam[2]+lam[3])
assert (lin3,const3)==(8,58)

def K(M):
    return 7*C(M-1,3)+115*C(M-2,2)+759*(M-3)+3143
def direct_K(M):
    return sum(lam[j]*d(j,l)*(C(M+1-s(j,l),5-s(j,l))-
        C(M+1-j-l,5-j-l)) for j in lam for l in lam)
# Both are polynomials of degree at most 3 on M>=17.
assert all(K(M)==direct_K(M) for M in range(17,21))
def coefficient(M,l):
    return C(M-l,5-l)-sum(lam[j]*C(M+1-j-l,5-j-l) for j in lam)-lin[l]-(M-3)*lin3*(l==1)
assert all(min(diffs([coefficient(M,l) for M in range(17,24)]))>=0 for l in lam)
assert min(diffs([C(M-2,2)-(M+4) for M in range(22,25)]))>=0

def H(M):
    return C(M,6)-sum(lam[j]*C(M+1-j,6-j) for j in lam)-K(M)-conn-(M-3)*const3
assert diffs([H(M) for M in range(22,29)])==[-83927,2197,3853,1158,203,21,1]

def sumpoly(f,lo,hi,deg):
    N=hi-lo+1
    if N<=0:
        return 0
    return sum(x*C(N,i+1) for i,x in enumerate(diffs([f(lo+i)
        for i in range(min(N,deg+1))])))

def up_term(a,t,ex):
    n=7-t
    ans=0
    for m in range(n+1):
        w=1 if m==0 and n==0 else C(n-1,m-1)
        w1=C(n-2,m-1)
        T=C(a-1,m)*w
        M=a-m-1
        Ug=C(M+5,6)
        Ub=C(M+6,7)
        R=2*T if ex else 2*C(a-2,m-1)*(w+2*w1)+2*(a-1)*C(a-3,m-2)*w1
        ans+=2*T*Ug+R*(Ub-Ug)
    return ans

def upper(g):
    ans=0
    for t in range(2,8):
        lo=g//(t+1)+1
        hi=g//t
        ans+=sumpoly(lambda a:up_term(a,t,False),lo,hi,11)
        if (g+1)%(t+1)==0:
            a=(g+1)//(t+1)
            assert lo<=a<=hi
            ans+=up_term(a,t,True)-up_term(a,t,False)
    return ans

def lower(g):
    return sumpoly(lambda a:C(g-a,6)*(H(a-18)+H(a-17)),
                   g//2+1,g-6,12)

def D(g):
    return lower(g)-upper(g)

for g in range(103,125):
    assert lower(g)==sum(C(g-a,6)*(H(a-18)+H(a-17))
                         for a in range(g//2+1,g-5))
    assert upper(g)==sum(up_term(a,g//a,(g+1)%a==0)
                         for a in range(g//8+1,g//2+1))
rows=[diffs([D(g+840*j) for j in range(14)]) for g in range(103,943)]
mins=[min(row[k] for row in rows) for k in range(14)]
assert mins==[
    47586653425994,56683805513505619065062384741,
    255442160136191210763501639852619,39720081956044424189724807695763120,
    1375128188294707239690627280051733994,18951850886147490708332320818950321152,
    133895808256394552590409381374665718048,551630706724702258160126028311728785536,
    1418888170233408497781715210805230303744,2350624375533190896068003215609089470464,
    2510966193396585641176436756747034869760,1672480987024327815929657548800000000000,
    632266742680414858831159296000000000000,103664657894511953880023040000000000000]
assert min(mins)>0
print("PASS: 840 residues, all 11760 Newton coefficients strictly positive")
print("minima:",mins)
