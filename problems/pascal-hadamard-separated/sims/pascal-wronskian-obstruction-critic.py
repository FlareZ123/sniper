"""Exact continuous order-14 obstruction; no numerical approximations."""
from math import comb, lcm

def det(a):
    p, sign, n = 1, 1, len(a)
    for k in range(n-1):
        if not a[k][k]:
            t = next((i for i in range(k+1,n) if a[i][k]), None)
            if t is None:
                return 0
            a[t], a[k] = a[k], a[t]
            sign = -sign
        q = a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                z, rem = divmod(a[i][j]*q-a[i][k]*a[k][j], p)
                if rem:
                    raise ArithmeticError("nonexact Bareiss division")
                a[i][j] = z
        p = q
    return sign*a[-1][-1]

def witness(k=14,x=14,p=11,q=10):
    L = lcm(*range(x-k+2,x+1))
    B, A, f = [1]+[0]*(k-1), [], [1]
    for h in range(1,k):
        f.append(f[-1]*(p-q*(h-1)))
    for j in range(1,k):
        v = L//(x-j+1)
        a = [f[h]*v**h for h in range(k)]
        B = [sum(comb(i,h)*B[i-h]*a[h] for h in range(i+1))
             for i in range(k)]
        A.append(B[1:])
    return L, det(A)

if __name__ == "__main__":
    L,z = witness()
    if not (L==360360 and z<0 and len(str(-z))==568
            and -((-z)%1000000007)==-929256039):
        raise ArithmeticError("witness mismatch")
    print("PASS",L,len(str(-z)),-((-z)%1000000007))
