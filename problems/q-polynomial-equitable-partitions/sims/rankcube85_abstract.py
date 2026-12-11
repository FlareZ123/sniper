#!/usr/bin/env python3
"""Four-row retained-rank exclusion for odd p^e q r s bicirculants.
Parameter a is the retained top-rank index, NOT the actual exponent.
Use a=3, --common (all sheet shapes), with no optional restrictions.
Uses exact QF_BV through system libz3; no z3py dependency.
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

def build(a,d,axes,timeout=30000,pure=True,primitive=None, connected=False):
    # axes: 4-character string for p-unit,q,r,s: A absent, M mixed, L/R pure, S scalar first, C scalar second, ? unrestricted.
    exps=(a,1,1,1); z=(0,0,0,0); cells=list(it.product(*(range(e+1) for e in exps))); nz=cells[1:]; idx={x:i for i,x in enumerate(cells)}; unit=lambda x,i:x[i]==exps[i]; hasunit=lambda x:any(unit(x,i) for i in range(4));
    axis=lambda i,j:tuple(j if k==i else 0 for k in range(4)); ua=[axis(i,exps[i]) for i in range(4)];
    wd=max(4,(2*d+3).bit_length()); tw=max(4,((d+1)*(d+2)//2).bit_length()); B=lambda j:f'(_ bv{j} {wd})';
    Le=lambda x,y:f'(bvule {x} {y})'; Lt=lambda x,y:f'(bvult {x} {y})'; Add=lambda x,j:f'(bvadd {x} {B(j)})';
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
    # Grade 1 is absent at the primitive orbit; endpoint, sheet coverage and every grade.
    ass(Not(F[tuple(exps)]));ass(Or(*(Eq(H[m],B(d)) for m in nz)))
    # Only terminal grade required; intermediate labels may occur at unretained ranks.
    for i in [0]:
        for g in (X,Y):ass(Or(*(Eq(g[m],B(1)) for m in nz if unit(m,i))))
    if pure:ass(Or(*(And(F[m],Ne(X[m],Y[m])) for m in nz)))
    # A nonzero-frequency mixed first line must exist; otherwise all W_i at nonzero frequencies are coordinate-spanned, T constant, t=n.
    # No mixed-first witness requirement on retained ranks.
    # For all primary axes: both projections by W2, both pure by W3 via a unit first witness on each sheet.
    # Thin axis not scalar (would make both diagonals equal throughout that axis).
    for i in range(4):
        for j in range(1,exps[i]+1):
            v=axis(i,j);ass(And(Le(X[v],B(2)),Le(Y[v],B(2)),Le(H[v],B(3))))
            if i:ass(Ne(L[v],H[v]))
            # If W1 is pure then W2 is full; enforced already by X,Y<=2.
        v=ua[i];ty=axes[i]; xx,yy,hh={'A':(2,2,3),'C':(2,2,2),'M':(1,1,2),'L':(1,2,2),'R':(2,1,2),'S':(1,1,1)}.get(ty,(0,0,0))
        if ty!='?':ass(And(Eq(X[v],B(xx)),Eq(Y[v],B(yy)),Eq(H[v],B(hh))))
    # If all p-axis states scalar, entire p-axis diagonals agree.
    ass(Or(*(Ne(L[axis(0,j)],H[axis(0,j)]) for j in range(1,a+1))))
    # Every first orbit reaching a deficient non-first axis is mixed rank one;
    # and the same for any first companion after subtracting that axis order.
    for i in range(4):
        for j in range(1,exps[i]+1):
            v=axis(i,j); deficient=And(Eq(X[v],B(2)),Eq(Y[v],B(2)),Eq(H[v],B(3)))
            for m in nz:
                if m[i]>=j:ass(Imp(And(deficient,F[m]),M[m]))
                if not m[i]:continue
                for mm in targets(m,v):
                    if mm==z or mm==m:continue
                    # If two first orbits differing only at i can add/difference to v then pure first at either with a common projection is forbidden.
                    # Enforce via general product below, so no extra assertion needed here.
    if connected:
        # Optional hypergraph connectivity, only with external theorem; default disabled.
        for mask in range(1,15):
            if not mask&1:continue
            ass(Or(*(F[m] for m in nz if any(m[i] and mask>>i&1 for i in range(4)) and any(m[i] and not(mask>>i&1) for i in range(4)))))
    # Axis transfer: from any rank to any rank, add a unit axis frequency or lower rank as appropriate.
    # Every axis has both projections by grade 2; purity by grade 3.
    for i in range(4):
        for u in nz:
            for j in range(1,exps[i]+1):
                v=axis(i,j)
                for w in targets(u,v):
                    if w==z or w==u:continue
                    for g in (X,Y):ass(Le(g[w],Add(g[u],2)))
                    # Unit axis has either full/scalar/pure/mixed at W2, with both projections; a mixed vector always exists in W2.
                    for g in (H,PL,PR):ass(Le(g[w],Add(g[u],2)))
                    ass(Imp(And(Eq(X[v],B(1)),Eq(Y[v],B(1))),And(*(Le(g[w],Add(g[u],1)) for g in (X,Y,H,PL,PR)))))
                    ass(Imp(Eq(X[v],B(1)),Le(X[w],Add(X[u],1))));ass(Imp(Eq(Y[v],B(1)),Le(Y[w],Add(Y[u],1))))
                    ass(Imp(Eq(PL[v],B(1)),Le(PL[w],Add(X[u],1))));ass(Imp(Eq(PR[v],B(1)),Le(PR[w],Add(Y[u],1))))
    # Exact word metric and pure-vector constraints; include all first multiplication edges.
    wx={m:[] for m in nz};wy={m:[] for m in nz}
    for u in nz:
        if u==tuple(exps):continue
        ux=Eq(X[u],B(1));uy=Eq(Y[u],B(1));up=Eq(PL[u],B(1));uq=Eq(PR[u],B(1))
        for v in nz:
            vx=Add(X[v],1);vy=Add(Y[v],1);vp=Add(PL[v],1);vq=Add(PR[v],1)
            for m in targets(u,v):
                if m==z:continue
                if m!=v:
                    ass(Imp(ux,And(Le(X[m],vx),Le(PL[m],vp))))
                    ass(Imp(uy,And(Le(Y[m],vy),Le(PR[m],vq))))
                    ass(Imp(up,Le(PL[m],vx)));ass(Imp(uq,Le(PR[m],vy)))
                else:
                    # Pure first times existing vector may force earlier pure at same orbit.
                    ass(Imp(up,Le(PL[m],vx)));ass(Imp(uq,Le(PR[m],vy)))
                if m!=u and m!=v:wx[m].append(And(ux,Eq(X[m],vx)));wy[m].append(And(uy,Eq(Y[m],vy)))
    # Shortest witnesses may use unretained ranks; omit existence.
    # Global sheet projection of the first frequency set to the thin factors.
    # F_s(A) means there exists a first orbit with thin mask A at SOME p rank,
    # including unretained ranks. G_s is the exact word metric after forgetting
    # the p coordinate. U_s is the exact word metric requiring >=1 unit p factor.
    masks=list(it.product(range(2),repeat=3)); zero=(0,0,0)
    allF=[]; mins=[]
    for side,(g,pg) in enumerate(((X,PL),(Y,PR))):
        tag='g'+str(side); gf={m:decl(tag+'f'+str(i),1) for i,m in enumerate(masks)}
        f=lambda m:Eq(gf[m],'(_ bv1 1)')
        globalFirst={m:f(m) for m in masks};allF.append(globalFirst)
        gm={m:(B(0) if m==zero else decl(tag+'m'+str(i))) for i,m in enumerate(masks)};mins.append(gm)
        for m in masks:
            if m!=zero:
                ass(And(Le(B(1),gm[m]),Le(gm[m],B(d))))
                ass(Eq(Eq(gm[m],B(1)),f(m)))
            for k in range(a+1):
                v=(k,)+m
                if v==z:continue
                ass(Le(gm[m],g[v]));ass(Imp(Eq(g[v],B(1)),f(m)))
            # A first witness at any p rank forces its p-zero residue class
            # to have theta among the two reduced labels (added below).
        for i in range(3):ass(Or(*(f(m) for m in masks if m[i])))
        # Shortest word witnesses in the quotient thin group, independent of p ranks.
        wit={m:[] for m in masks};uwit={m:[] for m in masks}
        for A in masks:
            for C in masks:
                for m in targets(A,C):
                    if m!=zero:
                        ass(Imp(f(A),Le(gm[m],Add(gm[C],1))))
                        if A!=zero and C!=m and A!=m:wit[m].append(And(f(A),Eq(gm[m],Add(gm[C],1))))
                    # If the last letter is p-unit, the prefix may lie at any
                    # rank and still yield a unit p-coordinate, even if it is unit.
                    u=(a,)+A;v=(a,)+m
                    ass(Imp(Eq(g[u],B(1)),Le(g[v],Add(gm[C],1))))
                    uwit[m].append(And(Eq(g[u],B(1)),Eq(g[v],Add(gm[C],1))))
                    ass(Imp(Eq(pg[u],B(1)),Le(pg[v],Add(gm[C],1))))
                    # Any first factor can be added to a p-unit prefix and
                    # the p-coordinate can still be unit (odd prime).
                    up=(a,)+C
                    ass(Imp(f(A),And(Le(g[v],Add(g[up],1)),Le(pg[v],Add(pg[up],1)))))
        for m in masks:
            if m!=zero:ass(Or(Eq(gm[m],B(1)),*wit[m]))
            ass(Or(*uwit[m]))
        # Two copies of any first orbit can realize all thin submasks on p-zero.
        for A in masks:
            for m in masks:
                if m!=zero and all(x<=y for x,y in zip(m,A)):ass(Imp(f(A),Le(g[(0,)+m],B(2))))
    # optional primitive W2 state
    if primitive is not None:
        p=tuple(exps)
        if primitive=='0':ass(Le(B(3),L[p]))
        elif primitive=='P':ass(And(Eq(L[p],B(2)),Ne(X[p],Y[p])))
        elif primitive=='M':ass(And(Eq(X[p],B(2)),Eq(Y[p],B(2)),Lt(B(2),H[p])))
        elif primitive=='S':ass(Eq(H[p],B(2)))
        else:raise ValueError(primitive)
    # Residue partitions and diagonal orientation. All ranks in one fiber share characteristic polynomial mod prime.
    fs=[];rl=[];rh=[];rx=[];ry=[]
    for i in range(4):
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
            fib=[tuple(j if k==i else m[k] for k in range(4)) for j in range(exps[i]+1)]
            for v in fib[1:]:ass(Pair(lo[m],hi[m],lo[v],hi[v]))
            for u,v in it.combinations([t for t in fib if t!=z],2):ass(Imp(And(D[u],D[v]),And(Eq(left[u],left[v]),Eq(right[u],right[v]))))
        for j in range(1,exps[i]+1):
            v=axis(i,j)
            # A diagonal primary axis: both diagonals reduce to the common r.
            ass(Imp(D[v],Eq(left[v],right[v])))
        v=ua[i]
        if i==0:ass(Or(*(Not(Pair(lo[v],hi[v],lo[m],hi[m])) for m in nz if unit(m,i) and m!=v)))
    for side in range(2):
        for m,f in allF[side].items():
            v=(0,)+m
            ass(Imp(f,Or(Eq(rl[0][v],fs[0][1]),Eq(rh[0][v],fs[0][1]))))
    # First orbits meeting a deficient thin axis are mixed and upgraded.
    for mask in masks:
        v=(0,)+mask
        for i in range(3):
            if not mask[i]:continue
            ax=ua[i+1];ab=And(Eq(X[ax],B(2)),Eq(Y[ax],B(2)),Eq(H[ax],B(3)))
            for side in range(2):ass(Imp(And(allF[side][mask],ab),And(allF[1-side][mask],Pair(rl[0][v],rh[0][v],fs[0][1],fs[0][2]))))
    # No greatest residue partition (nonprincipal labels only), even after rank restriction.
    for i in range(4):
        ass(Or(*(And(Eq(fs[j][u],fs[j][v]),Ne(fs[i][u],fs[i][v])) for j in range(4) if j!=i for u in range(1,d+1) for v in range(u+1,d+1))))
    # Trace colors. Exact equality implies same color; shared label or distinct scalar forbids equal color.
    prs=[(x,y) for x in range(1,d+1) for y in range(x,d+1)];tc={p:decl(f't{p[0]}_{p[1]}',tw) for p in prs}
    for u,v in it.combinations(prs,2):
        if set(u)&set(v) or u[0]==u[1] and v[0]==v[1]:ass(Ne(tc[u],tc[v]))
    tm={}
    for m in nz:
        t=tc[prs[-1]]
        for x,y in reversed(prs[:-1]):t=Ite(And(Eq(L[m],B(x)),Eq(H[m],B(y))),tc[x,y],t)
        tm[m]=df(f'trace{idx[m]}',t,f'(_ BitVec {tw})')
    for i in range(4):
        for j in range(4):
            if i==j:continue
            edges=[(m,tuple(k if z==j else m[z] for z in range(4))) for m in nz if unit(m,i) and not m[j] for k in range(1,exps[j]+1)]
            cond=And(*(Pair(rl[i][u],rh[i][u],rl[i][v],rh[i][v]) for u,v in edges)) if i==0 else And(*(Imp(Eq(fs[j][u],fs[j][v]),Eq(fs[i][u],fs[i][v])) for u in range(1,d+1) for v in range(u+1,d+1)))
            ass(Imp(cond,And(*(Eq(tm[u],tm[v]) for u,v in edges))))
    # A p-unit slab consisting entirely of diagonal blocks permits individual binary digit rigidity.
    for i in [0]:
        slab=[m for m in nz if unit(m,i)];diag=And(*(D[m] for m in slab))
        for j in range(4):
            if j==i:continue
            edges=[(m,tuple(k if z==j else m[z] for z in range(4))) for m in slab if not m[j] for k in range(1,exps[j]+1)]
            for grades,res in ((X,rx[i]),(Y,ry[i])):
                cond=And(diag,*(Eq(res[u],res[v]) for u,v in edges));ass(Imp(cond,And(*(Eq(grades[u],grades[v]) for u,v in edges))))
    names=[sigma]+[X[m] for m in nz]+[Y[m] for m in nz]+[H[m] for m in nz]+[f for p in fs for f in p]
    return '\n'.join(lines+['(check-sat)'])+'\n',names

def main():
    ap=argparse.ArgumentParser();ap.add_argument('a',type=int);ap.add_argument('d',type=int);ap.add_argument('axes');ap.add_argument('--timeout',type=int,default=30000);ap.add_argument('--primitive');ap.add_argument('--common',action='store_true');ap.add_argument('--connected',action='store_true');ap.add_argument('--dump');ap.add_argument('--model',action='store_true');args=ap.parse_args()
    t=time.monotonic();s,names=build(args.a,args.d,args.axes,args.timeout,not args.common,args.primitive,args.connected)
    if args.dump:open(args.dump,'w').write(s)
    ans=solve(s).strip();print(args.a,args.d,args.axes,args.primitive,ans,'bytes',len(s),'seconds',round(time.monotonic()-t,3),flush=True)
    if ans=='sat' and args.model:print(solve(s+'(get-value ('+' '.join(names)+'))\n'),flush=True)
if __name__=='__main__':main()
