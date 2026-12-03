"""Exact standard-library replay for base-two convexity-index construction."""
from collections import Counter
from math import gcd


def single_choice(k):
    r=k-2
    base=(pow(2,r+1,k)-1)%k
    power=pow(2,r,k)
    if gcd(base,k)==1:
        return 0
    for i in range(1,r):
        if gcd(base+power-pow(2,r-i,k),k)==1:
            return i
    return None


def paired_choice(k):
    """Reachability DP for the Fourier proof's paired subset sums."""
    r=k-2
    m=k
    while m%2==0:
        m//=2
    if m==1:
        return [0]*(r-1)
    L=(r-1)//2
    exponents={2*j+2 for j in range(L)}
    base=(pow(2,r+1,m)-1+L*pow(2,r,m)-sum(pow(2,e,m) for e in exponents))%m
    target=(1-base)%m
    states=[1]
    mask=(1<<m)-1
    steps=[]
    for j in range(L):
        if (states[-1]>>target)&1:
            break
        d=pow(2,2*j+1,m)
        assert d
        prev=states[-1]
        rot=((prev<<d)|(prev>>(m-d)))&mask
        states.append(prev|rot)
        steps.append(d)
    assert (states[-1]>>target)&1
    for j in reversed(range(len(steps))):
        if not ((states[j]>>target)&1):
            target=(target-steps[j])%m
            exponents.remove(2*j+2)
            exponents.add(2*j+1)
    assert target==0
    return [int(r-i in exponents) for i in range(1,r)]


def construct(k,force_pair=False):
    assert k>=4
    r=k-2
    s=single_choice(k)
    if s is None or force_pair:
        eps=paired_choice(k)
    else:
        eps=[int(i==s) for i in range(1,r)]
    C=k*(1<<r)
    ws=[C-k*(1<<(r-i)) for i in range(1,r+1)]
    b=(1<<(r+1))-1+sum(e*((1<<r)-(1<<(r-i))) for i,e in enumerate(eps,1))
    a=C-b
    w=[a,b]+ws
    assert gcd(k,b)==1 and len(set(w))==k and min(w)>0
    N=sum(w)
    assert N==k*((k-2)*(1<<(k-2))+1)
    assert (k-1)*a==b+ws[-1]+sum(v for e,v in zip(eps,ws) if not e)
    assert (k-1)*b==a+ws[-1]+sum(v for e,v in zip(eps,ws) if e)
    assert all(2*v==C+(ws[i-1] if i else 0) for i,v in enumerate(ws))
    return w,eps,N


def fiber(w,n):
    if len(w)==1:
        if n%w[0]==0:
            yield (n//w[0],)
        return
    for a in range(n//w[0]+1):
        for tail in fiber(w[1:],n-a*w[0]):
            yield (a,)+tail


def expected(k,eps):
    arcs=[set(range(k))-{0},set(range(k))-{1}]
    arcs.extend({eps[i],i+3} for i in range(k-3))
    arcs.append({0,1})
    x=(1,)*k
    out={x}
    for j in range(k):
        y=tuple(1+(len(arcs[i]) if i==j else -int(j in arcs[i])) for i in range(k))
        out.add(y)
    assert len(out)==k+1 and all(sum(y[i] for y in out if y!=x)==k for i in range(k))
    return out


def main():
    counts=Counter(single_choice(k) for k in range(4,4096))
    assert None not in counts
    print('Finite coprimality certificate:',dict(sorted(counts.items())))
    for k in range(4,9):
        w,eps,N=construct(k)
        order=sorted(range(k),key=lambda i:-w[i])
        actual=set()
        for z in fiber([w[i] for i in order],N):
            y=[0]*k
            for i,v in zip(order,z):y[i]=v
            actual.add(tuple(y))
        assert actual==expected(k,eps)
        print('Complete fiber',k,'total',N,'points',len(actual),'PASS')
    for k in (9,10,13,31,64,127,256,511,1024,4096,4097,8193):
        construct(k)
    for k in (4096,4097,4099,8193):
        construct(k,force_pair=True)
    print('Exact balances, distinctness, totals, and paired-residue fallback PASS')


if __name__=='__main__':
    main()
