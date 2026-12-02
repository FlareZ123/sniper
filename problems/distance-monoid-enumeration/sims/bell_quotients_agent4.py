"""Independent exhaustive finite diagnostic for the convex quotient theorem."""
from itertools import product

def partitions(n):
    def visit(a, roots):
        if len(a)==n+1:
            yield a
            return
        t=len(a)
        for r in roots:
            yield from visit(a+[r],roots)
        yield from visit(a+[t],roots+[t])
    yield from visit([0],[])

def table(mu):
    n=len(mu)-1
    a=mu+[n+1]
    return [[next(z for z in range(max(x,y),n+1) if a[z+1]>min(x,y))
             for y in range(n+1)] for x in range(n+1)]

def deps(mu):
    n=len(mu)-1
    d=[0]*(n+1)
    for t in range(1,n+1):
        p=next((s for s in range(t-1,0,-1) if mu[s]>mu[t]),0)
        d[t]=(1<<(mu[t]-1)) | ((1<<(p-1)) if p else 0)
    return d

def direct_deps(a):
    n=len(a)-1
    d=[0]*(n+1)
    for x in range(1,n+1):
        for y in range(n+1):
            for t in range(a[x-1][y]+1,a[x][y]+1):
                d[t] |= 1<<(x-1)
    return d

def run(N=7):
    tables=quotients=valid=0
    for n in range(N+1):
        local=[0,0,0]
        for mu in partitions(n):
            a=table(mu); d=deps(mu); actual=direct_deps(a)
            roots=set(mu[1:]); upper=1
            for r in roots:
                upper*=1+2**(mu.count(r)-1)
            cnt=0
            for mask in range(1<<n):
                S=[t for t in range(1,n+1) if mask>>(t-1)&1]
                predicted=all(d[t]&mask==d[t] for t in S)
                truth=all(actual[t]&mask==actual[t] for t in S)
                assert predicted==truth, (mu,S,d,actual)
                local[1]+=1
                if not truth: continue
                local[2]+=1; cnt+=1
                q=[sum(t<=x for t in S) for x in range(n+1)]
                restricted=[0]+[q[mu[t]] for t in S]
                b=table(restricted)
                for x,y in product(range(n+1),repeat=2):
                    assert q[a[x][y]]==b[q[x]][q[y]],(mu,S,x,y)
            assert cnt<=upper
            interval=all(mu[t]==max(mu[1:t+1]) for t in range(1,n+1))
            assert (cnt==upper)==interval,(mu,cnt,upper)
            local[0]+=1
        print(n,*local,flush=True)
        tables+=local[0]; quotients+=local[1]; valid+=local[2]
    print('PASS',tables,quotients,valid,flush=True)

if __name__=='__main__':
    import sys
    run(int(sys.argv[1]) if len(sys.argv)>1 else 7)
