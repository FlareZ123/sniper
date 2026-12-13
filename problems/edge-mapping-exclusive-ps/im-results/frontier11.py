#!/usr/bin/env python3
"""A11 level 10/11: exact colour flow, visible stub geometry, and coloured paths.
Extract pinned Frontier127-v1/v2, Frontier128-v1, Frontier36-v1/v2 first.
Level 10 embeds one-path sites; level 11 embeds all one-path centres.
Every added literal is assigned by the actual host, never by assuming a
hidden vertex is absent. See agent11-paired-colour-flow.md and encoder note.
"""
import argparse, itertools as it, json
from frontier128 import build128
from frontier36 import add_transport, add_clique_marks
from frontier36v2 import add_red_classification
from path36 import add_embeddings, add_ledgers


def same_count(cnf,left,right,cap=16):
    left=list(left);right=list(right)
    cnf.add(cnf.LE(cap,left));cnf.add(cnf.LE(cap,right))
    for k in range(1,cap+1):
        a,b=cnf.GE(k,left),cnf.GE(k,right)
        cnf.add(-a,b);cnf.add(-b,a)


def double_count(cnf,full,half,cap=16):
    full=list(full);half=list(half)
    cnf.add(cnf.LE(2*cap,full));cnf.add(cnf.LE(cap,half));cnf.add(cnf.even(full))
    for k in range(1,cap+1):
        a,b=cnf.GE(2*k,full),cnf.GE(k,half)
        cnf.add(-a,b);cnf.add(-b,a)


def add_colour(cnf,d,transport,classification):
    s,N=d['sites'],d['N'];V=range(N);sites=range(s)
    R,F,Gs,E,T,U,P,odd=(d[k] for k in ('R','F','G','E','T','U','P','odd'))
    red,single,tr,an,sinks=transport;outs,dual,comp=classification
    A,O,G,L,Q,X=cnf.AND,cnf.OR,cnf.GE,cnf.LE,cnf.EQ,cnf.XOR
    add,imp,atom=cnf.add,cnf.imp,cnf.atom
    def r(i,a):return R.get((i,a),-1)
    def f(a,b,c):return F.get((*sorted((a,b)),c),-1) if len({a,b,c})==3 else -1
    def pair(v,a,b):return P.get((v,*sorted((a,b))),-1) if len({v,a,b})==3 else -1
    def rt(i,a,v):return red.get((i,a,v),-1)
    def q(v):return (8 if s==3 and v==2 else 4) if v<s else 0
    # Count unordered companion pairs once, at both source and recipient.
    cp={}
    for i in sites:
        for v in V:
            if v==i:continue
            for a,b in it.combinations([a for a in V if a not in (v,i)],2):
                cp[i,a,b,v]=A([comp[i,a,v],comp[i,b,v],pair(v,a,b)])
    rrout={v:[z for (i,a,w),z in outs.items() if i==v]+[z for (i,a,b,w),z in cp.items() if i==v] for v in V}
    bbin={v:[z for (i,a,w),z in outs.items() if w==v]+[z for (i,a,b,w),z in cp.items() if w==v] for v in V}
    for v in V:
        cpin=[z for (i,a,b,w),z in cp.items() if w==v]
        cpout=[z for (i,a,b,w),z in cp.items() if i==v]
        double_count(cnf,[z for (i,a,w),z in comp.items() if w==v],cpin)
        if v<s:double_count(cnf,[z for (i,a,w),z in comp.items() if i==v],cpout)
        occ=[z for (i,a,w),z in tr.items() if w==v]+[z for (i,a,w),z in dual.items() if w==v]+cpin+[single[v,a] for a in V if a!=v]+rrout[v]
        double_count(cnf,U[v],occ)
        # For a saturated centre r-b = 2*BB >= 0. For every centre
        # the complete signed balance is r+H = p+B.
        rs=[z for (i,a,w),z in red.items() if w==v]
        bs=[A([t,-red[k]]) for k,t in T.items() if k[2]==v]
        same_count(cnf,rs+rrout[v]+rrout[v],bs+bbin[v]+bbin[v],32)
        if v<s:
            # Localized equality (2); singleton red from source v counted once.
            rhs=[z for (i,a,w),z in outs.items() if i==v]+[z for (i,a,w),z in dual.items() if i==v]+[z for (i,a,w),z in comp.items() if i==v]+[A([z,single[w,a]]) for (i,a,w),z in red.items() if i==v]
            lhs=[z for (i,a),z in sinks.items() if i==v]+[z for (i,a,j),z in an.items() if i==v]
            same_count(cnf,lhs,rhs)
            if q(v)==4:
                # The RR sink source has no ordinary outgoing step, hence
                # these actual external row slots are disjoint.
                crosses=[A([z,-r(v,w)]) for (i,a,w),z in tr.items() if i==v]
                add(L(2,crosses+rrout[v]))
    # True red predicate for each visible paired stub. When the second
    # image is hidden, the edge must be mixed; if its leaf is residual
    # at the recipient, that stub cannot be red.
    sr={(v,a,b):atom(('redstub11',v,a,b)) for v in V for a,b in it.permutations([a for a in V if a!=v],2)}
    rr={};bb={}
    for v in V:
        leaves=[a for a in V if a!=v]
        for a,b in it.combinations(leaves,2):
            p=pair(v,a,b);x,y=sr[v,a,b],sr[v,b,a]
            imp(x,p);imp(y,p)
            rr[v,a,b]=A([p,x,y]);bb[v,a,b]=A([p,-x,-y])
    def redred(v,a,b):return rr.get((v,*sorted((a,b))),-1) if len({v,a,b})==3 else -1
    def blueblue(v,a,b):return bb.get((v,*sorted((a,b))),-1) if len({v,a,b})==3 else -1
    for v in V:
        leaves=[a for a in V if a!=v]
        for a,b in it.combinations(leaves,2):
            p=pair(v,a,b);x,y=sr[v,a,b],sr[v,b,a];rv,bv=redred(v,a,b),blueblue(v,a,b)
            other=[f(a,b,w) for w in leaves if w not in (a,b)]
            missing=A([p,-O(other)]);imp(missing,X(x,y))
            imp(A([missing,r(v,a)]),-x);imp(A([missing,r(v,b)]),-y)
            imp(rv,O([r(v,a),r(v,b)]))
            if q(v)==4:imp(rv,X(r(v,a),r(v,b)))
            for w in leaves:
                if w in (a,b):continue
                h=A([p,f(a,b,w)])
                imp(h,-X(x,f(v,a,w)));imp(h,-X(y,f(v,b,w)))
                imp(h,pair(w,a,b));imp(h,X(x,sr[w,a,b]));imp(h,X(y,sr[w,b,a]))
                # RR at v: each residual source supplies a red at w,
                # outward if the partner isn't residual, companion otherwise.
                for z,zp in ((a,b),(b,a)):
                    hrr=A([rv,f(a,b,w),r(v,z)])
                    imp(hrr,rt(v,z,w));imp(A([hrr,-r(v,zp)]),outs.get((v,z,w),-1));imp(A([hrr,r(v,zp)]),comp.get((v,z,w),-1))
                    hbb=A([bv,f(a,b,w),r(w,z)])
                    imp(hbb,rt(w,z,v));imp(A([hbb,-r(w,zp)]),outs.get((w,z,v),-1));imp(A([hbb,r(w,zp)]),comp.get((w,z,v),-1))
                imp(A([bv,f(a,b,w)]),O([r(w,a),r(w,b)]))
            # A visible RR edge is the sink edge. No outgoing step-two
            # direction can start at either endpoint, even along its other pair.
            if v<s:
                for z,zp in ((a,b),(b,a)):
                    imp(A([rv,r(v,z)]),sinks[v,z])
                    for c,w in it.permutations([h for h in leaves if h!=z],2):
                        add(-rv,-pair(v,z,c),-pair(v,c,w),-f(z,c,w))
        for a in leaves:
            rslots=[sr[v,a,b] for b in leaves if b!=a]+[rt(i,a,v) for i in sites if i not in (v,a)]
            bslots=[A([pair(v,a,b),-sr[v,a,b]]) for b in leaves if b!=a]+[A([T[i,a,v],-rt(i,a,v)]) for i in sites if i not in (v,a)]
            add(L(1,rslots));add(L(1,bslots))
        # Counts of visible RR/BB edges never exceed actual totals.
        for dic,total in ((rr,rrout[v]),(bb,bbin[v])):
            vis=[z for (w,a,b),z in dic.items() if w==v]
            for k in range(1,17):imp(G(k,vis),G(k,total))
    for (i,a,v),z in outs.items():
        h=O([z,comp[i,a,v]])
        for p in V:
            if p not in (i,a,v):imp(A([h,pair(v,a,p)]),redred(i,a,p))
    return sr,rr,bb,rrout,bbin


def add_coloured_paths(cnf,d,transport,classification,colour,all_centers):
    """Use exactly A36's existing path positions, including hidden positions.
    This layer is disabled when u_v is not two. Its new colours are the
    true stub colours on the actual path, not guessed projected partners.
    """
    s,N=d['sites'],d['N'];V=range(N);sites=range(s)
    R,F,T,U=(d[k] for k in ('R','F','T','U'))
    red,single,tr,an,sinks=transport;outs,dual,comp=classification
    sr,rr,bb,rrout,bbin=colour
    A,O,G,L,Q,X=cnf.AND,cnf.OR,cnf.GE,cnf.LE,cnf.EQ,cnf.XOR
    add,imp,atom=cnf.add,cnf.imp,cnf.atom
    def r(i,a):return R.get((i,a),-1)
    def f(a,b,c):return F.get((*sorted((a,b)),c),-1) if len({a,b,c})==3 else -1
    def rt(i,a,v):return red.get((i,a,v),-1)
    def rp(i,a,v):return O([outs.get((i,a,v),-1),comp.get((i,a,v),-1)])
    for v in (V if all_centers else sites):
        q=(8 if s==3 and v==2 else 4) if v<s else 0
        b=sum(r(v,i)==r(i,v)==1 for i in sites if i!=v)
        size=q-b+12;js=range(size);leaves=[a for a in V if a!=v]
        u2=Q(2,U[v]);alive=[u2]+[cnf.names['path36alive',v,j] for j in js if j]
        last=[A([alive[j],-alive[j+1]]) if j+1<size else alive[j] for j in js]
        at={(j,a):cnf.names['path36at',v,j,a] for j in js for a in leaves}
        on={a:O(at[j,a] for j in js) for a in leaves}
        res=[O(A([at[j,a],r(v,a)]) for a in leaves) for j in js]
        fw=[cnf.names['path36fw',v,j] for j in range(size-2)]
        am=[cnf.names['path36anom',v,j] for j in range(size-2)]
        # Exact two endpoint tag colours, using the same ordering as A36.
        prior=-1;epred=[[],[]]
        for i in sites:
            if i==v:continue
            for a in leaves:
                if a==i:continue
                t=T[i,a,v];zs=[A([t,-prior]),A([t,prior])];prior=O([prior,t])
                for k,z in enumerate(zs):epred[k].append(A([z,rt(i,a,v)]))
        epred=list(map(O,epred))
        left=[atom(('path11redL',v,j)) for j in range(size-1)]
        right=[atom(('path11redR',v,j)) for j in range(size-1)]
        rrpath=[];bbpath=[]
        issink=[]
        for j in js:
            o=[]
            if j+2<size:o.append(A([alive[j+2],fw[j]]))
            if j>=2:o.append(A([alive[j],-fw[j-2]]))
            issink.append(A([alive[j],-O(o)]))
            if v<s:
                for a in leaves:imp(A([at[j,a],r(v,a)]),-X(sinks[v,a],issink[j]))
        for j in range(size-1):
            act=alive[j+1];x,y=left[j],right[j];imp(x,act);imp(y,act)
            if j==0:imp(act,X(x,epred[0]))
            if j>0:imp(act,X(x,right[j-1]))
            imp(last[j+1],X(y,epred[1]))
            redred=A([act,x,y]);blueblue=A([act,-x,-y]);rrpath.append(redred);bbpath.append(blueblue)
            imp(redred,A([issink[j],issink[j+1],O([res[j],res[j+1]])]))
            if j>0:imp(blueblue,last[j+1])
            for a,b0 in it.permutations(leaves,2):
                h=A([at[j,a],at[j+1,b0]])
                imp(h,-X(x,sr[v,a,b0]));imp(h,-X(y,sr[v,b0,a]))
        for j in range(size-2):
            step=alive[j+2];forward=A([step,fw[j]]);back=A([step,-fw[j]])
            # The middle vertex sees the other paired extra, hence blue;
            # the source stub is red exactly for an ordinary step.
            imp(forward,-right[j]);imp(forward,X(left[j],am[j]))
            imp(back,-left[j+1]);imp(back,X(right[j+1],am[j]))
        # Each actual RR/BB lies on this unique path, never on a cycle.
        # We only equate counts when u2, leaving higher-u embeddings absent.
        for pth,total in ((rrpath,rrout[v]),(bbpath,bbin[v])):
            for k in range(1,17):
                a,b0=G(k,pth),G(k,total)
                imp(A([u2,a]),b0);imp(A([u2,b0]),a)
        # For every RR edge, choose its actual other image (represented by
        # its residual endpoint's full row image); all represented endpoints
        # hit that image, and every residual endpoint supplies outward/comp red.
        if v<s:
            rrimage={(j,w):atom(('path11rrImage',v,j,w)) for j in range(size-1) for w in leaves}
            for j in range(size-1):
                imp(rrpath[j],Q(1,[rrimage[j,w] for w in leaves]))
                for w in leaves:
                    z=rrimage[j,w];imp(z,rrpath[j])
                    for k in (j,j+1):
                        for a in leaves:
                            h=A([z,at[k,a]])
                            imp(h,f(v,a,w));imp(A([h,r(v,a)]),rp(v,a,w))
                    for a,b0 in it.permutations(leaves,2):
                        imp(A([z,at[j,a],at[j+1,b0]]),f(a,b0,w))
            for a,w in it.permutations(leaves,2):
                z=rp(v,a,w)
                imp(A([u2,z]),O(A([rrimage[j,w],O([at[j,a],at[j+1,a]])]) for j in range(size-1)))
        # Any represented RR edge belongs to the unique path, both ends.
        for (w,a,b0),z in rr.items():
            if w==v:imp(A([u2,z]),A([on[a],on[b0]]))


def build11(s,m,level=10):
    cnf,d,ss,st=build128(s,m)
    t=add_transport(cnf,d);add_clique_marks(cnf,d,t)
    c=add_red_classification(cnf,d,t);add_ledgers(cnf,d,t,c)
    col=add_colour(cnf,d,t,c)
    add_embeddings(cnf,d,t,c,all_centers=level>=11)
    add_coloured_paths(cnf,d,t,c,col,all_centers=level>=11)
    return cnf,d,ss,st


def main():
    p=argparse.ArgumentParser();p.add_argument('sites',type=int,choices=(3,4));p.add_argument('mask',type=int);p.add_argument('output');p.add_argument('--level',type=int,choices=(10,11),default=10);p.add_argument('--names');a=p.parse_args()
    cnf,d,ss,st=build11(a.sites,a.mask,a.level)
    sha=cnf.write(a.output)
    if a.names:
        with open(a.names,'w') as f:json.dump({repr(k):v for k,v in cnf.names.items()},f)
    print(json.dumps({**{k:d[k] for k in ('sites','mask','N')},'level':a.level,'variables':cnf.n,'clauses':len(cnf.cl),'cnf_sha256':sha,'site_records':ss,'sat_records':st}),flush=True)
if __name__=='__main__':main()
