"""Exact checks for gap-free shifted quotient family (stdlib only)."""

def check(p,k,r):
    e=2*p-1
    x=e*(k*p+1)
    y=e*(k*p+p+1)
    z=e*p*p
    m=e*(k*p*(p-1)-1)
    d=e*k*p-1
    old=[p,x,y,z]
    support=old+[d]
    assert len(set(support))==5 and m>=max(support)
    ds=old*r+[d]
    ns=[m+t for t in ds]
    # Cyclotomic multiplicity criterion (every factor is monic up to sign).
    for t in range(1,max(ds)+1):
        assert sum(u%t==0 for u in ns)>=sum(u%t==0 for u in ds)
    reachable=[True]+[False]*max(ns)
    for t in support:
        for j in range(t,len(reachable)):
            reachable[j] |= reachable[j-t]
    assert all(reachable[u] for u in ns)
    # Formal series; polynomiality was established separately.
    degree=m*len(ds)
    T=m+p
    limit=degree if (p,k,r)==(3,2,2) else T
    a=[1]+[0]*limit
    for t in ds:
        for j in range(t,limit+1):
            a[j]+=a[j-t]
    for u in ns:
        for j in range(limit,u-1,-1):
            a[j]-=a[j-u]
    assert a[T]==1-r
    if (p,k,r)==(3,2,2):
        neg=[(j,c) for j,c in enumerate(a) if c<0]
        assert neg==[(58,-1),(61,-2),(64,-1),(431,-1),(434,-2),(437,-1)]
        assert a[-1]==1 and a==a[::-1]
        print('degree',degree,'negative coefficients',neg)
    return True

if __name__=='__main__':
    total=0
    for p in range(3,16):
        for k in range(2,7):
            for r in range(2,5):
                assert check(p,k,r)
                total+=1
    print('PASS:',total,'exact instances')
