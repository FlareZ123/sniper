"""Exact rational constants and finite sanity checks for linear-even-agent53.md."""
from fractions import Fraction as F
q=4
T=F(64,45)
assert F(1,1)/((1-F(1,q*q))*(1-F(1,q)))==T
assert (1-F(1,q**6))*(1-F(6,q**15)-F(4,q**13)-F(2,q**32))>F(998,1000)
assert F(2,q**4)+F(2,q**19)+F(2,q**32)<F(1,100)
C=T*((1+F(2,q**19))/6+F(2,q**6))+F(2,q**8)+F(2,3*q**6)+F(1,q**3)+F(8,q**5)
assert C<F(27,100)
assert F(229,1000)*2*T<1
lo=F(99,100)-T+F(229,1000)*T*T
assert lo==F(31367,1012500)>0

# Sanity checks of the general formulas; not the proof.
for q in range(4,21):
    for b in range(8,21,2):
        Q=q**(3*b-5)
        P=(q**b-1)//(q*q-1)
        A=(q**(b-2)-1)*(q**(b-2)-q*q)
        h1=q*q*A//(q-1)
        n=P*h1
        T0=P*(q**(2*b-2)-1)//(q-1)
        l=Q-q*q-(q+1)*q**3
        P3=q**4+q*q+1
        A3=(q**4-1)*(q**4-q*q)
        gamma=F(1,P)+F((P3-1)*A3,P*A)+F((P-P3)*(q*q-1)*q**4,P*A)
        I=gamma*n*n/2
        h2=q**4*(q+1)*(q**(b-4)-1)//(q*q-1)
        C=q*q*h2+(q+1)*q**4
        P4=(q**4-1)//(q-1)
        hPi=(q*q+q+1)*P4
        H4=((q**8-1)//(q*q-1))*((q**6-1)//(q-1))
        J=I/3+F(n*h1*P4+n*C*hPi,2)
        t=F(n,Q)
        S1=F(T0*(Q+1)+P,Q**2)
        S2=F(n*(n-h1)*(l*l-2*P*Q-P),2*Q**4)
        S3=(F((Q+2)*n*(n-1)*(n-2),6*Q)+I*(n-2)+F(n*(n-1)*H4,2))/Q**3+J/Q**2
        assert 1<=t<=T
        assert gamma<=F(4,q**6)
        assert S1<t+F(1,100)
        assert S2>F(499,1000)*t*t
        assert S3<F(27,100)*t*t
        assert 1-S1+S2-S3>0
print("PASS: exact uniform constants; 119 finite formula sanity checks")
