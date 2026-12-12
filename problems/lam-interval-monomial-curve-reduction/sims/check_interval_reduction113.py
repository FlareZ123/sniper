"""Exact bitset reduction test and Apéry formula; standard Python only."""
from math import gcd
import argparse

def formula(d,a,b):
    w=b-a
    r=(a-1+w-1)//w
    J=min(a//gcd(a,d)-1,(a*r+a-1)//d)
    maxap=max(min(j*d+((t-j*d)%a)+a*((((t-j*d)%a)+w-1)//w)
                  for j in range(J+1)) for t in range(a))
    F=maxap-a
    return (F+d+b-1)//b

def literal(d,a,b):
    S=1
    k=0
    while True:
        T=S|(S<<d)
        N=T
        for z in range(a,b+1):
            N|=S<<z
        if N==T:
            return k
        S=N
        k+=1

def proposed(d,a,b):
    w=b-a
    r=(a-1+w-1)//w
    return (r*a+d-1+b-1)//b

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--max-d",type=int,default=100)
    args=parser.parse_args()
    count=bad=0
    max_excess=-1
    extremum=None
    for d in range(5,args.max_d+1):
        for a in range(2,d-2):
            for b in range(a+1,d-1):
                f=formula(d,a,b)
                v=literal(d,a,b)
                p=proposed(d,a,b)
                assert f==v,(d,a,b,f,v)
                assert p>=v,(d,a,b,p,v)
                count+=1
                bad+=(p!=v)
                if p-v>max_excess:
                    max_excess=p-v
                    extremum=(d,a,b,v,p)
    print("triples",count,"counterexamples",bad,"max excess",max_excess,"extremum",extremum)
    assert literal(11,4,5)==4 and proposed(11,4,5)==5
    for m in range(2,31):
        a=m*m; b=a+1; d=2*a+m
        assert formula(d,a,b)==3*m-1
        assert proposed(d,a,b)==m*m+1

if __name__=="__main__":
    main()
