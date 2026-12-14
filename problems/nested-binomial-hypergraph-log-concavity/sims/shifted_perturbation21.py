#!/usr/bin/env python3
"""Exact finite three-edge checks and independent perturbation diagnostics."""
from math import comb, factorial

def h(t,d):
    E=t*(d-1)
    p=[comb(comb(n+t,t)+(d-1 if t%2 else 0),d) for n in range(E+1)]
    return [sum((-1)**i*comb(t*d+1,i)*p[k-i] for i in range(k+1))
            for k in range(E+1)]

def q_recur(t,d):
    q=[1]
    for l in range(2,d+1):
        E=t*(l-1)
        z=[0]*(E+1)
        for i,v in enumerate(q):
            for j in range(t+1):
                k=i+j
                ker=comb(i+t,t-j)*comb(E-i,j)
                b=comb(t,j)
                assert ker>=b
                if l>=3 and t>=4:
                    if k in (1,E-1): assert ker >= (t+1)*b
                    if 2<=k<=E-2: assert 2*ker >= (t+1)*(t+2)*b
                z[k]+=v*ker
        q=z
    return q

def q_literal(t,d):
    E=t*(d-1)
    p=[comb(n+t,t)**d for n in range(E+1)]
    return [sum((-1)**i*comb(t*d+1,i)*p[k-i] for i in range(k+1))
            for k in range(E+1)]

def lc(a,k):
    return a[k]**2>=a[k-1]*a[k+1]

def main():
    cases=0
    for t in range(2,20):
        a=h(t,3); E=2*t
        assert a[-1]==0 and a[0]==t%2
        assert all(x>0 for x in a[1:-1])
        assert all(lc(a,k) for k in range(1,E))
        cases+=1
    print("PASS exact d=3 finite cases t=2..19:",cases)
    cases=0; inequalities=0
    for t in range(4,21):
        for d in range(3,8):
            E=t*(d-1); C=factorial(d)-1
            q=q_recur(t,d)
            assert q==q_literal(t,d) and q==q[::-1] and q[0]==q[-1]==1
            a=h(t,d)
            assert a[0]==t%2 and a[-1]==0
            for k in range(1,E):
                if k in (1,E-1): assert abs(factorial(d)*a[k]-q[k])*(t+1)<=C*q[k]
                else: assert abs(factorial(d)*a[k]-q[k])*(t+1)*(t+2)<=2*C*q[k]
                assert q[k]**2*k*(E-k)>=q[k-1]*q[k+1]*(k+1)*(E-k+1)
                inequalities+=1
            cases+=1
    print("PASS independent Q recurrence/literal and perturbation comparisons:",cases,inequalities)
    for t in (20,21,32,49,60,100):
        a=h(t,3); assert all(lc(a,k) for k in range(1,len(a)-1))
    print("PASS six infinite-region d=3 diagnostics (not proof)")

if __name__=="__main__":
    main()
