from fractions import Fraction as F
from math import factorial as fac, lcm
from itertools import product

def partitions(L):
    return [tuple(i for i in range(L,0,-1) if m>>(i-1)&1) for m in range(1<<L)]

def direct(lam,mu):
    # Enumerate row-prefix ideals by the actual vertical cell adjacency.
    l=len(lam); mu=mu+(0,)*(l-len(mu)); lens=[a-b for a,b in zip(lam,mu)]
    ideals=[]
    def rec(row,chosen):
        if row==l:
            ideals.append(tuple(chosen)); return
        left=row+mu[row]; n=lens[row]
        if row:
            upl=row-1+mu[row-1]; upr=row-1+lam[row-1]-1
            first_missing=upl+chosen[-1]
            for k in range(n):
                c=left+k
                if upl<=c<=upr and c>=first_missing:
                    n=k; break
        for k in range(n+1):rec(row+1,chosen+[k])
    rec(0,[]); ideals.sort(key=sum)
    # C_J(k) counts strict chains of k jumps from empty to J.
    chains=[[1]]
    for j,J in enumerate(ideals[1:],1):
        v=[0]*(sum(J)+1)
        for I,u in zip(ideals[:j],chains):
            if all(a<=b for a,b in zip(I,J)):
                for k,c in enumerate(u):v[k+1]+=c
        chains.append(v)
    return sum((F((-1)**(k-1)*c,k) for k,c in enumerate(chains[-1]) if k),F(0))

def coefficient(lam,mu):
    l=len(lam); r=len(mu); f=l-r; mu=mu+(0,)*f
    if not any(a>b for a,b in zip(lam,mu)): return F(0)
    if any(a==b for a,b in zip(lam,mu)) or any(lam[i+1]<mu[i] for i in range(l-1)):
        # Trim empty top/bottom rows; internal gaps split a nonempty poset.
        rows=[i for i in range(l) if lam[i]>mu[i]]
        lo,hi=rows[0],rows[-1]
        if rows!=list(range(lo,hi+1)) or any(lam[i+1]<mu[i] for i in range(lo,hi)):
            return F(0)
        return coefficient(lam[lo:hi+1],tuple(x for x in mu[lo:hi+1] if x))
    if f==0:
        D=lam[0]-mu[-1]; return F(fac(l-1)*fac(D-l),fac(D))
    A=lam[0]-r-1
    C=F(fac(r)*fac(A),fac(lam[0]))
    if f==1:return C
    M=lam[r+1]-1
    # F_j(k) counts descending continuations from rank j with elements <k.
    c=[1]*(M+1)
    for j in range(f-2,0,-1):
        cap=lam[r+j+1]-1
        ps=[0]
        for v in c:ps.append(ps[-1]+v)
        c=[1+ps[min(k,cap+1)] for k in range(M+1)]
    C+=sum((F(v*(r+k-A)*fac(r+k)*fac(A),fac(r+k+A+2)) for k,v in enumerate(c)),F(0))
    if not r:return C
    # G_j(a) weighted paths with a_j=a, lower ranks completed.
    L=lam[0]
    g=[c[a] if mu[r-1]-1<=a<=M else 0 for a in range(L)]
    for j in range(r,0,-1):
        i=j+1 # 1-based sink row omitted
        W=F((lam[i-1]-lam[0]+2*(i-1))*fac(lam[0]-i)*fac(lam[i-1]+i-2),fac(lam[0]+lam[i-1]))
        C-=W*sum(g)
        if j>1:
            ps=[0]
            for v in g:ps.append(ps[-1]+v)
            g=[ps[a] if mu[j-2]-1<=a<=lam[j]-1 else 0 for a in range(L)]
    return C

def check(L):
    parts=partitions(L); cnt=nonzero=0; cases=[0,0,0]; monotone=0; independent=0
    for lam in parts[1:]:
        for mu in parts:
            if len(mu)>len(lam) or any(b>a for a,b in zip(lam,mu)): continue
            a=direct(lam,mu); b=coefficient(lam,mu)
            assert a==b,(lam,mu,a,b)
            assert b>=0
            cnt+=1; nonzero+=b>0
            r=len(mu); f=len(lam)-r
            cases[min(f,2)]+=1
            if f<2 or r==0 or any(a==b for a,b in zip(lam,mu)) or any(lam[i+1]<mu[i] for i in range(r)):continue
            delta=[lam[i]-lam[0]+2*i for i in range(1,r+1)]
            if all(x==0 for x in delta):independent+=1
            for j in range(r):
                nu=list(mu);nu[j]+=1;nu=tuple(nu)
                if any(nu[i]<=nu[i+1] for i in range(r-1)) or nu[j]>=lam[j] or nu[j]>lam[j+1]:continue
                if all(x>=0 for x in delta):assert coefficient(lam,nu)>=b;monotone+=1
                if all(x<=0 for x in delta):assert coefficient(lam,nu)<=b;monotone+=1
    print(f'outer part <= {L}: {cnt} direct exact checks, {nonzero} positive, free-row cases 0/1/2+: {cases}, {monotone} monotonic steps, {independent} flat-slope shapes')
if __name__=='__main__':
    import sys
    check(int(sys.argv[1]) if len(sys.argv)>1 else 8)
