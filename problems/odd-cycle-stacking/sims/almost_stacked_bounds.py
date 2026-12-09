def costs(n,L,R):
    A=2**(n-1)
    topL=n in L;topR=n in R
    k=len(L)+len(R)
    def pull(S):
        if not S:return 0
        j=max(S)
        return 2**(j+1)-2-sum(2**i for i in S if i<j)
    if topL and topR:
        cost=2*A-sum(2**i for i in R if i<n)+sum(2**i for i in range(1,n) if i not in L)
        return [cost+k]*3
    if topL:L,R=R,L
    if n in R and n-1 in L:
        W=sum(2**i for i in L if i<n-1)+sum(2**i for i in R if i<n)
        c=[3*A-W,4*A-3-W,5*A-3-W]
        ans=[None]*3
        for m in c:ans[(m+k)%3]=m+k
        assert all(x is not None for x in ans)
        return ans
    cost=pull(L)+pull(R)-(1 if L and R else 0)
    return [cost+k]*3

if __name__=='__main__':
    count=0
    for n in range(3,10):
        worst=0;exact=0;A=2**(n-1);T=5*A-3
        for mask in range(1<<(2*n)):
            L=[i+1 for i in range(n) if (mask>>i)&1]
            R=[i+1 for i in range(n) if (mask>>(n+i))&1]
            c=costs(n,L,R)
            assert all(c[(T+r)%3]<=T+r for r in range(3)),(n,L,R,c,T)
            worst=max(worst,max(c));exact+=max(c)==T+2
        count+=1<<(2*n)
        print(n,1<<(2*n),worst,exact)
    print('PASS',count,'arm pairs')
