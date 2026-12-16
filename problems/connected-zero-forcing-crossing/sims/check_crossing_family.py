"""Exact polynomial-in-M proof/replay for subcubic coefficient crossings."""
from math import comb, factorial
from itertools import product

def mul(A,B):
    C=[0]*(len(A)+len(B)-1)
    for i,a in enumerate(A):
        for j,b in enumerate(B):C[i+j]+=a*b
    return tuple(C)

def power(A,k):
    P=(1,)
    for _ in range(k):P=mul(P,A)
    return P

def add(A,B,sgn=1):
    C=list(A)+[0]*max(0,len(B)-len(A))
    for i,b in enumerate(B):C[i]+=sgn*b
    while len(C)>1 and C[-1]==0:C.pop()
    return tuple(C)

def times(A,k):return tuple(k*a for a in A)

def binom_poly(k,a,b):
    """k! * binomial(a*M+b+k,k), as polynomial in M."""
    C=(1,)
    for r in range(1,k+1):C=mul(C,(b+r,a))
    return C

def family(k,delta,signs):
    assert k>=3 and delta>=0 and len(signs)==k-1 and set(signs)<= {-1,1}
    a=tuple(2*k+2*i for i in range(1,k+1));t=tuple(x+1 for x in a[:-1])
    h=[]
    for i,sig in enumerate(signs):
        h.append(sig-sum(h[m]*(t[i]-a[m])**(k-2) for m in range(i)))
    h.append(-sum(h));h=tuple(h)
    b=[t[i]**(k-2)-sum((t[i]-a[m])**(k-2) for m in range(i+1)) for i in range(k-1)]
    if delta:
        EA=mul((1,2),power((1,2,2,2,2),delta))
        EB=mul((1,2),power((1,3,3,2),delta))
        overhead=7*delta+2;pA=k+2+2*delta;pB=k+2+3*delta
    else:
        EA=EB=(1,4,4);overhead=6;pA=pB=k+2
    H=add(EB,EA,-1);hp=sum(i*v for i,v in enumerate(H))
    assert sum(H)==0
    K=abs(hp)*max(map(abs,b))//sum(EB)+1
    hh=tuple(K*x for x in h)
    M=max(2*max(map(abs,hh))+max(len(EA),len(EB))+1,k+1)
    polys=[]
    for i,sig in enumerate(signs):
        for orient in (-1,1): # lower and reflected sample, respectively
            def coeff(E,shifts):
                P=(0,)
                for r,e in enumerate(E):
                    off=orient*r
                    C=binom_poly(k-1,t[i],off)
                    for m in range(i+1):
                        C=add(C,binom_poly(k-1,t[i]-a[m],off-shifts[m]),-1)
                    P=add(P,times(C,e))
                return P
            D=add(coeff(EB,hh),coeff(EA,(0,)*k),-1)
            assert len(D)==k-1
            expected=(k-1)*(sum(EB)*K*sig+orient*hp*b[i])
            assert D[-1]==expected,(k,delta,i,orient,D,expected)
            assert D[-1]*sig>0
            M=max(M,sum(map(abs,D[:-1]))//abs(D[-1])+1)
            polys.append((i,orient,D))
    return a,t,hh,EA,EB,M,overhead,pA,pB,polys

def one_coeff(exps,j):
    if j<0:return 0
    k=len(exps)
    assert j<sum(sorted(exps)[:2]),(exps,j)
    return comb(j+k-1,k-1)-sum(comb(j-x+k-1,k-1) for x in exps if x<=j)

def eval_poly(P,M):
    ans=0
    for a in reversed(P):ans=ans*M+a
    return ans

def check_family(k,delta,signs):
    a,t,h,EA,EB,M,overhead,pA,pB,polys=family(k,delta,signs)
    for L,rem in ((M,0),(M+1,sum(a)-1)):
        A=tuple(L*x+(rem if j==k-1 else 0) for j,x in enumerate(a));B=tuple(x+y for x,y in zip(A,h))
        assert min(A+B)>=2 and sum(A)==sum(B)
        n=sum(A)+overhead;D=sum(A)-k
        assert 2*L*t[-1]<D
        for i,orient,P in polys:
            j=L*t[i]
            z=sum(e*one_coeff(B,j+orient*r) for r,e in enumerate(EB))-sum(e*one_coeff(A,j+orient*r) for r,e in enumerate(EA))
            assert z*signs[i]>0 and z*factorial(k-1)==eval_poly(P,L)
    return M,n,pA,pB

if __name__=='__main__':
    cases=0
    for k in range(3,9):
        for delta in range(5):
            for sig in product((-1,1),repeat=k-1):
                M,n,p,q=check_family(k,delta,sig);cases+=1
        print(k,'complete',cases,flush=True)
    print('PASS',cases,'signed parameter families with exact polynomial bounds')
