#!/usr/bin/env python3
"""Finite E_J=1 principal search. Local symbolic active-piece stage.
Graph is adjacency bitmasks; every path test is simple and exact.
"""
from itertools import combinations, combinations_with_replacement, permutations, product
from functools import lru_cache
from collections import Counter, defaultdict
import argparse, json, os, sys, time

def bits(x):
    while x:
        y=x&-x;yield y.bit_length()-1;x-=y

def addv(g):g.append(0);return len(g)-1

def edge(g,a,b):
    assert a!=b
    g[a]|=1<<b;g[b]|=1<<a

def masks(n,es):
    g=[0]*n
    for a,b in es:edge(g,a,b)
    return g

def edges(g):return [(a,b) for a in range(len(g)) for b in bits(g[a] & ~((1<<(a+1))-1))]

def path(g,a,b,k):
    if a==b:return False
    if k==1:return bool(g[a]>>b&1)
    target=1<<b
    def dfs(v,d,seen):
        if d==2:return bool(g[v]&g[b]&~seen)
        for w in bits(g[v]&~seen):
            if dfs(w,d-1,seen|1<<w):return True
        return False
    return dfs(a,k,(1<<a)|target)

def pathmask(g,a,k):
    def dfs(v,d,seen):
        if d==1:return g[v]&~seen
        m=0
        for w in bits(g[v]&~seen):m|=dfs(w,d-1,seen|1<<w)
        return m
    return dfs(a,k,1<<a)

def c6free(g):
    for a,b in edges(g):
        if path(g,a,b,5):return False
    return True

def add_edge_safe(g,a,b):
    if a==b or (g[a]>>b&1) or path(g,a,b,5):return False
    edge(g,a,b);return True

def is_connected(g,vs):
    if not vs:return True
    todo=vs&-vs;seen=todo
    while todo:
        p=todo&-todo;todo-=p;v=p.bit_length()-1
        nxt=g[v]&vs&~seen;seen|=nxt;todo|=nxt
    return seen==vs

def comps(t,b):
    if b==1:yield (t,);return
    for x in range(t+1):
        for ys in comps(t-x,b-1):yield (x,)+ys

@lru_cache(None)
def shapes(s,r):
    # All connected J of internal rank r, at most 3-2r internal leaves;
    # all C vertices touch B, all internal leaves B, b<=3+s-2r.
    bmax=3+s-2*r;nmax=3*bmax-2+2*r;out=[]
    bare=[]
    if r==0:
        for n in range(1,nmax+1):bare.append((n,tuple((i,i+1) for i in range(n-1))))
        for a in range(1,nmax):
            for b in range(a,nmax):
                for c in range(b,nmax):
                    n=1+a+b+c
                    if n>nmax:break
                    es=[];m=1
                    for L in (a,b,c):
                        es.append((0,m));es.extend((i,i+1) for i in range(m,m+L-1));m+=L
                    bare.append((n,tuple(es)))
    else:
        for L in range(3,nmax+1):
            if L==6:continue
            for tail in range(nmax-L+1):
                n=L+tail;es=[(i,(i+1)%L) for i in range(L)]
                if tail:es.append((0,L));es.extend((i,i+1) for i in range(L,n-1))
                bare.append((n,tuple(es)))
    for n,es in bare:
        g=masks(n,es);leaves={i for i in range(n) if g[i].bit_count()<2}
        for b in range(max(1,len(leaves)),min(bmax,n)+1):
            if n-b>2*b-2+2*r:continue
            for bs in combinations(range(n),b):
                B=sum(1<<i for i in bs)
                if any(not B>>i&1 for i in leaves):continue
                if any(not g[i]&B for i in range(n) if not B>>i&1):continue
                # Since exactly one e=1 connector, one may have no B-B-B;
                # retain flag for the stronger single-port X condition.
                bbb=any((g[i]&B).bit_count()>=2 for i in bs)
                out.append((n,es,bs,tuple(g[i].bit_count() for i in bs),bbb))
    return tuple(out)

@lru_cache(None)
def port_specs(sx,sy,r,lcat):
    """Topology and charged-slot placement. Special slot tags >=0; ordinary
    tags -1/-2 mean new X/Y leafed mark; -3 high uncharged, -4 low.
    The positional special IDs 0..sx+sy-1 have X then Y hue.
    """
    s=sx+sy;out=set()
    for n,es,bs,degs,bbb in shapes(s,r):
        b=len(bs)
        for t in range(4-2*r):
            U=3-2*r-t;k=b+t;p=k-U
            if k<2 or p<s or p<0 or p>2*t+s:continue
            for extra in comps(t,b):
                ks=tuple(1+x for x in extra);cd=tuple(d+x for d,x in zip(degs,ks))
                if min(cd)<2:continue
                slots=tuple((i,j) for i,m in enumerate(ks) for j in range(m))
                low=tuple(x for x in slots if cd[x[0]]==2);h=U-len(low)
                if h not in (0,1):continue
                high=tuple(x for x in slots if x not in low)
                for hs in combinations(high,h):
                    charged=tuple(x for x in high if x not in hs)
                    if len(charged)!=p:continue
                    single=tuple(x for x in charged if ks[x[0]]==1);z=len(single)
                    if z>s or b+2*r>3+z:continue
                    # Symmetry of identical slots at one B: later canonical sorting.
                    for chosen in permutations(charged,s):
                        if not set(single)<=set(chosen):continue
                        vals=dict(zip(chosen,range(s)))
                        zx=sum(vals[x]<sx for x in single);zy=z-zx
                        if r==0 and ((zy and lcat>=2) or (zx and not bbb)):continue
                        ordinary=tuple(x for x in charged if x not in vals)
                        for hues in product((-1,-2),repeat=len(ordinary)):
                            vm={**vals,**dict(zip(ordinary,hues)),**{x:-3 for x in hs},**{x:-4 for x in low}}
                            pp=tuple(tuple(sorted(vm[i,j] for j in range(ks[i]))) for i in range(b))
                            # At most one nonbare ordinary mark, so at most one
                            # same-hue ordinary pair on a given B. Reject triple.
                            if any(a.count(-1)>2 or a.count(-2)>2 for a in pp):continue
                            out.add((n,es,bs,pp))
    return tuple(sorted(out))

# Skeleton data:
# g, mark hue dict H, mark status dict T; T=A (anchor free),
# S (anchor marked-edge leaf), P/Z (anchor connector leaf),
# O (ordinary connector leaf), F (ordinary free), L (ordinary marked leaf).
# External free marks may later have marked groups, or be isolated and activated.
# For a special expanded zero with l=1, its ordinary leaf is created before J+
# so the single high slot may identify it.

def anchor(a,l,px,py,sx,sy,zx,zy):
    g=[0,0];edge(g,0,1);H={};T={};center=addv(g);H[center]=1;T[center]='A';edge(g,1,center)
    P=[];Z=[]
    for hue,n,p,s,z in ((0,a,px,sx,zx),(1,l,py,sy,zy)):
        for i in range(n):
            v=addv(g);H[v]=hue;edge(g,hue,v);edge(g,center,v)
            if i<p:T[v]='S'
            elif i<p+s:T[v]='P';P.append(v)
            elif i<p+s+z:T[v]='Z';Z.append(v)
            else:T[v]='A'
    return g,H,T,center,tuple(P),tuple(Z)

def newmark(g,H,T,hue,typ):
    v=addv(g);H[v]=hue;T[v]=typ;edge(g,hue,v);return v

def free_choices(g,H,T,hue=None,allow_new=True):
    for v in H:
        if T[v] in ('A','F') and (hue is None or H[v]==hue):yield g,H,T,v
    if allow_new:
        for h in (range(2) if hue is None else (hue,)):
            gg=g.copy();HH=H.copy();TT=T.copy();v=newmark(gg,HH,TT,h,'F');yield gg,HH,TT,v

def attach(g,H,T,top,ports,free_new=True):
    """Add fixed internal topology and ports. Assign each low slot a free
    existing mark or a fresh anonymous mark, and each high slot any existing
    mark or a fresh free/marked-leaf mark. Fresh anonymous IDs in introduction
    order give all partitions. Positive ordinary charges already created.
    """
    n,es,bs=top;gg=g.copy();HH=H.copy();TT=T.copy();start=len(gg)
    gg.extend([0]*n)
    for i,j in es:edge(gg,start+i,start+j)
    B=tuple(start+i for i in bs);C=tuple(start+i for i in range(n) if i not in bs)
    pending=[]
    for u,pp in zip(B,ports):
        for v in pp:
            if v in (-3,-4):pending.append((u,v))
            elif not add_edge_safe(gg,u,v):return
    # Reject cycles wholly internal (cycles length6 excluded by shapes).
    # Put low slots first, so high slot can identify their new marks.
    pending.sort(key=lambda t:(t[1]!=-4,t[0]))
    def rec(i,g,H,T):
        if i==len(pending):yield g,H,T,B,C;return
        u,kind=pending[i]
        if kind==-4:
            choices=free_choices(g,H,T,allow_new=free_new)
        else:
            def highchoices():
                for v in H:
                    if T[v]=='S' and H[v]==0:continue # X star-charge priority
                    yield g,H,T,v
                if free_new:
                    for typ in ('F','L'):
                        for h in range(2):
                            gg=g.copy();HH=H.copy();TT=T.copy();v=newmark(gg,HH,TT,h,typ);yield gg,HH,TT,v
            choices=highchoices()
        for gg,HH,TT,v in choices:
            g2=gg.copy()
            if add_edge_safe(g2,u,v):yield from rec(i+1,g2,HH,TT)
    yield from rec(0,gg,HH,TT)

def positive(g,H,T,P,sx,sy,lcat):
    for r in (0,1):
        for n,es,bs,pp in port_specs(sx,sy,r,lcat):
            gg=g.copy();HH=H.copy();TT=T.copy();ports=[]
            for p in pp:
                x=[]
                for tag in p:
                    if tag>=0:v=P[tag]
                    elif tag in (-1,-2):v=newmark(gg,HH,TT,-tag-1,'O')
                    else:v=tag
                    x.append(v)
                ports.append(tuple(x))
            for g2,H2,T2,B,C in attach(gg,HH,TT,(n,es,bs),ports):
                # Ordinary and anchor positive-charge marks have all their
                # B neighbors already, apart from a high port that belongs to
                # this very piece. A 4-path from such a mark to a C in this
                # piece cannot use any unbuilt piece or ordinary marked edge.
                supports=[v for v in H2 if T2[v] in ('P','O') and g2[v]&sum(1<<b for b in B)]
                # Expanded zero ordinary leaf if high-attached here may need
                # its other B neighbor later: do NOT test it yet (it has no
                # other B attached when this piece is built first).
                supports=[v for v in supports if v>=len(g) or T2[v]=='P']
                if any(not path(g2,u,v,3) for u,v in combinations(supports,2)):continue
                if any(not path(g2,u,c,4) for u in supports for c in C):continue
                yield g2,H2,T2,B,C

# Explicit zero charged pieces. Every zero charge is an anchor charge except
# the one ordinary Y on an expanded l=1 piece. All low ports free.
def zero_plans(H,T,center,Z,l):
    X=tuple(v for v in Z if H[v]==0);Y=tuple(v for v in Z if H[v]==1)
    if len(Y) and l>=3:return
    xopts=[tuple(('rep',v) for v in X)]
    if len(X)==2:xopts.append((('square',*X),))
    yopts=[]
    if not Y:yopts=[()]
    elif l==1 and len(Y)==1:
        yopts=[(('rep',Y[0]),),(('internal',Y[0]),),(('expand1',Y[0]),)]
    elif l==2 and len(Y)==2:yopts=[(('expand2',*Y),)]
    for xx in xopts:
        for yy in yopts:yield xx+yy

def zero_attach(g,H,T,center,plan,extra):
    typ,*v=plan
    if typ=='square':
        yield from attach(g,H,T,(4,((0,1),(1,2),(2,3),(3,0)),(0,1)),((v[0],),(v[1],)))
    elif typ=='rep':
        a=v[0]
        for gg,HH,TT,m in free_choices(g,H,T,H[a]):
            yield from attach(gg,HH,TT,(3,((0,1),(1,2)),(0,1,2)),((m,),(a,),(m,)))
    elif typ=='internal':
        for c in (1,2):
            n=3+c
            yield from attach(g,H,T,(n,tuple((i,i+1) for i in range(n-1)),(0,1,n-1)),((center,),(v[0],),(-4,)))
    elif typ in ('expand1','expand2'):
        a=v[0];b=extra if typ=='expand1' else v[1];assert b is not None
        for c in range(3):
            n=2+c
            yield from attach(g,H,T,(n,tuple((i,i+1) for i in range(n-1)),(0,n-1)),((a,b),(-4,)))
    else:raise ValueError(typ)

def anchor_cases(Qmax=11):
    for a in range(2,Qmax+1):
        for l in range(1,Qmax+1):
            for px in (0,1):
                for py in range(l+1) if l>=2 else (0,):
                    qa=2*(a+l)-px-py
                    if not 5<=qa<=Qmax:continue
                    for sx in range(min(2 if px==0 else 0,a-px)+1):
                        for zx in range(min((2 if px==0 else 0)-sx,a-px-sx)+1):
                            for sy in range(min(2 if l==2 else 1,l-py)+1):
                                for zy in range(min((2 if l==2 else 1)-sy,l-py-sy)+1):
                                    if l>=3 and zy:continue
                                    if l==2 and zy==1:continue # no Y repeated zero
                                    yield a,l,px,py,sx,sy,zx,zy,qa

def rank(g,vs):
    # rank of induced graph on vs, not necessarily connected
    unseen=vs;c=0;ed=sum((g[u]&vs).bit_count() for u in bits(vs))//2
    while unseen:
        c+=1;todo=unseen&-unseen;unseen-=todo
        while todo:
            u=todo&-todo;todo-=u;nxt=g[u.bit_length()-1]&unseen;todo|=nxt;unseen-=nxt
    return ed-vs.bit_count()+c

def clique_max(g,vertices,mandatory=()):
    V=[v for v in vertices if all(path(g,u,v,3) for u in mandatory)]
    compat={u:sum(1<<v for v in V if v!=u and path(g,u,v,3)) for u in V}
    best=0
    def rec(mask,k):
        nonlocal best
        if k+mask.bit_count()<=best:return
        if not mask:best=max(best,k);return
        while mask:
            u=mask&-mask;mask-=u
            rec(mask&compat[u.bit_length()-1],k+1)
            if k+mask.bit_count()<=best:break
    rec(sum(1<<v for v in V),0);return best

def active_filter(g,H,T,B,C,qa,qmax):
    """Optimistic net defect test before ordinary marked groups are attached.
    All charged leaf supports known. No ordinary marked edge can alter their
    pair-three-paths or support-four-paths ending at a C.
    """
    charged=[v for v in H if T[v] in ('P','Z','O')]
    if any(not path(g,u,v,3) for u,v in combinations(charged,2)):return None
    if any(not path(g,u,c,4) for u in charged for c in C):return None
    # For potential B far leaf, fixed internal vertices/charged mark neighbors
    # must have core degree >=3. A free mark may gain degree later.
    cand=[b for b in B if all(g[w].bit_count()>=3 or (w in H and T[w] in ('A','F','L')) for w in bits(g[b]))]
    # Far leaf pairs need a 3-path; ordinary marked edges may change that, so
    # do not use literal clique at this preliminary stage.
    rho=rank(g,((1<<len(g))-1)&~3)
    # At most two additional net far from pure nonspecial links; special links
    # pay their own rank, adding marked groups cannot decrease rank.
    maxQ=len(C)+len(cand)-rho+5
    if maxQ<max(6,qa):return None
    return min(qmax,maxQ)

# Driver for symbolic skeleton census. Persist exact skeletons as JSONL.
def skeletons(case,counts):
    a,l,px,py,sx,sy,zx,zy,qa=case
    g,H,T,center,P,Z=anchor(a,l,px,py,sx,sy,zx,zy)
    for plans in zero_plans(H,T,center,Z,l):
        gg=g.copy();HH=H.copy();TT=T.copy();extra=None
        if any(p[0]=='expand1' for p in plans):extra=newmark(gg,HH,TT,1,'O')
        for g1,H1,T1,B,C in positive(gg,HH,TT,P,sx,sy,l):
            counts['positive']+=1
            def rec(i,g,H,T,B,C):
                if i==len(plans):
                    counts['active']+=1
                    maxq=active_filter(g,H,T,B,C,qa,11)
                    if maxq is not None:yield g,H,T,B,C,maxq
                    return
                for g2,H2,T2,b,c in zero_attach(g,H,T,center,plans[i],extra):yield from rec(i+1,g2,H2,T2,B+b,C+c)
            yield from rec(0,g1,H1,T1,B,C)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--index',type=int);ap.add_argument('--start',type=int,default=0);ap.add_argument('--end',type=int,default=1000000);ap.add_argument('--out',default='skeletons.jsonl');ap.add_argument('--list',action='store_true');args=ap.parse_args()
    cases=list(anchor_cases());print('cases',len(cases),flush=True)
    if args.list:
        for i,c in enumerate(cases):print(i,c)
        return
    start=time.time();total=Counter()
    with open(args.out,'w') as f:
        for i,case in enumerate(cases):
            if args.index is not None and i!=args.index:continue
            if not args.start<=i<args.end:continue
            counts=Counter();seen=set();t=time.time()
            for g,H,T,B,C,mq in skeletons(case,counts):
                # Dedup only exactly equal labelled skeletons; safe.
                key=(tuple(g),tuple(sorted(H.items())),tuple(sorted(T.items())),tuple(sorted(B)),tuple(sorted(C)))
                if key in seen:continue
                seen.add(key);counts['survive']+=1
                f.write(json.dumps([i,case,g,H,T,B,C,mq])+'\n')
            f.flush();total.update(counts)
            print('case',i,case,dict(counts),'sec',round(time.time()-t,2),'total',round(time.time()-start,2),flush=True)
    print('TOTAL',dict(total),flush=True)
if __name__=='__main__':main()
