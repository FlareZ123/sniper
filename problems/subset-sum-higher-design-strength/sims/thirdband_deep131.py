"""Finite remainders for zero projected active deletion direction, third band."""
from math import gcd,isqrt
from itertools import product

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def pfree(D,p):
    n=D
    for q in range(3,p,2):
        if prime(q):
            while n%q==0:n//=q
    return n==1

def up(p,k,D,J,l,a):
    z=0
    for i in range(a,k+1,p):
        j=(J-i*l)%D
        if j<=k-i:z+=1+(k-i-j)//D
    return z

def singular(p,k,D,J,T,l):
    v=[0]*p
    for s in range(1,1+k//p):
        i=s*p
        for j in range((J-i*l)%D,k-i+1,D):v[(T-j)*pow(s,-1,p)%p]+=1
    return v

def unit(p,k,D,J,T,l):
    v=[0]*p
    for i in range(1,k+1):
        if i%p:
            for j in range((J-i*l)%D,k-i+1,D):v[(T-j)*pow(i,-1,p)%p]+=1
    return v

def main():
    profiles=0;bad=[]
    for p in range(5,37,2):
        if not prime(p):continue
        for r in range(1,p+1):
            k=3*p+r
            for D in range(3,k+1,2):
                if not pfree(D,p) or D%3==0 and r%3!=2:continue
                for J in range(D):
                    if D%3==0 and J%3!=1:continue
                    profiles+=1
                    if all(up(p,k,D,J,l,a)%p==0 for l in range(2,D) for a in range(1,p)):bad.append((p,k,D,J))
    print('nonzero projected target:',profiles,'survivors:',len(bad),bad[:30],flush=True)
    assert not bad
    profiles=surv=0;bad=[]
    for p in range(5,41,2):
        if not prime(p):continue
        for r in range(1,p+1):
            k=3*p+r
            for D in range(3,k+1,2):
                if not pfree(D,p) or D%3==0 and r%3!=2:continue
                for J,T in product(range(D),range(p)):
                    if D%3==0 and J%3!=1:continue
                    profiles+=1
                    if any(len(set(singular(p,k,D,J,T,l)[1:]))!=1 for l in range(D)):continue
                    surv+=1
                    if any(len(set(unit(p,k,D,J,T,l)))!=1 for l in range(2,D)):continue
                    if len(set(unit(p,k,D,J,T,0)[1:]))!=1:continue
                    if len(set(unit(p,k,D,J,T,1)[:1]+unit(p,k,D,J,T,1)[2:]))!=1:continue
                    bad.append((p,k,D,J,T))
    print('deep cyclic p^2:',profiles,'singular survivors:',surv,'final:',len(bad),bad[:100],flush=True)
    assert not bad

if __name__=='__main__':main()
