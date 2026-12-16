from itertools import product
from collections import Counter
from math import gcd

# Exact enumeration of a single induced cover; all projective lines are equivalent by GL_n.
# D is preimage of the first coordinate line in T/pT.
def check(p,j,n):
    m=p**j; low=p**(j-1)
    Q=list(product(range(p),repeat=n-1)); qi={q:i for i,q in enumerate(Q)}
    T=list(product(range(m),repeat=n))
    hist=Counter(); groupsize=0
    for g in T:
        shift=g[1:]
        # cocycle u(g)_w = g + rep(w-g) - rep(w), expressed in D.
        lifts=[]; perm=[]
        for w in Q:
            v=tuple((a-b)%p for a,b in zip(w,shift))
            perm.append(qi[v]); lifts.append((g[0],tuple(((b+c-a)//p)%low for a,b,c in zip(w,shift,v))))
        unseen=set(range(len(Q))); cycles=[]
        while unseen:
            a=min(unseen); x=a; orbit=[]
            while x in unseen:
                unseen.remove(x); orbit.append(x); x=perm[x]
            assert x==a and len(orbit) in (1,p)
            cycles.append(orbit)
        counts=[0]*(j+2)
        for bs in product(range(m),repeat=len(Q)):
            norms=[]
            for orbit in cycles:
                a=sum(lifts[x][0] for x in orbit)
                b=sum(bs[x] for x in orbit)+low*(a//m)
                c=tuple(sum(lifts[x][1][k] for x in orbit)%low for k in range(n-1))
                norms.append((len(orbit),a%m,b%m,c))
            for i in range(1,j+2):
                power=p**i
                if any(power*x%m for x in g): continue
                ok=True
                for length,a,b,c in norms:
                    if power%length: ok=False; break
                    e=power//length
                    if e*a%m or (e*b+low*(e*a//m))%m or any(e*x%low for x in c):
                        ok=False; break
                counts[i]+=ok
            assert counts[j+1]>0
        assert counts[j+1]==m**len(Q)
        groupsize+=counts[j+1]
        for i in range(1,j+1):
            eligible=all(p**i*x%m==0 for x in g)
            blocked=(i==j and g[0]%p!=0 and all(x%p==0 for x in g[1:]))
            assert bool(counts[i])==(eligible and not blocked),(p,j,n,g,i,counts)
            if counts[i]:
                c=counts[i]
                while c%p==0: c//=p
                assert c==1
            hist[i]+=bool(counts[i])
    for i in range(1,j): assert hist[i]==p**(i*n)
    assert hist[j]==p**(j*n)-(p-1)*p**((j-1)*n)
    return groupsize,dict(hist)
for p,j,n in [(2,1,2),(2,2,2),(2,3,2),(2,2,3),(3,1,2),(3,2,2)]:
    print(p,j,n,check(p,j,n),flush=True)
print('PASS')
