#!/usr/bin/env python3
"""Finite necessary-condition grade-cube SMT model for odd squarefree bicirculants.
Uses only the system libz3 C interface (no z3py dependency)."""
import argparse, ctypes, ctypes.util, itertools, time, sys

def solve(smt):
    z=ctypes.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
    z.Z3_mk_config.restype=ctypes.c_void_p
    z.Z3_mk_context.argtypes=[ctypes.c_void_p]; z.Z3_mk_context.restype=ctypes.c_void_p
    z.Z3_del_context.argtypes=[ctypes.c_void_p]
    z.Z3_del_config.argtypes=[ctypes.c_void_p]
    z.Z3_eval_smtlib2_string.argtypes=[ctypes.c_void_p,ctypes.c_char_p]; z.Z3_eval_smtlib2_string.restype=ctypes.c_char_p
    cfg=z.Z3_mk_config(); ctx=z.Z3_mk_context(cfg); z.Z3_del_config(cfg)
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
    c=a&b; t=c
    while True:
        m=(a^b)|t
        if m: yield m
        if not t: break
        t=(t-1)&c

def build(w,d,absent,common=True,timeout=20000,trace=True,fixaxes=None,onlypure=False,collision=True,transport=True,connected=True):
    n=1<<w; masks=range(1,n); bits=[1<<i for i in range(w)]; width=max(4,(2*d+2).bit_length()); tw=max(4,((d+1)*(d+2)//2).bit_length());
    B=lambda i:f'(_ bv{i} {width})'; T=lambda i:f'(_ bv{i} {tw})';
    Le=lambda a,b:f'(bvule {a} {b})'; Lt=lambda a,b:f'(bvult {a} {b})'; Add=lambda a,b:f'(bvadd {a} {b})';
    lines=['(set-logic QF_BV)',f'(set-option :timeout {timeout})','(set-option :produce-models true)']
    def decl(name,ww=width): lines.append(f'(declare-fun {name} () (_ BitVec {ww}))'); return name
    def df(name,expr,sort=None): lines.append(f'(define-fun {name} () {sort or f"(_ BitVec {width})"} {expr})'); return name
    def ass(x): lines.append('(assert '+x+')')
    X={};Y={};L={};H={};PL={};PR={};F={};
    for m in masks:
        x=decl(f'x{m}'); y=x if common else decl(f'y{m}'); h=decl(f'h{m}'); X[m]=x;Y[m]=y;H[m]=h
        l=x if common else df(f'l{m}',Ite(Le(x,y),x,y)); L[m]=l
        ass(And(Le(B(1),x),Le(x,B(d)),Le(B(1),y),Le(y,B(d)),Le(h,B(d))))
        if common: ass(And(Le(x,h),Le(h,Add(x,B(1)))))
        else:
            ass(Imp(Eq(x,y),And(Le(x,h),Le(h,Add(x,B(1))))))
            ass(Imp(Lt(x,y),Eq(h,y))); ass(Imp(Lt(y,x),Eq(h,x)))
        pl=h if common else df(f'pl{m}',Ite(Lt(x,y),x,h)); pr=h if common else df(f'pr{m}',Ite(Lt(y,x),y,h)); PL[m]=pl;PR[m]=pr
        F[m]=df(f'first{m}',Eq(l,B(1)),'Bool')
    sig=decl('sigma'); ass(Or(Eq(sig,B(1)),Eq(sig,B(2))))
    # Axis shapes, primitive absence, all labels occur and coverage.
    absentbits=sum(bits[:absent]);
    for i,p in enumerate(bits):
        if p&absentbits: ass(And(Eq(X[p],B(2)),Eq(Y[p],B(2)),Eq(H[p],B(3))))
        else:
            ass(And(F[p],Eq(H[p],B(2))))
            if fixaxes is not None:
                s=fixaxes[i-absent]; xx,yy={'M':(1,1),'L':(1,2),'R':(2,1)}[s]; ass(And(Eq(X[p],B(xx)),Eq(Y[p],B(yy))))
    ass(Not(F[n-1])); ass(Or(*(Eq(H[m],B(d)) for m in masks)))
    for i in range(1,d+1): ass(Or(*(Or(Eq(L[m],B(i)),Eq(H[m],B(i))) for m in masks)))
    for p in bits:
        ass(Or(*(Eq(X[m],B(1)) for m in masks if m&p)))
        if not common: ass(Or(*(Eq(Y[m],B(1)) for m in masks if m&p)))
    # Every first orbit touching an absent axis is mixed and upgraded.
    for m in masks:
        if m&absentbits:
            ass(Imp(F[m],And(Eq(X[m],B(1)),Eq(Y[m],B(1)),Eq(H[m],B(2)))))
            for p in bits[:absent]:
                if m&p and m!=p:
                    a=m^p
                    ass(Imp(And(F[m],F[a]),And(Eq(X[a],B(1)),Eq(Y[a],B(1)),Eq(H[a],B(2)))))
    if not common: ass(Or(*(And(Eq(X[m],B(1)),Eq(Y[m],B(1)),Eq(H[m],B(2))) for m in masks)))
    if onlypure:
        assert not common
        ass(Or(*(And(F[m],Ne(X[m],Y[m])) for m in masks)))
    if absent==0 and not common:
        ass(Or(*(And(Eq(X[p],B(1)),Eq(Y[p],B(1))) for p in bits)))
    # Connected first-support hypergraph.
    for a in (range(1,n-1) if connected else []):
        if not a&1: continue
        ass(Or(*(F[m] for m in masks if m&a and m&(n-1-a))))
    # Multiplication by a mixed axis vector (degree one if mixed first,
    # degree two otherwise) is invertible on both sheet coordinates.
    for p in bits:
        mixed=And(Eq(X[p],B(1)),Eq(Y[p],B(1)))
        for m in masks:
            if m&p:continue
            k=m|p
            for u,v in [(m,k),(k,m)]:
                for g in ([X,H] if common else [X,Y,H,PL,PR]):
                    ass(Le(g[v],Add(g[u],B(2))))
                    if not p&absentbits: ass(Imp(mixed,Le(g[v],Add(g[u],B(1)))))
                if not common and not p&absentbits:
                    ass(Imp(Eq(X[p],B(1)),Le(X[v],Add(X[u],B(1)))))
                    ass(Imp(Eq(Y[p],B(1)),Le(Y[v],Add(Y[u],B(1)))))
                    ass(Le(PL[v],Add(X[u],B(2))));ass(Le(PR[v],Add(Y[u],B(2))))
                    ass(Imp(Eq(PL[p],B(1)),Le(PL[v],Add(X[u],B(1)))))
                    ass(Imp(Eq(PR[p],B(1)),Le(PR[v],Add(Y[u],B(1)))))
    # Extrema compression of all exact odd-CRT target intervals.
    # A+B has supports U=a^b <= m <= V=a|b, excluding m=0.
    # Cache range maxima/minima in a 3^w interval DAG. Maxima encode all
    # product inequalities, minima encode shortest-word witnesses by
    # symmetry m in targets(a,b) iff b in targets(a,m).
    memo={}
    def ext(tag, g, u, v, ismin):
        key=(tag,u,v,ismin)
        if key in memo:return memo[key]
        if u==v:
            out=g[u] if u else B(d+1 if ismin else 0)
        else:
            c=(v^u)&-(v^u)
            s=ext(tag,g,u|c,v,ismin)
            t=ext(tag,g,u,v^c,ismin)
            out=df(f'ext{tag}{int(ismin)}_{u}_{v}',Ite(Le(s,t),s,t) if ismin else Ite(Le(s,t),t,s))
        memo[key]=out
        return out
    witX={m:[] for m in masks};witY={m:[] for m in masks}
    for a in masks:
        if a==n-1 or (a&(a-1)==0 and a&absentbits):continue
        ax=Eq(X[a],B(1)); ay=Eq(Y[a],B(1)); ap=Eq(PL[a],B(1)); aq=Eq(PR[a],B(1))
        for b in masks:
            u=a^b;v=a|b
            mx=ext('x',X,u,v,False)
            if common:
                mh=ext('h',H,u,v,False)
                ass(Imp(ax,And(Le(mx,Add(X[b],B(1))),Le(mh,Add(H[b],B(1))))))
                ass(Imp(ap,Le(mh,Add(X[b],B(1)))))
            else:
                my=ext('y',Y,u,v,False)
                mp=ext('pl',PL,u,v,False);mq=ext('pr',PR,u,v,False)
                ass(Imp(ax,And(Le(mx,Add(X[b],B(1))),Le(mp,Add(PL[b],B(1))))))
                ass(Imp(ay,And(Le(my,Add(Y[b],B(1))),Le(mq,Add(PR[b],B(1))))))
                ass(Imp(ap,Le(mp,Add(X[b],B(1)))))
                ass(Imp(aq,Le(mq,Add(Y[b],B(1)))))
            wx=ext('x',X,u,v,True)
            witX[b].append(And(ax,Eq(X[b],Add(wx,B(1)))))
            if not common:
                wy=ext('y',Y,u,v,True)
                witY[b].append(And(ay,Eq(Y[b],Add(wy,B(1)))))
    for m in masks:
        ass(Or(Eq(X[m],B(1)),*witX[m]))
        if not common:ass(Or(Eq(Y[m],B(1)),*witY[m]))
    # Canonical residue partitions: representatives are smallest grade label.
    fs=[];rl=[];rh=[];rx=[];ry=[]
    for i,p in enumerate(bits):
        f=[decl(f'f{i}_{j}') for j in range(d+1)];fs.append(f); ass(Eq(f[0],B(0)))
        for j in range(1,d+1):
            ass(Le(f[j],B(j)))
            for k in range(j): ass(Imp(Eq(f[j],B(k)),Eq(f[k],B(k))))
        def lookup(g):
            out=f[d]
            for j in range(d-1,-1,-1):out=Ite(Eq(g,B(j)),f[j],out)
            return out
        a={0:f[0]};b={0:df(f'rh{i}_0',lookup(sig))};u={};v={}
        for m in masks:
            a[m]=df(f'rl{i}_{m}',lookup(L[m]));b[m]=df(f'rh{i}_{m}',lookup(H[m]));
            if not common:
                u[m]=df(f'rx{i}_{m}',lookup(X[m]));v[m]=df(f'ry{i}_{m}',lookup(Y[m]))
        rl.append(a);rh.append(b);rx.append(u);ry.append(v)
        for m in range(n):
            if m&p:continue
            k=m|p;ass(Pair(a[m],b[m],a[k],b[k]))
            if not common and m:
                diag=lambda m:Or(Ne(X[m],Y[m]),Eq(L[m],H[m]))
                ass(Imp(And(diag(m),diag(k)),And(Eq(u[m],u[k]),Eq(v[m],v[k]))))
        # A pure present axis has the two integer diagonals theta,eta;
        # each is congruent to the common zero-frequency within-sheet degree.
        if not common and not p&absentbits:
            ass(Imp(Ne(X[p],Y[p]),Eq(f[1],f[2])))
        # Nonconstant prime-unit trace implies nonconstant reduced pair.
        ass(Or(*(Not(Pair(a[p],b[p],a[m],b[m])) for m in masks if m&p and m!=p)))
        if transport and common and absent==1 and p&absentbits:
            ass(Eq(f[1],f[3]));ass(Ne(f[1],f[2]))
        # Explicit invariant cuts (redundant but useful propagation).
        if transport and common:
            for t in range(3,d+1):
                cond=And(*(Eq(f[j],f[1]) for j in range(2,t)),Ne(f[t],f[1]))
                for m in masks:
                    if m&p: continue
                    k=m|p;ass(Imp(cond,Eq(Le(B(t),H[m]),Le(B(t),H[k]))))
            if not p&absentbits:
                for t in range(3,d+1):
                    cond=And(Ne(f[1],f[2]),*(Eq(f[j],f[j-2]) for j in range(3,t)),Ne(f[t],f[t-2]))
                    for m in masks:
                        if m&p:continue
                        k=m|p;ass(Imp(cond,Eq(Le(B(t-1),L[m]),Le(B(t-1),L[k]))))
    # At least one prime has at least two distinct collision edges.
    coll=[]
    for i in range(w):
        edges=[Eq(fs[i][a],fs[i][b]) for a in range(1,d+1) for b in range(a+1,d+1)]
        coll.append(Or(*(And(a,b) for a,b in itertools.combinations(edges,2))))
    if collision: ass(Or(*coll))
    # Partial digit rigidity. Trace colors are an overapproximation of actual
    # sums of two distinct integer eigenvalue labels: pairs sharing one label,
    # or two distinct scalar pairs, must have distinct trace colors.
    if trace:
        prs=[(a,b) for a in range(1,d+1) for b in range(a,d+1) if not common or b<=a+1]
        tc={ab:decl(f't{ab[0]}_{ab[1]}',tw) for ab in prs}
        for a,b in itertools.combinations(prs,2):
            if set(a)&set(b) or (a[0]==a[1] and b[0]==b[1]): ass(Ne(tc[a],tc[b]))
        tm={}
        for m in masks:
            out=tc[prs[-1]]
            for a,b in reversed(prs[:-1]):out=Ite(And(Eq(L[m],B(a)),Eq(H[m],B(b))),tc[a,b],out)
            tm[m]=df(f'trace{m}',out,f'(_ BitVec {tw})')
        for i,p in enumerate(bits):
            for j,q in enumerate(bits):
                if i==j:continue
                pairs=[(m,m|q) for m in masks if m&p and not m&q]
                cond=And(*(Pair(rl[i][m],rh[i][m],rl[i][k],rh[i][k]) for m,k in pairs))
                ass(Imp(cond,And(*(Eq(tm[m],tm[k]) for m,k in pairs))))
                if common and not q&absentbits:
                    ass(Imp(cond,And(*(And(Eq(L[m],L[k]),Eq(H[m],H[k])) for m,k in pairs))))
        # Same residue partitions on nonprincipal labels across different axis
        # types are impossible, independent of principal residue.
        for i in range(absent):
            for j in range(absent,w):
                ass(Or(*(Ne(Eq(fs[i][a],fs[i][b]),Eq(fs[j][a],fs[j][b])) for a in range(1,d+1) for b in range(a+1,d+1))))
    names=[sig]+[X[m] for m in masks]+([] if common else [Y[m] for m in masks])+[H[m] for m in masks]+[x for f in fs for x in f]
    lines.append('(check-sat)')
    return '\n'.join(lines)+'\n',names

def main():
    p=argparse.ArgumentParser();p.add_argument('w',type=int);p.add_argument('d',type=int);p.add_argument('absent',type=int);p.add_argument('--pure',action='store_true');p.add_argument('--timeout',type=int,default=20000);p.add_argument('--no-trace',action='store_true');p.add_argument('--axes');p.add_argument('--dump');p.add_argument('--only-pure',action='store_true');p.add_argument('--no-collision',action='store_true');p.add_argument('--no-transport',action='store_true');p.add_argument('--no-connected',action='store_true');args=p.parse_args();t=time.time();s,names=build(args.w,args.d,args.absent,not args.pure,args.timeout,not args.no_trace,args.axes,args.only_pure,not args.no_collision,not args.no_transport,not args.no_connected);print('SMT bytes',len(s),'build',round(time.time()-t,3),flush=True)
    if args.dump:open(args.dump,'w').write(s)
    out=solve(s);print(out.strip(),'elapsed',round(time.time()-t,3),flush=True)
    if out.strip()=='sat':
        print(solve(s+'(get-value ('+' '.join(names)+'))\n'),flush=True)
if __name__=='__main__':main()
