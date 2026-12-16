"""Exact rooted-cactus value DP and inverse-neighbor gap regression.
No external graph or numerical libraries. Fractions use exact arithmetic.
State (t,R,S) for a rooted n-vertex cactus: cycles, weighted pair index,
rooted weighted resistance sum. The recursion covers all root block trees.
"""
from fractions import Fraction as Q
from itertools import product

def gap(t,e):
    m=e+3*t
    if t==0:return Q(4*(e-2)) if e>=3 else None
    if t==1:return (None if e==0 else Q(1,3) if e==1 else Q(26,3) if e==2 else Q(4*(e+1)))
    if t==2:return Q(28*(e+2),3) if e else None
    if not e:return Q(24 if t==3 else 8*(m-9))
    B=8*(m-(6 if t<=4 else 9))
    W=(28 if t%2==0 else 56) if e==1 else Q(28*(e+2 if t%2==0 else e-1),3)
    return min(B,W)

def max_value(t,e):
    w='T'*(t//2)+'B'*e+'T'*((t+1)//2)
    m=3*t+e
    out=Q(e*(2*m-1))+t*(Q(16*m,3)-8)
    L=0
    for s in w:
        a,lam=(3,Q(2,3)) if s=='T' else (1,Q(1))
        out+=4*lam*L*(m-L-a)
        L+=a
    return out

def compositions(n,k):
    if k==1:
        if n>=1:yield (n,)
        return
    for a in range(1,n-k+2):
        for b in compositions(n-a,k-1):yield (a,)+b

def primitive(n,k,states):
    """One incident root block, with arbitrary rooted cacti at other ports."""
    cycle=k>=3
    d=2 if cycle else 1
    r=lambda i,j: Q(abs(i-j)*(k-abs(i-j)),k) if cycle else Q(int(i!=j))
    S0=sum(d*r(0,j) for j in range(k))
    R0=sum(d*d*r(i,j) for i in range(k) for j in range(i+1,k))
    for sizes in compositions(n-1,k-1):
        for subs in product(*(states[a] for a in sizes)):
            ts=[z[0] for z in subs];rs=[z[1] for z in subs];ss=[z[2] for z in subs]
            qs=[2*(a-1+t) for a,t in zip(sizes,ts)]
            total=d*k+sum(qs)
            t=int(cycle)+sum(ts)
            R=R0+sum(rs)+sum((total-q)*s+q*S0 for q,s in zip(qs,ss))
            R+=sum(qs[i]*qs[j]*r(i+1,j+1) for i in range(k-1) for j in range(i+1,k-1))
            S=S0+sum(s+q*r(0,i+1) for i,(q,s) in enumerate(zip(qs,ss)))
            yield (t,R,S)

def rooted_states(N):
    A={1:{(0,Q(0),Q(0))}}
    P={}
    for n in range(2,N+1):
        P[n]=set().union(*(set(primitive(n,k,A)) for k in range(2,n+1)))
        # A rooted cactus is a wedge of its incident rooted blocks.
        z=set(P[n])
        for a in range(2,n):
            b=n-a+1
            for ta,Ra,Sa in P[a]:
                qa=2*(a-1+ta)
                for tb,Rb,Sb in A[b]:
                    qb=2*(b-1+tb)
                    z.add((ta+tb,Ra+Rb+qa*Sb+qb*Sa,Sa+Sb))
        A[n]=z
        by_t={}
        for t,R,S in z:by_t.setdefault(t,set()).add(R)
        for t in range((n-1)//2+1):
            vals=sorted(by_t[t],reverse=True);e=n-1-2*t
            assert vals[0]==max_value(t,e),(n,t,vals[0],max_value(t,e))
            actual=vals[0]-vals[1] if len(vals)>1 else None
            assert actual==gap(t,e),(n,t,actual,gap(t,e))
        print(n,len(z),sum(len(s) for s in by_t.values()),'PASS',flush=True)
    return A

def inverse_gap(t,e):
    w='T'*(t//2)+'B'*e+'T'*((t+1)//2)
    cand=[]
    for word in (w,w[::-1]):
        mass=[3 if s=='T' else 1 for s in word];x=[0]
        for s in word:x.append(x[-1]+(4 if s=='T' else 6)) # six times distance
        ctr=[(a+b)//2 for a,b in zip(x,x[1:])];n=len(word)
        for i in range(1,n):
            c=sum(mass[:i]);M=sum(mass[i:]);fy=sum(mass[j]*(ctr[j]-x[i]) for j in range(i,n))
            for k in range(i+1,n):
                fx=sum(mass[j]*abs(ctr[j]-x[k]) for j in range(i,n))
                cand.append(Q(2*c*(fy-fx),3))
            for k in range(i+1,n-1):
                if word[k]=='T':
                    fx=sum(mass[j]*abs(ctr[j]-ctr[k]) for j in range(i,n))+2*M
                    cand.append(Q(2*c*(fy-fx),3))
    for a,b in [(t//2,(t+1)//2),((t+1)//2,t//2)]:
        if a:
            for p in range(1,e+1):
                L=3*(a-1);R=e-p+3*b
                cand.append(Q(p*(p*p+9*p-9),3)+Q(4*L*p*(p-1),3)+Q(4*R*p*(p+6),3)+4*L*R*(p+Q(2,3)-Q(2*(p+1),p+3)))
    if e and t>=2:cand.append(Q(28*e*(1 if t%2==0 else 2)))
    if e>=2 and t:cand.append(Q(28*(e+2 if t%2==0 else e-1),3))
    assert all(c>0 for c in cand),(t,e,cand)
    return min(cand,default=None)

if __name__=='__main__':
    import sys
    N=int(sys.argv[1]) if len(sys.argv)>1 else 12
    A=rooted_states(N)
    print('rooted value states:',sum(map(len,A.values())))
    for t in range(13):
        for e in range(31):
            assert inverse_gap(t,e)==gap(t,e),(t,e,inverse_gap(t,e),gap(t,e))
    print('403 inverse-neighbor classes PASS')
