#!/usr/bin/env python3
"""Literal multiplication checks for A85 maximal-class and cyclic-power-tail lemmas."""
from collections import Counter
from itertools import product


def ppower(x,p):
    if x < 1:
        return False
    while x % p == 0:
        x //= p
    return x == 1


def pow_group(mul, one, x, k):
    y = one
    while k:
        if k & 1:
            y = mul(y, x)
        x = mul(x, x)
        k //= 2
    return y


def boundary(p, lam):
    # Additive A = C_(p^2) x C_p^(p-2), Delta^p = 0,
    # Delta^(p-1)e0 = p/lam * e0; p*Delta=0.
    mods = (p*p,) + (p,)*(p-2)
    zero = (0,)*(p-1)
    inv = pow(lam,-1,p)
    def add(a,b):
        return tuple((x+y)%m for x,y,m in zip(a,b,mods))
    def delta(a):
        return (p*inv*a[-1] % (p*p), a[0]%p) + a[1:-1]
    def t(a): return add(a,delta(a))
    def act(a,j):
        for _ in range(j): a=t(a)
        return a
    def mul(x,y):
        a,i=x; b,j=y
        return (add(a,act(b,i)), (i+j)%p)
    one=(zero,0)
    elems=product(product(*(range(m) for m in mods)),range(p))
    cnt=Counter(pow_group(mul,one,x,p) for x in elems)
    z=(p,)+(0,)*(p-2)
    C={((j*p,)+(0,)*(p-2),0) for j in range(p)}
    assert set(cnt) == C
    assert sum(cnt.values()) == p**(p+1)
    if lam == p-1:
        assert cnt[one] == (p*p-p+1)*p**(p-1)
        assert all(cnt[y]==p**(p-1) for y in C-{one})
    else:
        assert set(cnt.values()) == {p**p}
    # Literal pth-power map is not a homomorphism in these examples.
    a=((1,)+(0,)*(p-2),0); b=(zero,1)
    assert pow_group(mul,one,mul(a,b),p) != mul(pow_group(mul,one,a,p),pow_group(mul,one,b,p))
    # Delta orbit witnesses exact class p, independent of fibre formula.
    v=a[0]
    for _ in range(p-1): v=delta(v)
    assert v != zero and delta(v)==zero
    return sum(cnt.values())


def metacyclic(p,r,s,u,z):
    m,n=p**r,p**s
    up=[pow(u,j,m) for j in range(n)]
    elems=list(product(range(m),range(n)))
    one=(0,0)
    def mul(x,y):
        a,i=x;b,j=y
        return ((a+up[i]*b+(z if i+j>=n else 0))%m,(i+j)%n)
    powers={x:x for x in elems}
    levels=[]
    for k in range(1,r+s+1):
        powers={x:pow_group(mul,one,y,p) for x,y in powers.items()}
        counts=Counter(powers.values()); levels.append(counts)
        if len(counts)==1:break
    good=[all(ppower(c,p) for c in cnt.values()) for cnt in levels]
    cyclic=0; first=0; bad_action=0
    for k,cnt in enumerate(levels):
        image=set(cnt)
        # Cyclicity of generated power subgroup: a cyclic image contains a generator.
        gen=None
        for x in image:
            if pow_group(mul,one,x,len(image)) != one: continue
            if len(image)>1 and pow_group(mul,one,x,len(image)//p)==one: continue
            cyclicset={pow_group(mul,one,x,j) for j in range(len(image))}
            if cyclicset == image:
                gen=x;break
        if gen is None:continue
        cyclic+=1
        uniform=len(set(cnt.values()))==1
        assert all(good[k:]) == uniform
        if k==0:
            first+=1
            action_ok=True
            if p==2 and len(image)>=4:
                c4=pow_group(mul,one,gen,4)
                C4={pow_group(mul,one,c4,j) for j in range(len(image)//4)}
                allowed={mul(gen,h) for h in C4}
                for g in elems:
                    gi=pow_group(mul,one,g,m*n-1)
                    if mul(mul(g,gen),gi) not in allowed:
                        action_ok=False;break
                if not action_ok:
                    bad_action+=1
                    assert len(levels)>1 and not good[1]
            assert all(good) == (action_ok and cnt[one]*len(image)==m*n)
    return len(elems),len(levels),cyclic,first,bad_action


def main():
    bsum=0; bnum=0
    for p in (3,5):
        for lam in range(1,p):
            bsum += boundary(p,lam); bnum+=1
    print(f'boundary examples: {bnum}, literal group elements {bsum}')
    total=[0]*5; groups=0
    for p,cap in ((2,7),(3,5),(5,3)):
        for r in range(1,cap):
            for s in range(1,cap-r+1):
                m,n=p**r,p**s
                for u in range(1,m):
                    if pow(u,n,m)!=1:continue
                    for z in range(m):
                        if (u-1)*z%m:continue
                        counts=metacyclic(p,r,s,u,z)
                        total=[x+y for x,y in zip(total,counts)];groups+=1
    print(f'metacyclic presentations: {groups}; elements, levels, cyclic levels, first cyclic levels, bad 2-actions = {total}')
    print('PASS')

if __name__=='__main__':main()
