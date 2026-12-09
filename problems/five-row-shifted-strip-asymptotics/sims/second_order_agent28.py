from fractions import Fraction as Q
from itertools import combinations
from math import comb, factorial, prod

def rect(m,n):
    return factorial(m*n)*prod(factorial(i) for i in range(m))//prod(factorial(n+i) for i in range(m))

def shifted(m,n):
    states={(0,)*m:1}
    for _ in range(m*n):
        nxt={}
        for a,v in states.items():
            for i,b in enumerate(a):
                if b==n or (i and a[i-1] < min(n,b+2)):
                    continue
                z=a[:i]+(b+1,)+a[i+1:]
                nxt[z]=nxt.get(z,0)+v
        states=nxt
    return states[(n,)*m]

def moment_formula(m,n,K):
    M=m*(m-1)//2; J=m*(m-1)*(2*m-1)//6; L=m*n-2*M
    delta=Q(2*K-m*n,2)
    C0=Q(n*m*m-2*J,4)
    C2=m*n*n-n*(4*M+m*m)+6*J
    return C0+C2*(delta*delta-Q(L,4))/(L*(L-1))

def check_small():
    cases=0
    for m in range(2,7):
        M=m*(m-1)//2
        for n in range(m+1, m+9):
            w=n-m+1
            for K in range(M,m*n-M+1):
                weights=[]; moments=[]
                for a in combinations(range(n+1),m):
                    if sum(a)!=K: continue
                    W=prod(comb(n,x) for x in a)*prod((a[j]-a[i])**2 for i in range(m) for j in range(i+1,m))
                    weights.append(W)
                    moments.append(W*sum(Q(2*x-n,2)**2 for x in a))
                Z=sum(weights)
                assert Z==Q(factorial(n)**m*rect(m,w),factorial(K-M)*factorial(m*n-K-M))
                assert sum(moments)/Z==moment_formula(m,n,K),(m,n,K)
                cases+=1
    print('Exact normalizer and second moment:',cases,'cases')

def check_asymptotic():
    print('m n scaled first-order residual scaled second-order residual predicted c2')
    for m, ns in [(2,[10,20,50,100]),(3,[10,20,40,80]),(4,[12,24,36,48]),(5,[10,15,20,25])]:
        c1=Q(m*(m*m-1),4); c2=Q(m*m*(m*m-1)*(m*m-2),32)
        for n in ns:
            r=Q(shifted(m,n)*2**(m*(m-1)),rect(m,n))
            print(m,n,float(n*(r-1)),float(n*n*(r-1-c1/n)),float(c2))
    for n in range(2,8):
        assert shifted(2,n)==comb(2*n-2,n-1)//n
    assert [shifted(5,n) for n in range(2,7)]==[1,16,985,141696,36372976]

if __name__=='__main__':
    check_small(); check_asymptotic()
