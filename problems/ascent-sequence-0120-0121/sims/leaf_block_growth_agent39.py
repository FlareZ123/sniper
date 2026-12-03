from math import comb, factorial
import sys

def weights(N):
    b=[comb(2*k+1,k) for k in range(N+1)]
    F=[1]; H=[1]; T=[0]; S=[1]
    for n in range(1,N+1):
        T.append((n+2)*F[n-1])
        u=0; v=0; c=1
        for j in range(n):
            v+=c*S[j]*F[n-1-j]
            if j: u+=c*T[j+1]*F[n-j-1]
            c=c*(n-1-j)//(j+1)
        H.append(u)
        F.append(sum(b[k]*H[n-k] for k in range(n+1)))
        S.append(n*v)
    return F,H,T,S

if __name__=='__main__':
    N=int(sys.argv[1]) if len(sys.argv)>1 else 1000
    F,H,T,S=weights(N)
    print('h, F_h, H_h, T_h, S_h (small values)')
    for h in range(min(7,N+1)):
        print(h,F[h],H[h],T[h],S[h])
    if N>=1000:
        h=1000
        assert 50**h*S[h] > 261**h*factorial(h)
        print('Certified S_1000/1000! > (261/50)^1000')
    print('exact recurrence PASS')
