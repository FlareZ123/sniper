"""Independent small-field exhaustive normalizer and generator-image checks."""
from itertools import product
from functools import lru_cache
from math import gcd

@lru_cache(None)
def GL(p,n):
    out=[]
    def go(rows,span):
        if len(rows)==n:
            out.append(tuple(rows));return
        for row in product(range(p),repeat=n):
            if row in span:continue
            go(rows+[row],{tuple((x[i]+c*row[i])%p for i in range(n)) for x in span for c in range(p)})
    go([], {(0,)*n});return out

def order_gl(p,n):
    ans=1
    for i in range(n):ans*=p**n-p**i
    return ans

def matmul(A,B,p):
    n=len(A)
    return tuple(tuple(sum(A[i][u]*B[u][j] for u in range(n))%p for j in range(n))for i in range(n))

def check_chain(p,t,k,r):
    n=t+k+r
    chain=[0]+list(range(t,t+r))+[t+r]
    N=tuple(tuple(int((j,i) in zip(chain,chain[1:])) for j in range(n))for i in range(n))
    powers=[N]
    for i in range(1,r):powers.append(matmul(powers[-1],N,p))
    locs=[(i,j)for i in range(n)for j in range(n)if not(i>=t+r and j<t)]
    free=[(i,j)for i in range(n)for j in range(n)if ((t<=i<t+r and j<t)or(i>=t+r and j<t+r))]
    cnt=0;total=0
    for A,D,F in product(GL(p,t),GL(p,r),GL(p,k)):
        g=[[0]*n for _ in range(n)]
        for start,B in [(0,A),(t,D),(t+r,F)]:
            for i,row in enumerate(B):g[start+i][start:start+len(row)]=row
        # The C block T->K is independent and invisible mod Q.
        free2=[(i,j)for i,j in free if not(i>=t+r and j<t)]
        for v in product(range(p),repeat=len(free2)):
            for (i,j),z in zip(free2,v):g[i][j]=z
            total+=p**(t*k)
            gn=matmul(g,N,p)
            ngs=[matmul(B,g,p)for B in powers]
            for a in product(range(p),repeat=r):
                if not a[0]:continue
                if all((gn[i][j]-sum(a[h]*ngs[h][i][j]for h in range(r)))%p==0 for i,j in locs):
                    cnt+=p**(t*k);break
    predicted=(p-1)**2*p**(t*k+2*n-4)*order_gl(p,t-1)*order_gl(p,k-1)
    assert cnt==predicted,(p,t,k,r,cnt,predicted)
    print('chain',p,t,k,r,'normalizer',cnt,'flag stabilizer',total,flush=True)

def check_short(p,l,c):
    n=l+2
    def mul(a,b):
        z=[0]*n
        for i in range(l+1):
            for j in range(l+1-i):z[i+j]+=a[i]*b[j]
        z[-1]+=a[0]*b[-1]+a[-1]*b[0]
        z[l]+=c*a[-1]*b[-1]
        return tuple(v%p for v in z)
    rad=[(0,)+z for z in product(range(p),repeat=l+1)]
    cnt=0
    zero=(0,)*n
    for x in rad:
        xp=x
        for _ in range(l-1):xp=mul(xp,x)
        for y in rad:
            if (x[1]*y[-1]-x[-1]*y[1])%p==0:continue
            if mul(x,y)==zero and mul(y,y)==tuple(c*z%p for z in xp):cnt+=1
    predicted=p**(l+1)*((p-1)**2 if c==0 else (p-1)*gcd(gcd(2,l),p-1))
    assert cnt==predicted,(p,l,c,cnt,predicted)
    print('short algebra',p,l,c,'automorphisms',cnt,flush=True)

def check_form(p,B):
    cnt=0
    for g in GL(p,2):
        gt=tuple(zip(*g));R=matmul(matmul(gt,B,p),g,p)
        if any(R==tuple(tuple(c*x%p for x in row)for row in B)for c in range(1,p)):cnt+=1
    print('form',p,B,'similitudes',cnt,flush=True)
    return cnt

if __name__=='__main__':
    for t,k,r in [(1,1,1),(1,1,2),(2,1,1),(2,2,1),(3,1,1),(2,1,2),(1,1,3)]:check_chain(2,t,k,r)
    for t,k,r in [(1,1,1),(2,1,1),(1,1,2)]:check_chain(3,t,k,r)
    for p,l in [(2,3),(2,4),(2,5),(3,3),(3,4)]:
        for c in range(p):check_short(p,l,c)
    for p in (2,3,5,7):
        assert check_form(p,((1,0),(0,0)))==p*(p-1)**2
        if p==2:
            assert check_form(p,((1,0),(0,1)))==p*(p-1)
            assert check_form(p,((0,1),(1,0)))==order_gl(p,2)
        else:
            for d in (1,next(x for x in range(1,p) if pow(x,(p-1)//2,p)==p-1)):
                eps=1 if pow(-d%p,(p-1)//2,p)==1 else -1
                assert check_form(p,((1,0),(0,d)))==2*(p-1)*(p-eps)
