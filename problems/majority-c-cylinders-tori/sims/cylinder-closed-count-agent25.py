"""Closed optimum ordinary cylinder counts; Agent25, 2026-12-01.
Run from sims directory; imports earlier exact interval checker by filename.
"""
from math import comb
from pathlib import Path
import importlib.util

def boundary(a,I):
    bits=[(I>>i)&1 for i in range(a)]
    if I==0:return 3*2**(a-1)-2
    zeros=a-I.bit_count()
    runs=sum(v==0 and (i==0 or bits[i-1]) for i,v in enumerate(bits))
    return (1+(bits[0]==0)+(bits[-1]==0))*2**(zeros-runs)

def subsets(I):
    J=I
    while True:
        yield J
        if J==0:break
        J=(J-1)&I

def next_counts(a,I):
    # N=T-Id. Static span drops at least one active pair.
    for J in subsets(I):
        if J!=I:yield J
    # Clockwise span consumes r active prefix pairs.
    for r in range(1,a):
        if I&((1<<r)-1)!=(1<<r)-1:break
        yield from subsets(I>>r)
    # Counterclockwise span consumes r active suffix pairs.
    for r in range(1,a):
        lo=(1<<(a-r))-1
        if I&~lo!=((1<<a)-1)^lo:break
        for J in subsets(I&lo):yield J<<r

def coeffs(a):
    M=1<<a; mask=M-1
    u=[boundary(a,I) for I in range(M)]
    v=[u[mask^I] for I in range(M)]
    for i in range(a):
        for I in range(M):
            if I>>i&1:v[I]+=v[I^(1<<i)]
    out=[]
    for d in range(a+1):
        out.append((2*a+1)*sum(x*y for x,y in zip(u,v)))
        w=[0]*M
        for I,x in enumerate(u):
            if x:
                for J in next_counts(a,I):w[J]+=x
        u=w
    assert not any(u)
    return out

def closed_count(a,b):
    """No-full-odd-row count, b>=2; O(a) integer arithmetic steps."""
    L=b-2; K=L+1
    assert a>=2 and L>=0
    w=[1,1,K]
    def H_all(f,g):
        x=[f[i]*w[i] for i in range(3)]
        ans=[0]
        for q in range(1,a+1):
            ans.append(sum(x[i]*g[i] for i in range(3)))
            tot=sum(x)
            x=[tot+x[0],tot+x[1],K*tot]
        return ans
    main=H_all([1,1,1],[1,1,1])
    ends=H_all([1,1,0],[1,1,1])
    cross=H_all([1,0,0],[0,1,0])
    mov=H_all([1,2,1],[2,1,1]);mov[0]=1
    ans=main[a]+2*ends[a]+2*cross[a]-4
    k=1
    for r in range(1,a+1):
        k=k*(L+r-1)//r
        ans+=2*(k-(L if r==a else 0))*mov[a-r]
    return (2*a+1)*ans

def height_three(m,k=None):
    assert m>=5 and m%2
    if k is None:
        u,v=2,2
        for _ in range(m-1):u,v=v,2*v+u
        return v-1-2*m
    assert 1<=k<=m and k%2
    q=(m-k)//2
    numerator=m*sum(comb(k,j)*3**(q-j)*comb(k+q-j-1,q-j) for j in range(min(k,q)+1))
    assert numerator%k==0
    return numerator//k-(2*m if k==1 else 0)

def full_closed(a,b):
    m=2*a+1
    if m>=7:
        T=2*m-1
        num=(m-1)*(b*T*T*m**(b+1)+b*m*m)-2*T*m*m*(m**b-1)
        den=(m-1)**3
        assert num%den==0
        return num//den
    def mul(p,q):
        out=[0]*(len(p)+len(q)-1)
        for i,x in enumerate(p):
            for j,y in enumerate(q):out[i+j]+=x*y
        return out
    den=mul(mul(mul([1,0,-1],[1,0,-1]),[1,0,-m]),[1,-1,-m])
    num=[0]+[m*m*x for x in mul([2,0,-1],[2,0,-1])]
    h=[]
    for i in range(2*b):
        h.append((num[i] if i<len(num) else 0)-sum(den[j]*h[i-j] for j in range(1,min(i+1,len(den)))))
    return h[-1]

def total(a,b):
    return full_closed(a,b)+(height_three(2*a+1) if b==1 else closed_count(a,b))

if __name__=='__main__':
    spec=importlib.util.spec_from_file_location('reference',Path(__file__).with_name('cylinder-odd-count-agent25.py'))
    ref=importlib.util.module_from_spec(spec);spec.loader.exec_module(ref)
    for a in range(2,10):
        cs=coeffs(a)
        # Exact leading binomial coefficient, computed without floating point.
        fact=1
        for j in range(1,a+1):fact*=j
        leading=fact
        falling=fact
        for j in range(1,a+1):
            falling//=j
            leading+=2*falling
        assert cs[-1]==(2*a+1)*leading
        for b in range(2,15):
            assert closed_count(a,b)==sum(c*comb(b-2,j) for j,c in enumerate(cs)),(a,b)
        print(2*a+1,cs)
    print('104 closed formula/mask checks passed')
    for a in (2,3):
        m=2*a+1
        for b in range(2,11):
            assert closed_count(a,b)==ref.no_full_odd(m,2*b+1)
        _,ks=ref.no_full_odd(m,3,True)
        assert height_three(m)==sum(ks.values())
        assert all(height_three(m,k)==v for k,v in ks.items())
        for b in range(1,11):assert full_closed(a,b)==ref.full_odd(m,2*b+1)
        ref.transition.cache_clear()
    print('18 independent full transfer checks, height-three k and full-row counts passed')
    for m in range(5,102,2):
        assert height_three(m)==sum(height_three(m,k) for k in range(1,m+1,2))
    print('49 Pell-Lucas versus k-sum checks passed')
    for a in (2,3,4,5,10,20,50,100):
        print('width',2*a+1,'height 21 no-full count',closed_count(a,10))
