from math import factorial
import sys

def ceildiv(a,b):return (a+b-1)//b
def rootceil(x,d):
    lo,hi=0,1
    while hi**d<x:hi*=2
    while lo+1<hi:
        m=(lo+hi)//2
        if m**d<x:lo=m
        else:hi=m
    return hi

def K0(s):
    # l<k^2/D once k >= (D+1) 2^ceil(100(D+1)/69), k>=D.
    return min(max((D+1)*2**ceildiv(100*(D+1),69),(2*s+2)*(2*s+3),ceildiv(2*factorial(2*s+2),factorial(s)*D**(s+1))) for D in range(2,13))

def cuts(s,m):
    d=m-s
    A=2*factorial(m)//factorial(s)
    common=max(m*(m+1),100*(3*s+2))
    low=max(m*(m+1),rootceil(A*(d+1)**(s+1),d))
    # RS: l>=6k, exponent (780(m+1)-247(s+1))/300, log2>69/100
    rs=max(common,rootceil(A*6**(s+1),d),rootceil(A*2**ceildiv(780*(m+1)-247*(s+1),207),d))
    # Dusart: l>=4k, exponent (630(m+1)-197(s+1))/300
    du=max(common,32768,rootceil(A*4**(s+1),d),rootceil(A*2**ceildiv(630*(m+1)-197*(s+1),207),d))
    high=min(rs,du)
    return low,high,max(K0(s),low,high)

if __name__=='__main__':
    n=int(sys.argv[1]) if len(sys.argv)>1 else 10
    for s in range(1,n+1):
        print(s,K0(s),*(cuts(s,m)[2] for m in range(s+1,2*s+2)))
