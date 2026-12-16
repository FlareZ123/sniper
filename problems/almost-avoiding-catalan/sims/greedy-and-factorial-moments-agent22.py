from itertools import permutations, combinations
from collections import Counter, defaultdict
from functools import lru_cache
from math import comb, factorial, prod
from fractions import Fraction

@lru_cache(None)
def partitions(n, cap=None):
    if n==0: return ((),)
    cap=min(n,cap if cap is not None else n)
    return tuple((a,)+p for a in range(cap,0,-1) for p in partitions(n-a,a))

def hooks(lam):
    return factorial(sum(lam))//prod(a-j+sum(b>j for b in lam[i+1:]) for i,a in enumerate(lam) for j in range(a))

def fall(n,k):
    return prod(range(n-k+1,n+1)) if n>=k else 0

def mul(P,Q):
    R=defaultdict(int)
    for (a,b),c in P.items():
        for (u,v),d in Q.items(): R[a+u,b+v]+=c*d
    return {k:v for k,v in R.items() if v}

@lru_cache(None)
def S(n,k):
    if n==k==0:return 1
    if k==0 or k>n:return 0
    return S(n-1,k-1)+k*S(n-1,k)

@lru_cache(None)
def weight(mu):
    l=len(mu); c=tuple(mu[i]+l-i-1 for i in range(l))
    P={(2,0):1,(1,1):-2,(0,2):1}
    for d in c:
        P=mul(P,{(2,0):1,(1,0):-2*d,(0,0):d*d})
        P=mul(P,{(0,2):1,(0,1):-2*d,(0,0):d*d})
    W=defaultdict(int)
    for (a,b),z in P.items():
        for u in range(a+1):
            for v in range(b+1): W[u,v]+=z*S(a,u)*S(b,v)
    K=Fraction(prod(c[i]-c[j] for i in range(l) for j in range(i+1,l)),prod(factorial(d) for d in c))
    return c,W,K

def moment(mu,n):
    m=sum(mu); l=len(mu)
    if n<m:return 0
    N=n-m+2*l+1
    c,W,K=weight(mu)
    H=sum(z*fall(N,a+b)*comb(2*N-a-b,N-a) for (a,b),z in W.items() if a+b<=N)
    B=sum(comb(N,q)**2*(N-2*q)**2*prod((N-q-d)**2*(q-d)**2 for d in c) for q in range(min(c[0] if c else -1,(N-1)//2)+1))
    result=K*K*Fraction(factorial(n),factorial(N))**2*(Fraction(H,2)-B)
    assert result.denominator==1
    return result.numerator

def standard(p):
    rank={v:i+1 for i,v in enumerate(sorted(p))}
    return tuple(rank[v] for v in p)

def avoids231(p):
    return not any(p[k]<p[i]<p[j] for i,j,k in combinations(range(len(p)),3))

def avoids321(p):
    return not any(p[i]>p[j]>p[k] for i,j,k in combinations(range(len(p)),3))

def dist(p,avoid):
    n=len(p)
    for k in range(n+1):
        if any(avoid(tuple(p[i] for i in inds)) for inds in combinations(range(n),n-k)):return k

def greedy(p,t):
    n=len(p); live=set(range(n)); triples=[]
    while True:
        tr=next((ijh for ijh in combinations(sorted(live),3) if p[ijh[2]]<p[ijh[0]]<p[ijh[1]]),None)
        if tr is None: return tuple(triples)
        triples.append(tr);live.difference_update(tr)
        if len(triples)>t:return None

def colors(p,mark):
    m=sorted(mark); vals=sorted(p[i] for i in m)
    inds=[i for i in range(len(p)) if i not in mark]
    return standard([p[i] for i in inds]),tuple((sum(j<i for j in m),sum(v<p[i] for v in vals)) for i in inds),standard([p[i] for i in m])

def assemble(core,col,mark_order):
    k=len(mark_order);n=len(core)
    pos=[(2*c[0],i) for i,c in enumerate(col)] + [(2*j+1,0) for j in range(k)]
    val=[(2*c[1],core[i]) for i,c in enumerate(col)] + [(2*(v-1)+1,0) for v in mark_order]
    rank={v:i+1 for i,v in enumerate(sorted(val))}
    return tuple(rank[val[i]] for i in sorted(range(n+k),key=lambda i:pos[i]))

def des(p):return sum(x>y for x,y in zip(p,p[1:]))
def inv(p):return tuple(p.index(i)+1 for i in range(1,len(p)+1))

def rec_weight(core,col):
    if not core:return (0,0)
    k=core.index(max(core));L=rec_weight(core[:k],col[:k]);R=rec_weight(core[k+1:],col[k+1:]);d=L[0]+R[0];e=L[1]+R[1]
    if k+1<len(core):
        d+=col[k][0]==col[k+1][0]
        j=max(range(k+1,len(core)),key=lambda i:core[i])
        e+=col[k][1]==col[j][1]
    return d,e

def cross_weight(p,mark):
    invp=inv(p); markvals={p[i] for i in mark}
    d=sum(p[i]>p[i+1] and (i in mark or i+1 in mark) for i in range(len(p)-1))
    e=sum(invp[j-1]>invp[j] and (j in markvals or j+1 in markvals) for j in range(1,len(p)))
    return d,e

def rskshape(p):
    from bisect import bisect_right
    rows=[]
    for v in p:
        for r in rows:
            j=bisect_right(r,v)
            if j==len(r):r.append(v);break
            r[j],v=v,r[j]
        else: rows.append([v])
    return tuple(map(len,rows))

def main():
    checks=0
    for m in range(9):
        for mu in partitions(m):
            for n in range(41):
                b0=mu[0] if mu else 0
                want=sum(hooks((n-m-b,b)+mu)**2 for b in range(b0,(n-m)//2+1))
                got=moment(mu,n)
                assert want==got,(mu,n,want,got)
                checks+=1
    print('factorial moment identity:',checks)
    shape_checks=greedy_checks=0
    for n in range(8):
        hist=Counter()
        for p in permutations(range(1,n+1)):
            d231=dist(p,avoids231); d321=dist(p,avoids321)
            lam=rskshape(p);mu=lam[2:];assert sum(mu)==d321;hist[mu]+=1;shape_checks+=1
            for t in range(4):
                triples=greedy(p,t)
                if triples is None: assert d231>t;continue
                mark=set(i for tri in triples for i in tri)
                assert len(mark)<=3*t
                core,col,order=colors(p,mark)
                assert avoids231(core) and assemble(core,col,order)==p
                actual=rec_weight(core,col);cross=cross_weight(p,mark)
                assert (actual[0]+cross[0],actual[1]+cross[1])==(des(p),des(inv(p)))
                greedy_checks+=1
        for mu,count in hist.items():assert moment(mu,n)==count
    print('RSK shape / direct deletion checks:',shape_checks)
    print('greedy mark reconstruction / joint descent checks:',greedy_checks)
if __name__=='__main__':main()
