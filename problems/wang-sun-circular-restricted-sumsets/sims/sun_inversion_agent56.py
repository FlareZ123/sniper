"""Independent literal dynamic programming for alternating and scalar-weight cycles."""
from itertools import combinations

def cycle(A, n, p=None, q=-1):
    out=set()
    for a in A:
        dp={a:{a}}
        w=1
        for i in range(1,n):
            w=w*q if p is None else w*q%p
            nd={}
            for b in A:
                s={x+w*b for c,S in dp.items() if c!=b for x in S}
                nd[b]=s if p is None else {x%p for x in s}
            dp=nd
        out.update(x for b,S in dp.items() if b!=a for x in S)
    return out

def ap(k,n):
    m=n//2
    if n==2:return set(range(1-k,k))-{0}
    if n%2==0:
        s=set(range(-m*(k-1),m*(k-1)+1))
        return s-{-1,1} if k==3 and m==2 else s
    if k==3 and m==1:return {-1,1,3}
    return set(range(1-m*(k-1),(m+1)*(k-1)))

def chain(k,n):
    m=n//2
    if n%2==0:
        a=[0,k-1]*m
    else:
        a=[0,k-1]*m+[1]
    states=[tuple(a)]
    def setat(i,x):
        a[i]=x
        assert all(a[j]!=a[(j+1)%n] for j in range(n))
        states.append(tuple(a))
    if n%2==0:
        for i in range(0,n,2):
            for x in range(1,k-1):setat(i,x)
        for i in range(1,n,2):setat(i,k-3)
        for i in range(0,n,2):setat(i,k-1)
        for i in range(1,n,2):
            for x in range(k-4,-1,-1):setat(i,x)
        assert len(states)==m*(2*k-3)+1
    elif k==3:
        for i in range(2,n-1,2):setat(i,1)
        for i in range(3,n,2):setat(i,0)
        assert len(states)==2*m-1
    else:
        for x in range(2,k-1):setat(n-1,x)
        for i in range(0,n-1,2):
            for x in range(1,k-2):setat(i,x)
        for i in range(1,n,2):setat(i,k-4)
        setat(n-1,k-1)
        for i in range(0,n-1,2):setat(i,k-2)
        for i in range(2,n-1,2):setat(i,k-1)
        for i in range(1,n,2):
            for x in range(k-5,-1,-1):setat(i,x)
        assert len(states)==n*(k-2)
    for u,v in zip(states,states[1:]):
        assert sum((-1)**i*(y-x) for i,(x,y) in enumerate(zip(u,v)))>0
    return states

def bitcycle(p,q,A,n):
    k=len(A); mask=(1<<p)-1
    S=0
    for a in range(k):
        dp=[0]*k; dp[a]=1<<A[a]
        w=1
        for i in range(1,n):
            w=w*q%p
            nd=[0]*k
            for j in range(k):
                b=0
                for l in range(k):
                    if l!=j:b|=dp[l]
                shift=w*A[j]%p
                nd[j]=((b<<shift)|(b>>(p-shift)))&mask if shift else b
            dp=nd
        for j in range(k):
            if j!=a:S|=dp[j]
        if S==mask:break
    return S

def reps(p,k):
    for tail in combinations(range(2,p),k-2):
        A=(0,1)+tail
        canonical=min(tuple(sorted((x-u)*pow(v-u,-1,p)%p for x in A)) for u in A for v in A if u!=v)
        if A==canonical:yield A

if __name__=='__main__':
    for k in range(3,13):
        for n in range(2,17):
            assert cycle(range(k),n)==ap(k,n),(k,n)
            chain(k,n)
    print("150 exact integer AP spectra and strict chain schedules passed")
    for p in (3,5,7,11,13,17,19):
        for k in range(2,p+1):
            S=cycle(range(k),2,p)
            assert len(S)==min(p-1,2*k-2)
            assert (len(S)<min(p,2*k-3))==(k>=(p+3)//2)
        checked=0
        for k in range(3,min(p,8)+1):
            for A in reps(p,k):
                for q in range(1,p):
                    for n in range(3,10):
                        target=min(p,n*(k-2)+(1 if n%2==0 else -2))
                        S=bitcycle(p,q,A,n)
                        assert S.bit_count()>=target,(p,k,q,A,n)
                        if p<=7:
                            assert S==sum(1<<x for x in cycle(A,n,p,q))
                        checked+=1
        print("p",p,"weighted cycles checked",checked,flush=True)
