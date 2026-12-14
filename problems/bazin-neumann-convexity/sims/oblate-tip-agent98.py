"""Exact necessary major-tip threshold on E_{p,q}, all positive p,q.
No external dependencies. Analytic proof in the companion manuscript.
"""
from fractions import Fraction as F


def weights(p, q, k):
    n = p+q
    if k == 0:
        a, c = F(q)/n, F(0)
    else:
        a = F((2*k+n-2)*(2*k+q))/((4*k+n-2)*(4*k+n))
        c = F(2*k*(2*k+p-2))/((4*k+n-4)*(4*k+n-2))
    return a, 1-a-c, c


def interval(p, q, r, J):
    assert 1 <= p and 1 <= q and r > 1 and J >= 1
    e = 1-1/(r*r)
    # R_k(e)=A^{-k} Q_k(A), A=1/e, and first two derivatives.
    prev = (F(0),)*3
    cur = (F(1),F(0),F(0))
    P = [F(1)]
    for k in range(J):
        a,b,c = weights(p,q,k)
        nxt = (((1-b*e)*cur[0]-c*e*e*prev[0])/a,
               ((1-b*e)*cur[1]-b*cur[0]-c*(2*e*prev[0]+e*e*prev[1]))/a,
               ((1-b*e)*cur[2]-2*b*cur[1]-c*(2*prev[0]+4*e*prev[1]+e*e*prev[2]))/a)
        l = k+1
        W = l*nxt[0]-e*nxt[1]
        Wp = (l-1)*nxt[1]-e*nxt[2]
        assert W > 0
        P.append(2*l-1-2*e*Wp/W)
        prev, cur = cur, nxt
    prob=[F(1)]
    S=F(0); d=F(1)/2; power=e
    for j in range(1,J+1):
        nxt=[F(0)]*(j+1)
        for k in range(j):
            a,b,c=weights(p,q,k)
            nxt[k+1]+=a*prob[k]; nxt[k]+=b*prob[k]
            if k:nxt[k-1]+=c*prob[k]
        prob=nxt
        val=sum(prob[k]*P[k] for k in range(j+1))
        assert sum(prob)==1 and 0<val<=2*j-1
        assert sum(prob[k]*k*(2*k+p+q-2) for k in range(j+1))==q*j
        S+=d*power*val
        power*=e; d*=F(2*j-1)/(2*j+2)
    tail=d*power*((2*J+1)/(1-e)+2*e/(1-e)**2)
    return S,S+tail


def check(p,q,lo,hi,J):
    lo,hi=F(lo),F(hi)
    _,U=interval(p,q,lo,J)
    L,_=interval(p,q,hi,J)
    assert U<1, (p,q,lo,float(U))
    assert L>1, (p,q,hi,float(L))
    print(f'p={p:3d} q={q:3d}  {lo} < R < {hi}  '
          f'margins {float(1-U):.8g}, {float(L-1):.8g}; J={J}',flush=True)

if __name__=='__main__':
    for case in [(2,1,'3.21','3.23',100),(3,1,'3.32','3.35',110),
                 (5,1,'3.51','3.54',130),(10,1,'3.87','3.90',155)]:
        check(*case)
