#!/usr/bin/env python3
"""Independent exact two-shore certificate, order-20 balanced low cuts.
No external dependency; no enumeration of full graph crossing matrices.
All electrical bounds use Fraction and certified 10x10 inverses.
"""
from fractions import Fraction as F
from itertools import combinations, permutations, product, groupby
from functools import lru_cache

N=19
TA=F(1674427,8769900)
TM=-F(4172173,26309700)

def target(k): return 3*(N*TA+F(k,2)*TM)

def parts(n,m):
    if n==0:
        yield ()
        return
    for x in range(min(n,m),0,-1):
        for p in parts(n-x,x): yield (x,)+p

def cores(d,L):
    """All labeled core edge sets compatible with degree-one completion."""
    h=len(d)
    if (sum(d)-L)%2: return
    minedge=max(0,(sum(d)-L)//2)
    def rec(i,left,edges):
        if i==h:
            if len(edges)>=minedge: yield tuple(edges)
            return
        poss=[j for j in range(i+1,h) if left[j]>0]
        for z in range(min(left[i],len(poss))+1):
            for cc in combinations(poss,z):
                nxt=left[:]
                for j in cc: nxt[j]-=1
                yield from rec(i+1,nxt,edges+[(i,j) for j in cc])
    yield from rec(0,list(d),[])

def unique_core(d,labels,L):
    """Orbit marking, not lexicographic canonicalization; root label -1."""
    h=len(d)
    ep=list(combinations(range(h),2))
    index={e:i for i,e in enumerate(ep)}
    groups=[list(g) for _,g in groupby(range(h),lambda i:labels[i])]
    maps=[]
    for pp in product(*(list(permutations(g)) for g in groups)):
        p=list(range(h))
        for g,q in zip(groups,pp):
            for i,j in zip(g,q): p[i]=j
        maps.append([index[tuple(sorted((p[i],p[j])))] for i,j in ep])
    seen=set()
    for es in cores(d,L):
        ei=[index[e] for e in es]
        bits=sum(1<<i for i in ei)
        if bits in seen: continue
        for mp in maps: seen.add(sum(1<<mp[i] for i in ei))
        yield es

def inverse(M):
    """Exact Gaussian elimination and direct inverse verification."""
    n=len(M)
    A=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(M)]
    for i in range(n):
        p=next(j for j in range(i,n) if A[j][i])
        A[i],A[p]=A[p],A[i]
        z=A[i][i]
        A[i]=[x/z for x in A[i]]
        for j in range(n):
            if i==j or not A[j][i]: continue
            z=A[j][i]
            A[j]=[x-z*y for x,y in zip(A[j],A[i])]
    Q=[row[n:] for row in A]
    assert all(sum(M[i][h]*Q[h][j] for h in range(n))==int(i==j)
               for i in range(n) for j in range(n))
    return Q

def resistance(Q,i,j): return Q[i][i]+Q[j][j]-2*Q[i][j]

def degree_floor(b,c): return F(b+c-2,b*c-1)

@lru_cache(None)
def shores(K,k=0,q=0):
    """k=0 means root-free; otherwise root is vertex 0, even when q=0."""
    ans=[]
    for ps in parts(K-q,K//2):
        b0=(q,)+ps if k else ps
        d=(9-k+q,)+tuple(x+1 for x in ps) if k else tuple(x+1 for x in ps)
        h=len(d); L=10-h
        labels=(-1,)+ps if k else ps
        for es in unique_core(d,labels,L):
            missing=set(es); rem=list(d)
            for i,j in es: rem[i]-=1;rem[j]-=1
            nxt=h
            for i,l in enumerate(rem):
                for _ in range(l): missing.add((i,nxt));nxt+=1
            assert nxt<=10 and (10-nxt)%2==0
            missing.update((i,i+1) for i in range(nxt,10,2))
            edges=[e for e in combinations(range(10),2) if e not in missing]
            b=b0+(0,)*(10-h)
            D=[k]+[8]*9 if k else [8]*10
            lap=[[0]*10 for _ in range(10)]
            for i,j in edges:
                lap[i][i]+=1;lap[j][j]+=1;lap[i][j]=-1;lap[j][i]=-1
            assert all(lap[i][i]+b[i]==D[i] for i in range(10)) and sum(b)==K
            vis={0}
            while True:
                nxt=vis|{j for i in vis for j in range(10) if lap[i][j]<0}
                if nxt==vis:break
                vis=nxt
            assert len(vis)==10
            U=inverse([[lap[i][j]+F(1,10) for j in range(10)] for i in range(10)])
            C=inverse([[lap[i][j]+(b[i] if i==j else 0) for j in range(10)] for i in range(10)])
            lohi=[]
            trace=[F(0)]*10
            for i,j in edges:
                lo=max(degree_floor(D[i],D[j]),resistance(C,i,j))
                hi=resistance(U,i,j)
                assert 0<lo<=hi<=1
                lohi.append((lo,hi));trace[i]+=lo;trace[j]+=lo
            p=[F(x,K) for x in b]
            Up=[sum(U[i][j]*p[j] for j in range(10)) for i in range(10)]
            energy=[U[i][i]-2*Up[i]+sum(p[j]*Up[j] for j in range(10)) for i in range(10)]
            assert all(x>=0 for x in energy)
            port_r=None
            if K==2:
                u,v=[i for i in range(10) if b[i]]
                port_r=resistance(U,u,v)
            ans.append((D,b,lohi,trace,energy,port_r))
    return ans

def chord(lo,hi,s):
    assert 0<=lo<=hi<=1
    return max(lo*lo-s*lo,hi*hi-s*hi)

def local(shape,s,cross=None):
    D,b,lohi,trace,_,_=shape
    if cross is None: cross=[degree_floor(d,8) for d in D]
    mu=[tr+x*y for tr,x,y in zip(trace,b,cross)]
    assert all(0<=m<=d for m,d in zip(mu,D))
    leaves=sum((F(2,d)-F(1,7))*(F(d)-m)**(d-1)/F(d-1)**(d-1)
               for d,m in zip(D,mu))
    return sum(chord(lo,hi,s) for lo,hi in lohi)+leaves

def max_energy(shapes,rooted):
    e=[F(0),F(0)]
    for D,b,_,_,energy,_ in shapes:
        for i in range(10):
            if b[i]:
                j=int(rooted and i==0)
                e[j]=max(e[j],energy[i])
    return e

def cut_add(counts):
    q8,q10,q12=counts
    return F(N,7)+F(q8,20)+F(q10,30)+F(q12,42)

CUTS={2:(5,5,7),4:(5,6,6),6:(4,5,7)}

def f(k,s,r):return s*(9-s)-(8-k)*r+2*r*max(0,s-1-k)

def laminar(k,K):
    items=[]
    def pack(a,r):
        dp=[[0]*(r+1) for _ in range(a+1)]
        for i in range(a+1):
            for j in range(r+1):
                for x,y,w in items:
                    if x<=i and y<=j:dp[i][j]=max(dp[i][j],w+dp[i-x][j-y])
        return dp[a][r]
    for s in range(2,11):
        cur=[]
        for r in (0,1):
            if f(k,s,r)>K or f(k,20-s,1-r)>K:continue
            v=s-r
            z=max(pack(v-1,r) if v else -1,pack(v,0) if r else -1)
            cur.append((v,r,z+1))
        items.extend(cur)
    return max(pack(19,0),pack(18,1))

def lower_decimal(x,scale=1000000):
    a=x.numerator*scale//x.denominator
    return '%d.%06d'%(a//scale,a%scale)

def check():
    for k in (2,4,6):
        raw=tuple(laminar(k,K) for K in (8,10,12))
        assert raw==({2:(5,5,7),4:(5,6,6),6:(5,5,7)}[k])
    seen=0
    A,B=shores(2,6,0),shores(2)
    assert (len(A),len(B))==(6,2)
    s=F(12,25)
    worst=F(0)
    for a,b in product(A,B):
        R=a[-1]+b[-1];w=(1+R)/(2+R)
        value=N*s+local(a,s,[w]*10)+local(b,s,[w]*10)+2*chord(w,w,s)
        value+=cut_add((3,3,6))+F(3,4)*2*(1-w)
        assert value<target(6)
        worst=max(worst,value)
    seen+=len(A)+len(B)
    print('K=2 k=6 q=0',len(A),len(B),'shore shapes, 12 scalar pairs; 3T margin >=',lower_decimal(target(6)-worst))
    counts={(4,4,0):36,(4,6,0):53,(4,6,1):18,
            (6,2,0):48,(6,4,0):187,(6,4,1):50,(6,6,0):341,(6,6,1):121,(6,6,2):40}
    for K in (4,6):
        B=shores(K);assert len(B)=={4:14,6:73}[K]
        seen+=len(B)
        s=F(27,40) if K==4 else F(13,20)
        EB=max_energy(B,False)
        Bmax=max(local(b,s) for b in B)
        for k in (2,4,6):
            for q in range((K+k-8)//2+1):
                A=shores(K,k,q);assert len(A)==counts[K,k,q];seen+=len(A)
                EA=max_energy(A,True)
                Amax=max(local(a,s) for a in A)
                c=F(0)
                for root,m in ((0,K-q),(1,q)):
                    if m==0:continue
                    alt=F(1,K-1)+F(K*K,(K-1)**2)*(EA[root]+EB[0])
                    hi=alt/(1+alt)
                    lo=degree_floor(k if root else 8,8)
                    c+=m*chord(lo,hi,s)
                value=N*s+Amax+Bmax+c+cut_add(CUTS[k])+F(2,K)-F(1,4)
                assert value<target(k),(K,k,q,str(value),str(target(k)))
                margin=target(k)-value
                print('K=%d k=%d q=%d'%(K,k,q),len(A),len(B),'shore shapes; 3T margin >=',lower_decimal(margin),flush=True)
    print('PASS: independently generated %d distinct shore templates; no full 20-vertex graph or crossing matrix enumeration.'%seen)

if __name__=='__main__':check()
