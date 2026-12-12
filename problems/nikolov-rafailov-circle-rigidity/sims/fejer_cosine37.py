"""Exact finite coefficient certificate for the scalar cosine lemma (A37).
No numerical Fourier samples or floating-point arithmetic."""
from math import factorial, comb
from fractions import Fraction


def poly_add(a, b):
    return [x+y for x, y in zip(a+[0]*max(0,len(b)-len(a)),
                                b+[0]*max(0,len(a)-len(b)))]


def mul(a, b):
    c = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] += x*y
    return c


def cert(m, c_num, c_den):
    # Multiply the endpoint expansion by c_den*t^(2m+2).
    A = [0]*(2*m+3)
    R = [0]*(2*m+3)
    I = [0]*(2*m+3)
    for j in range(m+1):
        A[2*(m-j)] = c_num*comb(m,j)*factorial(2*j+1)
    # f(1+x)=(-1)^m x^m (2+x)^m (c_den-c_num-c_num*x)
    for l in range(m,2*m+2):
        j = l-m
        a = (c_den-c_num)*comb(m,j)*2**(m-j) if j<=m else 0
        if j>0:
            a -= c_num*comb(m,j-1)*2**(m-j+1)
        e = 2*m+1-l
        i_pow = (-(l+1))%4
        val = (-1)**(m+l)*factorial(l)*a
        if i_pow==0:
            R[e] = val
        if i_pow==1:
            I[e] = val
        if i_pow==2:
            R[e] = -val
        if i_pow==3:
            I[e] = -val
    S = poly_add(poly_add(mul(A,A),[-v for v in mul(R,R)]),
                 [-v for v in mul(I,I)])
    assert all(v==0 for v in S[1::2])
    s = S[::2]
    while len(s)>1 and s[-1]==0:
        s.pop()
    assert len(s)==2*m+1
    T = Fraction(13,3) if m==2 else Fraction(m+2)
    z = T*T
    shifted = [sum(s[j]*comb(j,i)*z**(j-i)
                   for j in range(i,len(s))) for i in range(len(s))]
    assert all(v>0 for v in shifted), (m,c_num,c_den,shifted)
    return len(shifted)


def main():
    count = 0
    cases = 0
    for m in range(2,17):
        for c_num,c_den in [(2,3),(1,1)]:
            count += cert(m,c_num,c_den)
            cases += 1
    assert (cases,count)==(30,570)
    assert (5*2**17*factorial(17))**4 < 2**4*19**63
    print("PASS: 30 endpoint cases, 570 positive translated coefficients,"
          " all odd coefficients vanish, and m=17 base inequality")


if __name__=="__main__":
    main()
