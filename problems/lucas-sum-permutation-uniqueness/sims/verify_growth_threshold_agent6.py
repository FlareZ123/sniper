from functools import lru_cache

def count(S,k,cap=None):
    masks=tuple(sorted((sum(1<<(s-i-1) for s in S if 1<=s-i<=k) for i in range(1,k+1)),key=int.bit_count))
    @lru_cache(None)
    def go(j,used):
        if j==k:return 1
        avail=masks[j]&~used
        ans=0
        while avail:
            bit=avail&-avail;avail^=bit
            ans+=go(j+1,used|bit)
            if cap and ans>=cap:return cap
        return ans
    return go(0,0)

L=[2,1]
while L[-1]<90:L.append(sum(L[-2:]))
F=[0,1]
while F[-1]<90:F.append(sum(F[-2:]))
expected={1}|{F[j+1]-(j%4 in (1,2)) for j in range(3,len(F)-1)}
assert [k for k in range(1,26) if count(L,k,2)==1]==sorted(expected&set(range(1,26)))

def weighted(S,t,I):
    @lru_cache(None)
    def go(i,used):
        if i>t:return 1
        return sum((2 if s==I else 1)*go(i+1,used|(1<<(s-i-1))) for s in S if 1<=s-i<=t and not (used>>(s-i-1)&1))
    return go(1,0)

checks=eq=local=0
for H in range(1,8):
    for G in range(H+1,2*H+1):
        I=G-H; F=G+H; N=F+G
        optional=[x for x in range(1,H) if x!=I]
        for mask in range(1<<len(optional)):
            S={I,H,G,F,N}|{x for j,x in enumerate(optional) if mask>>j&1}
            for k in range(G,(N-1)//2+1):
                t=F-k-1
                assert count(S,k)==weighted(S,t,I),(S,k,t)
                checks+=1;eq+=G==2*H
for mask in range(1<<11):
    S=[2]+[x for x in range(3,14) if mask>>(x-3)&1]
    if any(b>2*a for a,b in zip(S,S[1:])):continue
    for G,F,N in zip(S,S[1:],S[2:]):
        h=F-G;q=G-h
        if 3*G<2*F or N-F>=2*h:continue
        for k in range((F+1)//2,(N-1)//2+1):
            assert count(S,k,2)==2,(S,k,G,F,N)
            local+=1
print('Lucas sizes 1..25 PASS; exact detour checks',checks,'equality G=2H',eq,'slow-growth scale checks',local)

extra=absent=0
for mask in range(1<<12):
    S=[2]+[x for x in range(3,15) if mask>>(x-3)&1]
    if any(b>2*a for a,b in zip(S,S[1:])):continue
    for P,G,F,N in zip(S,S[1:],S[2:],S[3:]):
        h=F-G; q=G-h
        if h<P or 2*h<G:continue
        for k in range(G,(N-1)//2+1):
            t=F-k-1
            assert t>=0
            T=set(S)|{q}
            assert count(S,k)==(weighted(T,t,q) if q in S else count(T,t)),(S,k,q)
            extra+=1;absent+=q not in S
print('general collapse',extra,'absent artificial target',absent)

def unique(S,k):
    rows=[{s-i for s in S if 1<=s-i<=k} for i in range(1,k+1)]
    cols=[set() for _ in range(k+1)]
    for i,rs in enumerate(rows):
        for j in rs:cols[j].add(i)
    Q=[i for i,rs in enumerate(rows) if len(rs)==1]
    n=0
    while Q:
        i=Q.pop()
        if len(rows[i])!=1:continue
        j=next(iter(rows[i]));rows[i].clear();n+=1
        for ii in cols[j]-{i}:
            rows[ii].remove(j)
            if len(rows[ii])==1:Q.append(ii)
        cols[j].clear()
    return n==k
assert [k for k in range(1,251) if unique([2,1,3,4,7,11,18,29,47,76,123,199,322,521],k)]==[1,3,5,7,12,21,34,54,88,144,233]
period_checks=0
for c in range(9):
    for dense in (False,True):
        M=max(c+1,2)
        if dense:S=list(range(2,M+1))
        else:
            S=[2]
            while S[-1]*2<M:S.append(S[-1]*2)
            if M>S[-1]:S.append(M)
        while S[-1]<3200:S.append(2*S[-1]-c)
        a=c//2;T=set(S)|{c}
        def good(t):
            if t<a:return False
            R=[{s-i for s in T if 1<=s-i<=t} for i in range(1,t+1)]
            n=0
            while True:
                i=next((i for i,r in enumerate(R) if len(r)==1),None)
                if i is None:break
                v=R[i].pop();n+=1
                if i+1+v==c:return False
                for r in R:r.discard(v)
            return n==t
        j=next(j for j in range(3,len(S)-2) if S[j-2]>=max(2*c,2) and S[j-1]==2*S[j-2]-c and S[j]==2*S[j-1]-c and S[j+1]==2*S[j]-c and S[j-1]-c>=c)
        period=S[j+1]-c
        word=[good(t) for t in range(period)]
        for k in range(period,min(3*period,500)):
            assert unique(S,k)==word[k%period],(c,S,k,period)
            period_checks+=1
print('affine-doubling period checks',period_checks)

mixed=0
for mask in range(1<<8):
    S=[2]+[x for x in range(3,11) if mask>>(x-3)&1]
    if any(b>2*a for a,b in zip(S,S[1:])):continue
    for k in range(1,7):
        for F in (v for v in S if k<v<=2*k):
            t=F-k-1
            for G in (g for g in S if g<=k):
                for H in (h for h in S if h<=k):
                    q=G+H-F
                    if q<2:continue
                    assert count(S,k)>=count(set(S)|{q},t),(S,k,F,G,H)
                    mixed+=1
print('mixed collapse inequalities',mixed)
