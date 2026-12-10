"""Exact diagnostics of batched rank relaxation; stdlib only."""
from collections import defaultdict, Counter
from fractions import Fraction as Q
from itertools import permutations, product
from math import comb, factorial, isqrt, prod
import random


def stirling(n):
    if n == 0:
        yield ()
    else:
        for w in stirling(n-1):
            for i in range(len(w)+1):
                yield w[:i] + (n,n) + w[i:]


def typ(w, sizes):
    colors = [j for j,s in enumerate(sizes) for _ in range(2*s)]
    p = [[] for _ in range(len(w)//2)]
    for x,j in zip(w,colors): p[x-1].append(j)
    return tuple(map(tuple,p))


def band_data(p, d, theta):
    batches, rank, time = [], {}, {}
    for j in range(d+1):
        endpoints = [i for i,(l,r) in enumerate(p,1) if j in (l,r)]
        a = 1
        while a <= len(endpoints):
            w = 1 if j == d else min(a,isqrt(a*theta.denominator//theta.numerator))
            w = min(w,len(endpoints)-a+1)
            ids = endpoints[a-1:a+w-1]
            pure = tuple(i for i in ids if p[i-1] == (j,j))
            cross = w-len(pure)
            for i in pure:
                rank[i]=(j,a); time[i]=(ids[-1],1,j)
            batches.append((j,a,w,pure,cross,ids[-1]))
            a+=w
    for i,(l,r) in enumerate(p,1):
        if l!=r: time[i]=(i,0,0)
    return batches,rank,time


def count_bounds(p,d,theta):
    batches,rank,time=band_data(p,d,theta)
    counts=[0]*(d+1); exact=1
    for l,r in p:
        if l==r: exact*=counts[l]+1
        else: assert not any(counts[l+1:r])
        counts[l]+=1; counts[r]+=1
    counts=[0]*(d+1); relaxed=1
    for j,a,w,pure,cross,_ in batches:
        k=len(pure); G=counts[j]+cross+1
        count=G*prod(G+k+s for s in range(1,k)) if k else 1
        assert count==factorial(k)*G*comb(G+2*k,k)//(G+2*k)
        relaxed*=count
        counts[j]+=2*k+cross
    return exact,relaxed,batches,rank,time


def positions(w):
    p={}
    for i,x in enumerate(w): p.setdefault(x,[]).append(i)
    return p


def check_schedule(w,time):
    pos=positions(w)
    for x,(a,b) in pos.items():
        for y,(c,e) in pos.items():
            assert not (a<c<b<e)
            if a<c<e<b: assert time[x]<=time[y]
    for t in sorted(set(time.values()),reverse=True):
        # At reverse event time, batch runs have no earlier letter between a pair.
        for x,(a,b) in pos.items():
            if time[x]==t:
                assert all(time[y]>=t for y in w[a+1:b])
    return True


def marks(p,d,H=7):
    C=[0]*d; pending=None; out=[]
    for i,(l,r) in enumerate(p,1):
        new=[max(0,c+(2 if r<=j else 1 if l<=j else 0)-1) for j,c in enumerate(C)]
        if l!=r: pending=None
        elif l<d and C[l]==0: pending=(l,i)
        elif pending is not None:
            j,a=pending
            if new[j]==0:
                assert (i-a+1)%2==0
                out.append((j,a,i)); pending=None
            elif i-a>=H: pending=None
        C=new
    return out


def groups(p,rank,d):
    gs=defaultdict(list)
    for j,a,b in marks(p,d):
        selected=tuple(i for i in range(a,b+1) if p[i-1]==(j,j))
        assert len(selected)*2==b-a+1 and all(l==r and l>=j for l,r in p[a-1:b])
        if len({rank[i] for i in selected})!=1: continue
        gs[(rank[selected[0]],b-a+1,tuple(i-a for i in selected))].append(selected)
    return [g for g in gs.values() if len(g)>1]


def displacement(w):
    occupied=set(); out=[]
    for x in w:
        k=x
        while k in occupied: k+=1
        occupied.add(k);out.append(k-x)
    assert occupied==set(range(1,len(w)+1))
    return tuple(out)


def relabel(w,mapping): return tuple(mapping.get(i,i) for i in w)


def checks():
    # Independent convolution of Catalan counts and exact batch inequalities.
    for p in range(11):
        for G in range(1,21):
            cat=[comb(2*k,k)//(k+1) for k in range(p+1)]
            coeff=[1]+[0]*p
            for _ in range(G): coeff=[sum(coeff[i]*cat[k-i] for i in range(k+1)) for k in range(p+1)]
            assert factorial(p)*coeff[p]==(G*prod(G+p+s for s in range(1,p)) if p else 1)
    # Local comparison retains exact factor increments for all endpoint orders.
    local=0
    for w in range(1,10):
        for seq in product((0,1),repeat=w): # 0 pure, 1 crossing endpoint
            k=seq.count(0); c=w-k
            for A in range(1,12):
                old=1; H=A
                for z in seq:
                    if not z: old*=H;H+=2
                    else: H+=1
                G=A+c
                bat=G*prod(G+k+s for s in range(1,k)) if k else 1
                # product of 1+x factors; sum of x is bounded by w^2/(2A).
                ratios=[];h=A;s=0
                for z in seq:
                    if z: h+=1
                    else: ratios.append(Q(G+2*s-h,h));h+=2;s+=1
                ratios += [Q(k-s,G+2*s) for s in range(1,k)]
                assert Q(bat,old)==prod(1+x for x in ratios)
                assert sum(ratios)<=Q(w*w,2*A)
                local+=1
    patterns=relaxed_words=swaps=0
    theta=Q(1,8)
    for n in range(1,6):
        words=list(stirling(n))
        for mask in range(1<<(n-1)):
            ends=[0]+[i for i in range(1,n) if mask>>(i-1)&1]+[n]
            sizes=[b-a for a,b in zip(ends,ends[1:])];d=len(sizes)-1
            if not d: continue
            by=defaultdict(list)
            for w in words: by[typ(w,sizes)].append(w)
            for p,ws in by.items():
                N,R,bs,rank,time=count_bounds(p,d,theta)
                assert N==len(ws)
                cross=Counter(j for l,r in p if l!=r for j in (l,r))
                assert all(v%2==0 for v in cross.values())
                support=set((l,r) for l,r in p if l!=r)
                assert not any(l<a<r<b or a<l<b<r for l,r in support for a,b in support)
                assert all(sum(r<=j for l,r in support)<=max(0,2*(j+1)-3) for j in range(d+1))
                q=sum(cross.values())//2
                # Improved crossing ratio; exact even endpoint factors.
                rr=prod(Q(prod(2*s-2*t-1 for t in range(cross[j]//2)),prod(2*t+1 for t in range(cross[j]//2))) for j,s in enumerate(sizes))
                assert rr<=Q((2*n)**q,factorial(q))
                active=[pure for j,a,w,pure,c,t in bs if j<d and len(pure)>1]
                rel=set()
                for word in ws:
                    for pm in product(*(permutations(a) for a in active)):
                        mapping={x:y for a,b in zip(active,pm) for x,y in zip(a,b)}
                        rel.add(relabel(word,mapping))
                assert len(rel)<=R
                gs=groups(p,rank,d)
                for w in rel:
                    assert typ(w,sizes)==p and check_schedule(w,time)
                    for g in gs:
                        a,b=g[:2]; mp=dict(zip(a,b))|dict(zip(b,a));w2=relabel(w,mp)
                        assert w2 in rel and w2!=w and displacement(w2)==displacement(w)
                        swaps+=1
                patterns+=1;relaxed_words+=len(rel)
    # Exercise longer orbits and topological schedules on seeded larger samples.
    rng=random.Random(51741)
    for _ in range(1000):
        n=rng.randrange(8,51);w=()
        for k in range(1,n+1):
            i=rng.randrange(len(w)+1);w=w[:i]+(k,k)+w[i:]
        d=rng.randrange(1,min(6,n-1)+1);ends=[0]+sorted(rng.sample(range(1,n),d))+[n]
        sizes=[b-a for a,b in zip(ends,ends[1:])];p=typ(w,sizes)
        N,R,bs,rank,time=count_bounds(p,d,Q(1,rng.choice([8,16,32])))
        mp={}
        for j,a,ww,pure,c,t in bs:
            perm=list(pure);rng.shuffle(perm);mp.update(zip(pure,perm))
        wr=relabel(w,mp);assert typ(wr,sizes)==p and check_schedule(wr,time)
        for g in groups(p,rank,d):
            a,b=g[:2];mp2=dict(zip(a,b))|dict(zip(b,a));w2=relabel(wr,mp2)
            assert displacement(w2)==displacement(wr);swaps+=1
    print(f'PASS local={local} patterns={patterns} relaxed_words={relaxed_words} literal_group_swaps={swaps} random=1000')

if __name__=='__main__': checks()
