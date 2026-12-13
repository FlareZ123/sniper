"""Numerical corroboration of Airy Wronskian Nicholson formula at u=0.
Requires mpmath; not a certificate and not used by the analytic proof.
"""
import mpmath as mp
from math import factorial, prod
mp.mp.dps = 60
N = 10
p = [mp.pi**(-mp.mpf('1.5')) * 12**((mp.mpf(i)+mp.mpf('.5'))/3)
     * mp.gamma((mp.mpf(i)+mp.mpf('.5'))/3)/3 for i in range(N)]
M = mp.matrix(N)
# t=T(1-v)/2, s=T(1+v)/2, v=sin(theta).
# Integrate the radial gamma factor exactly at u=0.
for i in range(N):
    for j in range(i+1, N):
        a = mp.mpf(i+j+1)/3
        M[i,j] = (mp.pi**-3 * mp.gamma(a)*48**a/(3*2**(i+j)) *
                  mp.quad(lambda th: (1-mp.sin(th))**i * (1+mp.sin(th))**j *
                          mp.sin(th)/(1+3*mp.sin(th)**2)**a,
                          [-mp.pi/2, 0, mp.pi/2]))
        M[j,i] = -M[i,j]

def pf(A):
    A = mp.matrix(A)
    m = A.rows
    s = mp.mpf(1)
    for i in range(0,m,2):
        k = max(range(i+1,m), key=lambda j: abs(A[i,j]))
        if k != i+1:
            for j in range(m): A[j,k],A[j,i+1] = A[j,i+1],A[j,k]
            for j in range(m): A[k,j],A[i+1,j] = A[i+1,j],A[k,j]
            s = -s
        a = A[i,i+1]
        s *= a
        for j in range(i+2,m):
            for k in range(j+1,m):
                A[j,k] -= (A[i,j]*A[i+1,k]-A[i,k]*A[i+1,j])/a
                A[k,j] = -A[j,k]
    return s

f = [mp.airyai(0)+1j*mp.airybi(0),mp.airyai(0,1)+1j*mp.airybi(0,1),mp.mpc(0)]
for i in range(3,2*N-1): f.append((i-2)*f[i-3])
for n in range(1,N+1):
    tau = abs(mp.det(mp.matrix([[f[i+j] for j in range(n)] for i in range(n)])))**2
    if n%2 == 0:
        A = M[:n,:n]
    else:
        A = mp.matrix(n+1)
        A[:n,:n] = M[:n,:n]
        for i in range(n): A[i,n], A[n,i] = p[i], -p[i]
    expected = prod(factorial(i) for i in range(n)) * pf(A)
    rel = abs(tau/expected-1)
    assert rel < mp.mpf('1e-35'), (n, rel)
    print(n, 'relative residual', mp.nstr(rel,5))
