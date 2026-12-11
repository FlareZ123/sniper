#!/usr/bin/env python3
"""Arbitrary-exponent one-repeated primary certificate, p^a times r thin primes.
The argument b is the number of retained positive ranks, NOT the exponent.
Global lower first-support mask flags include all omitted ranks. Only two
interior ranks can be needed to witness the maximum grade and nonscalar axis.
Requires Python 3 and system libz3; no pip dependency. Run with --all.
"""
import argparse, ctypes, ctypes.util, itertools as it, time

def solve(smt):
    z=ctypes.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
    z.Z3_mk_config.restype=ctypes.c_void_p
    z.Z3_mk_context.argtypes=[ctypes.c_void_p]; z.Z3_mk_context.restype=ctypes.c_void_p
    z.Z3_del_context.argtypes=[ctypes.c_void_p]; z.Z3_del_config.argtypes=[ctypes.c_void_p]
    z.Z3_eval_smtlib2_string.argtypes=[ctypes.c_void_p,ctypes.c_char_p]; z.Z3_eval_smtlib2_string.restype=ctypes.c_char_p
    c=z.Z3_mk_config(); ctx=z.Z3_mk_context(c); z.Z3_del_config(c)
    try: return z.Z3_eval_smtlib2_string(ctx,smt.encode()).decode()
    finally: z.Z3_del_context(ctx)

def And(*xs):
    xs=[x for x in xs if x!='true']; return 'false' if 'false' in xs else 'true' if not xs else xs[0] if len(xs)==1 else '(and '+' '.join(xs)+')'
def Or(*xs):
    xs=[x for x in xs if x!='false']; return 'true' if 'true' in xs else 'false' if not xs else xs[0] if len(xs)==1 else '(or '+' '.join(xs)+')'
def Not(x): return f'(not {x})'
def Imp(a,b): return f'(=> {a} {b})'
def Eq(a,b): return f'(= {a} {b})'
def Ne(a,b): return Not(Eq(a,b))
def Ite(a,b,c): return f'(ite {a} {b} {c})'
def Pair(a,b,c,d): return Or(And(Eq(a,c),Eq(b,d)),And(Eq(a,d),Eq(b,c)))
def targets(a,b):
    return it.product(*(range(x+1) if x==y else [max(x,y)] for x,y in zip(a,b)))

def build(a,d,axes,timeout=30000,r=4):
    nprim=r+1
    exps=(a,)+(1,)*r; z=(0,)*nprim; cells=list(it.product(*(range(e+1) for e in exps))); nz=cells[1:]; idx={x:i for i,x in enumerate(cells)}; unit=lambda x,i:x[i]==exps[i]; hasunit=lambda x:any(unit(x,i) for i in range(nprim));
    axis=lambda i,j:tuple(j if k==i else 0 for k in range(nprim)); ua=[axis(i,exps[i]) for i in range(nprim)];
    wd=max(4,(2*d+3).bit_length()); tw=max(4,((d+1)*(d+2)//2).bit_length()); B=lambda j:f'(_ bv{j} {wd})';
    Le=lambda x,y:f'(bvule {x} {y})'; Lt=lambda x,y:f'(bvult {x} {y})'; Add=lambda x,j:f'(bvadd {x} {B(j)})'; Sum=lambda x,y:f'(bvadd {x} {y})';
    lines=['(set-logic QF_BV)',f'(set-option :timeout {timeout})','(set-option :produce-models true)']
    def decl(n,w=wd): lines.append(f'(declare-fun {n} () (_ BitVec {w}))'); return n
    def df(n,e,s=None): lines.append(f'(define-fun {n} () {s or f"(_ BitVec {wd})"} {e})'); return n
    def ass(x): lines.append('(assert '+x+')')
    X={};Y={};L={};H={};PL={};PR={};F={};D={}; M={}
    for m in nz:
        i=idx[m]; x=decl(f'x{i}');y=decl(f'y{i}');h=decl(f'h{i}');X[m]=x;Y[m]=y;H[m]=h
        l=df(f'l{i}',Ite(Le(x,y),x,y));L[m]=l
        ass(And(Le(B(1),x),Le(x,B(d)),Le(B(1),y),Le(y,B(d)),Le(h,B(d))))
        ass(Imp(Eq(x,y),And(Le(x,h),Le(h,Add(x,1)))))
        ass(Imp(Lt(x,y),Eq(h,y)));ass(Imp(Lt(y,x),Eq(h,x)))
        PL[m]=df(f'pl{i}',Ite(Lt(x,y),x,h)); PR[m]=df(f'pr{i}',Ite(Lt(y,x),y,h))
        F[m]=df(f'first{i}',Eq(l,B(1)),'Bool'); D[m]=df(f'diag{i}',Or(Ne(x,y),Eq(l,h)),'Bool'); M[m]=df(f'mix{i}',And(Eq(x,y),Lt(l,h)),'Bool')
    sigma=decl('sigma');ass(Or(Eq(sigma,B(1)),Eq(sigma,B(2))))
    ass(Not(F[tuple(exps)]))
    ass(Or(*(Eq(H[m],B(d)) for m in nz)))
    for i in range(1):
        for g in (X,Y):ass(Or(*(Eq(g[m],B(1)) for m in nz if unit(m,i))))
    for i in range(nprim):
        for j in range(1,exps[i]+1):
            v=axis(i,j);ass(And(Le(X[v],B(2)),Le(Y[v],B(2)),Le(H[v],B(3))))
            if i:ass(Ne(L[v],H[v]))
        v=ua[i];ty=axes[i]; xx,yy,hh={'A':(2,2,3),'C':(2,2,2),'M':(1,1,2),'L':(1,2,2),'R':(2,1,2),'S':(1,1,1)}.get(ty,(0,0,0))
        if ty!='?':ass(And(Eq(X[v],B(xx)),Eq(Y[v],B(yy)),Eq(H[v],B(hh))))
    ass(Or(*(Ne(L[axis(0,j)],H[axis(0,j)]) for j in range(1,a+1))))
    # Any pure W1 at a rank reaching a deficient non-first axis is forbidden.
    for i in range(nprim):
        for j in range(1,exps[i]+1):
            v=axis(i,j); deficient=And(Eq(X[v],B(2)),Eq(Y[v],B(2)),Eq(H[v],B(3)))
            for m in nz:
                if m[i]>=j:ass(Imp(And(deficient,F[m]),M[m]))
    for i in range(nprim):
        for u in nz:
            for j in range(1,exps[i]+1):
                v=axis(i,j)
                for w in targets(u,v):
                    if w==z or w==u:continue
                    for g in (X,Y,H,PL,PR):ass(Le(g[w],Add(g[u],2)))
                    ass(Imp(And(Eq(X[v],B(1)),Eq(Y[v],B(1))),And(*(Le(g[w],Add(g[u],1)) for g in (X,Y,H,PL,PR)))))
                    ass(Imp(Eq(X[v],B(1)),Le(X[w],Add(X[u],1))));ass(Imp(Eq(Y[v],B(1)),Le(Y[w],Add(Y[u],1))))
                    ass(Imp(Eq(PL[v],B(1)),Le(PL[w],Add(X[u],1))));ass(Imp(Eq(PR[v],B(1)),Le(PR[w],Add(Y[u],1))))
    # A word reaching a p-unit target needs >=1 p-unit first letter;
    # with >=2 such letters the p-coordinate can be prescribed arbitrarily.
    masks=list(it.product(range(2),repeat=r)); zero=(0,)*r
    for side,(g,p) in enumerate(((X,PL),(Y,PR))):
        lo={};lop={};top={};topp={}
        for m in masks:
            k=masks.index(m);t=(a,)+m
            lo[m]=f'low{side}_{k}'
            lop[m]=f'lowp{side}_{k}'
            lines.append(f'(declare-fun {lo[m]} () Bool)');lines.append(f'(declare-fun {lop[m]} () Bool)')
            ass(Imp(lop[m],lo[m]));top[m]=df(f'top{side}_{k}',Eq(g[t],B(1)),'Bool');topp[m]=df(f'topp{side}_{k}',Eq(p[t],B(1)),'Bool')
            for j in range(a):
                u=(j,)+m
                if u!=z:
                    ass(Imp(Eq(g[u],B(1)),lo[m]));ass(Imp(Eq(p[u],B(1)),lop[m]))
        for i in range(r):ass(Or(*(Or(lo[m],top[m]) for m in masks if m[i])))
        # reach by <=l letters, cap top count at 2; purity means at least
        # one pure first factor, not merely a pure linear combination.
        reach={(c,m,pure):('true' if c==0 and m==zero and not pure else 'false') for c in range(3) for m in masks for pure in range(2)}
        for ell in range(1,d+1):
            prev=reach; incoming={(c,m,pure):[prev[c,m,pure]] for c in range(3) for m in masks for pure in range(2)}
            for c in range(3):
                for u in masks:
                    for v in masks:
                        for w in targets(u,v):
                            for is_top,first,pfirst in ((0,lo[v],lop[v]),(1,top[v],topp[v])):
                                nc=min(2,c+is_top)
                                incoming[nc,w,0].append(And(prev[c,u,0],first))
                                incoming[nc,w,1].append(And(prev[c,u,1],first))
                                incoming[nc,w,1].append(And(prev[c,u,0],pfirst))
            reach={k:df(f'rd{side}_{ell}_{k[0]}_{masks.index(k[1])}_{k[2]}',Or(*val),'Bool') for k,val in incoming.items()}
            for m in masks:
                t=(a,)+m;atop=Or(reach[1,m,0],reach[2,m,0]);ptop=Or(reach[1,m,1],reach[2,m,1])
                ass(Eq(Le(g[t],B(ell)),atop));ass(Imp(ptop,Le(p[t],B(ell))))
                for j in range(a):
                    u=(j,)+m
                    if u==z:continue
                    ass(Imp(reach[2,m,0],Le(g[u],B(ell))));ass(Imp(reach[2,m,1],Le(p[u],B(ell))))
                    ass(Imp(Le(g[u],B(ell)),Or(*(reach[c,m,0] for c in range(3)))))
    # General 5-|T| projection and pure-degree bound from two p-unit letters.
    for t in nz:
        if t[0]!=a:continue
        bound=r+2-sum(t[1:])
        for g,p in ((X,PL),(Y,PR)):
            ass(Imp(Eq(g[t],B(1)),And(*(Le(g[m],B(bound)) for m in nz))))
            ass(Imp(Eq(p[t],B(1)),And(*(Le(p[m],B(bound)) for m in nz))))
    # Downward rank compression of a shortest word costs at most one letter.
    for m in nz:
        for j in range(m[0]):
            v=(j,)+m[1:]
            if v!=z:
                for g in (X,Y):ass(Le(g[v],Add(g[m],1)))
    # Full multiplication of arbitrary filtered spaces. These inequalities are universal and survive restriction.
    for i,u in enumerate(nz):
        for v in nz[i:]:
            for m in targets(u,v):
                if m==z:continue
                for g,p in ((X,PL),(Y,PR)):
                    if m!=u and m!=v:ass(Le(g[m],Sum(g[u],g[v])))
                    if m!=u:ass(Le(p[m],Sum(p[u],g[v])))
                    if m!=v and u!=v:ass(Le(p[m],Sum(g[u],p[v])))
    fs=[];rl=[];rh=[];rx=[];ry=[]
    for i in range(nprim):
        f=[decl(f'f{i}_{j}') for j in range(d+1)];fs.append(f);ass(Eq(f[0],B(0)))
        for j in range(1,d+1):
            ass(Le(f[j],B(j)))
            for k in range(j):ass(Imp(Eq(f[j],B(k)),Eq(f[k],B(k))))
        def lookup(g):
            s=f[d]
            for j in range(d-1,-1,-1):s=Ite(Eq(g,B(j)),f[j],s)
            return s
        lo={z:f[0]};hi={z:df(f'rs{i}',lookup(sigma))};left={};right={}
        for m in nz:
            k=idx[m];lo[m]=df(f'rl{i}_{k}',lookup(L[m]));hi[m]=df(f'rh{i}_{k}',lookup(H[m]));left[m]=df(f'rx{i}_{k}',lookup(X[m]));right[m]=df(f'ry{i}_{k}',lookup(Y[m]))
        rl.append(lo);rh.append(hi);rx.append(left);ry.append(right)
        for m in cells:
            if m[i]:continue
            fib=[tuple(j if k==i else m[k] for k in range(nprim)) for j in range(exps[i]+1)]
            for v in fib[1:]:ass(Pair(lo[m],hi[m],lo[v],hi[v]))
            for u,v in it.combinations([t for t in fib if t!=z],2):ass(Imp(And(D[u],D[v]),And(Eq(left[u],left[v]),Eq(right[u],right[v]))))
        for j in range(1,exps[i]+1):
            v=axis(i,j);ass(Imp(D[v],Eq(left[v],right[v])))
        if i==0:
            v=ua[i];ass(Or(*(Not(Pair(lo[v],hi[v],lo[m],hi[m])) for m in nz if unit(m,i) and m!=v)))
    # Global lower first-mask witnesses must have compatible p-residue
    # pairs and, when pure, compatible diagonal orientations.
    masks=list(it.product(range(2),repeat=r))
    for k,m in enumerate(masks):
        t=(a,)+m
        mix=f'lmix{k}';lines.append(f'(declare-fun {mix} () Bool)')
        for side,(g,p,res) in enumerate(((X,PL,rx[0]),(Y,PR,ry[0]))):
            lo=f'low{side}_{k}';lp=f'lowp{side}_{k}'
            ass(Eq(lo,Or(lp,mix)))
            ass(Imp(lo,Or(Eq(rl[0][t],fs[0][1]),Eq(rh[0][t],fs[0][1]))))
            for j in range(a+1):
                u=(j,)+m
                if u!=z:
                    ass(Imp(And(lp,D[u]),Eq(res[u],fs[0][1])))
                    if j<a:ass(Imp(And(F[u],M[u]),mix))
            for i in range(1,nprim):
                if m[i-1]:
                    ax=ua[i]
                    ass(Imp(And(Eq(X[ax],B(2)),Eq(Y[ax],B(2)),Eq(H[ax],B(3))),Not(lp)))
        ass(Imp(mix,Pair(rl[0][t],rh[0][t],fs[0][1],fs[0][2])))
    # Nonprincipal residue partitions have no greatest member.
    coarsens={}
    for i in range(nprim):
        for j in range(nprim):
            if i==j:continue
            coarsens[i,j]=df(f'coarse{i}_{j}',And(*(Imp(Eq(fs[j][u],fs[j][v]),Eq(fs[i][u],fs[i][v])) for u,v in it.combinations(range(1,d+1),2))),'Bool')
        ass(Or(*(Not(coarsens[i,j]) for j in range(nprim) if j!=i)))
    # trace color constraints, exactly valid for the retained p-unit slab; thin slab conditions only when full or witnessed.
    prs=[(x,y) for x in range(1,d+1) for y in range(x,d+1)];tc={p:decl(f't{p[0]}_{p[1]}',tw) for p in prs}
    for u,v in it.combinations(prs,2):
        if set(u)&set(v) or u[0]==u[1] and v[0]==v[1]:ass(Ne(tc[u],tc[v]))
    tm={}
    for m in nz:
        t=tc[prs[-1]]
        for x,y in reversed(prs[:-1]):t=Ite(And(Eq(L[m],B(x)),Eq(H[m],B(y))),tc[x,y],t)
        tm[m]=df(f'trace{idx[m]}',t,f'(_ BitVec {tw})')
    for i in range(1):
        for j in range(nprim):
            if i==j:continue
            edges=[(m,tuple(k if z==j else m[z] for z in range(nprim))) for m in nz if unit(m,i) and not m[j] for k in range(1,exps[j]+1)]
            cond=And(*(Pair(rl[i][u],rh[i][u],rl[i][v],rh[i][v]) for u,v in edges))
            ass(Imp(cond,And(*(Eq(tm[u],tm[v]) for u,v in edges))))
        slab=[m for m in nz if unit(m,i)];diag=And(*(D[m] for m in slab))
        for j in range(nprim):
            if j==i:continue
            edges=[(m,tuple(k if z==j else m[z] for z in range(nprim))) for m in slab if not m[j] for k in range(1,exps[j]+1)]
            for grades,res in ((X,rx[i]),(Y,ry[i])):
                cond=And(diag,*(Eq(res[u],res[v]) for u,v in edges));ass(Imp(cond,And(*(Eq(grades[u],grades[v]) for u,v in edges))))
    # If i's partition coarsens j's, residue invariance across j holds globally,
    # hence the exact partial trace-digit implication survives arbitrary retention.
    for i,j in coarsens:
        edges=[(m,tuple(k if z==j else m[z] for z in range(nprim))) for m in nz if unit(m,i) and not m[j] for k in range(1,exps[j]+1)]
        ass(Imp(coarsens[i,j],And(*(Eq(tm[u],tm[v]) for u,v in edges))))
    names=[sigma]+[X[m] for m in nz]+[Y[m] for m in nz]+[H[m] for m in nz]+[f for p in fs for f in p]
    return '\n'.join(lines+['(check-sat)'])+'\n',names

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('b',type=int,nargs='?');ap.add_argument('d',type=int,nargs='?');ap.add_argument('axes',nargs='?',default=None)
    ap.add_argument('--thin',type=int,default=4);ap.add_argument('--all',action='store_true');ap.add_argument('--timeout',type=int,default=120000);ap.add_argument('--dump');ap.add_argument('--model',action='store_true')
    args=ap.parse_args()
    r=args.thin;anyaxis='?'*(r+1)
    cases=[(b,d,axes) for d in range(4,r+3) for b,axes in ((1,anyaxis),(2,anyaxis),(3,'C'+'?'*r),(3,'S'+'?'*r))] if args.all else [(args.b,args.d,args.axes or anyaxis)]
    for b,d,axes in cases:
        if b not in (1,2,3) or d not in range(4,r+3) or len(axes)!=r+1 or any(c not in '?ACMLRS' for c in axes):ap.error('need b=1..3, d in 4..r+2, and r+1 axis characters')
        t=time.monotonic();s,names=build(b,d,axes,args.timeout,r)
        if args.dump:open(args.dump,'w').write(s)
        ans=solve(s).strip();print(b,d,axes,ans,'bytes',len(s),'seconds',round(time.monotonic()-t,3),flush=True)
        if ans=='sat' and args.model:print(solve(s+'(get-value ('+' '.join(names)+'))\n'),flush=True)
        if args.all and ans!='unsat':raise SystemExit('certificate not established: '+ans)
    if args.all:print(f'PASS: {len(cases)}/{len(cases)} covering retained-rank cases UNSAT')
if __name__=='__main__':main()
