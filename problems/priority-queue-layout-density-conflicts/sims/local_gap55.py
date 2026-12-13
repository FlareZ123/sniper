#!/usr/bin/env python3
"""Run-local gap covers: exact decision, or exact ordered matrices with all Z pinned.
Requires height_run55.py and gap_witness55.py, from the two earlier archives.
"""
from bisect import bisect_right
from itertools import product
import random
from height_run55 import Diagram, Machine, COLORS, third, zero, eye, add, mul, nc_eval, literal, full_literal
from gap_witness55 import GapDiagram

class LocalGap(GapDiagram):
    def __init__(self,h,e,P,cover=None,mode='decision',cap=None,proper_runs=False):
        n=len(h); assert len(set(h))==n and len(e)==n and all(i<=e[i]<n for i in range(n))
        self.h=tuple(h); self.e=tuple(e);self.P=tuple(sorted(P));self.n=n;self.q=len(P)
        assert self.q and mode in ('decision','matrix')
        self.mode=mode;self.cap=cap;self.proper_runs=proper_runs
        pset=set(P);self.U=tuple(i for i in range(n) if i not in pset)
        self.adj=[set() for _ in h]
        for u in range(n):
            for v in range(u+1,e[u]+1):
                if (u in pset)!=(v in pset):
                    p,z=(u,v) if u in pset else (v,u)
                    assert h[p]>h[z]
                if h[u]<h[v]:self.adj[u].add(v);self.adj[v].add(u)
        self.I={};zs=[]
        for u in self.U:
            ids=[j for j,p in enumerate(self.P) if p in self.adj[u]]
            if not ids:zs.append(u);continue
            assert ids==list(range(ids[0],ids[-1]+1)) and ids[0]==bisect_right(self.P,u)
            self.I[u]=(ids[0],ids[-1])
        self.S=tuple(sorted(self.I));self.Z=tuple(zs);self.zset=set(zs)
        self.gaps=[[] for _ in range(self.q+1)]
        for z in zs:
            j=bisect_right(self.P,z);self.gaps[j].append(z)
            if j<self.q:assert e[z]<self.P[j]
            assert all(bisect_right(self.P,w)==j for w in self.adj[z]&self.zset)
        self.uedges=[(u,v) for u in self.S for v in self.adj[u] if u<v and v in self.I]
        for u,v in self.uedges:
            a,b=self.I[u];c,d=self.I[v];assert a<=c<=b+1
        if mode=='matrix':assert cover is None or set(cover)==self.zset;cover=self.zset
        elif cover is None:cover=set().union(*(min_cover(self.adj,G) for G in self.gaps))
        self.cover=set(cover);assert self.cover<=self.zset
        self.K=[tuple(z for z in G if z in self.cover) for G in self.gaps]
        self.J=[tuple(z for z in G if z not in self.cover) for G in self.gaps]
        assert all(not(self.adj[z]&(self.zset-self.cover)) for z in self.zset-self.cover)
        self._wit_cache={};self._run_cache={}

    def run_ok(self,run):
        if run is None:return True
        if run not in self._run_cache:
            l,r,t=run
            ok=self.cap is None or sum(map(len,self.K[l:r+2]))<=self.cap
            if self.proper_runs:
                ok=ok and not any(v in self.adj[u] for i,u in enumerate(self.P[l:r+1]) for v in self.P[l+i+1:r+1])
            self._run_cache[run]=ok
        return self._run_cache[run]

    def load(self,run):
        l,r,_=run;return sum(map(len,self.K[l:r+2]))

    def max_proper_load(self):
        return max(self.load((l,r,0)) for l in range(self.q) for r in range(l,self.q)
                   if not any(v in self.adj[u] for i,u in enumerate(self.P[l:r+1]) for v in self.P[l+i+1:r+1]))

    def witnesses(self,prev,cur):
        if prev is None or cur is None:return (None,)
        key=(prev,cur)
        if key not in self._wit_cache:
            if not self.run_ok(prev) or not self.run_ok(cur):self._wit_cache[key]=();return ()
            j=cur[0];wits=GapDiagram.witnesses(self,prev,cur)
            self._wit_cache[key]=tuple((w,cs) for w in wits for cs in product(COLORS,repeat=len(self.K[j])))
        return self._wit_cache[key]

    def local(self,W,wi,wj,M,d):
        prev,cur,nxt=W[1:4];l,r,t=cur
        if not self.run_ok(cur):return zero(d)
        if self.mode=='decision':assert d==1
        C=tuple(u for u in self.S if l<=self.I[u][0] and self.I[u][1]<=r);Cset=set(C)
        if any(not any(M[v][t]) for v in self.P[l:r+1]):return zero(d)
        fixed={}
        for u in self.S:
            a,b=self.I[u]
            if a<=r and b>=l:
                z=self._info(u,2,W)
                if z==-1:return zero(d)
                if l<=a<=r and z is not None:
                    if not any(M[u][z]):return zero(d)
                    fixed[u]=z
        for u,v in self.uedges:
            if v in fixed:
                z=self._near(u,W)
                if z==-1 or z==fixed[v]:return zero(d)
        allowed={u:{c for c in COLORS if c!=t and any(M[u][c])} for u in C}
        for v in C:
            for u in self.adj[v]&self.I.keys():
                if u in Cset:continue
                z=self._near(u,W)
                if z==-1:return zero(d)
                if z is not None:allowed[v].discard(z)
        boundary={}
        if prev is not None:
            w,cs=wi
            for v,ls in self.pins(prev,cur,w).items():allowed[v].intersection_update(ls)
            boundary.update(zip(self.K[l],cs))
        if nxt is not None:
            w,cs=wj
            if w[0] is not None:
                c=third(t,nxt[2]);v0=w[0]
                for v in C:
                    if v0 in self.adj[v]:allowed[v].discard(c)
            boundary.update(zip(self.K[r+1],cs))
        # Incoming/outgoing boundary cover assignments are shared states. Interior
        # and terminal gap covers are guessed only within this run transfer.
        internal=tuple(z for j in range(l+1,r+1) for z in self.K[j])
        if prev is None:internal+=self.K[l]
        if nxt is None:internal+=self.K[r+1]
        # Residual independent Z are assigned exactly as in the earlier lemma.
        zlocal={z:set() for j in range(l+1,r+1) for z in self.J[j]}
        if prev is None:zlocal.update((z,set()) for z in self.J[l])
        else:
            A,B=self.sides(prev,cur)
            for z in self.J[l]:
                side,bans=self.predict_gap(z,prev,cur,wi[0],A,B)
                if side==1:zlocal[z]=bans
        if nxt is None:zlocal.update((z,set()) for z in self.J[r+1])
        else:
            A,B=self.sides(cur,nxt)
            for z in self.J[r+1]:
                side,bans=self.predict_gap(z,cur,nxt,wj[0],A,B)
                if side==0:zlocal[z]=bans
        zbase={}
        for z,bans in zlocal.items():
            az={c for c in COLORS if any(M[z][c])}-bans
            for u in self.adj[z]&self.I.keys():
                x=self._near(u,W)
                if x==-1:return zero(d)
                if x is not None:az.discard(x)
            zbase[z]=az
        result=zero(d)
        for colors in product(COLORS,repeat=len(internal)):
            pin=dict(boundary);pin.update(zip(internal,colors))
            # Cover vertices at either adjacent gap may have neighbors in this
            # run or next/previous, all fixed-cover/forced checks are local.
            if any(not any(M[z][c]) for z,c in pin.items()):continue
            if any(pin[v]==c for z,c in pin.items() for v in self.adj[z] if v in pin):continue
            bad=False
            for z,c in pin.items():
                for u in self.adj[z]&self.I.keys():
                    x=self._near(u,W)
                    if x==-1 or x==c:bad=True;break
                if bad:break
            if bad:continue
            al={v:ls.copy() for v,ls in allowed.items()}
            for v in C:
                for z in self.adj[v]&pin.keys():al[v].discard(pin[z])
            for z,ls in zbase.items():
                az=ls-{pin[v] for v in self.adj[z]&pin.keys()}
                if not az:bad=True;break
                if t not in az:al[z]=az
                # Otherwise choose t canonically; remaining unpinned Z are independent.
            if bad or any(not ls for ls in al.values()):continue
            groups=[];pal=tuple(c for c in COLORS if c!=t)
            for vs,par in self.components(al):
                if par is None:bad=True;break
                opts=[]
                for o in (0,1):
                    cs=tuple(pal[par[v]^o] for v in vs)
                    if all(c in al[v] for v,c in zip(vs,cs)):opts.append(cs)
                if not opts:bad=True;break
                groups.append((vs,opts))
            if bad:continue
            if self.mode=='decision':return (1,)
            assert not zlocal and set(al)==Cset
            low=0 if l==0 else self.P[l-1]+1
            high=self.n-1 if nxt is None else self.P[r]
            block=dict(fixed);block.update((p,t) for p in self.P[l:r+1]);block.update((z,c) for z,c in pin.items() if low<=z<=high)
            assert set(range(low,high+1))==set(block)|Cset
            groups += [((v,),[(c,)]) for v,c in block.items()]
            val=nc_eval(low,high+1,groups,lambda v,c:M[v][c],lambda _:eye(d),zero(d),add,lambda a,b:mul(a,b,d))
            result=add(result,val)
        return result

    def compile(self,M,d,alphabet=COLORS):
        # Same actual five-run layered compiler, but omit impossible or
        # over-cap runs before allocating boundary-color state products.
        q=self.q
        def successors(prev,initial=False):
            if prev is None and not initial:return (None,)
            l=0 if initial else prev[1]+1
            if l==q:return (None,)
            return tuple(run for r in range(l,q) for c in alphabet if initial or c!=prev[2]
                         for run in [(l,r,c)] if self.run_ok(run))
        init=set()
        for r0 in successors(None,True):
            for r1 in successors(r0):
                for r2 in successors(r1):
                    for w1 in self.witnesses(r0,r1):init.add((None,None,r0,r1,r2,None,w1))
        layers=[init];edges=[];cache={};END=('end',)
        for j in range(q):
            out={c:{} for c in alphabet};states=set()
            for s in layers[-1]:
                p2,p1,cur,n1,n2,wi,wj=s;l,r,c=cur
                if j<r:out[c][s,s]=eye(d);states.add(s);continue
                if s not in cache:cache[s]=self.local(s[:5],wi,wj,M,d)
                W=cache[s]
                if not any(W):continue
                if n1 is None:
                    assert j==q-1 and n2 is None and wj is None
                    out[c][s,END]=W;states.add(END);continue
                for n3 in successors(n2):
                    for wk in self.witnesses(n1,n2):
                        t=(p1,cur,n1,n2,n3,wj,wk)
                        assert (s,t) not in out[c];out[c][s,t]=W;states.add(t)
            edges.append(out);layers.append(states)
        return Machine(layers,edges,d,END)

def min_cover(adj,vertices):
    # Exact FPT endpoint branching with iterative budget; independent gap calls.
    edges=[(u,v) for u in vertices for v in adj[u] if u<v and v in vertices]
    def rec(E,k):
        if not E:return set()
        if not k:return None
        for w in E[0]:
            ans=rec([e for e in E if w not in e],k-1)
            if ans is not None:return ans|{w}
        return None
    for k in range(len(vertices)+1):
        ans=rec(edges,k)
        if ans is not None:return ans
    raise AssertionError('unreachable')

def random_diagram(rng,n,q,mode,cap=None,proper_runs=False):
    P=tuple(sorted(rng.sample(range(n),q)));U=[i for i in range(n) if i not in P]
    h=[None]*n;hs=list(range(len(U)));rng.shuffle(hs)
    for i,x in zip(U,hs):h[i]=x
    hs=list(range(len(U),n));rng.shuffle(hs)
    for i,x in zip(P,hs):h[i]=x
    e=[rng.randrange(i,n) for i in range(n)]
    return LocalGap(h,e,P,mode=mode,cap=cap,proper_runs=proper_runs)

def family(m,k=None,mode='decision',proper_runs=True):
    # Nested matching block followed by m consecutive matching edges, each
    # with a Z star of k leaves, and complete A--Z--B bipartite attachments.
    assert m>=2;k=m*m if k is None else k
    S=[('S',i) for i in range(2)];P=[('P',i) for i in range(4*m)]
    order=S+P[:2*m];he={};end={};hs=0
    for j in range(m):
        L=[('L',j,i) for i in range(m)];A=[('A',j,i) for i in range(m)];Z=[('Z',j,i) for i in range(k+1)];B=[('B',j,i) for i in range(m)]
        p,q=P[2*m+2*j:2*m+2*j+2];order+=L+A+[p]+Z+B+[q]
        for v in reversed(L):he[v]=hs;hs+=1;end[v]=p
        for v in reversed(A):he[v]=hs;hs+=1;end[v]=Z[-1]
        he[Z[0]]=hs;hs+=1;end[Z[0]]=B[-1]
        for v in reversed(Z[1:]):he[v]=hs;hs+=1;end[v]=B[-1]
        for v in reversed(B):he[v]=hs;hs+=1;end[v]=q
    # Unique bands across gadgets. Earlier S both higher than all U but below P.
    for v in reversed(S):he[v]=hs;hs+=1;end[v]=P[-1]
    for i in range(m-1,-1,-1):
        p,q=P[i],P[2*m-1-i];he[p]=hs;he[q]=hs+1;hs+=2;end[p]=q;end[q]=q
    for j in range(m):
        p,q=P[2*m+2*j:2*m+2*j+2];he[p]=hs;he[q]=hs+1;hs+=2;end[p]=q;end[q]=q
    pos={v:i for i,v in enumerate(order)}
    G=LocalGap([he[v] for v in order],[pos[end[v]] for v in order],tuple(pos[v] for v in P),mode=mode,proper_runs=proper_runs)
    return G,order

def main():
    rng=random.Random(551213);dec=mx=nonind=0
    for _ in range(480):
        n=rng.randrange(2,10);q=rng.randrange(1,min(n,6)+1)
        G=random_diagram(rng,n,q,'decision');d=1
        M=[tuple((rng.randrange(2),) for c in COLORS) for v in range(n)]
        nonind+=bool(G.cover)
        for _ in range(5):
            w=tuple(rng.choice(COLORS) for _ in G.P)
            assert bool(G.fixed(w,M,d)[0])==bool(literal(G,w,M,d)[0]),(G.h,G.e,G.P,w)
            dec+=1
        H=LocalGap(G.h,G.e,G.P,mode='matrix');d=rng.choice((1,2))
        M=[tuple(tuple(rng.randrange(3) for _ in range(d*d)) for c in COLORS) for v in range(n)]
        for _ in range(4):
            w=tuple(rng.choice(COLORS) for _ in H.P)
            assert H.fixed(w,M,d)==literal(H,w,M,d),(H.h,H.e,H.P,w)
            mx+=1
    print('fixed decision',dec,'matrix',mx,'nonindependent diagrams',nonind)
    ac_dec=ac_mx=full_dec=full_mx=0;maxstates=[0,0]
    for _ in range(95):
        n=rng.randrange(2,9);q=rng.randrange(1,min(n,5)+1)
        G=random_diagram(rng,n,q,'decision',proper_runs=True);G.cap=G.max_proper_load()
        M=[tuple((rng.randrange(2),) for c in COLORS) for v in range(n)]
        C=G.compile(M,1);maxstates[0]=max(maxstates[0],C.stats()[0]);ix={p:i for i,p in enumerate(G.P)}
        for w in product(COLORS,repeat=q):
            proper=all(w[ix[u]]!=w[ix[v]] for u in G.P for v in G.adj[u] if v in ix)
            if proper:assert bool(C.evaluate(w)[0])==bool(literal(G,w,M,1)[0]);ac_dec+=1
        assert bool(C.two_palette(G,(0,1))[0])==bool(full_literal(G,M,1,(0,1))[0]);full_dec+=1
        H=LocalGap(G.h,G.e,G.P,mode='matrix',proper_runs=True);H.cap=H.max_proper_load();d=rng.choice((1,2))
        M=[tuple(tuple(rng.randrange(3) for _ in range(d*d)) for c in COLORS) for v in range(n)]
        C=H.compile(M,d);maxstates[1]=max(maxstates[1],C.stats()[0])
        for w in product(COLORS,repeat=q):
            proper=all(w[ix[u]]!=w[ix[v]] for u in H.P for v in H.adj[u] if v in ix)
            if proper:assert C.evaluate(w)==literal(H,w,M,d);ac_mx+=1
        assert C.two_palette(H,(0,1))==full_literal(H,M,d,(0,1));full_mx+=1
    print('actual compiler proper words',ac_dec,ac_mx,'full residual',full_dec,full_mx,'max layers',maxstates)
    for m in (2,3,4,10):
        G,order=family(m);load=G.max_proper_load();assert len(G.cover)==m and load<=2
        assert max(map(len,G.gaps))==m*m+1
        # explicit coloring, all full-graph constraints and local-load separation.
        co={}
        for v,name in enumerate(order):
            if name[0]=='P':
                i=name[1];co[v]=int(i>=m) if i<2*m else (i-2*m)%2
            elif name[0]=='Z':co[v]=0 if name[2]==0 else 1
            elif name[0]=='L':co[v]=1
            else:co[v]=2
        assert all(co[u]!=co[v] for u in range(G.n) for v in G.adj[u])
        assert all(len(G.adj[v])>=2 for v in range(G.n))
        for rem in range(G.n):
            seen={next(v for v in range(G.n) if v!=rem)};todo=list(seen)
            for v in todo:
                for w in G.adj[v]-seen-{rem}:seen.add(w);todo.append(w)
            assert len(seen)==G.n-1
        if m==2:
            G.cap=load;M=[((1,),(1,),(1,)) if v not in G.P else ((1,),(1,),(0,)) for v in range(G.n)]
            w=tuple(co[p] for p in G.P);assert G.fixed(w,M,1)[0]
            # Actual compiler only two colors to limit irrelevant state space.
            C=G.compile(M,1,(0,1));assert C.two_palette(G,(0,1))[0];print('family actual compiler',C.stats())
        print('family',m,'n',G.n,'Z',len(G.Z),'cover',len(G.cover),'load',load)
    H,order=family(2,k=1,mode='matrix');H.cap=H.max_proper_load();assert H.cap<=4
    M=[((1,),(1,),(1,)) if v not in H.P else ((1,),(1,),(0,)) for v in range(H.n)]
    C=H.compile(M,1,(0,1));assert C.two_palette(H,(0,1))[0]==2**6
    print('all-pinned family exact count',2**6,'load',H.cap,'compiler',C.stats())
    print('PASS')

if __name__=='__main__':main()
