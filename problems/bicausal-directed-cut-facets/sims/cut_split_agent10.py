"""Sharp support witnesses for B_n, integer weights with denominator 3."""
from itertools import permutations
from collections import defaultdict

BASE={(0,3):1,(0,4):2,(1,2):2,(1,3):1,(2,0):1,(2,1):1,(2,4):1,
      (3,0):2,(3,2):1,(4,1):2,(4,3):1}

def rank_mod(rows,k,p=1000000007):
    piv={}
    for r in rows:
        a=list(r)
        for i in sorted(piv):
            if a[i]:
                b=piv[i]; f=a[i]
                a=[(x-f*y)%p for x,y in zip(a,b)]
        if any(a):
            i=next(i for i,x in enumerate(a) if x); f=pow(a[i],-1,p)
            piv[i]=[x*f%p for x in a]
            if len(piv)==k:return k
    return len(piv)

def check(n,w):
    assert len(w)==3*n-4 and all(x in [1,2] for x in w.values())
    for v in range(n):
        assert sum(x for (a,b),x in w.items() if a==v)==3
        assert sum(x for (a,b),x in w.items() if b==v)==3
    rows=[]; es=list(w)
    for S in range(1,(1<<n)-1):
        row=[int(bool(S>>a&1) and not bool(S>>b&1)) for a,b in es]
        v=sum(r*w[e] for r,e in zip(row,es));assert v>=3
        if v==3:rows.append(row)
    assert rank_mod(rows,len(w))==len(w)
    return len(rows)

def extend(n,w):
    for v in range(n):
        inc=[(e,x) for e,x in w.items() if e[1]==v]
        out=[(e,x) for e,x in w.items() if e[0]==v]
        if len(inc)<2 or len(set(x for _,x in out))<2:continue
        ((u,_),alpha)=inc[0]; beta=3-alpha
        for order in permutations(out):
            total=0
            for i,(e,x) in enumerate(order):
                if total<beta<total+x:
                    z={e:x for e,x in w.items() if v not in e}
                    for (a,_),x in inc:z[(a,v if a==u else n)]=x
                    for j,((_,b),x) in enumerate(order):
                        t=x if j<i else beta-total if j==i else 0
                        if t:z[v,b]=t
                        if x-t:z[n,b]=x-t
                    z[v,n]=alpha; z[n,v]=beta
                    assert len(z)==len(w)+3
                    return z
                total+=x
    raise AssertionError('no splittable vertex')

if __name__=='__main__':
    w=BASE
    for n in range(5,15):
        print(n,len(w),check(n,w),flush=True)
        w=extend(n,w)
