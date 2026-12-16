from random import Random
from functools import lru_cache

def digits(n,C):
    ds=[]
    while n:ds.append(n%C);n//=C
    return ds

def state(n,C,k):
    lanes=[[] for _ in range(k)]
    for i,d in enumerate(digits(n,C)):
        if d:lanes[i%k].append(d)
    return tuple(map(tuple,lanes))

def abstract_neighbors(s,C,k):
    for r,lane in enumerate(s):
        for i in range(len(lane)-1):
            v=lane[i]+lane[i+1]
            rem=v%C;carry=v//C
            z=list(s)
            if k==1:
                z[r]=lane[:i]+((rem,) if rem else ())+((1,) if carry else ())+lane[i+2:]
                yield tuple(z)
            else:
                z[r]=lane[:i]+((rem,) if rem else ())+lane[i+2:]
                if carry:
                    t=(r+1)%k
                    for j in range(len(s[t])+1):
                        w=z.copy();w[t]=s[t][:j]+(1,)+s[t][j:];yield tuple(w)
                else:yield tuple(z)

@lru_cache(maxsize=20000)
def descendants(s,C,k):
    seen={s};todo=[s]
    while todo:
        x=todo.pop()
        for y in abstract_neighbors(x,C,k):
            if y not in seen:seen.add(y);todo.append(y)
    return seen

def check_actual(C,k,nmax):
    M=C**k;checked=0;single=0;divisions=0
    for n in range(1,nmax+1):
        ds=digits(n,C);s=state(n,C,k)
        for i,d in enumerate(ds):
            if d:
                y=n+(M-1)*d*C**i
                assert state(y,C,k) in descendants(s,C,k),(C,k,n,i,s,state(y,C,k))
                single+=1
        for i in range(len(ds)):
            x=0;w=1
            for j in range(i,len(ds)):
                x+=ds[j]*w;w*=C
                if not x:continue
                if x%M==0:
                    y=n-(M-1)*(x//M)*C**i
                    assert state(y,C,k)==s,(C,k,n,i,j,x,s,state(y,C,k))
                    divisions+=1
                y=n
                for h in range(j,i-1,-1):
                    d=y//C**h%C
                    assert d==ds[h]
                    y+=(M-1)*d*C**h
                assert y==n+(M-1)*x*C**i
                checked+=1
    return single,divisions,checked

def check_witness(C,k,s,r,i,j):
    lane=s[r];v=lane[i]+lane[i+1];rem=v%C;carry=v//C
    pos=(max(map(len,s))+3)*k+r
    vals={}
    for q,lq in enumerate(s):
        if q==r:
            ps=[q+t*k for t in range(i)]+[pos-k,pos]+[pos+(t+1)*k+(1 if k==1 and carry else 0) for t in range(len(lq)-i-2)]
        elif q==(r+1)%k and carry:
            p=pos+1
            ps=[q+t*k for t in range(j)]+[p+(t+1)*k for t in range(len(lq)-j)]
        else:ps=[q+t*k for t in range(len(lq))]
        for p,a in zip(ps,lq):
            assert p not in vals;vals[p]=a
    if carry:assert pos+1 not in vals
    n=sum(a*C**p for p,a in vals.items());assert state(n,C,k)==s
    y=n+(C**k-1)*lane[i]*C**(pos-k)
    z=list(s)
    if k==1:
        z[r]=lane[:i]+((rem,) if rem else ())+((1,) if carry else ())+lane[i+2:]
    else:
        z[r]=lane[:i]+((rem,) if rem else ())+lane[i+2:]
        if carry:
            q=(r+1)%k;z[q]=s[q][:j]+(1,)+s[q][j:]
    assert state(y,C,k)==tuple(z),(C,k,s,r,i,j,state(y,C,k),z)

if __name__=='__main__':
    sums=[0,0,0]
    for C in range(2,6):
        for k in range(1,5):
            a=check_actual(C,k,4000)
            sums=[x+y for x,y in zip(sums,a)]
            descendants.cache_clear()
    rng=Random(170415);witnesses=0
    for _ in range(20000):
        C=rng.randrange(2,10);k=rng.randrange(1,7)
        s=tuple(tuple(rng.randrange(1,C) for _ in range(rng.randrange(1,7))) for _ in range(k))
        r=rng.randrange(k)
        if len(s[r])<2:continue
        i=rng.randrange(len(s[r])-1);j=rng.randrange(len(s[(r+1)%k])+1)
        check_witness(C,k,s,r,i,j);witnesses+=1
    print('single-digit moves, exact block divisions, block decompositions:',sums,'abstract witnesses:',witnesses,'PASS')
