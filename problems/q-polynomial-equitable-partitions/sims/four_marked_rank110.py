#!/usr/bin/env python3
"""Four repeated primary retained rank cube. Exact necessary QF_BV relaxation.
Retain zero, top, terminal and a nonsymmetric axis witness in each primary.
Omitted-rank flag representatives have location codes 0..2e, odd in gaps.
"""
import argparse, itertools as it, time, functools
import hashlib
from four_projection_six110 import solve
from four_projection_six110 import And,Or,Not,Imp,Eq,Ne,Ite,Le,Lt,Max,Min,Add,Pair,B,lookup

@functools.lru_cache(None)
def words(d):
    req={(kind,t,z,k):set() for kind in (0,1) for t in range(16) for z in range(16) if not t&z for k in range(d+1)}
    for k in range(1,d+1):
        for w in it.combinations_with_replacement(range(15),k):
            c=[sum((m>>i)&1 for m in w) for i in range(4)]
            must=sum(1<<i for i in range(4) if c[i]==1); present=sum(1<<i for i in range(4) if c[i]); missing=15^present
            bits=sum(1<<m for m in set(w)); paired=all(w.count(m)>=2 for m in set(w))
            for t in range(16):
                if must&~t or t&~present:continue
                req[0,t,0,k].add(bits)
                if missing and not paired:continue
                for z in range(16):
                    if z&t or missing&~z:continue
                    req[1,t,z,k].add(bits)
    def mins(v):
        keep=[]
        for a in sorted(v,key=lambda x:(x.bit_count(),x)):
            if not any(w&a==w for w in keep):keep.append(a)
        return keep
    for k in range(1,d+1):
        for kind in (0,1):
            for t in range(16):
                for z in range(16):
                    if z&t:continue
                    key=(kind,t,z,k); req[key]=set(mins(req[key]|req[kind,t,z,k-1]))
    return {key:[tuple(m for m in range(15) if v>>m&1) for v in vals] for key,vals in req.items()}

def build(e,d,timeout=120000,virtual='full',products='rect',slab=True,edges='self',term='any',sym=True):
    lines=['(set-logic QF_BV)',f'(set-option :timeout {timeout})','(set-option :produce-models true)']
    def decl(n,w=4):lines.append(f'(declare-fun {n} () (_ BitVec {w}))');return n
    def boolean(n):lines.append(f'(declare-fun {n} () Bool)');return n
    def df(n,x,s='(_ BitVec 4)'):lines.append(f'(define-fun {n} () {s} {x})');return n
    def var(n,x,s='(_ BitVec 4)'):
        lines.append(f'(declare-fun {n} () {s})');lines.append(f'(assert (= {n} {x}))');return n
    def ass(x):
        if x!='true':lines.append('(assert '+x+')')
    sigma=decl('sigma');ass(Or(Eq(sigma,B(1)),Eq(sigma,B(2))))
    Z=(0,0,0,0); cells=list(it.product(*(range(v+1) for v in e))); nz=cells[1:]; idx={r:i for i,r in enumerate(cells)}
    axis=lambda i,j:tuple(j if k==i else 0 for k in range(4))
    top=lambda r:sum(1<<i for i in range(4) if r[i]==e[i])
    zero=lambda r:sum(1<<i for i in range(4) if r[i]==0)
    X={};Y={};H={};L={};P={};Q={};D={};M={};F={};T={};act={};rank={}
    def state(c,name,t,active='true',rr=None):
        x=decl('x'+name);y=decl('y'+name);h=decl('h'+name); X[c]=x;Y[c]=y;H[c]=h;T[c]=t;act[c]=active;rank[c]=rr
        l=var('l'+name,Min(x,y));L[c]=l
        P[c]=var('p'+name,Ite(Lt(x,y),x,h));Q[c]=var('q'+name,Ite(Lt(y,x),y,h))
        D[c]=var('D'+name,Or(Ne(x,y),Eq(l,h)),'Bool');M[c]=var('M'+name,And(Eq(x,y),Lt(l,h)),'Bool');F[c]=var('F'+name,Eq(l,B(1)),'Bool')
        ass(And(Le(B(1),x),Le(B(1),y),Le(x,B(min(d,5))),Le(y,B(min(d,5))),Le(h,B(d))))
        ass(Imp(Ne(x,y),Eq(h,Max(x,y))));ass(Imp(Eq(x,y),And(Le(x,h),Le(h,Add(x,B(1 if t else 2))))))
        if not t:ass(Imp(And(Eq(x,y),Eq(sigma,B(1))),Le(h,Add(x,B(1)))))
        ass(Imp(And(M[c],Eq(h,Add(l,B(2)))),Le(l,B(4))))
        if t==15:ass(Not(F[c]))
    for r in nz:state(r,'r'+str(idx[r]),top(r),rr=[B(2*v) for v in r])
    # The chosen axis witness must have unequal diagonals. A scalar or a
    # balanced first mixed gap-two block cannot witness it.
    def nonsym(c):return And(Ne(L[c],H[c]),Not(And(Eq(X[c],B(1)),Eq(Y[c],B(1)),Eq(H[c],B(3)))))
    for i in range(4):
        for j in range(1,e[i]+1):
            c=axis(i,j);ass(And(Le(X[c],B(2)),Le(Y[c],B(2)),Le(H[c],B(3))))
        ass(Or(*(nonsym(axis(i,j)) for j in range(1,e[i]+1))))
    # Minimal compression: if top is an unequal-diagonal witness we need
    # only a terminal interior rank (if any); otherwise retain one witness.
    terms=[]; termvars=[]
    for r in nz:
        if term=='M': cond=[M[r],Eq(L[r],B(d-1)),Eq(H[r],B(d))]
        elif term=='G': cond=[M[r],Eq(L[r],B(d-2)),Eq(H[r],B(d))]
        elif term=='C':cond=[D[r],Eq(H[r],B(d))]
        else:cond=[Eq(H[r],B(d))]
        valid=True
        for i in range(4):
            v=e[i];j=r[i]
            # With e=3, one interior rank is terminal, the other axis witness.
            if v==3:
                if j not in (1,2):valid=False;break
                cond.append(nonsym(axis(i,3-j)))
                # Top may be balanced nonscalar; cannot assert scalar.
            # With e=2 and noninterior terminal, only retained interior can witness if top was not chosen.
            elif v==2 and j!=1:cond.append(nonsym(axis(i,1)))
        if valid:
            f=var('terminal'+str(idx[r]),And(*cond),'Bool');terms.append(f);termvars.append((r,f))
    ass(Or(*terms))
    # Global first-mask flags (zero mask is allowed at a nonzero frequency).
    pure=[[boolean(f'P{s}_{t}') for t in range(15)] for s in range(2)];mix=[boolean(f'Mflag{t}') for t in range(15)]
    proj=[[var(f'F{s}_{t}',Or(pure[s][t],mix[t]),'Bool') for t in range(15)] for s in range(2)]
    for s in range(2):
        for i in range(4):ass(Or(*(proj[s][t] for t in range(15) if t>>i&1)))
    groups=[];vedges=[];firstw=[];varw=[];vflag={};location={};vcounter=0
    def group(name,fixed,active):
        pos={i:decl(f'loc{name}_{i}') for i in range(4) if not fixed>>i&1}
        for i,q in pos.items():ass(Lt(q,B(2*e[i])))
        g={}
        for t in range(16):
            if t&fixed!=fixed:continue
            if t==15:g[t]=tuple(e);continue
            c=('v',name,t);rr=[B(2*e[i]) if t>>i&1 else pos[i] for i in range(4)]
            on=And(active,Or(*(Ne(x,B(0)) for x in rr)))
            state(c,name+'_'+str(t),t,on,rr);g[t]=c;location[c]=pos
            # Exact matching to retained rank cells, whenever location is even.
            for u in nz:
                if top(u)!=t:continue
                eq=And(*(Eq(rr[i],B(2*u[i])) for i in range(4)))
                ass(Imp(And(on,eq),And(Eq(X[c],X[u]),Eq(Y[c],Y[u]),Eq(H[c],H[u]))))
            for i in range(4):
                axiscond=And(on,Ne(rr[i],B(0)),*(Eq(rr[j],B(0)) for j in range(4) if j!=i))
                ass(Imp(axiscond,And(Le(X[c],B(2)),Le(Y[c],B(2)),Le(H[c],B(3)))))
        for i in range(4):
            if fixed>>i&1:continue
            for t,c in g.items():
                if t>>i&1:continue
                v=g[t|1<<i];vedges.append((i,c,v,And(active,act[c],act[v])))
        groups.append((g,active));return g
    if virtual!='none':
        for t in range(15):
            for ty,flag in enumerate((pure[0][t],pure[1][t],mix[t])):
                if virtual=='first':
                    # Only the actual flag witness, plus its unit lifts if needed.
                    pass
                g=group(f'w{t}_{ty}',t,flag);c=g[t]
                prop=(Eq(P[c],B(1)),Eq(Q[c],B(1)),And(F[c],M[c]))[ty]
                ass(Imp(flag,And(act[c],prop)));firstw.append((t,ty,c,flag))
        if slab:
            for i in range(4):
                for j in range(4):
                    if i==j:continue
                    flag=boolean(f'vary{i}_{j}');vflag[i,j]=flag
                    g=group(f'v{i}_{j}',1<<i,flag)
                    pairs=[(g[t],g[t|1<<j]) for t in g if not t>>j&1]
                    varw.append((i,j,flag,pairs))
                ass(Or(*(vflag[i,j] for j in range(4) if j!=i)))
    # Global mask reach bounds. Compress each predicate to one shared Boolean.
    req=words(d);reach={};preach={}
    for s in range(2):
        for t in range(16):
            for k in range(1,d):
                reach[s,0,t,0,k]=var(f'R{s}l{t}_{k}',Or(*(And(*(proj[s][m] for m in w)) for w in req[0,t,0,k])),'Bool')
                for zz in range(16):
                    if zz&t:continue
                    ws=req[1,t,zz,k]
                    reach[s,1,t,zz,k]=var(f'R{s}r{t}_{zz}_{k}',Or(*(And(*(proj[s][m] for m in w)) for w in ws)),'Bool')
                    preach[s,t,zz,k]=var(f'Q{s}r{t}_{zz}_{k}',Or(*(And(*(proj[s][m] for m in w),Or(*(pure[s][m] for m in w))) for w in ws)),'Bool')
    for c,t in T.items():
        on=act[c]
        if t<15:
            for s,(g,p) in enumerate(((X,P),(Y,Q))):
                ass(Imp(And(on,Eq(g[c],B(1))),proj[s][t]));ass(Imp(And(on,Eq(p[c],B(1))),pure[s][t]))
            ass(Imp(And(on,F[c],M[c]),mix[t]))
        if c in idx:zzopts=[(zero(c),'true')]
        else:
            rr=rank[c];zzopts=[]
            for zz in range(16):
                if zz&t:continue
                zc=And(*(Eq(rr[i],B(0)) if zz>>i&1 else Ne(rr[i],B(0)) for i in range(4) if not t>>i&1))
                zzopts.append((zz,zc))
        for s,(g,p) in enumerate(((X,P),(Y,Q))):
            for k in range(1,d):
                ass(Imp(And(on,Le(g[c],B(k))),reach[s,0,t,0,k]))
                for zz,zc in zzopts:
                    hit=And(on,zc,reach[s,1,t,zz,k]);ass(Imp(hit,And(Le(g[c],B(k)),Le(p[c],B(k+1)))))
                    ass(Imp(And(on,zc,preach[s,t,zz,k]),Le(p[c],B(k))))
    # A pure unit-containing flag yields pure W2 at every corresponding axis rank.
    for s,p in enumerate((P,Q)):
        for i in range(4):
            f=Or(*(pure[s][t] for t in range(15) if t>>i&1))
            for j in range(1,e[i]+1):ass(Imp(f,Le(p[axis(i,j)],B(2))))
    # Every mixed first gap-two orbit balances its whole generated subgroup.
    # On a real axis, the selected nonsymmetric witness must lie above it.
    # For minimal compression, at least one retained nonsymmetric candidate must
    # lie above every gap-two first orbit (simultaneously).
    gapw=[]
    for c in T:
        gap=And(act[c],Eq(X[c],B(1)),Eq(Y[c],B(1)),Eq(H[c],B(3)))
        if T[c]:continue
        gapw.append((c,gap))
    for i in range(4):
        ass(Or(*(And(nonsym(axis(i,j)),*(Imp(gap,Lt(rank[c][i],B(2*j))) for c,gap in gapw)) for j in range(1,e[i]+1))))
    # Real retained product inequalities, using rectangle extrema.
    # Rect coordinate code: even 2v -> singleton v; odd 2v+1 -> prefix 0..v.
    # At zero the grade projections are 0 and purity sigma.
    if products!='none':
        maxcache={}
        def rectmax(g,rect):
            key=(g,rect)
            if key in maxcache:return maxcache[key]
            dic={'x':X,'y':Y,'p':P,'q':Q}[g]
            j=next((i for i,v in enumerate(rect) if v%2 and v>1),None)
            if j is None:
                c=tuple(v//2 for v in rect);v=(B(0) if g in 'xy' else sigma) if c==Z else dic[c]
            else:
                k=rect[j]//2; a=rect[:j]+(2*k,)+rect[j+1:]; b=rect[:j]+(2*k-1,)+rect[j+1:]
                v=var('mx'+g+'_'+''.join(str(v) for v in rect),Max(rectmax(g,a),rectmax(g,b)))
            maxcache[key]=v;return v
        def prod_rect(a,b):
            rect=tuple(2*x+1 if x==y else 2*max(x,y) for x,y in zip(a,b))
            for g,p,gg,pp in ((X,P,'x','p'),(Y,Q,'y','q')):
                ass(Le(rectmax(gg,rect),Add(g[a],g[b])))
                ass(Le(rectmax(pp,rect),Add(p[a],g[b])))
                if a!=b:ass(Le(rectmax(pp,rect),Add(g[a],p[b])))
        for j,a in enumerate(nz):
            for b in nz[j:]:
                if products=='axis' and sum(v!=0 for v in a)>1 and sum(v!=0 for v in b)>1:continue
                prod_rect(a,b)
    # Real rank-lowering transfer.
    for a in nz:
        for i in range(4):
            for j in range(a[i]):
                b=a[:i]+(j,)+a[i+1:]
                if b==Z:continue
                for g in (X,Y):ass(Le(g[b],Add(g[a],B(1))))
                if a[i]==e[i]:
                    # A lower rank gap-two block cannot have smaller projection cost after a unit lift.
                    gap=And(M[b],Eq(H[b],Add(L[b],B(2))))
                    ass(Imp(gap,And(Le(X[b],X[a]),Le(Y[b],Y[a]))))
    # Virtual low/top edge products with real top axes and downward transfer.
    def prod(a,b,c,cond):
        if a==c or b==c:return
        for g,p in ((X,P),(Y,Q)):
            ass(Imp(cond,And(Le(g[c],Add(g[a],g[b])),Le(p[c],Add(p[a],g[b])),Le(p[c],Add(g[a],p[b])))))
    for i,a,b,on in vedges:
        ax=axis(i,e[i]);prod(a,ax,b,on);prod(b,ax,a,on)
        for g in (X,Y):ass(Imp(on,Le(g[a],Add(g[b],B(1)))))
        ass(Imp(And(on,M[a],Eq(H[a],Add(L[a],B(2)))),And(Le(X[a],X[b]),Le(Y[a],Y[b]))))
    # Every virtual first witness squared reaches all real cells in its rank box.
    for t,ty,c,flag in firstw:
        rr=rank[c]
        for a in nz:
            if top(a)&~t:continue
            cond=And(flag,*(Le(B(2*a[i]),rr[i]) for i in range(4)))
            for g,p in ((X,P),(Y,Q)):
                ass(Imp(cond,And(Le(g[a],Add(g[c],g[c])),Le(p[a],Add(p[c],g[c])))))
            # No-grid gap-two first implies all diagonal values in its subgroup coincide.
            if not t:ass(Imp(And(cond,Eq(X[c],B(1)),Eq(Y[c],B(1)),Eq(H[c],B(3))),Eq(X[a],Y[a])))
    if edges=='all':
        # Rank-sensitive one-letter edges on retained real cells.
        for t,ty,c,flag in firstw:
            rr=rank[c]
            for j,a in enumerate(nz):
                for b in nz[j+1:]:
                    tests=[];valid=True
                    for i,(u,v) in enumerate(zip(a,b)):
                        if t>>i&1:
                            if v!=max(u,e[i]) if u!=e[i] else v>u:valid=False;break
                        else:
                            opts=[k for k in range(2*e[i]) if (2*v==max(2*u,k) if 2*u!=k else 2*v<=2*u)]
                            if not opts:valid=False;break
                            if len(opts)<2*e[i]:tests.append(Or(*(Eq(rr[i],B(k)) for k in opts)))
                    if not valid:continue
                    cond=And(flag,*tests)
                    prod(a,c,b,cond);prod(b,c,a,cond)
    # Residue partitions and exact pair congruences.
    fs=[];rl=[];rh=[];rx=[];ry=[];coarse={}
    for i in range(4):
        f=[decl(f'f{i}_{j}',3) for j in range(d+1)];fs.append(f);ass(Eq(f[0],B(0,3)))
        for j in range(1,d+1):
            ass(Le(f[j],B(j,3)))
            for k in range(j):ass(Imp(Eq(f[j],B(k,3)),Eq(f[k],B(k,3))))
        ass(Or(*(Ne(f[1],f[j]) for j in range(2,d+1))))
        lo={Z:f[0]};hi={Z:var('zerores'+str(i),lookup(sigma,f),'(_ BitVec 3)')};left={};right={}
        for c in T:
            tag=X[c][1:];lo[c]=var(f'rl{i}_{tag}',lookup(L[c],f),'(_ BitVec 3)');hi[c]=var(f'rh{i}_{tag}',lookup(H[c],f),'(_ BitVec 3)');left[c]=var(f'rx{i}_{tag}',lookup(X[c],f),'(_ BitVec 3)');right[c]=var(f'ry{i}_{tag}',lookup(Y[c],f),'(_ BitVec 3)')
        rl.append(lo);rh.append(hi);rx.append(left);ry.append(right)
        for a in cells:
            if a[i]:continue
            fib=[a[:i]+(k,)+a[i+1:] for k in range(e[i]+1)]
            for b in fib[1:]:ass(Pair(lo[a],hi[a],lo[b],hi[b]))
            for u,v in it.combinations([t for t in fib if t!=Z],2):ass(Imp(And(D[u],D[v]),And(Eq(left[u],left[v]),Eq(right[u],right[v]))))
        for j in range(1,e[i]+1):
            c=axis(i,j);ass(Imp(D[c],Eq(left[c],right[c])))
        for c in T:
            if c in idx:continue
            rr=rank[c];ax=And(act[c],Ne(rr[i],B(0)),*(Eq(rr[j],B(0)) for j in range(4) if j!=i))
            ass(Imp(ax,Pair(lo[c],hi[c],lo[Z],hi[Z])));ass(Imp(And(ax,D[c]),Eq(left[c],right[c])))
        for ii,a,b,on in vedges:
            if ii==i:
                ass(Imp(on,Pair(lo[a],hi[a],lo[b],hi[b])));ass(Imp(And(on,D[a],D[b]),And(Eq(left[a],left[b]),Eq(right[a],right[b]))))
    for i,j,flag,pairs in varw:
        ass(Imp(flag,Or(*(Not(Pair(rl[i][a],rh[i][a],rl[i][b],rh[i][b])) for a,b in pairs))))
    pairs=list(it.combinations_with_replacement(range(1,d+1),2));tc={p:decl(f't{p[0]}_{p[1]}',5) for p in pairs}
    for a,b in it.combinations(pairs,2):
        if set(a)&set(b) or a[0]==a[1] and b[0]==b[1]:ass(Ne(tc[a],tc[b]))
    tr={}
    for c in T:
        t=tc[d,d]
        for a,b in reversed(pairs[:-1]):t=Ite(And(Eq(L[c],B(a)),Eq(H[c],B(b))),tc[a,b],t)
        tr[c]=var('trace'+X[c][1:],t,'(_ BitVec 5)')
    # Strengthened coarsening on all pairs possible in a unit slab.
    # Mixed gap two is forbidden there; at d=6 label 6 can only occur in M5.
    unitpairs=[p for p in pairs if p[1]<=min(d,5) or p==(5,6)]
    for i in range(4):
        for j in range(4):
            if i==j:continue
            # Equality of unordered residue pairs in the allowed set implies equal modulo-i pairs.
            c=var(f'coarse{i}_{j}',And(*(Imp(Pair(fs[j][a],fs[j][b],fs[j][u],fs[j][v]),Pair(fs[i][a],fs[i][b],fs[i][u],fs[i][v])) for (a,b),(u,v) in it.combinations(unitpairs,2))),'Bool');coarse[i,j]=c
            real=[(a,a[:j]+(k,)+a[j+1:]) for a in nz if a[i]==e[i] and a[j]==0 for k in range(1,e[j]+1)]
            for a,b in real:
                ass(Imp(c,Eq(tr[a],tr[b])))
                if (i,j) in vflag:ass(Imp(Not(vflag[i,j]),And(Eq(tr[a],tr[b]),Pair(rl[i][a],rh[i][a],rl[i][b],rh[i][b]))))
            for jj,a,b,on in vedges:
                if jj==j and T[a]>>i&1:
                    ass(Imp(And(c,on),Eq(tr[a],tr[b])))
                    if (i,j) in vflag:ass(Imp(And(Not(vflag[i,j]),on),And(Eq(tr[a],tr[b]),Pair(rl[i][a],rh[i][a],rl[i][b],rh[i][b]))))
        ass(Or(*(Not(coarse[i,j]) for j in range(4) if j!=i)))
    names=[sigma]+[X[c] for c in nz]+[Y[c] for c in nz]+[H[c] for c in nz]+[f for p in fs for f in p]+[f for p in pure for f in p]+mix+[v for c in firstw for v in rank[c[2]] if not v.startswith('(_')]
    return '\n'.join(lines+['(check-sat)'])+'\n',len(T),list(dict.fromkeys(names))

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('d',type=int);p.add_argument('ranks',help='four positive retained ranks, e.g. 1233');p.add_argument('--timeout',type=int,default=120000);p.add_argument('--virtual',choices=['none','first','full'],default='full');p.add_argument('--products',choices=['none','axis','rect'],default='rect');p.add_argument('--noslab',action='store_true');p.add_argument('--edges',choices=['self','all'],default='self');p.add_argument('--term',choices=['any','M','G','C'],default='any');p.add_argument('--dump');args=p.parse_args();t=time.monotonic();e=tuple(map(int,args.ranks));assert len(e)==4 and all(1<=x<=3 for x in e)
    s,n,names=build(e,args.d,args.timeout,args.virtual,args.products,not args.noslab,args.edges,args.term);print(args,'cells',n,'SMT bytes',len(s),'build',round(time.monotonic()-t,3),flush=True)
    if args.dump:open(args.dump,'w').write(s)
    print('SMT SHA256',hashlib.sha256(s.encode()).hexdigest(),flush=True)
    ans,version=solve(s);print(args.d,args.ranks,args.term,ans,'Z3',version,'seconds',round(time.monotonic()-t,3),flush=True)
    if ans!='unsat':raise SystemExit(1)
if __name__=='__main__':main()
