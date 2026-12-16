"""Exact weighted List-3 counter for the independent-residual maximum-height split.

Input: distinct integer heights h; e[i] is last anchor reached (i <= e[i] < n).
Edge i<j iff j<=e[i] and h[i]<h[j]. Weights w[i][c]>=0.
Run --test for deterministic exhaustive/brute comparisons and separation families.
"""
from collections import defaultdict
from itertools import product, permutations
from random import Random
import sys


def graph(h, e):
    n = len(h)
    g = [set() for _ in h]
    for i in range(n):
        for j in range(i+1, e[i]+1):
            if h[i] < h[j]:
                g[i].add(j); g[j].add(i)
    return g


def split(h, e, g):
    p = max(range(len(h)), key=h.__getitem__)
    X = set(g[p]); L = set(range(p)) - X; R = set(range(p+1, len(h)))
    assert X <= set(range(p))
    if any(g[u] & L for u in L) or any(g[u] & R for u in R):
        raise ValueError('residual left and right must be independent')
    assert all(not(g[u] & R) for u in L)
    side = {}; blocks = []
    for x in sorted(X):
        if x in side: continue
        side[x] = 0; todo = [x]; block = []
        while todo:
            u = todo.pop(); block.append(u)
            for v in g[u] & X:
                if v not in side: side[v] = 1-side[u]; todo.append(v)
                elif side[v] == side[u]: return None
        blocks.append(sorted(block))
    idx = {x:k for k,B in enumerate(blocks) for x in B}
    assert [x for B in blocks for x in B] == sorted(X)
    assert all(min(h[x] for x in A)>max(h[x] for x in B)
               for A,B in zip(blocks,blocks[1:]))
    return p,L,R,X,blocks,side,idx


def count(h,e,w):
    if not h: return 1
    assert len(set(h))==len(h) and len(e)==len(w)==len(h)
    assert all(i<=z<len(h) for i,z in enumerate(e))
    assert all(len(v)==3 and min(v)>=0 for v in w)
    g=graph(h,e); data=split(h,e,g)
    if data is None: return 0
    p,L,R,X,B,side,idx=data; s=len(B)
    single=[len(C)==1 for C in B]
    def ci(x): return idx[x] if x is not None else -1
    def frontier(M): return max(0,min(map(ci,M)))
    def recover(k,M,rep):
        assert k>=frontier(M) and rep[k] is not None
        d,f=M
        if ci(d)==k: return side[d]
        if ci(f)==k: return 1-side[f]
        if k>ci(d):
            assert k<ci(f)
            return 1-side[rep[k]]
        assert k>ci(f) and k<ci(d)
        return side[rep[k]]
    left=[[] for _ in B]; constant=[]; forced=[]
    last_nontriv=-1; prev_nt=[]
    for k in range(s):
        prev_nt.append(last_nontriv)
        if not single[k]: last_nontriv=k
    for u in L:
        N=g[u]&X
        if not N: constant.append(u); continue
        a=min(idx[x] for x in N); b=max(idx[x] for x in N)
        assert all(set(B[k])<=N for k in range(a+1,b))
        Sa={side[x] for x in N if idx[x]==a}
        Sb={side[x] for x in N if idx[x]==b}
        if len(Sa)==2 or len(Sb)==2 or any(not single[k] for k in range(a+1,b)):
            forced.append(u); continue
        assert len(Sa)==len(Sb)==1
        left[b].append((u,a,next(iter(Sa)),next(iter(Sb))))
    events=sorted([(-e[x],0,x) for x in X]+[(-y,1,y) for y in R])
    answer=0
    for c in range(3):
        if not w[p][c]: continue
        col=[z for z in range(3) if z!=c]
        ow=[]
        for C in B:
            z=[1,1]
            for x in C:
                for b in (0,1): z[b]*=w[x][col[side[x]^b]]
            ow.append(z)
        base=w[p][c]
        for u in constant: base*=sum(w[u])
        for u in forced: base*=w[u][c]
        if not base: continue
        # left state: last singleton index of each color; previous nonsingleton orientation.
        def left_step(k,b,Ls):
            last=list(Ls[:2]); old=Ls[2]
            if single[k]: last[b^side[B[k][0]]]=k
            z=1
            for u,a,sa,sb in left[k]:
                mask=(int(last[0]>=a) | (int(last[1]>=a)<<1))
                if not single[k]: mask|=1<<(sb^b)
                if a<k and not single[a]:
                    assert prev_nt[k]==a and old in (0,1)
                    mask|=1<<(sa^old)
                z*=w[u][c]+sum(w[u][col[t]] for t in (0,1) if not(mask>>t&1))
            return (last[0],last[1],old if single[k] else b),z
        def advance(vec,k,opts):
            out=defaultdict(int)
            for b,coef in opts:
                if not coef: continue
                for st,v in vec.items():
                    ns,z=left_step(k,b,st)
                    if z: out[ns]+=v*coef*z
            return out
        # D maps right minimum-vertex pairs to vectors of left states.
        D={(None,None):{(-1,-1,-1):base}}
        rep=[None]*s
        for _,typ,v in events:
            if typ:
                ND={}
                for M,vec in D.items():
                    z=w[v][c]+sum(w[v][col[t]] for t in (0,1)
                                   if M[t] is None or h[M[t]]>h[v])
                    if z: ND[M]={st:a*z for st,a in vec.items()}
                D=ND; continue
            k=idx[v]; first=rep[k] is None; ND={}
            for M,vec in D.items():
                f=frontier(M)
                if k<f:
                    dest=ND.setdefault(M,defaultdict(int))
                    for st,a in vec.items(): dest[st]+=a
                    continue
                opts=(0,1) if first else (recover(k,M,rep),)
                for b in opts:
                    coef=ow[k][b] if first else 1
                    if not coef: continue
                    t=side[v]^b; new=list(M)
                    if M[t] is None or h[v]<h[M[t]]: new[t]=v
                    new=tuple(new); nf=frontier(new); assert nf>=f
                    tmp=vec
                    for j in range(f,nf):
                        if j==k: choices=((b,1),)
                        elif rep[j] is not None: choices=((recover(j,M,rep),1),)
                        else: choices=tuple(enumerate(ow[j]))
                        tmp=advance(tmp,j,choices)
                    dest=ND.setdefault(new,defaultdict(int))
                    for st,a in tmp.items(): dest[st]+=a*coef
            if first: rep[k]=v
            D=ND
        assert all(x is not None for x in rep)
        for M,vec in D.items():
            for k in range(frontier(M),s):
                vec=advance(vec,k,((recover(k,M,rep),1),))
            answer+=sum(vec.values())
    return answer


def brute(g,w):
    n=len(g); a=[-1]*n; order=sorted(range(n),key=lambda x:-len(g[x]))
    def dfs(k):
        if k==n:return 1
        x=order[k]; ban={a[y] for y in g[x] if a[y]>=0}; z=0
        for t in range(3):
            if t not in ban and w[x][t]:
                a[x]=t; z+=w[x][t]*dfs(k+1); a[x]=-1
        return z
    return dfs(0)


def family(m,q):
    """H, U_m,...,U_1, P, W_1,...,W_(m-1); U_m has a K_(q,q) component."""
    names=[('H',0,a) for a in range(q)]
    for i in range(m,0,-1):
        names += [('U',i,a) for a in range(2*q if i==m else q)]
    names += [('P',0,0)]
    for j in range(1,m): names += [('W',j,a) for a in range(q)]
    pos={x:i for i,x in enumerate(names)}; h=[];e=[]
    for v in names:
        t,i,a=v
        if t=='H': h.append(-a); e.append(pos['U',1,q-1])
        elif t=='U':
            # Across U_m's two q-element shores the heights increase.
            off=(a//q)*2*q + q-1-a%q
            h.append(10*q*i+off); e.append(pos['W',min(i,m-1),q-1])
        elif t=='P': h.append(10*q*(m+1)); e.append(pos[v])
        else: h.append(10*q*(i+1)+4*q+q-1-a); e.append(pos[v])
    return h,e,names


def old_guard_bound(g):
    """A84 literal static recurrence (no singleton propagation)."""
    n=len(g); L=[max({i}|{j for j in g[i] if j>i}) for i in range(n)]
    D={}
    def val(a,b): return D.get((a,b),0)
    for length in range(1,n+1):
        for a in range(n-length+1):
            b=a+length-1; V={i for i in range(a,b+1) if L[i]<=b}
            if not V: D[a,b]=0; continue
            best=10**10000
            for j in sorted(V):
                X={i for i in V if i<j<=L[i]}
                if not X<=g[j]:continue
                R=V-X-{j}; side={}; groups=defaultdict(int); bad=False
                for x in sorted(X):
                    if x in side:continue
                    side[x]=0;todo=[x]; A=[set(),set()]
                    while todo:
                        u=todo.pop();A[side[u]]|=g[u]&R
                        for v in g[u]&X:
                            if v not in side:side[v]=1-side[u];todo.append(v)
                            elif side[v]==side[u]:bad=True
                    groups[tuple(sorted(map(lambda z:tuple(sorted(z)),A)))]+=1
                if bad:best=1;break
                B=3
                for (A,C),k in groups.items():B*=1 if A==C else (2 if k==1 else 3)
                best=min(best,B*(1+val(a,j-1)+val(j+1,b)))
            for k in range(a,b):
                if all(L[i]<=k for i in V if i<=k):
                    best=min(best,1+val(a,k)+val(k+1,b))
            D[a,b]=best
    return val(0,n-1)


def test():
    rng=Random(2812); ex=0; rnd=0; rejected=0; special=0
    # Exhaustive heights and endpoint patterns through n=5.
    for n in range(1,6):
        for h in permutations(range(n)):
            for e in product(*(range(i,n) for i in range(n))):
                g=graph(h,e)
                try: data=split(h,e,g)
                except ValueError: continue
                w=[[rng.randrange(3) for _ in range(3)] for i in h]
                assert count(h,e,w)==brute(g,w),(h,e,w)
                ex+=1
    for _ in range(20000):
        n=rng.randrange(1,13); h=list(range(n)); rng.shuffle(h)
        e=[rng.randrange(i,n) for i in range(n)]; g=graph(h,e)
        try: data=split(h,e,g)
        except ValueError: rejected+=1; continue
        w=[[rng.randrange(4) for _ in range(3)] for i in h]
        assert count(h,e,w)==brute(g,w),(h,e,w)
        rnd+=1
        if data and data[1] and data[2] and len(data[4])>=2 and any(len(b)>1 for b in data[4]):special+=1
    for m in range(3,10):
        h,e,names=family(m,1);g=graph(h,e)
        w=[[rng.randrange(3) for _ in range(3)] for i in h]
        assert count(h,e,w)==brute(g,w)
        W=old_guard_bound(g);assert W>=2**(m//2)
        print('family',m,1,len(h),'old W',W)
    for m,q in [(4,2),(5,3),(8,4),(12,5),(18,8)]:
        h,e,names=family(m,q); w=[[1,1,1] for _ in h]
        z=count(h,e,w); assert z>0
        print('large family',m,q,len(h),'count bit length',z.bit_length())
    print('PASS',ex,'exhaustive shapes,',rnd,'random accepted,',rejected,'outside class,',special,'two-sided nonsingleton random')

if __name__=='__main__':
    if '--test' in sys.argv:test()
