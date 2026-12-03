from fractions import Fraction as F
from math import ceil, log

# Exact rational sufficient certificate; no numerical logarithms in its check.
def certify(k, s, t, counts):
    N=2*t
    base=F(0); min_hit=N
    for d,m in counts:
        if m is None:
            assert d==1
            base+=F(1,k); min_hit=min(min_hit,t)
        else:
            assert 0<=m<=N
            base+=F(d*d,k)*F(k**(N-m)*(k-2)**m,(k-1)**N)
            min_hit=min(min_hit,m)
    # All optional colors occur at least s+min_hit times.
    p=F(k-1,k)**(s+min_hit)
    assert k*p<1
    assert base < 1-k*p, (k,s,t)

finite=0
for k in range(4,51):
    t=10*k;s=ceil(2*k*log(k))
    counts=[(2,t)]*2+[(1,t)]*(k-4)
    if k%2:counts[-1]=(1,None)
    certify(k,s,t,counts)
    finite+=1

# Numeric logs only choose candidate integers; feasibility and ratio checked rationally.
c=1+4*log(2); eps=.5
sharp=0
for k in range(9,201):
    K=k-k%2;g=K-4
    t=ceil(c*k);N=2*t;s=ceil(2*k*log(k)-c*k+eps*k)
    alpha=log(k/(k-1));beta=log((k-1)/(k-2))
    md=round(t+(log(2)-4*log(2)/K)/(alpha+beta))
    assert 0<=md<=N and K//2>=4
    slots=[0]*g;cursor=0
    for j in range(N):
        length=K//2-(4 if j<md else 0)
        assert 0<=length<=g
        for h in range(length):slots[(cursor+h)%g]+=1
        cursor=(cursor+length)%g
    counts=[(2,md)]*2+[(1,v) for v in slots]
    assert sum(d*m for d,m in counts)==K*N//2
    assert max(slots)-min(slots)<=1
    if k%2:counts.append((1,None))
    certify(k,s,t,counts)
    sharp+=1
print(f'PASS {finite} simple exact finite certificates; {sharp} targeted-incidence exact certificates')
