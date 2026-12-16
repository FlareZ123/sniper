"""Polynomial three-color common-cut transfer (Agent52). No external packages.
Run without arguments for deterministic brute-force diagnostics.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import product
import random

C = (0, 1, 2)

def edge(h,e,u,v):
    if u>v: u,v=v,u
    return u<v<=e[u] and h[u]<h[v]

def third(a,b):
    assert a!=b
    return 3-a-b

def count_core(h,e,A,R,w):
    """A precedes R and reaches a common cut; each R vertex is scoped to A.
    Count with arbitrary nonnegative integer vertex/color weights. No word enumeration.
    """
    n=len(h); A=tuple(sorted(A)); R=tuple(sorted(R)); N=len(A)
    assert not A or min(e[v] for v in A)>=max(A)
    assert not R or A and max(A)<min(R)
    order=tuple(sorted(A,key=lambda v:-h[v])); pos={v:i for i,v in enumerate(order)}
    x={v:min((u for u in A if e[u]>=v),key=lambda u:h[u]) for v in R}
    assert all(h[x[v]]<h[v] for v in R)
    # All attainable suffix endpoint triples, with local transitions; no properness assumed.
    suffix=[set() for _ in range(N+1)]; suffix[N]={(-1,-1,-1)}
    trans=[defaultdict(list) for _ in range(N)]
    for t in range(N-1,-1,-1):
        u=order[t]
        for yy in suffix[t+1]:
            for c in C:
                y=list(yy); y[c]=max(y[c],e[u]); y=tuple(y)
                suffix[t].add(y); trans[t][y,c].append(yy)

    def stem_steps(t,y,last,required=-1):
        u=order[t]
        for c in C:
            if required not in (-1,c) or u<=last[c] or not w[u][c]: continue
            ll=list(last); ll[c]=u; ll=tuple(ll)
            for yy in trans[t].get((y,c),()):
                yield c,yy,ll,w[u][c]

    @lru_cache(None)
    def tail(t,y,last):
        if t==N: return int(y==(-1,-1,-1))
        return sum(ww*tail(t+1,yy,ll) for _,yy,ll,ww in stem_steps(t,y,last))

    def segment(t0,t1,B,palette,local,required,y0,last0):
        # t1 exclusive. Both palette colors can be forbidden by unread A stems.
        comp=[]; unseen=set(B)
        while unseen:
            v=min(unseen); bits={v:0}; queue=[v]; unseen.remove(v)
            for u in queue:
                for z in B:
                    if not edge(h,e,u,z): continue
                    if z in bits:
                        if bits[z]==bits[u]: return {}
                    else:
                        bits[z]=1-bits[u]; queue.append(z); unseen.remove(z)
            vals=[{v:palette[b^o] for v,b in bits.items()} for o in (0,1)]
            ww=[1,1]
            for o in (0,1):
                for v,c in vals[o].items(): ww[o]*=local[v][c]
            first=min((t for t in range(t0,t1) if any(edge(h,e,order[t],v) for v in bits)),default=t1)
            comp.append((tuple(bits),vals,ww,first))

        @lru_cache(None)
        def info(t,y):
            # -1 forgotten, -2 live, 0/1 pinned, -3 contradictory; -4 not assigned.
            theta=h[order[t]] if t<N else float('-inf')
            ans=[]
            for vs,vals,_,first in comp:
                if first>=t: ans.append(-4); continue
                if min(vs)>max(y[c] for c in palette): ans.append(-1); continue
                ok=[o for o in (0,1) if all(not(v<=y[c] and h[v]>theta and vals[o][v]==c) for v in vs for c in palette)]
                ans.append(ok[0] if len(ok)==1 else -2 if len(ok)==2 else -3)
            assert ans.count(-2)<=1, (t,y,B,comp,ans)
            return tuple(ans)

        states={(y0,last0,-1):1}
        for t in range(t0,t1):
            nxt=defaultdict(int); u=order[t]
            for (y,last,live),val in states.items():
                old=info(t,y)
                if -3 in old: continue
                for c,yy,ll,ww in stem_steps(t,y,last,required.get(u,-1)):
                    new=info(t+1,yy)
                    if -3 in new: continue
                    coeff=val*ww; newlive=-1; fresh=None
                    for j,(vs,vals,cw,first) in enumerate(comp):
                        if first>t or old[j]==-1: continue
                        def good(o):
                            return (new[j] not in (0,1) or new[j]==o) and all(vals[o][v]!=c or not edge(h,e,u,v) for v in vs)
                        if first<t:
                            o=live if old[j]==-2 else old[j]
                            assert o in (0,1)
                            if not good(o): coeff=0; break
                            if new[j]==-2: newlive=o
                        else:
                            opts=[o for o in (0,1) if cw[o] and good(o)]
                            if new[j]==-2: fresh=(opts,cw)
                            else: coeff*=sum(cw[o] for o in opts)
                        if not coeff: break
                    if coeff:
                        if fresh is None: nxt[yy,ll,newlive]+=coeff
                        else:
                            assert newlive==-1
                            opts,cw=fresh
                            for o in opts: nxt[yy,ll,o]+=coeff*cw[o]
            states=nxt
        out=defaultdict(int)
        for (y,last,live),val in states.items():
            st=info(t1,y)
            assert -2 not in st and live==-1
            for vs,vals,cw,first in comp:
                if first==t1:
                    val*=sum(cw[o] for o in (0,1) if all(v>y[vals[o][v]] for v in vs))
            if val: out[y,last]+=val
        return out

    @lru_cache(None)
    def solve(t,end,next_color,required_color,mins,y,last):
        if not end: return tail(t,y,last)
        upper=h[order[t-1]] if t else float('inf')
        total=0
        for start in range(end):
            run=R[start:end]; lo=h[x[run[0]]]; t1=pos[x[run[0]]]+1
            if t1<=t or any(not t<=pos[x[v]]<t1 for v in run): continue
            B=tuple(v for v in R if lo<h[v]<upper)
            if any(v>run[-1] for v in B): continue
            for a in C:
                if a==next_color or required_color not in (-1,a): continue
                req={x[v]:a for v in run}
                above=third(a,next_color) if next_color!=-1 else -1
                palette=tuple(c for c in C if c!=a)
                beta=list(mins)
                for v in run:
                    if h[v]>upper:
                        assert above!=-1
                        beta[above]=min(beta[above],v)
                for prev in ((-1,) if start==0 else tuple(c for c in C if c!=a)):
                    earlier=third(prev,a) if prev!=-1 else -1
                    local={v:list(w[v]) for v in B}
                    for v in B:
                        for c in C:
                            if c==a or (v<run[0] and c!=earlier) or mins[c]<=e[v]: local[v][c]=0
                        if above!=-1 and any(v<z<=min(e[v],run[-1]) and h[z]>upper for z in R): local[v][above]=0
                    inside=tuple(v for v in B if run[0]<=v<=run[-1])
                    choices=[(beta[c],)+tuple(v for v in inside if v<beta[c] and local[v][c]) for c in C]
                    for mm in product(*choices):
                        loc={v:list(row) for v,row in local.items()}
                        for c in C:
                            for v in inside:
                                if v<mm[c]: loc[v][c]=0
                            if mm[c]<beta[c]:
                                for d in C:
                                    if d!=c: loc[mm[c]][d]=0
                        if any(not any(loc[v]) for v in B): continue
                        for (yy,ll),value in segment(t,t1,B,palette,loc,req,y,last).items():
                            total+=value*solve(t1,start,a,prev,tuple(mm),yy,ll)
        return total
    return sum(solve(0,len(R),-1,-1,(n,n,n),y,(-1,-1,-1)) for y in suffix[0])

def count_at_cut(h,e,cut,w):
    n=len(h); A=tuple(u for u in range(cut) if e[u]>=cut-1)
    R=tuple(v for v in range(cut,n) if any(edge(h,e,u,v) for u in A))
    Z=tuple(v for v in range(n) if v not in A and v not in R)
    total=0
    for zcolors in product(C,repeat=len(Z)):
        f=dict(zip(Z,zcolors)); coeff=1
        for v,c in f.items():
            coeff*=w[v][c]
            if any(u<v and d==c and edge(h,e,u,v) for u,d in f.items()): coeff=0; break
        if not coeff: continue
        ww=[list(row) for row in w]
        for v in A+R:
            for u,c in f.items():
                if edge(h,e,u,v): ww[v][c]=0
        total+=coeff*count_core(h,e,A,R,ww)
    return total

def brute(h,e,w):
    n=len(h); f=[]
    def go(v):
        if v==n: return 1
        ans=0
        for c in C:
            if w[v][c] and all(c!=f[u] or not edge(h,e,u,v) for u in range(v)):
                f.append(c); ans+=w[v][c]*go(v+1); f.pop()
        return ans
    return go(0)

def family(m):
    # q,p,u,v,w then three private leaf blocks; all three stem colors visible.
    h=[m+2,10*m+10,0,3*m+3,6*m+6]+list(range(1,m+1))+list(range(3*m+4,4*m+4))+list(range(6*m+7,7*m+7))
    e=[4,4,4+m,4+2*m,4+3*m]+list(range(5,5+3*m))
    return h,e

if __name__=='__main__':
    rng=random.Random(5204042); k=0; nonzero=0
    for n in range(1,10):
        for _ in range(60):
            h=rng.sample(range(n),n); e=[rng.randrange(i,n) for i in range(n)]
            cut=rng.randrange(n+1); w=[[rng.randrange(4) for _ in C] for i in range(n)]
            b=brute(h,e,w); a=count_at_cut(h,e,cut,w)
            assert a==b,(h,e,cut,w,a,b); k+=1; nonzero+=bool(b)
    print('random exact full-count comparisons',k,'nonzero',nonzero)
    k=0; nonzero=0
    for n in range(4,11):
        for _ in range(40):
            cut=rng.randrange(1,n); h=rng.sample(range(n),n)
            e=[rng.randrange(cut-1,n) if i<cut else rng.randrange(i,n) for i in range(n)]
            if any(not any(edge(h,e,u,v) for u in range(cut)) for v in range(cut,n)): continue
            w=[[rng.randrange(3) for _ in C] for i in range(n)]
            b=brute(h,e,w); a=count_core(h,e,range(cut),range(cut,n),w)
            assert a==b,(h,e,cut,w,a,b); k+=1; nonzero+=bool(b)
    print('scoped common-cut comparisons',k,'nonzero',nonzero)
    for m in (1,2,3):
        h,e=family(m); n=len(h); a=count_core(h,e,range(5),range(5,n),[[1]*3 for _ in h])
        assert a==12*2**(3*m),(m,a); print('three-color run family',m,n,a)
