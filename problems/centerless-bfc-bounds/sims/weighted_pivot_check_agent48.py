"""Exact small-exponent comparison for arbitrary unipotent scalar extensions."""
from fractions import Fraction

def floor_log(p, x):
    n = 0
    while p**(n+1) <= x:
        n += 1
    return n

def shear(q, j):
    return (q-1)*q**(j+j*j//4)

def bound(f,n,b):
    J=f*n+b
    src=max(s*(J-f*s) for s in range(n+1))
    mid=max(f*((n-h)**2//4)+2*b*h for h in range(n-1))
    return min(src,mid)

def main():
    num=0; margin=None; extremal=None
    for J in range(7,27):
        target=max(shear(3,floor_log(3,2**J)),shear(4,J//2))
        for f in range(2,(J-1)//3+1):
            for n in range(3,(J-1)//f+1):
                b=J-f*n
                d=bound(f,n,b)
                original=(2**f-1)*2**(f*n+d)
                assert original<target,(J,f,n,b,d,original,target)
                num+=1
                ratio=Fraction(target,original)
                if margin is None or ratio<margin:
                    margin=ratio; extremal=(J,f,n,b,d,original,target)
    print(f'PASS {num} exact integer comparisons; smallest target/bound ratio {margin} at {extremal}')
if __name__=='__main__':main()
