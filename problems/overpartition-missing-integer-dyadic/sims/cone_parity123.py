from math import isqrt

def countH(n):
    total=0
    for scale in (1,2):
        for u in range(1,isqrt((n-1)//scale)+1):
            x=n-scale*u*u
            for c in range(1,isqrt(2*x-1)+1,2):
                total += x%c==0
    return total

def rhs(n):
    T=R=0
    for c in range(1,isqrt(2*n-1)+1,2):
        if n%c==0:
            T+=1
            R+=c%8 in (3,5)
    return (R+(n%4 in (1,2))*T+(n%2 and isqrt(n)**2==n))%2

def B(N):
    out=0
    for u in range(1,isqrt(N-1)+1,2):
        n=N-u*u
        for a in range(1,isqrt(n)+1,2):
            if n%a:
                continue
            b=n//a
            for v in (u,-u):
                out += 0<2*v+a<2*b
                if a!=b:
                    out += 0<2*v+b<2*a
    return out

def genB(limit):
    a=[0]*(limit+1)
    for i in range(1,isqrt(limit//2)+1):
        for j in range(isqrt(limit//2)+1):
            for delta in (1,3):
                base=2*i*i+2*j*j+delta*j
                d=4*i-delta
                for n in range(base,limit+1,d):
                    a[n]+=1
    return a

if __name__=="__main__":
    for n in range(1,3001):
        assert countH(n)%2==rhs(n),(n,countH(n),rhs(n))
    print("all-N H parity PASS 1..3000")
    b=genB(5000)
    for n in range(1,5001):
        assert b[n]==B(2*n),(n,b[n],B(2*n))
    print("B generating formula exact counts PASS 1..5000")
