#!/usr/bin/env python3
"""Nearest common-cut witnesses + two-sided unscoped exposure.

Exact weighted count (normal=False), or count of normalized colorings
(normal=True, same feasibility, generally different count). Last pivot.
Requires pq_palette_reset49.py from the preceding Agent49 checkpoint.
"""
from collections import defaultdict
from itertools import product
import random
from pq_palette_reset49 import graph,setup,add,m_add,m_mul,brute


def gap_data(h,data,weights):
    g,p,X,L,Z,*_=data
    xs=sorted(X); gaps=[]; info={}
    for i in range(len(xs)+1):
        a=xs[i-1] if i else -1; b=xs[i] if i<len(xs) else p
        zz={z for z in Z if a<z<b}
        stable=bool(xs) and (a<0 or h[a]==min(h[x] for x in xs[:i])) and (b==p or h[b]==max(h[x] for x in xs[i:]))
        regular=stable and not any(g[z]&zz for z in zz) and all(weights[z][1] and weights[z][2] for z in zz)
        gaps.append((a,b,zz,regular))
        for z in zz: info[z]=(a,b,regular)
    return xs,gaps,info


def feasible_extrema(k,ext,data):
    g,p,X,L,Z,K,sig,comp,*_=data
    l=ext[:2]; r=ext[2:]
    for comp0 in K:
        ok=False
        for bit in (0,1):
            good=True
            for x in comp0:
                t=sig[x]^bit
                if x<k:
                    good &= x<=l[t] and x!=l[1-t]
                else:
                    good &= x>=r[t] and x!=r[1-t]
            if good: ok=True; break
        if not ok: return False
    return True


def possible_extrema(k,xs,p,data):
    """All feasible tuples, polynomial: nearest X overall fixes one of each pair."""
    left=[x for x in xs if x<k]; right=[x for x in xs if x>=k]
    lp=[(-1,-1)] if not left else [(a,left[-1]) for a in [-1]+left[:-1]]+[(left[-1],a) for a in [-1]+left[:-1]]
    rp=[(p,p)] if not right else [(a,right[0]) for a in right[1:]+[p]]+[(right[0],a) for a in right[1:]+[p]]
    for l,r in product(lp,rp):
        ext=l+r
        if feasible_extrema(k,ext,data): yield ext


def in_segment(v,t,ext): return ext[t]<v<ext[2+t]


def eligible(v,t,ext,g,weights=None):
    """For v in t's segment, boundary witnesses decide exact availability."""
    return in_segment(v,t,ext) and ext[t] not in g[v] and ext[2+t] not in g[v] and (weights is None or bool(weights[v][t+1]))


def normalized_color(z,t,ext,info,p):
    """z is in t's segment. Its gap boundaries are known there."""
    a,b,regular=info[z]
    if not regular: return None
    assert in_segment(z,t,ext)
    colors=[]
    if a>=0:
        assert ext[t]<=a
        colors.append(t if a==ext[t] else 1-t)
    if b<p:
        assert b<=ext[2+t]
        colors.append(t if b==ext[2+t] else 1-t)
    return colors[0]+1 if len(set(colors))==1 else None


def active(k,ext,data,weights,info,normal):
    g,p,X,L,Z,K,sig,comp,H,*_=data
    A=[]
    for z in sorted(Z):
        for t in (0,1):
            if not eligible(z,t,ext,g,weights): continue
            if normal and normalized_color(z,t,ext,info,p) is not None: continue
            if any((v<k)!=(z<k) and eligible(v,t,ext,g,weights) for v in H[z]):
                A.append(z); break
    return tuple(A)


def exposure_width(h,data,weights,normal=False):
    xs,gaps,info=gap_data(h,data,weights); p=data[1]
    return max((len(active(k,ext,data,weights,info,normal)) for k in range(p+1)
                for ext in possible_extrema(k,xs,p,data)),default=0)


def count_fixed(h,e,weights,data,normal=False):
    g,p,X,L,Z,K,sig,comp,H,F,*_=data
    xs,gaps,info=gap_data(h,data,weights)
    # X components contiguous; orientation bit held inside component only.
    maxK={k[-1] for k in K}; minK={k[0] for k in K}
    cache={}
    def get_active(k,ext):
        key=k,ext
        if key not in cache: cache[key]=active(k,ext,data,weights,info,normal)
        return cache[key]
    # State (last0,last1,next0,next1, current component bit, live Z assignments).
    init=[(ext,-1,()) for ext in possible_extrema(0,xs,p,data)]
    states=[set(init)]; mats=[]; max_active=0
    for v in range(p):
        M0,M1={},{}; nxt=set()
        for st in states[-1]:
            ext,bit,old=st; old=dict(old)
            if v in X:
                if (ext[2]==v)==(ext[3]==v): continue
                t=0 if ext[2]==v else 1
                b=sig[v]^t
                if v not in minK and bit!=b: continue
                if not weights[v][t+1]: continue
                choices=[]
                for r in [x for x in xs if x>v]+[p]:
                    ex=list(ext); ex[t]=v; ex[2+t]=r; ex=tuple(ex)
                    if ex[2]==ex[3] and ex[2]!=p: continue
                    if not feasible_extrema(v+1,ex,data): continue
                    choices.append((ex,-1 if v in maxK else b,weights[v][t+1]))
            else: choices=[(ext,bit,1)]
            for ex,b,w0 in choices:
                A=get_active(v+1,ex); max_active=max(max_active,len(A))
                newz=[z for z in A if z not in old]
                dom=[[c for c in range(3) if weights[z][c]] for z in newz]
                for vals in product(*dom):
                    live=old.copy(); live.update(zip(newz,vals))
                    st2=(ex,b,tuple((z,live[z]) for z in A))
                    def emit(s,w,score):
                        if not w: return
                        nxt.add(st2); mat=M1 if s else M0
                        key=st,st2; mat[key]=add(mat.get(key),(score,w))
                    if v in X:
                        emit(0,w0,0); continue
                    if v in Z:
                        nc=normalized_color(v,0,ext,info,p) if normal else None
                        if nc is not None:
                            assert v not in live; colors=(nc,)
                        elif v in live: colors=(live[v],)
                        else: colors=(0,1,2)
                        deg=outdeg=0
                    else:
                        # X-only availability, not list restrictions, for covered-edge score.
                        ts=[t for t in (0,1) if eligible(v,t,ext,g)]
                        assert len(ts)<=1
                        colors=(0,)+(tuple(t+1 for t in ts))
                        ff=[u for u in F[v] if any(eligible(u,t,ext,g) for t in ts)]
                        deg=len(ff); outdeg=sum(u>v for u in ff)
                    for c in colors:
                        if not weights[v][c]: continue
                        # At a scoped endpoint check all its live unscoped neighbors;
                        # at unscoped endpoint check only other unscoped neighbors.
                        if c and any(u in H[v] and t==c for u,t in live.items()): continue
                        sel=int(c==0); emit(sel,weights[v][c],sel*deg-outdeg)
        mats.append((M0,M1)); states.append(nxt)
        if not nxt: return 0,max_active
    final={st for st in states[-1] if st[0][2:]==(p,p) and st[1]==-1 and not st[2]}
    # A38/A55 highest selected stem grammar, with nearest-witness score.
    table={}
    for a in range(p+1):
        table[a,a]={(st,st):(0,1) for st in states[a]}
        for b in range(a+1,p+1): table[a,b]=m_mul(table[a,b-1],mats[b-1][0])
    for v in sorted(L,key=lambda v:h[v]):
        new=table.copy()
        for a in range(v+1):
            A=m_mul(table[a,v],mats[v][1])
            if not A: continue
            for b in range(e[v]+1,p+1):
                new[a,b]=m_add(table[a,b],m_mul(A,table[v+1,b]))
        table=new
    answer=None
    for (a,b),value in table[0,p].items():
        if b in final: answer=add(answer,value)
    assert answer is None or answer[0]<=0
    return (answer[1] if answer is not None and answer[0]==0 else 0),max_active


def count(h,e,weights,normal=False):
    data=setup(h,e)
    if data is None: return 0,0
    answer=width=0
    for c in range(3):
        if weights[-1][c]:
            order=[c]+[a for a in range(3) if a!=c]
            w=[tuple(row[a] for a in order) for row in weights]
            a,b=count_fixed(h,e,w,data,normal)
            answer+=a*w[-1][0]; width=max(width,b)
    return answer,width


def brute_normal(h,e,weights):
    """Independent exact enumeration of normalized colorings, not DP helpers."""
    data=setup(h,e)
    if data is None: return 0
    g,p,X,L,Z,*_=data; col=[-1]*len(h)
    order=sorted(range(len(h)),key=lambda v:-len(g[v]))
    def norm_ok():
        c=col[p]; others=[t for t in range(3) if t!=c]
        w=[tuple(row[t] for t in [c]+others) for row in weights]
        _,gaps,_=gap_data(h,data,w)
        for a,b,zz,reg in gaps:
            cs={col[x] for x in (a,b) if 0<=x<p}
            if reg and len(cs)==1 and any(col[z]!=next(iter(cs)) for z in zz): return False
        return True
    def go(i):
        if i==len(h): return int(norm_ok())
        v=order[i]; a=0
        for c in range(3):
            if weights[v][c] and all(col[u]!=c for u in g[v]):
                col[v]=c; a+=weights[v][c]*go(i+1); col[v]=-1
        return a
    return go(0)


def dual_family(m,q):
    # X star (two leaves before Z, center afterward); q scoped tails see Z+leaves.
    h=[]; e=[]
    for i in range(m):
        b=(q+10)*(m-i); a=len(h)
        h.extend(b+j for j in range(q,0,-1)); h.extend((b+q+4,b+q+3,b+q+2,b+q+5))
        e.extend([a+q+2]*q); e.extend((-1,-1,a+q+2,-1))
    h.extend((q+10)*(m+1)+j for j in range(q+1)); p=len(h)-1
    e.extend(range(p-q,p+1)); e=[p if v==-1 else v for v in e]
    return h,e


def normalization_family(m,q):
    # Independent X,Z; each Z sees local U and private V, plus high hubs.
    h=[]; e=[]
    for i in range(m):
        b=6*(m-i); a=len(h); h.extend((b+1,b+5,b+3))
        e.extend((a+2,-1,3*m+1+q+(m-1-i)))
    h.append(5); e.append(-1) # extra final X, so each Z has two X boundaries
    h.extend(6*m+10+j for j in range(q))
    h.extend(6*i+10 for i in range(m)); h.append(6*m+10+q)
    p=len(h)-1; e.extend(range(3*m+1,p+1)); e=[p if v==-1 else v for v in e]
    return h,e


def test():
    rng=random.Random(4920261212); comparisons=mixed=0; distinct=0; extchecks=0
    for n in range(1,11):
        for _ in range(100):
            h=rng.sample(range(n-1),n-1)+[n-1]; e=[rng.randrange(i,n) for i in range(n)]
            # Include many full-list cases; otherwise independent random weights.
            w=[(1,1,1)]*n if _%3==0 else [tuple(rng.randrange(3) for _ in range(3)) for _ in h]
            a,wa=count(h,e,w); b=brute(h,e,w); assert a==b,(h,e,w,a,b)
            c,wc=count(h,e,w,True); d=brute_normal(h,e,w); assert c==d,(h,e,w,c,d)
            assert bool(a)==bool(c); distinct+=a!=c; comparisons+=1
            data=setup(h,e)
            if not data: continue
            g,p,X,L,Z,K,sig,comp,*_=data; mixed+=bool(X and Z and L-Z)
            # Check every true orientation and every cut: nearest witness + all
            # scoped edge queries, and exact enumeration of feasible extrema.
            xs,gaps,info=gap_data(h,data,w); all_ex=[set() for _ in range(p+1)]
            for bits in product((0,1),repeat=len(K)):
                color={x:sig[x]^bits[comp[x]] for x in X}
                for k in range(p+1):
                    ext=tuple(max((x for x in X if x<k and color[x]==t),default=-1) for t in (0,1))+tuple(min((x for x in X if x>=k and color[x]==t),default=p) for t in (0,1))
                    all_ex[k].add(ext)
                    if k in L:
                        for t in (0,1):
                            ok=not any(color[x]==t for x in g[k]&X)
                            assert eligible(k,t,ext,g)==ok
                            for u in g[k]&L:
                                assert (ok and eligible(u,t,ext,g))==(ok and not any(color[x]==t for x in g[u]&X))
                    extchecks+=1
            for k in range(p+1): assert set(possible_extrema(k,xs,p,data))==all_ex[k]
    for m,q in [(1,2),(2,2),(3,3),(4,4),(8,5)]:
        h,e=dual_family(m,q); w=[(1,1,1)]*len(h); data=setup(h,e)
        assert data[-2]==q,(m,q,data[-2:]); assert exposure_width(h,data,w)==1
        a,wa=count(h,e,w); assert a==3*(2*(2**q+2))**m and wa<=1,(m,q,a,wa)
        print('dual family',m,q,len(h),'w',data[-2],'exposure',wa,'count',a,flush=True)
    for m,q in [(2,2),(3,2),(4,3),(6,3),(8,4)]:
        h,e=normalization_family(m,q); w=[(1,1,1)]*len(h); data=setup(h,e)
        assert len(data[4])==m and data[-2]==m
        assert exposure_width(h,data,w)==m
        assert exposure_width(h,data,w,True)<=3
        a,wa=count(h,e,w,True); assert a>0 and wa<=3
        if m<=4: assert a==brute_normal(h,e,w)
        print('normal family',m,q,len(h),'w',data[-2],'normalized exposure',wa,'normalized count',a,flush=True)
    print('PASS',comparisons,'exact and normalized weighted comparisons each;',mixed,'mixed scope;',distinct,'counts changed by normalization;',extchecks,'true-word cut witness/extrema checks',flush=True)


if __name__=='__main__': test()
