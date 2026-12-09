"""Finite diagnostics for the centered-anchor rigidity lemma."""
from random import Random
from itertools import combinations


def closure(n, edges):
    out=[0]*n
    for a,b in edges: out[a]|=1<<b
    for h in range(n):
        for a in range(n):
            if out[a]>>h&1: out[a]|=out[h]
    if any(out[a]>>a&1 for a in range(n)): return None
    return out


def cross(out,A,B):
    return all(a!=b and not (out[a]>>b&1 or out[b]>>a&1) for a in A for b in B)


def has_pack(out,N,k):
    chains=[c for c in combinations(range(len(out)),N)
            if all(out[a]>>b&1 or out[b]>>a&1 for a,b in combinations(c,2))]
    adj=[0]*len(chains)
    for i,c in enumerate(chains):
        for j in range(i+1,len(chains)):
            if cross(out,c,chains[j]): adj[i]|=1<<j
    def rec(cand,d):
        if d==0:return True
        if cand.bit_count()<d:return False
        while cand:
            bit=cand&-cand;cand^=bit;i=bit.bit_length()-1
            if rec(cand&adj[i],d-1):return True
        return False
    return rec((1<<len(chains))-1,k)


def all_ideals(out):
    n=len(out)
    pred=[sum(1<<j for j in range(n) if out[j]>>i&1) for i in range(n)]
    order=sorted(range(n),key=lambda i:pred[i].bit_count())
    ans=[]
    def go(t,mask):
        if t==n:ans.append(mask);return
        i=order[t]
        go(t+1,mask)
        if not pred[i]&~mask:go(t+1,mask|1<<i)
    go(0,0)
    return ans


def width(out,mask):
    es=[i for i in range(len(out)) if mask>>i&1]
    for r in range(len(es),0,-1):
        if any(all(cross(out,[a],[b]) for a,b in combinations(c,2)) for c in combinations(es,r)):return r
    return 0


def height(out,mask):
    es=[i for i in range(len(out)) if mask>>i&1]
    es.sort(key=lambda i:sum(out[j]>>i&1 for j in es))
    dp={}
    for i in es:dp[i]=1+max((v for j,v in dp.items() if out[j]>>i&1),default=0)
    return max(dp.values(),default=0)


def verify(out,anchors,R,N,rng):
    n=len(out); k=len(anchors)
    if any(not cross(out,a,b) for a,b in combinations(anchors,2)):return None
    if has_pack(out,N,k+1):return None
    lows=sum(1<<i for a in anchors for i in a[:R+N]); highs=sum(1<<i for a in anchors for i in a[R+N:])
    ideals=all_ideals(out)
    centers=[I for I in ideals if I&lows==lows and not I&highs]
    if not centers:return None
    O=rng.choice(centers)
    ball=[I for I in ideals if (I^O).bit_count()<=R]
    Q=0
    for I in ball:Q|=I^O
    G=[0]*k;U=0; types={}
    for p in range(n):
        if not Q>>p&1:continue
        ty=tuple((any(a==p or out[a]>>p&1 for a in A),any(a==p or out[p]>>a&1 for a in A)) for A in anchors)
        att=[i for i,t in enumerate(ty) if t==(True,True)]
        if att:
            assert len(att)==1 and all(t==(False,False) for i,t in enumerate(ty) if i!=att[0])
            G[att[0]]|=1<<p
        else:
            U|=1<<p;types[ty]=types.get(ty,0)|1<<p
    assert all(height(out,mask)<N for mask in types.values())
    assert height(out,U)<=(2*k+1)*(N-1)
    for A,B in combinations(G,2):
        assert cross(out,[i for i in range(n) if A>>i&1],[i for i in range(n) if B>>i&1])
    w=width(out,Q); b=w*(N-1)
    assert U.bit_count()<=(2*k+1)*b
    assert sum(width(out,g) for g in G)<=w
    for I,J in combinations(ball,2):
        d=(I^J).bit_count()
        f0=sum(abs((I&g).bit_count()-(J&g).bit_count()) for g in G)
        gg=[G[0]|U]+G[1:]
        f1=sum(abs((I&g).bit_count()-(J&g).bit_count()) for g in gg)
        assert 0<=d-f0<=2*b+U.bit_count()
        assert 0<=d-f1<=2*b+2*U.bit_count()
    return len(ball),len(ball)*(len(ball)-1)//2,U.bit_count()


def main():
    rng=Random(4712087); total=pairs=maxu=0; maxball=0
    for k,R,N,extra,trials in [(2,1,2,5,500),(2,2,2,5,300),(3,1,2,4,300),(2,1,3,5,200)]:
        m=2*(R+N); n=k*m+extra; accepted=0
        anchors=[list(range(i*m,(i+1)*m)) for i in range(k)]
        for _ in range(trials):
            edges=[(a,b) for A in anchors for a,b in zip(A,A[1:])]
            for p in range(k*m,n):
                typ=rng.randrange(4)
                if typ==0:
                    A=rng.choice(anchors); a,b=sorted(rng.sample(A,2));edges.extend([(a,p),(p,b)])
                elif typ==1:
                    for A in anchors:
                        if rng.random()<0.5:edges.append((p,rng.choice(A)))
                elif typ==2:
                    for A in anchors:
                        if rng.random()<0.5:edges.append((rng.choice(A),p))
            for p,q in combinations(range(k*m,n),2):
                if rng.random()<0.12:edges.append((p,q))
            out=closure(n,edges)
            if out is None:continue
            res=verify(out,anchors,R,N,rng)
            if res is None:continue
            accepted+=1;total+=1;maxball=max(maxball,res[0]);pairs+=res[1];maxu=max(maxu,res[2])
        print('k,R,N,extra',k,R,N,extra,'accepted',accepted,flush=True)
    print('PASS',total,'centered-anchor posets;',pairs,'unordered ball-pair checks; max ball',maxball,'max exceptional',maxu,flush=True)

if __name__=='__main__':main()
