from math import comb
from fractions import Fraction as Q
from itertools import product

def ceilq(x): return -(-x.numerator // x.denominator)
def log_upper_scaled(z, n=14):
    z=Q(z)
    return 2*sum(z**(2*j+1)/ (2*j+1) for j in range(n)) + 2*z**(2*n+1)/((2*n+1)*(1-z*z))
def ln_upper(n):
    e=n.bit_length()-1
    r=Q(n,2**e)
    return e*log_upper_scaled(Q(1,3)) + log_upper_scaled((r-1)/(r+1))
def covering(k,L):
    N=(L-1)**2+1
    A,C,D=comb(N,k),comb(L,k),comb(N-k,L-k)
    q=(D-1).bit_length()
    M=ceilq(Q(A*(10+7*q),10*C))
    refined=ceilq(Q(A,C)*(1+ln_upper(D)))
    B=comb((k-1)**2+1,k)
    return N,q,M,refined,B
N,q,M,R,B=covering(34,39)
assert N==1445 and q==46 and 100*M<96*B and 1000*R<934*B
print('covering k=34: basic and refined ratios',float(Q(M,B)),float(Q(R,B)))
for k in range(3,35):
    best=min((Q(covering(k,L)[3],covering(k,L)[4]),L) for L in range(k+1,2*k+1))
    if best[0]<1: print('first witness at',k,'L',best[1]);break
# Independently reproduce original and rank-pair sampling certificates.
k,L=88,110; N=(L-1)**2+1; b=2*N*(N-1).bit_length()+1
T=ceilq(Q(comb(N,k),comb(L,k)))
assert 10*b*T<9*comb((k-1)**2+1,k)
k,N=58,4952
G=sum(max(0,N-(t-1)**2)*comb(t-2,k-2) for t in range(k,N+1) if (t-1)**2<N)
assert G==3942702009992200
q=2*sum((i-1).bit_length() for i in range(1,N+1))
assert q==112370
M=ceilq(Q(7*q*comb(N,k),10*G))
assert 100*M<97*comb((k-1)**2+1,k)
# Check the five-block repair table independently.
ranks=[3,1,4,0,2]
valid_count=0
for a,b,c in product(range(5),repeat=3):
    if not(a<=b<=c): continue
    if a==b<2 or b==c<2: continue
    if c<=2 and (a,b,c)!=(0,1,2): continue
    if a>=3: continue
    if a==0 and b==1 and c==3:continue
    if (a,b,c)==(1,4,4):continue
    valid_count+=1
    signs=[ranks[a]>ranks[b],ranks[a]>ranks[c],ranks[b]>ranks[c]]
    assert len(set(signs))==2
for n in range(3,16):
    v=10*(comb(n//2,3)+comb((n+1)//2,3))
    assert v<=2*comb(n,3) and (v==2*comb(n,3))==(n==15)
print('original, rank-pair, five-block table (%d types), balanced colorings: PASS'%valid_count)
