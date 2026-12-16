#!/usr/bin/env python3
"""Exact unbounded fixed-multiplicity SMT search for AP-PF semigroups.
Uses system libz3 via ctypes (no z3py dependency). Unknown is not UNSAT.
"""
import ctypes as C, ctypes.util, sys, time, math, collections, re
lib=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
def sig(name,res,args):
    f=getattr(lib,name);f.restype=res;f.argtypes=args;return f
ptr=C.c_void_p;strp=C.c_char_p
mkcfg=sig('Z3_mk_config',ptr,[]);delcfg=sig('Z3_del_config',None,[ptr]);mkctx=sig('Z3_mk_context',ptr,[ptr]);delctx=sig('Z3_del_context',None,[ptr]);evals=sig('Z3_eval_smtlib2_string',strp,[ptr,strp]);getver=sig('Z3_get_full_version',strp,[])
def run(txt):
    cfg=mkcfg();ctx=mkctx(cfg);delcfg(cfg)
    try:return evals(ctx,txt.encode()).decode()
    finally:delctx(ctx)
def conj(xs):
    xs=list(xs);return 'true' if not xs else xs[0] if len(xs)==1 else '(and '+' '.join(xs)+')'
def disj(xs):
    xs=list(xs);return 'false' if not xs else xs[0] if len(xs)==1 else '(or '+' '.join(xs)+')'
def plus(xs):
    xs=list(xs);return '0' if not xs else xs[0] if len(xs)==1 else '(+ '+' '.join(xs)+')'
def neg(x):return f'(not {x})'
def eq(a,b):return f'(= {a} {b})'
def ge(a,b):return f'(>= {a} {b})'
def gt(a,b):return f'(> {a} {b})'
def ite(x,a,b):return f'(ite {x} {a} {b})'
def sub(a,b):return f'(- {a} {b})'
def ww(i):return f'w{i}' if i else '0'
def k(i):return f'k{i}' if i else '0'
def g(i):return f'g{i}'
def E(i,j):return eq(plus([ww(i),ww(j)]),ww((i+j)%M))
def build(m,d,r0,t,mode,timeout,model=False,proof=False):
    global M;M=m
    rs=[(r0+j*d)%m for j in range(t)]
    assert 0 not in rs and len(set(rs))==t
    sinks=set(rs);s=[f'(set-option :timeout {timeout})','(set-logic QF_LIA)']
    if proof:s.insert(0,'(set-option :produce-proofs true)')
    def dec(n,typ='Int'):s.append(f'(declare-const {n} {typ})')
    def ass(x):s.append(f'(assert {x})')
    def define(n,typ,x):s.append(f'(define-fun {n} () {typ} {x})')
    for i in range(1,m):
        dec(k(i));ass(ge(k(i),1));define(ww(i),'Int',f'(+ (* {m} {k(i)}) {i})')
    dec('q');ass(ge('q',0));define('a','Int',f'(+ (* {m} q) {d})')
    define('h','Int',f'(- {ww(r0)} {m} a)')
    rh=(r0-d)%m
    ass(ge('h',ww(rh)))
    define('hp','Int',f'(+ h (* {t+1} a))')
    rhp=(r0+t*d)%m
    for j in range(1,t+1):ass(gt(ww(j*d%m),f'(* {j} a)'))
    for i in range(m):
        # Boundary threshold equalities, both directions, for all residues.
        u=sub(ww((i+d)%m),plus([ww(i),'a']))
        v=sub(plus(['h',str(m)]),plus([ww(i),ww((rh-i)%m)]))
        ass(eq(ite(gt(u,0),u,0),ite(gt(v,0),v,0)))
        u=sub(plus([ww((i-d)%m),'a']),ww(i))
        v=sub(plus(['hp',str(m)]),plus([ww(i),ww((rhp-i)%m)]))
        ass(eq(ite(gt(u,0),u,0),ite(gt(v,0),v,0)))
    for j in range(1,t):ass(eq(ww(rs[j]),f'(+ {ww(r0)} (* {j} a))'))
    for i in range(1,m):
        for j in range(i,m):
            target=(i+j)%m
            if not target:continue
            v=plus([ww(i),ww(j)])
            ass((gt if i in sinks or j in sinks else ge)(v,ww(target)))
    for i in range(1,m):
        if i not in sinks:ass(disj(E(i,(r-i)%m) for r in rs))
        define(g(i),'Bool',neg(disj(E(j,(i-j)%m) for j in range(1,m) if j!=i)))
    ed=plus([ite(g(i),'1','0') for i in range(1,m)])
    if mode=='high':ass(f'(<= {ed} {t-1})')
    else:
        ass(eq(ed,t))
        # Exact border-basis criterion: positive m-carry of two Apéry
        # elements dividing h; or two distinct atoms dividing a smaller
        # Apéry divisor of h but whose sum does not divide it.
        tests=[]
        for v in range(1,m):
            witnesses=[]
            for i in range(1,m):
                if i==v:continue
                for j in range(i+1,m):
                    if j==v:continue
                    witnesses.append(conj([g(i),g(j),E(i,(v-i)%m),E(j,(v-j)%m),gt(plus([ww(i),ww(j),ww((v-i-j)%m)]),ww(v))]))
            tests.append(conj([ge('h',plus([ww(v),ww((rh-v)%m)])),disj(witnesses)]))
        for i in range(1,m):
            for j in range(i,m):
                tests.append(conj([gt(plus([ww(i),ww(j)]),ww((i+j)%m)),ge('h',plus([ww(i),ww(j),ww((rh-i-j)%m)]))]))
        ass(disj(tests))
    s.append('(check-sat)')
    if model:s.append('(get-value ('+' '.join([k(i) for i in range(1,m)]+['q'])+'))')
    if proof:s.append('(get-proof)')
    return '\n'.join(s)+'\n'
def cases(m,mode):
    for d in range(1,m):
        if m%d:continue
        for r0 in range(1,m):
            if any(u*d%m==d and u*r0%m<r0 for u in range(1,m) if math.gcd(u,m)==1):continue
            for t in range(4,m):
                rs=[(r0+j*d)%m for j in range(t)]
                if 0 in rs or len(set(rs))<t:break
                if mode=='relation' and m<=2*t:continue # known original range
                yield m,d,r0,t

def verify(m,d,r0,t,mode,out):
    kv={name:int(v) for name,v in re.findall(r'\((k[0-9]+|q)\s+(\d+)\)',out)}
    if len(kv)!=m:raise ValueError(out)
    w=[0]+[kv[k(i)]*m+i for i in range(1,m)];a=m*kv['q']+d
    assert all(w[i]+w[j]>=w[(i+j)%m] for i in range(m) for j in range(m))
    G=[m]+[w[i] for i in range(1,m) if not any(w[j]+w[(i-j)%m]==w[i] for j in range(1,m) if j!=i)]
    PF=sorted(w[i]-m for i in range(1,m) if not any(w[i]+w[j]==w[(i+j)%m] for j in range(1,m)))
    h=PF[0]-a
    assert PF==[h+j*a for j in range(1,t+1)] and h>=w[h%m]
    assert len(G)<=t if mode=='high' else len(G)==t+1
    count=[0]*(h+1);count[0]=1
    for g0 in G:
        for z in range(g0,h+1):count[z]=min(2,count[z]+count[z-g0])
    assert mode=='high' or count[h]==2
    return G,PF,h,count[h],w
if __name__=='__main__':
    start,end=map(int,sys.argv[1:3]);mode=sys.argv[3];timeout=int(sys.argv[4])
    print('Z3',getver().decode(),'mode',mode,'timeout',timeout,flush=True)
    clock=time.monotonic();counts=collections.Counter();unknown=[]
    for m in range(start,end+1):
        curr=collections.Counter()
        for args in cases(m,mode):
            txt=build(*args,mode,timeout)
            result=run(txt).strip().splitlines()[0];counts[result]+=1;curr[result]+=1
            if result=='sat':
                data=run(build(*args,mode,0,model=True));print('FOUND',args,verify(*args,mode,data),flush=True);sys.exit(0)
            elif result=='unknown':unknown.append(args);print('UNKNOWN',args,flush=True)
            elif result!='unsat':raise ValueError(result)
        print('DONE',m,dict(curr),'total',dict(counts),'elapsed',time.monotonic()-clock,flush=True)
    print('UNKNOWN_CASES',unknown,flush=True)
