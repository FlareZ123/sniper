"""Exact integer replay of A41's stable-XOR exclusion through odd order 19.
The Boolean normal form, full-image cap and collapse n<=18 result are inherited;
see the companion mathematical note. No optimization solver is used.
"""
from functools import lru_cache
from itertools import product, combinations, combinations_with_replacement, permutations

def C2(x): return x*(x-1)//2
@lru_cache(None)
def W(p,q,u,v,t):
    return sum(sorted(u*i+v*j for i in range(p) for j in range(q))[:t])
@lru_cache(None)
def balanced(p,q,u,v,m):
    if not p or not q: return 0
    assert m>0
    t,r=divmod(p*q,m)
    return (m-r)*W(p,q,u,v,t)+r*W(p,q,u,v,t+1)
def violates(n,m,b,k,weights):
    a=n-m; R=(n-1)//2; pop=[m-b,b,a-k,k]; bits=[0,1,0,1]; sizes=[m-b,b]
    cap=2*sum(w*C2(s)*(R-m if i<2 else R) for i,(w,s) in enumerate(zip(weights,pop)))
    low=0
    for i in range(4):
        for j in range(i,4):
            if j<2: continue
            low+=(1 if i==j else 2)*balanced(pop[i],pop[j],weights[i],weights[j],sizes[bits[i]^bits[j]])
    return low>cap

def census(n):
    WTS=sorted(product(range(4),repeat=4),key=lambda w:(sum(w),w))
    survivors=[];total=0
    for m in range(2,(n-1)//2+1):
        for b in range(1,m):
            for k in range(n-m+1):
                total+=1
                if not any(violates(n,m,b,k,w) for w in WTS):survivors.append((m,b,k))
    return total,survivors

@lru_cache(None)
def layer_lower(p,u,d):
    patterns=[]
    for cc in combinations_with_replacement(range(p),d):
        c=cc[::-1];patterns.append((sum(c),sum(C2(x+1) for x in c),sum(i*x for i,x in enumerate(c))))
    cap=d*C2(p);states={(0,0):0}
    for _ in range(p):
        nxt={}
        for (E,P),L in states.items():
            for e,q,l in patterns:
                if P+q>cap or E+e>p*(u-d-1):continue
                key=(E+e,P+q);nxt[key]=min(nxt.get(key,10**9),L+l)
        states=nxt
    ans=10**9
    for (E,P),L in states.items():
        q,r=divmod(E,p);H=(p-r)*C2(u-q)+r*C2(u-q-1)
        ans=min(ans,H+L)
    return ans

def ov(h,g):return sum(min(x,y) for x,y in zip(h,g))
def Q(h):return sum(C2(x) for x in h)
def comps(t,p):
    if p==1:yield (t,);return
    for x in range(t+1):
        for v in comps(t-x,p-1):yield (x,)+v

# Exact 5x5 heavy mixed packing census, Q<=190. A permutation fixes c=0.
def cyclic_packing():
    p=5;u=12;d=2;cap=190
    dom=[]
    for i in range(p):
        v=[]
        for off in product(range(d+1),repeat=p-1):
            h=off[:i]+(u-sum(off),)+off[i:]
            if h[i]<=d or i==0 and tuple(sorted(h[1:],reverse=True))!=h[1:]:continue
            v.append((h,Q(h)))
        dom.append(v)
    leaves=[];nodes=0
    def rec(chosen,cost):
        nonlocal nodes
        nodes+=1;i=len(chosen)
        if i==p:leaves.append(tuple(chosen));return
        for h,q in dom[i]:
            if cost+q<=cap and all(ov(h,g)<=d for g in chosen):rec(chosen+[h],cost+q)
    rec([],0)
    canonical=[]
    for i in range(p):
        h=[0]*p;h[i]=9;h[(i+1)%p]=2;h[(i+3)%p]=1;canonical.append(tuple(h))
    canonical=tuple(canonical)
    orbit=set()
    for perm0 in permutations(range(1,p)):
        perm=(0,)+perm0
        orbit.add(tuple(tuple(canonical[perm[i]][perm[j]] for j in range(p)) for i in range(p)))
    assert nodes==37825 and len(leaves)==2
    assert all(x in orbit for x in leaves)
    assert all(sum(Q(h) for h in x)==185 for x in leaves)
    return canonical

def full(g,bit):
    h=list(g);h[0]+=2 if bit else 5;h[6]+=5 if bit else 2;return tuple(h)
def hall(h,rows,bits):
    masks=[]
    for r,b in zip(rows,bits):
        mask=sum(1<<z for z in range(5 if b else 0,7 if b else 5) if r[z] and h[z]);masks.append(mask)
    for S in range(1<<7):
        if sum((mask&~S)==0 for mask in masks)>sum(h[z] for z in range(7) if S>>z&1):return False
    return True
def compat(h,g):return ov(h,g)<=9 and any(h[z] and g[z] for z in range(5))
def cyclic_outer(B0):
    B0=[h+(0,0) for h in B0]
    actual=[]
    for e in range(3):
        B1=[(0,)*5+(12-e,e),(0,)*5+(2-e,10+e)]
        rows=B0+B1;bits=[0]*5+[1]*2;B=[full(g,b) for g,b in zip(rows,bits)]
        assert all(ov(h,g)<=9 for h,g in combinations(B,2))
        cand=[h+g for h in comps(17,5) for g in comps(2,2) if all(ov(h+g,r)<=9 for r in B) and hall(h+g,rows,bits)]
        rest=list(cand);classes=[]
        while rest:
            cc=[];remain=[]
            for h in rest:
                if any(compat(h,g) for g in cc):remain.append(h)
                else:cc.append(h)
            classes.append(cc);rest=remain
        assert sum(map(len,classes))==len(cand)
        assert all(not compat(h,g) for cc in classes for h,g in combinations(cc,2))
        assert len(classes)<12
        actual.append((len(cand),len(classes)))
    assert actual==[(730,7),(743,7),(161,3)]
    return actual

if __name__=='__main__':
    N17=[(5,1,0),(6,1,0),(7,1,0)]
    N19=[(5,1,0),(6,1,0),(6,1,1),(6,2,0),(6,2,1),(7,1,0),(7,2,0),(7,2,1),(7,2,2),(7,3,1),(8,1,0),(8,2,0),(8,2,1)]
    assert census(17)==(336,N17);assert census(19)==(480,N19)
    print('weighted grid census: 336 -> 3; 480 -> 13')
    remain=[x for x in N19 if x[1]!=1 and not (x[1]==2 and x[2]>0 and x[0]-x[1]>=4)]
    assert remain==[(6,2,0),(7,2,0),(7,3,1),(8,2,0)]
    expected=[(287,266),(295,300),(243,239),(334,297)]
    for (m,b,k),ex in zip(remain,expected):
        p=m-b;u=19-m-k;d=9-m
        assert u>max(p,b)*d
        low=layer_lower(p,u,d)+layer_lower(b,u,d)
        cap=9*C2(u)-(balanced(u,u,1,1,p)+1)//2
        assert (low,cap)==ex
        print('layer',m,b,k,'lower',low,'cap',cap)
    assert layer_lower(5,12,2)==185 and layer_lower(2,12,2)==110
    assert min(Q((12-e,e))+Q((f,12-f)) for e in range(3) for f in range(3) if e+f<2)==121
    print('cyclic outer domains / colors:',cyclic_outer(cyclic_packing()))
    print('PASS all residual stable XOR profiles, subject to inherited collapse and normal-form results')
