"""Exact small diagnostics for the support and finite-run sandwich theorems.
No computation is a proof premise. Python 3, no dependencies."""
from collections import Counter

def mul(a,b):
    n=len(a)
    return [sum(a[j]*b[i-j] for j in range(i+1)) for i in range(n)]
def add(a,b): return [x+y for x,y in zip(a,b)]
def shift(a): return [0]+a[:-1]
def inv_1_minus(a):
    assert a[0]==0
    b=[1]
    for i in range(1,len(a)):
        b.append(sum(a[j]*b[i-j] for j in range(1,i+1)))
    return b

def balanced(r,m,N):
    one=[1]+[0]*N
    E=[one[:] for _ in range(r+1)]
    H=one[:]
    for _ in range(m):
        K=inv_1_minus(shift(E[r-1]))
        H=mul(H,K)
        y=mul(shift(E[r]),K)
        E=[E[0]]+[add(E[k],mul(y,E[k-1])) for k in range(1,r+1)]
    return H

def enumerate_all(n,r):
    out=Counter(); profiles=set()
    def walk(w,c,a):
        if len(w)==n:
            out[n-a]+=1
            ds=[0]*(r+1)
            for k in range(a+2):
                ds[r-c.get(k,0)]+=1
            profiles.add(tuple(ds[1:]))
            return
        for x in range(a+2):
            if c.get(x,0)<r:
                c[x]=c.get(x,0)+1
                walk(w+[x],c,a+(x>w[-1]))
                c[x]-=1
    walk([0],{0:1},0)
    return out,profiles

def comp(total,r):
    if r==1:
        yield (total,)
        return
    for i in range(total+1):
        for t in comp(total-i,r-1):
            yield (i,)+t

def predict(n,r):
    out=set()
    for Q in range(2,n+2):
        for d in comp(Q,r+1):
            if not d[r] or sum((r-j)*d[j] for j in range(r+1))!=n:
                continue
            M=max(r-j for j in range(r) if d[j])
            a=Q-2
            if a<=n-M:
                out.add(d[1:])
    return out

def main():
    nmax=9
    for r in range(2,5):
        H={m:balanced(r,m,nmax) for m in range(1,nmax+1)}
        for n in range(1,nmax+1):
            C,P=enumerate_all(n,r)
            assert P==predict(n,r),(n,r,P^predict(n,r))
            for m in range(1,n+1):
                assert C[m]<=H[m][n], (r,m,n,C[m],H[m][n])
                if n>=2*(m-1):
                    assert C[m]>=H[m][n-2*(m-1)], (r,m,n,C[m],H[m][n-2*(m-1)])
        print('r=',r,'passed support and coefficient sandwich, n<=',nmax,'; last count=',sum(C.values()))
if __name__=='__main__':
    main()
