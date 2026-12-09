#!/usr/bin/env python3
"""Exact arithmetic and literal hybrid diagnostics; Python standard library only."""
from fractions import Fraction as Q
from itertools import combinations
from math import isqrt, ceil
import random

CREDITS = [6,10,15,20,24,28,33,37,42,46,50,54,58,62,67,71,75,79,84,88,92,96,100,104,108,112,116,120,124,128,133,137,141,145,149,153,157,161,166,170,174,178,182,186,190,194,198,202,206,210,214,218,222,226,230,234,238,242,246,250,254,258,263,267,271,275,279,283,287,291,295,299,303,307,311,315,319,323,328]

def arithmetic():
    rows = [(0,18,1,0,3,0),(19,24,0,6,1,0),(25,72,1,0,4,0)]
    U = [None]*53138
    for m,c in enumerate(CREDITS,3):
        rows.append((max(73,2*(2*m-1)**2),2*(2*m+1)**2-1,1,2*m*c,2*m,m))
    for lo,hi,p,q,d,m in rows:
        if m:
            H=2*m*(m+1)
            assert H<lo and U[H] <= Q(q,d)
        for F in range(lo,hi+1):
            v=Q(p*F+q,d)
            assert U[F] is None and (not F or v>=U[F-1])
            assert 3200*v*v<=25921*F
            U[F]=v
    assert all(v is not None for v in U)
    for m in range(82,20000):
        assert 80+161*m<=2*m*(m-1)
        assert m*(m+1)<(2*m-1)**2
    return len(U)

def demand_table(n,rng):
    D={(i,i+1):0 for i in range(n)}
    for k in range(2,n+1):
        for i in range(n-k+1):
            j=i+k
            D[i,j]=max(D[i,j-1],D[i+1,j],rng.randrange(0,12))
    return D

def random_partition(n,D,B,forced,rng):
    out=[]; i=0
    while i<n:
        end=min(x for x in forced if x>i)
        options=[j for j in range(i+1,end+1) if D[i,j]<B]
        j=rng.choice(options); out.append((i,j)); i=j
    return tuple(out)

def load(p,D,r): return sum(D[I]>=r for I in p)

def expected(support,D,R):
    return [sum(w*load(p,D,r) for p,w in support) for r in range(R+1)]

def all_pairs(n,D,B,forced,r):
    dp=[{} for _ in range(n+1)]; dp[0][0,0]=()
    for i in range(n):
        end=min(x for x in forced if x>i)
        for j in range(i+1,end+1):
            if D[i,j]>=B: continue
            for (s,l),p in dp[i].items():
                dp[j].setdefault((s+1,l+(D[i,j]>=r)),p+((i,j),))
    return dp[n]

def restrict(p,a,b): return tuple((max(i,a),min(j,b)) for i,j in p if max(i,a)<min(j,b))

def splice(p,q,t,n): return restrict(p,0,t)+restrict(q,t,n)

def lower_hull(points):
    out=[]; min_y=10**100
    for x,y in sorted(points):
        if y>=min_y: continue
        min_y=y
        while len(out)>=2:
            a,b=out[-2],out[-1]
            if (b[0]-a[0])*(y-b[1])-(b[1]-a[1])*(x-b[0])>0: break
            out.pop()
        out.append((x,y))
    return out

def two_round(n,D,B,forced,r,M,L):
    pts=all_pairs(n,D,B,forced,r)
    good=[z for z in pts if z[0]<=M and z[1]<=L]
    if good: return pts[min(good)],0
    hull=lower_hull(pts)
    for x,y in zip(hull,hull[1:]):
        if x[0]<M<y[0]:
            a=x[1]-y[1]; b=y[0]-x[0]
            opt=a*x[0]+b*x[1]
            assert min(a*s+b*l for s,l in pts)==opt
            Y=Q(opt-a*M,b)
            assert Y<=L
            p,q=pts[x],pts[y]
            cuts=sorted({0,n}|{j for i,j in p}|{j for i,j in q})
            old=None; witness=None
            for t in cuts:
                h=splice(p,q,t,n); h2=splice(q,p,t,n)
                z=(len(h),load(h,D,r)); z2=(len(h2),load(h2,D,r))
                assert z[0]+z2[0]<=x[0]+y[0]+1
                assert z[1]+z2[1]<=x[1]+y[1]+1
                assert opt<=a*z[0]+b*z[1]<=opt+a+b
                if old is not None: assert all(abs(v-w)<=1 for v,w in zip(old,z))
                old=z
                if (a>=b and z[1]==ceil(Y)) or (a<b and z[0]==ceil(M)):
                    witness=h
            assert witness is not None
            assert len(witness)<=M+2 and load(witness,D,r)<=L+2
            return witness,1
    raise AssertionError((M,L,hull))

def terminal3(n,D,support,R):
    f=expected(support,D,R); M=f[0]; d=Q(n,3)
    if M<=d: p=min((p for p,w in support),key=len)
    elif n-M<=d: p=tuple((i,i+1) for i in range(n))
    else:
        r=next(i for i in range(1,R+1) if f[i]<Q(n,2)-d)
        p=next(p for p,w in support if len(p)<=M+d and load(p,D,r)<=d)
    assert all(load(p,D,r)<=f[r]+d for r in range(R+1))

def terminal4(n,D,B,forced,support,R):
    assert n>=24
    f=expected(support,D,R); d=Q(n,4)
    r=next(i for i in range(1,R+1) if f[i]<d)
    p,hybrid=two_round(n,D,B,forced,r,f[0],f[r]); deletions=0
    p=list(p)
    while load(p,D,r)>d:
        i,j=min((I for I in p if D[I]>=r),key=lambda I:I[1]-I[0])
        assert j-i<=3
        k=p.index((i,j)); p[k:k+1]=[(a,a+1) for a in range(i,j)]
        deletions+=1
    assert deletions<=2
    assert all(load(p,D,r)<=f[r]+d for r in range(R+1))
    return hybrid,deletions

def signs(n,m):
    for k in range(min(m,n-1)+1):
        for cuts in combinations(range(1,n),k):
            for initial in (0,1): yield cuts,initial

def half_merge(p,q,D,n,reps,m):
    targets={r:Q(load(p,D,r)+load(q,D,r),2) for r in [0,*reps]}
    starts=[{i:D[i,j] for i,j in h} for h in (p,q)]
    for cuts,initial in signs(n,m):
        ends=(0,*cuts,n); selected=[]; st={r:0 for r in targets}
        for j,(a,b) in enumerate(zip(ends,ends[1:])):
            s=(initial+j)%2
            selected+=restrict((p,q)[s],a,b)
            for i,v in starts[s].items():
                if a<=i<b:
                    for r in targets: st[r]+=v>=r
        if all(st[r]<=targets[r] for r in targets):
            assert all(load(selected,D,r)<=targets[r]+len(cuts) for r in targets)
            return tuple(selected)
    raise AssertionError((p,q,reps,m))

def half_test(n,D,ps,R):
    f=expected([(p,Q(1,len(ps))) for p in ps],D,R); P=f[1]
    if not P: return
    k=(len(ps)-1).bit_length(); assert len(ps)==2**k
    m,d=min(((m,ceil(P/m)) for m in range(1,ceil(P)+1)),key=lambda t:k*t[0]+t[1])
    reps={}
    for r in range(1,R+1):
        if f[r]>0: reps.setdefault(ceil(f[r]/d),r)
    assert len(reps)<=m
    p=list(ps)
    while len(p)>1:
        p=[half_merge(x,y,D,n,list(reps.values()),m) for x,y in zip(p[::2],p[1::2])]
    assert load(p[0],D,0)<=f[0]+k*m
    for r in range(1,R+1):
        if f[r]: assert load(p[0],D,r)<f[r]+k*m+d
        else: assert load(p[0],D,r)==0

def main():
    rng=random.Random(371216); ar=arithmetic(); h=dd=0
    for _ in range(140):
        n=rng.randrange(24,56); D=demand_table(n,rng); B=rng.randrange(5,14)
        forced=sorted({0,n}|set(rng.sample(range(1,n),rng.randrange(4))))
        raw=[random_partition(n,D,B,forced,rng) for _ in range(rng.randrange(2,7))]
        ws=[rng.randrange(1,10) for _ in raw]; s=sum(ws)
        support=list(zip(raw,[Q(w,s) for w in ws])); R=13
        terminal3(n,D,support,R)
        hh,ddd=terminal4(n,D,B,forced,support,R); h+=hh; dd+=ddd
    # Force deletion at the threshold using independent high-demand pairs.
    for n in (25,26,27,29,30,31,33,34,35):
        forced=list(range(0,n,2))+[n]
        D={(i,j): int(j-i>1) for i in range(n) for j in range(i+1,n+1)}
        p=tuple(zip(forced,forced[1:])); q=tuple((i,i+1) for i in range(n))
        weight=(Q(n,4)-Q(1,8))/(n//2)
        hh,ddd=terminal4(n,D,2,forced,[(p,weight),(q,1-weight)],2)
        assert hh and ddd
        h+=hh; dd+=ddd
    # Force nontrivial scalar-optimal hybrid cases, not just random dominance.
    hard=0
    for _ in range(1000):
        n=rng.randrange(5,16); D=demand_table(n,rng); B=13; forced=[0,n]; r=rng.randrange(1,12)
        pts=all_pairs(n,D,B,forced,r); hull=lower_hull(pts)
        for x,y in zip(hull,hull[1:]):
            M=Q(x[0]+y[0],2); L=Q(x[1]+y[1],2)
            _,hh=two_round(n,D,B,forced,r,M,L); hard+=hh
    for _ in range(320):
        n=rng.randrange(2,16); D=demand_table(n,rng); B=rng.randrange(5,14); forced=[0,n]
        ps=[random_partition(n,D,B,forced,rng) for _ in range(4 if _%2 else 2)]
        half_test(n,D,ps,13)
    print(f'PASS arithmetic={ar}, terminal=149, actual terminal hybrids={h}, deletions={dd}, forced hybrid cases={hard}, dyadic tests=320')

if __name__=='__main__': main()
