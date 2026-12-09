#!/usr/bin/env python3
"""Exact rank-three/four Hankel obstruction correction and uniform sign certificate.

No numerical arithmetic. Kronecker encoding uses provable degree and L1 bounds;
all coefficients are decoded as balanced base-B digits.
"""
from itertools import permutations
from math import prod

def det4(m):
    return sum((-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))
               *prod(m[i+p[i]] for i in range(4)) for p in permutations(range(4)))

def coeffs(q,E,D):
    a,b=[1],[1,E-1,1]
    if D==0:return a
    for d in range(2,D+1):
        c=[0]*(2*d+1)
        for i,x in enumerate(b):
            c[i]+=x;c[i+1]+=(E-1)*q**(d-1)*x;c[i+2]+=x
        for i,x in enumerate(a):c[i+2]+=(q**(d-1)-1)*(1+E*q**(d-2))*x
        a,b=b,c
    return b

def gsmall(q,n,k):
    a=[1]
    for i in range(1,n+1):
        a=[(a[j] if j<len(a) else 0)+(q**(i-j)*a[j-1] if j else 0) for j in range(i+1)]
    return a[k]

def scaled(q,E,v):
    # C = q^10 product [1]...[6]; C times m_i, i=0..6.
    a=[sum(q**j for j in range(i)) for i in range(7)]
    C=q**10*prod(a[1:]);G=[C]
    for j in range(1,7):
        G.append(q**(10-(j-1)*(j-2)//2)*prod(a[j+1:])*(1+q*v)*prod(v-a[l-1] for l in range(1,j)))
    F=[1,E-1]
    for t in range(1,6):F.append((E-1)*q**t*F[t]+E*q**(t-1)*(q**t-1)*F[t-1])
    return [sum(G[i-b]*gsmall(q,i-b,b)*F[i-2*b] for b in range(i//2+1)) for i in range(7)]

def spanbound(m):
    return sum(prod(m[i+p[i]] for i in range(4)) for p in permutations(range(4)))

def decode(number,bits):
    # Bound |each coefficient| < 2^(bits-1). Every balanced digit is unique.
    # Read fixed-width blocks once, avoiding repeated giant integer shifts.
    B=1<<bits; size=bits//8
    negative=number<0;n=abs(number)
    raw=n.to_bytes(max(size,((n.bit_length()+bits-1)//bits)*size),'little')
    carry=0;out=[]
    for k in range(0,len(raw),size):
        d=int.from_bytes(raw[k:k+size],'little')+carry
        carry=int(d>=B//2)
        out.append((-1 if negative else 1)*(d-carry*B))
    if carry:out.append(-1 if negative else 1)
    return out

def certificate(q0,E0,D0,tail):
    # Tail assumes D>=D0>=6. v=[D-1]_q = [D0-1]_q + w, w>=0.
    # For q= q0+u and E=E0+s the individual m_i (or C*m_i) have
    # nonnegative coefficients: q^j-1, E-1, v-[l-1]_q etc. do.
    f=(lambda q,E,w:scaled(q,E,sum(q**j for j in range(D0-1))+w)) if tail else (lambda q,E,w:coeffs(q,E,D0)[:7])
    bound=spanbound(f(q0+1,E0+1,1));bits=((bound.bit_length()+2+7)//8)*8
    # For tail, deg_q(C*m_i) <= 25 + max_j(1+(D0-2)*j-(j-1)^2)+15+9.
    # Here D0=6; 100 per entry is conservative. For finite D<=5 smaller.
    Q=401; S=13
    assert D0<=6
    q=q0+(1<<bits);E=E0+(1<<(bits*Q));w=1<<(bits*Q*S) if tail else 0
    data=f(q,E,w); h=det4(data); ds=decode(h,bits)
    assert all(abs(d)<=bound for d in ds)
    terms=[((i%Q,(i//Q)%S,i//(Q*S)),d) for i,d in enumerate(ds) if d]
    assert all(a< Q and b<=12 and c<=12 for (a,b,c),d in terms)
    neg=[(m,d) for m,d in terms if d<0]
    print('certificate',q0,E0,D0,'tail',tail,'bits',bits,'terms',len(terms),'negative',len(neg),'constant',ds[0],flush=True)
    if neg:print('negative sample',neg[:20],flush=True)
    return terms

def check_all():
    from fractions import Fraction as Q
    # Cross-check Gaussian coefficients against independent literal recurrence.
    count=0
    for q in range(2,7):
        for E in range(2,7):
            for D in range(3,10):
                v=sum(q**j for j in range(D-1))
                C=q**10*prod(sum(q**j for j in range(i)) for i in range(1,7))
                assert scaled(q,E,v)==[C*x for x in coeffs(q,E,D)[:7]]
                count+=1
    print(count,'Gaussian/recurrence crosschecks')
    # The shifted small-rank coefficients have precisely the stated negative prefix.
    # Each coefficient as a polynomial of s is strictly increasing whenever its
    # constant is negative. Disjoint ordered root brackets give the single sign change.
    cases={3:[(Q(1,20),Q(1,10)),(Q(1,50),Q(1,20)),(Q(0),Q(1,100))],
           4:[(Q(1,50),Q(1,20)),(Q(1,100),Q(1,50))],
           5:[(Q(1,100),Q(1,50))]}
    for D,brackets in cases.items():
        terms=certificate(2,2,D,False)
        neg={m for m,c in terms if c<0}
        assert neg=={(i,0,0) for i in range(len(brackets))}
        def cu(i,s): return sum(c*s**b for (a,b,_),c in terms if a==i)
        for i,(lo,hi) in enumerate(brackets):
            assert cu(i,lo)<0<cu(i,hi)
            assert any(a==i and b>0 and c>0 for (a,b,_),c in terms)
        assert all(brackets[i+1][1]<=brackets[i][0] for i in range(len(brackets)-1))
        assert any(a>=len(brackets) and b==0 and c>0 for (a,b,_),c in terms)
        assert any(a==0 and b==1 and c>0 for (a,b,_),c in terms)
        assert det4(coeffs(3,2,D))>0
        assert det4(coeffs(2,3,D))>0
        assert det4(coeffs(2,2,D))<0
    terms=certificate(2,2,6,True)
    assert len(terms)==21125 and all(c>0 for _,c in terms)
    assert terms[0][0]==(0,0,0) and terms[0][1]>0
    print('PASS: all D>=6 and all real q,E>=2; exact small-rank sign boundaries')

if __name__=='__main__':
    check_all()
