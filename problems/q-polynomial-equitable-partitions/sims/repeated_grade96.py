#!/usr/bin/env python3
"""Exact necessary-condition model for one repeated odd primary, common
first-sheet support, all other axes present, alternating low p residues.
The rank parameter a is the exponent (or a retained ordered rank grid;
full-rank necessary conditions are sound for the literal exponent).
No external z3py package: calls libz3 through ctypes.
"""
import argparse,ctypes,ctypes.util,itertools,time,sys,collections

def solve(smt):
    z=ctypes.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
    z.Z3_mk_config.restype=ctypes.c_void_p
    z.Z3_mk_context.argtypes=[ctypes.c_void_p]; z.Z3_mk_context.restype=ctypes.c_void_p
    z.Z3_del_context.argtypes=[ctypes.c_void_p]; z.Z3_del_config.argtypes=[ctypes.c_void_p]
    z.Z3_eval_smtlib2_string.argtypes=[ctypes.c_void_p,ctypes.c_char_p]; z.Z3_eval_smtlib2_string.restype=ctypes.c_char_p
    cfg=z.Z3_mk_config();ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg)
    try:return z.Z3_eval_smtlib2_string(ctx,smt.encode()).decode()
    finally:z.Z3_del_context(ctx)

def And(*xs):
    xs=[x for x in xs if x!='true'];return 'false' if 'false' in xs else 'true' if not xs else xs[0] if len(xs)==1 else '(and '+' '.join(xs)+')'
def Or(*xs):
    xs=[x for x in xs if x!='false'];return 'true' if 'true' in xs else 'false' if not xs else xs[0] if len(xs)==1 else '(or '+' '.join(xs)+')'
def Not(x):return f'(not {x})'
def Imp(a,b):return f'(=> {a} {b})'
def Eq(a,b):return f'(= {a} {b})'
def Ne(a,b):return Not(Eq(a,b))
def Ite(a,b,c):return f'(ite {a} {b} {c})'
def Pair(a,b,c,d):return Or(And(Eq(a,c),Eq(b,d)),And(Eq(a,d),Eq(b,c)))
def masktargets(a,b):
    c=a&b;t=c
    while True:
        yield (a^b)|t
        if not t:break
        t=(t-1)&c

def targets(x,y,M):
    r,a=divmod(x,M);s,b=divmod(y,M)
    ranks=range(r+1) if r==s else [max(r,s)]
    for t in ranks:
        for m in masktargets(a,b):
            v=t*M+m
            if v:yield v

def build(k,a,d,timeout=60000,arith=False,radial=True,all_products=True,fix_axis=None,connected=True):
    M=1<<k;N=(a+1)*M;cells=range(1,N);W=max(4,(2*d+2).bit_length());T=max(4,(2*d+2).bit_length())
    B=lambda i:f'(_ bv{i} {W})';C=lambda i:f'(_ bv{i} {T})';Le=lambda x,y:f'(bvule {x} {y})';Lt=lambda x,y:f'(bvult {x} {y})';Add=lambda x,y:f'(bvadd {x} {y})'
    lines=['(set-logic '+('ALL' if arith else 'QF_BV')+')',f'(set-option :timeout {timeout})','(set-option :produce-models true)']
    def decl(n,w=W):lines.append(f'(declare-fun {n} () (_ BitVec {w}))');return n
    def df(n,e,s=None):lines.append(f'(define-fun {n} () {s or f"(_ BitVec {W})"} {e})');return n
    def ass(x):lines.append('(assert '+x+')')
    L={};H={};F={};S={}
    for m in cells:
        l=decl(f'l{m}');h=decl(f'h{m}');L[m]=l;H[m]=h
        ass(And(Le(B(1),l),Le(l,h),Le(h,B(d)),Le(h,Add(l,B(1)))))
        F[m]=df(f'first{m}',Eq(l,B(1)),'Bool');S[m]=df(f'scalar{m}',Eq(l,h),'Bool')
    sig=decl('sigma');ass(Or(Eq(sig,B(1)),Eq(sig,B(2))))
    L[0]=B(0);H[0]=sig
    # Thin primary axes present, no scalar axes in a no-grid graph.
    for q in range(k):
        m=1<<q;ass(And(Eq(L[m],B(1)),Eq(H[m],B(2))))
    # p-unit axis absent; its residue pair {f2,f1} forces each p-axis
    # to be mixed M1 or M2, as scalar C1/C2 cannot share the same pair.
    for r in range(1,a+1):
        m=r*M;ass(And(Le(L[m],B(2)),Eq(H[m],Add(L[m],B(1)))))
        if r==a:ass(Eq(L[m],B(2)))
        elif fix_axis is not None:ass(Eq(L[m],B(int(fix_axis[r-1]))))
    ass(Not(F[N-1]));ass(Or(*(Eq(H[m],B(d)) for m in cells)))
    for j in range(1,d+1):ass(Or(*(Or(Eq(L[m],B(j)),Eq(H[m],B(j))) for m in cells)))
    ass(Or(*(F[m] for m in range(a*M+1,N))))
    # Explicit bound from a single unit first orbit, two members of
    # which reach every p-rank and every subset of its thin mask.
    for A in range(1,M-1):
        u=a*M+A
        for m in cells:
            r,b=divmod(m,M);outside=(b&~A).bit_count()
            ass(Imp(F[u],Le(L[m],B(2+outside))))
            if r==a and A&b==A:ass(Imp(F[u],Le(L[m],B(1+outside))))
    for m in range(1,M):ass(Le(L[m],B(m.bit_count())))
    # Full first lines meeting any absent p-axis rank are impossible.
    for m in cells:
        r,b=divmod(m,M)
        for s in range(1,r+1):ass(Imp(And(F[m],Eq(L[s*M],B(2))),Eq(H[m],B(2))))
    # Connected support hypergraph on the k+1 primary coordinates.
    if connected:
        full=(1<<(k+1))-1
        support={m:(m%M)|((1<<k) if m//M else 0) for m in cells}
        for cut in range(1,full):
            if not cut&1:continue
            ass(Or(*(F[m] for m in cells if support[m]&cut and support[m]&(full^cut))))
    # Product and exact shortest-word witnesses using the true odd
    # primary order sum rule: unequal ranks -> max; equal -> any <= rank.
    wit={m:[] for m in cells}
    for x in cells:
        for y in cells:
            if y<x:continue
            for v in targets(x,y,M):
                if all_products:
                    ass(And(Le(L[v],Add(L[x],L[y])),Le(H[v],Add(H[x],L[y])),Le(H[v],Add(L[x],H[y]))))
                else:
                    ass(Imp(F[x],And(Le(L[v],Add(L[y],B(1))),Le(H[v],Add(H[y],B(1))))))
                    if y!=x:ass(Imp(F[y],And(Le(L[v],Add(L[x],B(1))),Le(H[v],Add(H[x],B(1))))))
                # A scalar earliest vector space is full, so the top
                # bound above already covers full-first products.
                if v!=x and v!=y:
                    wit[v].append(And(F[x],Eq(L[v],Add(L[y],B(1)))))
                    if y!=x:wit[v].append(And(F[y],Eq(L[v],Add(L[x],B(1)))))
    for m in cells:ass(Or(F[m],*wit[m]))
    # Canonical residue partitions, prime index zero is p.
    fs=[];rl=[];rh=[]
    for i in range(k+1):
        f=[decl(f'f{i}_{j}') for j in range(d+1)];fs.append(f);ass(Eq(f[0],B(0)))
        for j in range(1,d+1):
            ass(Le(f[j],B(j)))
            for b in range(j):ass(Imp(Eq(f[j],B(b)),Eq(f[b],B(b))))
        def lookup(g):
            out=f[d]
            for j in range(d-1,-1,-1):out=Ite(Eq(g,B(j)),f[j],out)
            return out
        rr={0:f[0]};ss={0:df(f'rh{i}_0',lookup(sig))}
        for m in cells:rr[m]=df(f'rl{i}_{m}',lookup(L[m]));ss[m]=df(f'rh{i}_{m}',lookup(H[m]))
        rl.append(rr);rh.append(ss)
        if i==0:
            for r in range(a):
                for b in range(M):
                    x=r*M+b;y=x+M;ass(Pair(rr[x],ss[x],rr[y],ss[y]))
        else:
            bit=1<<(i-1)
            for x in range(N):
                if x%M&bit:continue
                y=x|bit;ass(Pair(rr[x],ss[x],rr[y],ss[y]))
    ass(And(Eq(fs[0][1],fs[0][3]),Ne(fs[0][1],fs[0][2])))
    # No greatest residue partition (prime-unit digit theorem).
    for i in range(k+1):
        ass(Or(*(And(Eq(fs[j][u],fs[j][v]),Ne(fs[i][u],fs[i][v])) for j in range(k+1) if j!=i for u in range(1,d+1) for v in range(u+1,d+1))))
    # Actual trace values, either abstract equality colors or exact
    # additive integer sums (the latter mixed BV/LIA model).
    types=[(0,1),(0,2)]+[(i,j) for i in range(1,d+1) for j in range(i,min(i+1,d)+1)]
    tc={}
    if arith:
        es=[f'e{i}' for i in range(d+1)]
        for e in es:lines.append(f'(declare-fun {e} () Int)')
        ass('(distinct '+' '.join(es)+')');ass(Eq(es[1],'0'))
        for u,v in types:tc[u,v]=df(f't{u}_{v}',f'(+ {es[u]} {es[v]})','Int')
        ts='Int'
    else:
        ts=f'(_ BitVec {T})'
        for u,v in types:tc[u,v]=decl(f't{u}_{v}',T)
        for A,Bb in itertools.combinations(types,2):
            if set(A)&set(Bb) or (A[0]==A[1] and Bb[0]==Bb[1]):ass(Ne(tc[A],tc[Bb]))
    def table_lookup(table,m,sort,prefix):
        if m==0:return df(f'{prefix}0',Ite(Eq(sig,B(1)),table[0,1],table[0,2]),sort)
        out=table[types[-1]]
        for u,v in reversed(types[2:-1]):out=Ite(And(Eq(L[m],B(u)),Eq(H[m],B(v))),table[u,v],out)
        return df(f'{prefix}{m}',out,sort)
    tm={m:table_lookup(tc,m,ts,'tr') for m in range(N)}
    # Trace residue colors are weaker than actual additive residue
    # relations but equal unordered eigenvalue residues force equality.
    rc=[];rm=[]
    for i in range(k+1):
        c={t:decl(f'c{i}_{t[0]}_{t[1]}',T) for t in types};rc.append(c)
        for A,Bb in itertools.combinations(types,2):
            ass(Imp(Pair(fs[i][A[0]],fs[i][A[1]],fs[i][Bb[0]],fs[i][Bb[1]]),Eq(c[A],c[Bb])))
            ass(Imp(Eq(tc[A],tc[Bb]),Eq(c[A],c[Bb])))
        rm.append({m:table_lookup(c,m,f'(_ BitVec {T})',f'cr{i}_') for m in range(N)})
    def slab(i,m):return m//M==a if i==0 else bool(m%M&(1<<(i-1)))
    for i in range(k+1):
        axis=a*M if i==0 else 1<<(i-1)
        ass(Or(*(Ne(rm[i][axis],rm[i][m]) for m in cells if slab(i,m) and m!=axis)))
        for j in range(k+1):
            if i==j:continue
            if j==0:pairs=[(b,r*M+b) for b in range(1,M) if slab(i,b) for r in range(1,a+1)]
            else:
                bit=1<<(j-1);pairs=[(m,m|bit) for m in cells if slab(i,m) and not m%M&bit]
            cond=And(*(Eq(rm[i][x],rm[i][y]) for x,y in pairs))
            ass(Imp(cond,And(*(Eq(tm[x],tm[y]) for x,y in pairs))))
            if j!=0:ass(Imp(cond,And(*(And(Eq(L[x],L[y]),Eq(H[x],H[y])) for x,y in pairs))))
    # Adjacent-order p-adic trace digit theorem.  For edge r->r+1
    # differences are multiples of p^(a-r); if all are multiples of
    # one higher power then the actual trace vector is unchanged.
    if radial and a>=2:
        prev=rc[0];mrprev=rm[0];mods={1:mrprev}
        for level in range(2,a+1):
            c={t:decl(f'pc{level}_{t[0]}_{t[1]}',T) for t in types}
            for A,Bb in itertools.combinations(types,2):
                ass(Imp(Eq(c[A],c[Bb]),Eq(prev[A],prev[Bb])))
                ass(Imp(Eq(tc[A],tc[Bb]),Eq(c[A],c[Bb])))
            mr={m:table_lookup(c,m,f'(_ BitVec {T})',f'pr{level}_') for m in range(N)}
            mods[level]=mr;prev=c
        for r in range(a):
            level=a-r;edges=[(r*M+b,(r+1)*M+b) for b in range(M)]
            ass(And(*(Eq(mods[level][x],mods[level][y]) for x,y in edges)))
            if level<a:
                cond=And(*(Eq(mods[level+1][x],mods[level+1][y]) for x,y in edges))
                ass(Imp(cond,And(*(Eq(tm[x],tm[y]) for x,y in edges))))
    names=[sig]+[L[m] for m in cells]+[H[m] for m in cells]+[x for f in fs for x in f]+list(tc.values())
    lines.append('(check-sat)')
    return '\n'.join(lines)+'\n',names

def main():
    p=argparse.ArgumentParser();p.add_argument('k',type=int);p.add_argument('a',type=int);p.add_argument('d',type=int);p.add_argument('--timeout',type=int,default=60000);p.add_argument('--arith',action='store_true');p.add_argument('--no-radial',action='store_true');p.add_argument('--first-products',action='store_true');p.add_argument('--fix-axis');p.add_argument('--no-connected',action='store_true');p.add_argument('--dump');args=p.parse_args();t=time.time();s,names=build(args.k,args.a,args.d,args.timeout,args.arith,not args.no_radial,not args.first_products,args.fix_axis,not args.no_connected);print('SMT bytes',len(s),'build',round(time.time()-t,3),flush=True)
    if args.dump:open(args.dump,'w').write(s)
    out=solve(s);print(out.strip(),'elapsed',round(time.time()-t,3),flush=True)
    if out.strip()=='sat':print(solve(s+'(get-value ('+' '.join(names)+'))\n'),flush=True)
if __name__=='__main__':main()
