"""Exact reference DP for segment cliques with endpoints on k supplied lines.
Coordinates are integers or Fractions. Each cover line is a pair of distinct points.
Run directly for deterministic tests against an independent orientation oracle.
"""
from fractions import Fraction as F
from random import Random
from itertools import combinations


def cross(a, b, p):
    return (b[0]-a[0])*(p[1]-a[1])-(b[1]-a[1])*(p[0]-a[0])


def on(a, b, p):
    return cross(a,b,p)==0 and all(min(a[i],b[i])<=p[i]<=max(a[i],b[i]) for i in (0,1))


def intersects(s,t):
    a,b=s; c,d=t
    u,v,w,z=cross(a,b,c),cross(a,b,d),cross(c,d,a),cross(c,d,b)
    return ((u*v<0 and w*z<0) or on(a,b,c) or on(a,b,d) or on(c,d,a) or on(c,d,b))


def solve(segments, lines, weights=None):
    n=len(segments); weights=[1]*n if weights is None else weights
    # Point objects: all members of any clique containing a point contain it.
    best=(0,())
    for i,(p,q) in enumerate(segments):
        if p==q:
            cand=tuple(j for j,(a,b) in enumerate(segments) if on(a,b,p) and weights[j]>0)
            if sum(weights[j] for j in cand)>best[0]: best=(sum(weights[j] for j in cand),cand)
    ids=[i for i,(p,q) in enumerate(segments) if p!=q]
    if not ids: return best
    # Integer shear preserves all incidences and makes every segment nonhorizontal.
    t=next(t for t in range(n+1) if all(segments[i][1][1]-segments[i][0][1]+t*(segments[i][1][0]-segments[i][0][0])!=0 for i in ids))
    tr=lambda p:(F(p[0]),F(p[1])+t*F(p[0]))
    L=[(tr(a),tr(b)) for a,b in lines]
    S={i:tuple(sorted(map(tr,segments[i]),key=lambda p:p[1])) for i in ids}
    loc={}; P=[set() for _ in L]
    for i,(a,b) in S.items():
        for p in (a,b):
            j=next(j for j,(c,d) in enumerate(L) if cross(c,d,p)==0)
            loc[p]=j; P[j].add(p)
    P=[sorted(p) for p in P] # lexicographic order is monotone on a line
    idx={p:(j,u) for j,ps in enumerate(P) for u,p in enumerate(ps)}
    def hull(old,r): return (r,r) if old[0]<0 else (min(old[0],r),max(old[1],r))
    def meet(a,b):
        l,h=max(a[0],b[0]),min(a[1],b[1]); return (l,h) if l<=h else (1,0)
    def inrange(r,x): return r[0]<=x<=r[1]
    def interval(xs): return (min(xs),max(xs)) if xs else (1,0)
    def slope(a,b): return (b[0]-a[0])/(b[1]-a[1])
    def support(a,b):
        m=slope(a,b); return m,a[0]-m*a[1]
    # sign(p)=x_p - x_support(y_p), because each segment is lower-to-upper.
    signs={i:[[(-cross(*S[i],p)) for p in ps] for ps in P] for i in ids}
    allowed={i:[(interval([u for u,v in enumerate(vs) if v<=0]),interval([u for u,v in enumerate(vs) if v>=0])) for vs in signs[i]] for i in ids}
    for i in ids:
        for j,vs in enumerate(signs[i]):
            for r,op in zip(allowed[i][j],(lambda x:x<=0,lambda x:x>=0)):
                assert all(inrange(r,u)==op(v) for u,v in enumerate(vs))
    init=tuple(((-1,-1),(-1,-1),(0,len(ps)-1),(0,len(ps)-1)) for ps in P)
    # State: per-line lower/upper endpoint hulls and future lower/upper allowed ranges;
    # last selected support and common y-overlap of its selected segments.
    dp={(init,None,None,None):(0,())}
    for i in sorted(ids,key=lambda i:(support(*S[i]),i)):
        a,b=S[i]; key=support(a,b); jl,il=idx[a]; ju,iu=idx[b]
        new=dict(dp)
        for (state,last,lo,hi),(w,chosen) in dp.items():
            if not inrange(state[jl][2],il) or not inrange(state[ju][3],iu): continue
            good=True
            for j,(lh,uh,_,_) in enumerate(state):
                if lh[0]>=0 and any(signs[i][j][r]<0 for r in lh): good=False; break
                if uh[0]>=0 and any(signs[i][j][r]>0 for r in uh): good=False; break
            if not good: continue
            l,h=a[1],b[1]
            if last==key:
                l,h=max(l,lo),min(h,hi)
                if l>h: continue
            nxt=[]
            for j,(lh,uh,al,au) in enumerate(state):
                if j==jl: lh=hull(lh,il)
                if j==ju: uh=hull(uh,iu)
                nxt.append((lh,uh,meet(al,allowed[i][j][0]),meet(au,allowed[i][j][1])))
            st=(tuple(nxt),key,l,h); value=(w+weights[i],chosen+(i,))
            if st not in new or value[0]>new[st][0]: new[st]=value
        dp=new
    cand=max(dp.values(),key=lambda x:x[0]); return max(best,cand,key=lambda x:x[0])


def brute(S,W):
    n=len(S); adj=[sum(1<<j for j in range(n) if i!=j and intersects(S[i],S[j])) for i in range(n)]
    def f(mask):
        if not mask: return 0
        bit=mask&-mask; i=bit.bit_length()-1
        return max(f(mask^bit),W[i]+f((mask^bit)&adj[i]))
    return f((1<<n)-1)


def test():
    rng=Random(84061206); count=0
    for k in range(1,6):
        for case in range(150):
            # arbitrary cover lines, including parallel/coincident lines and repeated endpoints
            L=[]
            for j in range(k):
                a=(rng.randrange(-3,4),rng.randrange(-3,4)); d=rng.choice([(1,0),(0,1),(1,1),(1,-1),(2,1),(-1,2)])
                L.append((a,(a[0]+d[0],a[1]+d[1])))
            points=[]
            for a,b in L:
                for t in range(-2,3): points.append((a[0]+t*(b[0]-a[0]),a[1]+t*(b[1]-a[1])))
            S=[(rng.choice(points),rng.choice(points)) for _ in range(rng.randrange(1,13))]
            W=[rng.randrange(-2,8) for _ in S]
            for ww in ([1]*len(S),W):
                val,C=solve(S,L,ww); assert val==brute(S,ww),(S,L,ww,val,brute(S,ww)); assert sum(ww[i] for i in C)==val and all(intersects(S[i],S[j]) for i,j in combinations(C,2)); count+=1
    print(f'PASS {count} exact weighted/unweighted comparisons')

if __name__=='__main__': test()
