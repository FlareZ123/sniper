from heapq import heapify, heapreplace

def corner(n, T):
    q, r = divmod(T-1, n)
    return T-n+1+q*q*n+(2*q+1)*r

def predicted(n, T, S):
    q, r = divmod(T-1, n)
    x = sorted(T-abs(i-S) for i in range(n))
    i = r if q%2 == 0 else n-1 if r == 0 else n-r
    return corner(n,T)+x[i]-(T-n+1+i)

def best(n,T):
    q,r=divmod(T-1,n)
    return corner(n,T)+((n-r-1)//2 if q%2==0 else max(0,(r-1)//2))

def direct(n,T,S):
    a=[T-abs(i-S) for i in range(n)]
    heapify(a)
    for w in range(2*T-3,0,-2):
        heapreplace(a,a[0]+w)
    return a[0]

def upper(n,t):
    return (t*t+(n-2)*t+1)//n

if __name__ == "__main__":
    cases=0
    for n in range(2,70):
        for T in range(n,5*n+1):
            for S in (0,n//2,n-1):
                g=predicted(n,T,S)
                assert g==direct(n,T,S)
                assert g<=best(n,T)
                if S==n//2: assert g==best(n,T)
                cases+=1
            assert best(n,T+(2*n+11)//9)>=upper(n,T)
    assert cases==29172
    print(cases,"direct heap comparisons; all best additive bounds checked")
    cases=0
    for n in range(2,301):
        for t in range(n,5*n+1):
            assert corner(n,t+(n+3)//4)>=upper(n,t)
            cases+=1
    assert cases==180895
    print(cases,"corner additive inequalities checked")
