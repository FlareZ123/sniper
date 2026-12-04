"""Exact diagnostics for the general fixed-mask smoothness theorem."""
from collections import Counter
from math import gcd


def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c


def div(a,b):
    """Exact polynomial division (integer quotient), or None."""
    if len(a)<len(b): return None
    a=list(a); q=[0]*(len(a)-len(b)+1)
    for i in reversed(range(len(q))):
        if a[i+len(b)-1]%b[-1]: return None
        q[i]=a[i+len(b)-1]//b[-1]
        for j,v in enumerate(b): a[i+j]-=q[i]*v
    return q if not any(a) else None


def cyclotomics(M):
    c={1:[-1,1]}
    for n in range(2,M+1):
        v=[-1]+[0]*(n-1)+[1]
        for d in range(1,n):
            if n%d==0:
                v=div(v,c[d]); assert v is not None
        c[n]=v
    c[1]=[1,-1]
    return c


def factor_cyclotomic(p,c):
    v=p[:]; e={}
    for d,f in c.items():
        while len(v)>=len(f):
            w=div(v,f)
            if w is None: break
            e[d]=e.get(d,0)+1; v=w
    return e if v==[1] else None


def rational_poly(p,l):
    """Degree-bounded construction of Q, checking p(z)Q(z)=Q(z^l)."""
    n=len(p)-1
    if n%(l-1): return None
    d=n//(l-1); q=[1]
    for i in range(1,d+1):
        q.append((q[i//l] if i%l==0 else 0)-sum(p[j]*q[i-j] for j in range(1,min(i,n)+1)))
    w=[0]*(l*d+1)
    for i,v in enumerate(q): w[i*l]=v
    return q if mul(p,q)==w else None


def rational_cyclo(e,l,c):
    if e is None:return None,None
    M=max(e); m={}
    for d in range(1,M//l+1):
        n=d*l; v=0
        while n<=M:
            v+=e.get(n,0); n*=l
        if v:m[d]=v
    for d in range(1,M+1):
        if e.get(d,0)!=m.get(d//gcd(d,l),0)-m.get(d,0):return None,None
    q=[1]
    for d,v in m.items():
        for _ in range(v):q=mul(q,c[d])
    return q,m


def seq(p,l,N):
    js=[[i//l for i,v in enumerate(p) if v and i%l==d] for d in range(l)]
    a=[1]*N
    for n in range(1,N):
        h,d=divmod(n,l);a[n]=sum(a[h-j] for j in js[d] if h>=j)
    return a


def inverse(q,N):
    a=[1]
    for n in range(1,N):a.append(-sum(q[j]*a[n-j] for j in range(1,min(n,len(q)-1)+1)))
    return a


def main():
    M=12;c=cyclotomics(2*M*M);c={d:f for d,f in c.items() if len(f)<=M+1}
    counts=Counter(); ex=[]
    for mask in range(1,1<<M):
        p=[1]+[(mask>>i)&1 for i in range(mask.bit_length())]
        e=factor_cyclotomic(p,c)
        for l in range(2,6):
            counts['pairs']+=1
            q=rational_poly(p,l);q2,m=rational_cyclo(e,l,c)
            assert q==q2,(p,l,q,q2)
            if q is None:continue
            counts['rational']+=1
            assert m[1]>0 and sum(p)==l**m[1]
            assert m[1]==max(m.values())
            smooth=all(v<m[1] for d,v in m.items() if d!=1)
            if smooth:counts['smooth']+=1
            a=seq(p,l,512);assert a==inverse(q,512)
            counts['coefficient comparisons']+=512
            if smooth and any(x>y for x,y in zip(a,a[1:])) and len(ex)<5:
                ex.append((l,[i for i,v in enumerate(p) if v],m,a[:15]))
    print(dict(counts));print('smooth but not monotone examples',ex)


if __name__=='__main__':main()
