"""Exact up-down-run and birun evaluator from GZ 5.3, 5.7, 5.8."""
from verify import add, scale, C, weighted
from itertools import permutations

def run_rows(B,n,kmax=None):
    out=[]
    for m in range(1,min(n,kmax or n)+1):
        p=weighted(m,B,n)[n]
        for k,r in enumerate(out,1):
            c=sum(C(n-k,i)*C(n+j-2,n-2)*(m-k-2*(i+j)+1)
                  for i in range((m-k)//2+1)
                  for j in range((m-k)//2-i+1)) if n>=2 else 1
            p=add(p,scale(r,-2**(k-1)*c))
        d=2**(m-1)
        assert all(x%d==0 and x>=0 for x in p),(B,n,m,p)
        out.append([x//d for x in p])
    return out

def birun_rows(n,kmax=None):
    if n==1: return [[1]]
    out=[]
    for r in run_rows('P',n,kmax):
        out.append(add(scale(r,2),scale(out[-1],-1) if out else [0]))
    if kmax is None or kmax>=n:
        assert out[-1]==[0]
        out.pop()
    return out

def brute(B,n,br=False):
    out=[[0]*((n-1)//2+1 if B=='P' else n//2+1) for _ in range(max(n-1,1) if br else n)]
    for p in permutations(range(n)):
        inv=[0]*n
        for i,v in enumerate(p): inv[v]=i
        k=1+sum((p[i-1]<p[i])!=(p[i]<p[i+1]) for i in range(1,n-1))
        if not br and n>=2 and p[0]>p[1]: k+=1
        j=sum(inv[i-1]<inv[i]>inv[i+1] for i in range(1,n-1))+(B=='L' and n>1 and inv[0]>inv[1])
        out[k-1][j]+=1
    return [add(r,[]) for r in out]

def check():
    for n in range(1,8):
        for B in 'PL': assert run_rows(B,n)==brute(B,n)
        assert birun_rows(n)==brute('P',n,True)
    for n in range(2,31):
        for B in 'PL':
            w=weighted(2,B,n)[n]
            u=run_rows(B,n,2)[1]
            assert scale(u,2)==add(w,[-2])
        if n>=3:
            assert birun_rows(n,2)[1]==add(weighted(2,'P',n)[n],[-4])
    print('21 exact joint-distribution comparisons; 86 explicit small-run identities')
if __name__=='__main__': check()
