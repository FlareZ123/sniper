#!/usr/bin/env python3
"""End-to-end positive injection for almost-321 into almost-231.
Trees/forests are tuples of child forests. A Y payload is a child forest
(the edge entering it is implicit), C is a tuple of Y's, B is a tuple
of (color,Y)'s, and W is a unary-path length. No class-wide ranking.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import permutations, product
from bisect import bisect_right

# --- Elementary tree, context, and permutation conversions ---

def size(f):
    return sum(1+size(c) for c in f)


def cut(f, path):
    h=[]
    for i in path:
        h.append((f[:i],f[i+1:]))
        f=f[i]
    return tuple(h),f


def join(h, f):
    p=tuple(len(l) for l,r in h)
    for l,r in reversed(h):
        f=l+(f,)+r
    return f,p


def mirror(f):
    return tuple(mirror(c) for c in reversed(f))


def mirror_path(f,p):
    q=[]
    for i in p:
        q.append(len(f)-1-i)
        f=f[i]
    return tuple(q)


def flip(h):
    # Swap left and right forests (without mirroring payloads).
    return tuple((r,l) for l,r in h)


def sides(h):
    return bool(any(l for l,r in h)),bool(any(r for l,r in h))


def hc(h,c):
    return tuple((1,y) for y in c)+tuple(z for l,r in h for z in ((2,r),)+tuple((1,y) for y in l))


def unhc(b):
    h=[];c=[];l=[];r=None
    for col,y in b:
        if col==1:
            (c if r is None else l).append(y)
        else:
            if r is not None:h.append((tuple(l),r))
            r=y;l=[]
    if r is not None:h.append((tuple(l),r))
    return tuple(h),tuple(c)


def hne(h):
    b=hc(h,())
    assert b and b[0][0]==2
    return b[0][1],b[1:]


def unhne(y,b):
    h,c=unhc(((2,y),)+b);assert not c
    return h


def present(h,side):
    if side==1:h=flip(h)
    i=next(i for i,(l,r) in enumerate(h) if l)
    pre=tuple(r for l,r in h[:i]);l,r=h[i]
    return (l[0],r),l[1:],hc(h[i+1:],pre)


def unpresent(ys,c,b,side):
    h,pre=unhc(b)
    h=tuple(((),r) for r in pre)+(((ys[0],)+c,ys[1]),)+h
    return flip(h) if side==1 else h


def one_side(h,side):
    if side==1:h=flip(h)
    assert sides(h)==(True,False)
    w=next(i for i,(l,r) in enumerate(h) if l)
    l,r=h[w]
    return w,(l[0],l[1:]),tuple(l for l,r in h[w+1:])


def unone_side(w,ys,c,side):
    h=(((),()),)*w+(((ys[0],)+ys[1],()),)+tuple((l,()) for l in c)
    return flip(h) if side==1 else h


def both(h):
    assert sides(h)==(True,True)
    w=next(i for i,(l,r) in enumerate(h) if l or r)
    h=h[w:];l,r=h[0]
    if l and r:
        return w,(l[0],r[0],l[1:]),(),(),hc(h[1:],r[1:])
    orient=int(not l)
    if orient:h=flip(h)
    l,r=h[0];assert l and not r
    j=next(j for j,(a,b) in enumerate(h) if b)
    a,b=h[j];pre=tuple(a for a,b in h[1:j]);ys=(l[0],l[1:],b[0]);extra=a;rest=b[1:]
    # 1+2YC -> C(1+Y): left-first copy has nonempty C, right-first copy has opt Y.
    c,opt=((extra,)+rest,()) if orient==0 else (rest,(extra,))
    return w,ys,c,opt,hc(h[j+1:],pre)


def unboth(w,ys,c,opt,b):
    assert len(ys)==3 and len(opt)<=1
    suffix,pre=unhc(b)
    if not c and not opt:
        h=(((ys[0],)+ys[2],(ys[1],)+pre),)+suffix
    else:
        orient=int(bool(opt))
        extra,rest=(opt[0],c) if orient else (c[0],c[1:])
        h=(((ys[0],)+ys[1],()),)+tuple((x,()) for x in pre)+((extra,(ys[2],)+rest),)+suffix
        if orient:h=flip(h)
    return (((),()),)*w+h


def marked(f,p):
    h,c=cut(f,p);y,b=hne(h)
    return y,c,b


def unmarked(y,c,b):
    return join(unhne(y,b),c)


def offleft(f,p):
    h,t=cut(f,p);ys,c,b=present(h,0)
    return ys,(c,t),b


def unoffleft(ys,cs,b):
    c,t=cs
    return join(unpresent(ys,c,b,0),t)


def offleft_nonspecial(f,p):
    ys,(c,t),b=offleft(f,p)
    if c:
        return 0,ys+(c[0],),(c[1:],t),b
    assert b
    color,y=b[0]
    return color,ys+(y,),(t,),b[1:]


def unoffleft_nonspecial(tag,ys,cs,b):
    if tag==0:
        c,t=cs;c=(ys[2],)+c
    else:
        t,=cs;c=();b=((tag,ys[2]),)+b
    return unoffleft(ys[:2],(c,t),b)


def maxjoin(l,r):
    return l+(len(l)+len(r)+1,)+tuple(x+len(l) for x in r)


def std(p):
    ranks={x:i+1 for i,x in enumerate(sorted(p))}
    return tuple(ranks[x] for x in p)


def avoider_tree(p):
    if not p:return ()
    i=p.index(len(p))
    assert set(p[:i])==set(range(1,i+1)),p
    return (avoider_tree(p[:i]),)+avoider_tree(tuple(x-i for x in p[i+1:]))


def tree_avoider(f):
    if not f:return ()
    return maxjoin(tree_avoider(f[0]),tree_avoider(f[1:]))


def node_value(f,p):
    assert p
    off=0
    for i in p:
        off+=sum(size(x) for x in f[:i]);f=f[i:]
        v=off+size(f)
        f=f[0]
    return v


def node_at_value(f,k):
    assert 1<=k<=size(f)
    i=0
    while True:
        a=size(f[0])
        if k<=a:return (i,)+node_at_value(f[0],k)
        if k==size(f):return (i,)
        k-=a;f=f[1:];i+=1


def binary_reflect(f):
    return () if not f else (binary_reflect(f[1:]),)+binary_reflect(f[0])


def path_reflect(p):
    bits=[]
    for i,a in enumerate(p):
        if i:bits.append(0)
        bits.extend([1]*a)
    q=[0]
    for x in bits:
        if x==0:q[-1]+=1
        else:q.append(0)
    return tuple(q)


def antidiag(p):
    n=len(p);q=[0]*n
    for i,x in enumerate(p):q[n-x]=n-i
    return tuple(q)


def insert(p,gap,rank):
    assert 0<=gap<=len(p) and 1<=rank<=len(p)+1
    a=tuple(x+(x>=rank) for x in p)
    return a[:gap]+(rank,)+a[gap:]


def remove(p,i):
    x=p[i]
    return tuple(y-(y>x) for j,y in enumerate(p) if j!=i)


def badmax(p,g):
    f=avoider_tree(p);return offleft(f,node_at_value(f,g))


def unbadmax(ys,cs,b):
    f,p=unoffleft(ys,cs,b);return tree_avoider(f),node_value(f,p)


def badright(p,k):
    f=avoider_tree(p);q=node_at_value(f,k+1)
    return offleft(binary_reflect(f),path_reflect(q))


def unbadright(ys,cs,b):
    f,p=unoffleft(ys,cs,b);g=binary_reflect(f);q=path_reflect(p)
    return tree_avoider(g),node_value(g,q)-1


def badleft(p,rank):
    f=avoider_tree(antidiag(p));q=node_at_value(f,len(p)+1-rank)
    return offleft_nonspecial(f,q)


def unbadleft(tag,ys,cs,b):
    f,p=unoffleft_nonspecial(tag,ys,cs,b)
    return antidiag(tree_avoider(f)),size(f)+1-node_value(f,p)


def M(p,k):
    f=avoider_tree(p);return marked(f,node_at_value(f,k))


def unM(y,c,b):
    f,p=unmarked(y,c,b);return tree_avoider(f),node_value(f,p)

# --- Source outer grammar ---

def sidepack(c,h,side,needed):
    if not needed:return (),(),hc(h,c)
    if c:return (c[0],),(),hc(h,c[1:])
    ys,d,b=present(h,side)
    return ys[:1],ys[1:]+d,b


def unsidepack(ys,c,b,side,needed):
    if not needed:
        h,c=unhc(b);return c,h
    if not c:
        h,d=unhc(b);return ys+d,h
    return (),unpresent(ys+c[:1],c[1:],b,side)


def source_pack(f,u,v=None,surplus=False):
    # Common case: ('common', ys, bs). Residual: ('res', w, tag, ys, cs, bs).
    if surplus or u==v:
        h,t=cut(f,u);w,ys,c,opt,b=both(h)
        assert not surplus or not t
        j=int(not surplus)
        return 'res',w,2*len(opt)+j,ys+opt,(c,)+((t,) if j else ()),(b,)
    m=0
    while m<min(len(u),len(v)) and u[m]==v[m]:m+=1
    if m==min(len(u),len(v)):
        orient=int(len(v)<len(u))
        if orient:
            u,v=mirror_path(f,v),mirror_path(f,u);f=mirror(f)
        h,t=cut(f,u);h2,t2=cut(t,v[len(u):]);assert sides(h)[0] and h2
        if sides(h)[1]:
            w,ys,c,opt,b=both(h);y,b2=hne(h2)
            return 'res',w,4+2*orient+len(opt),ys+(y,)+opt,(c,t2),(b,b2)
        w,ys,c=one_side(h,0);ys2,c2,b=present(h2,1)
        return 'res',w,8+orient,ys+ys2,(c,c2,t2),(b,)
    h0,F=cut(f,u[:m]);i,j=u[m],v[m]
    if i>j:
        hv,tv=cut(F[j],v[m+1:]);hu,tu=cut(F[i],u[m+1:])
        return 'common',(tu,tv),(hc(h0,F[j+1:i]),hc(hu,F[i+1:]),hc(hv,F[:j]))
    hu,tu=cut(F[i],u[m+1:]);hv,tv=cut(F[j],v[m+1:]);L,D,R=F[:i],F[i+1:j],F[j+1:]
    l,r=sides(h0)
    yu,cu,bu=sidepack(L,hu,0,not l);yv,cv,bv=sidepack(R,hv,1,not r)
    if l and r:
        w,ys,c,opt,b=both(h0)
        return 'res',w,10+len(opt),(tu,tv)+ys+opt,(D,c),(bu,bv,b)
    if l or r:
        orient=int(r);w,ys,c=one_side(h0,orient)
        return 'res',w,12+orient,(tu,tv)+ys+yu+yv,(D,c,cv if l else cu),(bu,bv)
    return 'res',len(h0),14,(tu,tv)+yu+yv,(D,cu,cv),(bu,bv)


def assemble_div(h0,left_h,left_t,L,D,right_h,right_t,R):
    A,a=join(left_h,left_t);B,b=join(right_h,right_t)
    F=L+(A,)+D+(B,)+R
    f,p=join(h0,F)
    return f,p+(len(L),)+a,p+(len(L)+1+len(D),)+b


def source_unpack(obj):
    if obj[0]=='common':
        _,(tu,tv),(b0,bu,bv)=obj
        h0,D=unhc(b0);hu,R=unhc(bu);hv,L=unhc(bv)
        f,v,u=assemble_div(h0,hv,tv,L,D,hu,tu,R)
        return f,u,v,False
    _,w,t,ys,cs,bs=obj
    if t<4:
        i,j=divmod(t,2);c=cs[0];term=cs[1] if j else ()
        h=unboth(w,ys[:3],c,ys[3:],bs[0]);f,p=join(h,term)
        return f,p,p if j else None,not j
    if t<10:
        if t<8:
            orient,i=divmod(t-4,2);c,term=cs;b,b2=bs
            h=unboth(w,ys[:3],c,ys[4:],b);h2=unhne(ys[3],b2)
        else:
            orient=t-8;c,c2,term=cs
            h=unone_side(w,ys[:2],c,0);h2=unpresent(ys[2:],c2,bs[0],1)
        f,v=join(h+h2,term);u=tuple(len(l) for l,r in h)
        if orient:
            u,v=mirror_path(f,v),mirror_path(f,u);f=mirror(f)
        return f,u,v,False
    tu,tv=ys[:2];D=cs[0];bu,bv=bs[:2]
    if t<12:
        h0=unboth(w,ys[2:5],cs[1],ys[5:],bs[2]);l=r=True;yu=yv=cu=cv=()
    elif t<14:
        orient=t-12;h0=unone_side(w,ys[2:4],cs[1],orient);l=not orient;r=bool(orient)
        yu,cu,yv,cv=((),(),ys[4:],cs[2]) if l else (ys[4:],cs[2],(),())
    else:
        h0=(((),()),)*w;l=r=False;yu,yv=ys[2:3],ys[3:4];cu,cv=cs[1:]
    L,hu=unsidepack(yu,cu,bu,0,not l);R,hv=unsidepack(yv,cv,bv,1,not r)
    f,u,v=assemble_div(h0,hu,tu,L,D,hv,tv,R)
    return f,u,v,False

# --- Target outer grammar ---

def has231(p):
    return any(p[k]<p[i]<p[j] for i in range(len(p)) for j in range(i+1,len(p)) for k in range(j+1,len(p)))


def triples231(p):
    return [(i,j,k) for i in range(len(p)) for j in range(i+1,len(p)) for k in range(j+1,len(p)) if p[k]<p[i]<p[j]]


def commonword(ys,cs,b):
    a,c=cs
    return tuple((1,y) for y in a)+((2,ys[0]),)+tuple((2,y) for y in c)+((1,ys[1]),)+b


def uncommonword(b):
    i=next((i for i,(c,y) in enumerate(b) if c==2),len(b))
    j=next((j for j in range(i+1,len(b)) if b[j][0]==1),len(b))
    a=tuple(y for c,y in b[:i])
    if j==len(b):return None,(a,tuple(y for c,y in b[i:])),None
    return (b[i][1],b[j][1]),(a,tuple(y for c,y in b[i+1:j])),b[j+1:]


def split_outer(b):
    w=next((i for i,(c,y) in enumerate(b) if c!=1 or y),len(b))
    b=b[w:]
    if not b:return w,(),()
    c,y=b[0]
    return (w,(y,),b[1:]) if c==2 else (w,(y[0],y[1:]),b[1:])


def unsplit_outer(w,ys,b):
    b=((1,()),)*w+b if not ys else ((1,()),)*w+(((2,ys[0]),) if len(ys)==1 else ((1,(ys[0],)+ys[1]),))+b
    return b


def residual_target(outer,base,ys,cs,bs):
    w,z,b=split_outer(outer)
    return 'res',w,3*base+len(z),ys+z,cs,bs+((b,) if z else ())


def target_pack(p):
    outer=[]
    while True:
        i=p.index(len(p));L,R=p[:i],p[i+1:]
        if any(a>b for a in L for b in R):break
        assert L==std(L)
        R=std(R)
        if has231(L):assert not has231(R);outer.append((1,avoider_tree(R)));p=L
        else:assert has231(R);outer.append((2,avoider_tree(L)));p=R
    outer=tuple(outer);n=len(p);i=p.index(n);ts=triples231(p)
    essential=set(ts[0]).intersection(*map(set,ts[1:]))
    if i in essential:
        ys,cs,b=badmax(remove(p,i),i)
        c1,c2=cs;z=tuple((1,y) for y in c1)+tuple((2,y) for y in c2)
        return 'common',ys,(outer,b,z)
    small=[e for e in essential if all(t[2]==e for t in ts)]
    if small:
        e,=small;rank=p[e];a=remove(p,e);m=a.index(n-1);L=a[:m];R=std(a[m+1:]);t=e-(m+1)
        assert 0<=t<=len(R) and 1<=rank<=len(L)
        if t:
            y1,c1,b1=M(L,rank);y2,c2,b2=M(R,t)
            return residual_target(outer,0,(y1,y2,c1),(c2,),(b1,b2))
        ys,cs,b=badright(L,rank-1)
        return residual_target(outer,1,ys+(avoider_tree(R),),cs,(b,))
    e,=essential;rank=p[e];a=remove(p,e);m=a.index(n-1);L=a[:m];R=std(a[m+1:]);k=rank-m-1
    assert 0<=e<=m and 1<=k<=len(R)
    LL=insert(L,e,len(L)+1)
    if has231(LL):
        ys,cs,b=badmax(L,e);y,c,b2=M(R,k)
        return 'common',ys,(outer,b,commonword((y,c),cs,b2))
    tag,ys,cs,b=badleft(R,k+1);f=avoider_tree(LL)
    return residual_target(outer,2+tag,(f[0],)+ys,(f[1:],)+cs,(b,))


def wrap_target(p,outer):
    for col,y in reversed(outer):
        q=tree_avoider(y)
        p=maxjoin(p,q) if col==1 else maxjoin(q,p)
    return p


def target_unpack(obj):
    if obj[0]=='common':
        _,ys,(outer,b,z)=obj
        extra,cs,b2=uncommonword(z)
        if extra is None:
            p,g=unbadmax(ys,cs,b)
            return wrap_target(insert(p,g,len(p)+1),outer)
        L,g=unbadmax(ys,cs,b);R,k=unM(extra[0],extra[1],b2)
        p=insert(maxjoin(L,R),g,len(L)+k+1)
        return wrap_target(p,outer)
    _,w,t,ys,cs,bs=obj;base,k=divmod(t,3)
    if k:
        outer=unsplit_outer(w,ys[-k:],bs[-1]);ys=ys[:-k];bs=bs[:-1]
    else:outer=unsplit_outer(w,(),())
    if base==0:
        L,rank=unM(ys[0],ys[2],bs[0]);R,t=unM(ys[1],cs[0],bs[1])
        p=insert(maxjoin(L,R),len(L)+1+t,rank)
    elif base==1:
        L,k=unbadright(ys[:2],cs,bs[0]);R=tree_avoider(ys[2])
        p=insert(maxjoin(L,R),len(L)+1,k+1)
    else:
        LL=tree_avoider((ys[0],)+cs[0]);g=LL.index(len(LL));L=remove(LL,g)
        R,rank=unbadleft(base-2,ys[1:],cs[1:],bs[0])
        p=insert(maxjoin(L,R),g,len(L)+rank)
    return wrap_target(p,outer)

# --- Positive core: independently rebuild nine finite refinements ---
R=[(3+i,1+j,1) for i,j in product(range(2),repeat=2)]
R+=2*[(4,2,2),(5,2,2)]+2*[(4,3,1)]
R += [(5,2,3),(6,2,3)]+2*[(5,3,2)]+[(4,3,2)]
SB=[(3,1,2),(3,2,1),(4,3,1),(4,2,1),(4,2,1)]
S=[(d+k,a,b+int(k>0)) for d,a,b in SB for k in range(3)]
RULES={
    'C': ([(0,1,0)], [(0,0,0),(1,1,0)]),
    'B': ([(0,0,1)], [(0,0,0),(1,0,1),(1,0,1)]),
    'BP': ([(0,0,1)], [(0,1,0),(1,1,1)]),
    '2B': ([(0,0,1),(0,0,1)], [(0,1,0),(0,1,1)])}
STEPS=[(0,'C',1,(2,1,1)),(0,'BP',-1,(1,0,1)),(1,'BP',1,(2,0,1)),(1,'C',1,(1,0,0)),(1,'B',-1,(2,1,0)),(0,'2B',-1,(1,1,0)),(0,'B',1,(1,1,0)),(1,'BP',1,(0,0,0)),(0,'C',-1,(0,0,0))]


def plus(a,b):return tuple(x+y for x,y in zip(a,b))
def minus(a,b):return tuple(x-y for x,y in zip(a,b))


def build():
    mon=[[minus(m,(3,1,1)) for m in g] for g in (R,S)]
    un=[set(range(len(g))) for g in mon];match=[{},{}];fw=[{},{}];rv=[{},{}]
    def pair():
        groups=[defaultdict(list),defaultdict(list)]
        for s in range(2):
            for i in sorted(un[s]):groups[s][mon[s][i]].append(i)
        for m in sorted(groups[0].keys() & groups[1].keys()):
            for i,j in zip(groups[0][m],groups[1][m]):
                match[0][i]=j;match[1][j]=i;un[0].remove(i);un[1].remove(j)
    pair();counts=[]
    for s,name,direction,f in STEPS:
        a,b=RULES[name]
        if direction<0:a,b=b,a
        ins=[];outs=[]
        for m in a:
            i=min(i for i in un[s] if mon[s][i]==plus(f,m));un[s].remove(i);ins.append(i)
        for m in b:
            i=len(mon[s]);mon[s].append(plus(f,m));un[s].add(i);outs.append(i)
        step=name,direction,f,tuple(ins),tuple(outs)
        for i in ins:fw[s][i]=step
        for i in outs:rv[s][i]=step
        pair();counts.append(sum(map(len,un)))
    assert counts==[13,10,9,8,6,6,4,3,0]
    return mon,match,fw,rv

MON,MATCH,FW,RV=build()


def primitive(name,forward,t,ys,cs,bs):
    if name=='C':
        if forward:
            c,=cs;return (0,(),(),()) if not c else (1,c[:1],(c[1:],),())
        return 0,(),((() if t==0 else ys+cs[0]),),()
    if name=='B':
        if forward:
            b,=bs;return (0,(),(),()) if not b else (b[0][0],(b[0][1],),(),(b[1:],))
        return 0,(),(),((() if t==0 else ((t,ys[0]),)+bs[0]),)
    if name=='BP':
        if forward:
            b,=bs;i=next((i for i,(c,y) in enumerate(b) if c==2),len(b));p=tuple(y for c,y in b[:i])
            return (0,(),(p,),()) if i==len(b) else (1,(b[i][1],),(p,),(b[i+1:],))
        p=tuple((1,y) for y in cs[0]);return 0,(),(),((p if t==0 else p+((2,ys[0]),)+bs[0]),)
    assert name=='2B'
    if forward:
        if t==1:return 1,(),((),),bs
        b,=bs;i=next((i for i,(c,y) in enumerate(b) if c==2),len(b));p=tuple(y for c,y in b[:i])
        return (0,(),(p,),()) if i==len(b) else (1,(),((b[i][1],)+p,),(b[i+1:],))
    if t==0:return 0,(),(),(tuple((1,y) for y in cs[0]),)
    if not cs[0]:return 1,(),(),bs
    return 0,(),(),(tuple((1,y) for y in cs[0][1:])+((2,cs[0][0]),)+bs[0],)


def transform(obj,step,back=False):
    t,ys,cs,bs=obj;name,direction,(d,a,b),ins,outs=step
    if back:direction=-direction;ins,outs=outs,ins
    u,Y,C,B=primitive(name,direction>0,ins.index(t),ys[d:],cs[a:],bs[b:])
    return outs[u],ys[:d]+Y,cs[:a]+C,bs[:b]+B


def coremap(obj,side):
    if obj[0]=='common':return obj
    _,w,t,ys,cs,bs=obj
    assert (len(ys),len(cs),len(bs))==(R,S)[side][t],obj
    prefix=ys[:3],cs[:1],bs[:1];x=t,ys[3:],cs[1:],bs[1:];steps=0
    while x[0] in FW[side]:x=transform(x,FW[side][x[0]]);steps+=1
    t,ys,cs,bs=x;x=MATCH[side][t],ys,cs,bs;side=1-side
    while x[0] in RV[side]:x=transform(x,RV[side][x[0]],True);steps+=1
    assert steps<=9
    t,ys,cs,bs=x
    return 'res',w,t,prefix[0]+ys,prefix[1]+cs,prefix[2]+bs

# --- RSK, Dyck and public forward/inverse ---

def rsk(p):
    P=[];Q=[]
    for t,x in enumerate(p,1):
        i=0
        while i<len(P):
            j=bisect_right(P[i],x)
            if j==len(P[i]):P[i].append(x);Q[i].append(t);break
            P[i][j],x=x,P[i][j];i+=1
        else:P.append([x]);Q.append([t])
    return P,Q


def unrsk(P,Q):
    P=[list(a) for a in P];Q=[list(a) for a in Q];n=sum(map(len,P));p=[0]*n
    for t in range(n,0,-1):
        i=next(i for i,r in enumerate(Q) if r and r[-1]==t);Q[i].pop();x=P[i].pop()
        for j in range(i-1,-1,-1):
            k=bisect_right(P[j],x)-1;assert k>=0
            P[j][k],x=x,P[j][k]
        p[t-1]=x
    return tuple(p)


def rowword(T):
    a=[0]*sum(map(len,T))
    for r,row in enumerate(T,1):
        for x in row:a[x-1]=r
    return tuple(a)


def tableau(a):
    T=[[] for _ in range(max(a,default=0))]
    for i,r in enumerate(a,1):T[r-1].append(i)
    return T


def word_dyck(a,b):return a+tuple(3-x for x in reversed(b))


def dyck_words(d):
    n=len(d)//2;return d[:n],tuple(3-x for x in reversed(d[n:]))


def dyck_tree(d):
    stack=[[]];up=[];down=[];path=[]
    for x in d:
        if x==1:
            path.append(len(stack[-1]));up.append(tuple(path));stack.append([])
        else:
            assert len(stack)>1;down.append(tuple(path));path.pop();c=tuple(stack.pop());stack[-1].append(c)
    assert len(stack)==1
    return tuple(stack[0]),tuple(up),tuple(down)


def tree_dyck(f):
    d=[];up=[];down=[]
    def visit(f,p):
        for i,c in enumerate(f):
            q=p+(i,);d.append(1);up.append(q);visit(c,q);d.append(2);down.append(q)
    visit(f,())
    return tuple(d),tuple(up),tuple(down)


def source_tree(p):
    P,Q=rsk(p);a,b=rowword(P),rowword(Q)
    if len(P)<=2:
        f,_,_=dyck_tree(word_dyck(a,b));return f,None,None,False
    assert len(P)==3 and len(P[2])==1
    j,k=a.index(3),b.index(3);a=a[:j]+a[j+1:];b=b[:k]+b[k+1:]
    f,up,down=dyck_tree(word_dyck(a,b));return f,up[j-1],down[-k],False


def tree_source(f,u,v=None):
    d,up,down=tree_dyck(f);a,b=dyck_words(d)
    if u is not None:
        j=up.index(u)+1;k=len(down)-down.index(v)
        a=a[:j]+(3,)+a[j:];b=b[:k]+(3,)+b[k:]
    return unrsk(tableau(a),tableau(b))


def forward(p):
    f,u,v,_=source_tree(p)
    if u is None:return tree_avoider(f)
    return target_unpack(coremap(source_pack(f,u,v),0))


def inverse(q):
    if not has231(q):return tree_source(avoider_tree(q),None)
    f,u,v,J=source_unpack(coremap(target_pack(q),1))
    if J:return None,(f,u)
    return tree_source(f,u,v)


def surplus_forward(f,u):return target_unpack(coremap(source_pack(f,u,None,True),0))

# --- Independent tests ---
@lru_cache(None)
def forests(n):
    if n==0:return ((),)
    return tuple((a,)+b for k in range(n) for a in forests(k) for b in forests(n-1-k))


def paths(f):
    return tuple((i,)+p for i,c in enumerate(f) for p in ((),)+paths(c))


def has321(p):
    return any(p[k]<p[j]<p[i] for i in range(len(p)) for j in range(i+1,len(p)) for k in range(j+1,len(p)))


def almost(p,contains):
    return not contains(p) or any(not contains(remove(p,i)) for i in range(len(p)))


def check_trees(N):
    counts=Counter()
    for n in range(N+1):
        for f in forests(n):
            p=tree_avoider(f);assert avoider_tree(p)==f
            for u in paths(f):
                k=node_value(f,u);assert node_at_value(f,k)==u,(f,u,k,node_at_value(f,k))
                h,t=cut(f,u);assert join(h,t)==(f,u)
                assert unmarked(*marked(f,u))==(f,u)
                l,r=sides(h)
                if l:assert unoffleft(*offleft(f,u))==(f,u)
                if l and r:
                    assert unboth(*both(h))==h,(f,u,h,both(h))
                    if not t:
                        obj=source_pack(f,u,None,True);assert source_unpack(obj)==(f,u,None,True)
                        q=surplus_forward(f,u);assert inverse(q)==(None,(f,u)),(f,u,obj,q,inverse(q))
                        assert len(q)==n+1;counts['surplus']+=1
                if l:
                    for v in paths(f):
                        if not sides(cut(f,v)[0])[1]:continue
                        obj=source_pack(f,u,v);assert source_unpack(obj)==(f,u,v,False),(f,u,v,obj,source_unpack(obj))
                        q=target_unpack(coremap(obj,0));assert len(q)==n+1
                        obj2=target_pack(q);assert obj2==coremap(obj,0),(f,u,v,q,obj2,coremap(obj,0))
                        assert source_unpack(coremap(obj2,1))==(f,u,v,False)
                        src=tree_source(f,u,v);assert source_tree(src)==(f,u,v,False)
                        counts['marked pairs']+=1
        print('tree size',n,dict(counts),flush=True)
    return counts


def check_perms(N):
    for n in range(N+1):
        src=set();dst=set();avoiders=0
        for p in permutations(range(1,n+1)):
            if almost(p,has321):src.add(p)
            if almost(p,has231):dst.add(p)
        images={}
        for p in src:
            q=forward(p);assert q in dst,(p,q)
            assert q not in images,(p,images.get(q),q)
            assert inverse(q)==p,(p,q,inverse(q));images[q]=p
        J=0
        for q in dst-images.keys():
            a=inverse(q);assert len(a)==2 and a[0] is None,(q,a)
            f,u=a[1];h,t=cut(f,u);assert sides(h)==(True,True) and not t
            assert surplus_forward(f,u)==q;J+=1
        print('permutation size',n,'source',len(src),'target',len(dst),'surplus',J,flush=True)


if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--tree-size',type=int,default=7);p.add_argument('--perm-size',type=int,default=8);a=p.parse_args();check_trees(a.tree_size);check_perms(a.perm_size)
