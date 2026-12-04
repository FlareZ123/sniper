#!/usr/bin/env python3
"""Independent fixed adjacent O2 certificate. Exact affine guards, Z3 coverage."""
from itertools import combinations, product
from math import gcd,lcm
from functools import reduce
from dataclasses import dataclass
import ctypes as C, ctypes.util, re, time, sys, json, concurrent.futures, argparse
from pathlib import Path
NAMES=('n','a','b','p','q','t'); V=len(NAMES)
MODEL=()
def smt(n):return str(n) if n>=0 else f'(- {-n})'
@dataclass(frozen=True,slots=True)
class A:
    c:tuple; d:int=1
    def __post_init__(self):
        g=reduce(gcd,self.c,self.d)
        if g>1:object.__setattr__(self,'c',tuple(x//g for x in self.c));object.__setattr__(self,'d',self.d//g)
    @classmethod
    def k(cls,k):return cls((0,)*V+(k,))
    @classmethod
    def var(cls,i):return cls(tuple(int(j==i) for j in range(V+1)))
    def __add__(a,b):
        if isinstance(b,int):b=A.k(b)
        d=lcm(a.d,b.d);return A(tuple(x*(d//a.d)+y*(d//b.d) for x,y in zip(a.c,b.c)),d)
    __radd__=__add__
    def __neg__(a):return A(tuple(-x for x in a.c),a.d)
    def __sub__(a,b):return a+-b
    def __rsub__(a,b):return -a+b
    def __mul__(a,k):return A(tuple(k*x for x in a.c),a.d)
    __rmul__=__mul__
    def __truediv__(a,k):assert k>0;return A(a.c,a.d*k)
    def num(a):return sum(x*y for x,y in zip(a.c,MODEL+(1,)))
    def val(a):assert a.num()%a.d==0;return a.num()//a.d
    def integral(a):return a.num()%a.d==0
    def constant(a):return not any(a.c[:-1])
    def expr(a):
        terms=[name if x==1 else f'(- {name})' if x==-1 else f'(* {smt(x)} {name})' for x,name in zip(a.c,NAMES) if x]
        if a.c[-1]:terms.append(smt(a.c[-1]))
        return '0' if not terms else terms[0] if len(terms)==1 else '(+ '+' '.join(terms)+')'
@dataclass(frozen=True,slots=True)
class B:
    v:bool; s:str|None; req:frozenset
    @classmethod
    def const(cls,v):return cls(v,'true' if v else 'false',frozenset())
    @classmethod
    def atom(cls,v,s):return cls(v,s,frozenset([s if v else '(not '+s+')']))
    def __invert__(a):
        if a.s in ('true','false'):return B.const(not a.v)
        s=a.s
        if s is not None:s=s[5:-1] if s.startswith('(not ') else '(not '+s+')'
        return B(not a.v,s,a.req)
    def __and__(a,b):return conj((a,b))
    def __or__(a,b):return disj((a,b))

def bop(xs,isand):
    ts=[]
    for x in xs:
        if x.s in ('true','false'):
            if x.v!=isand:return B.const(not isand)
        else:ts.append(x)
    if not ts:return B.const(isand)
    if len(ts)==1:return ts[0]
    v=all(x.v for x in ts) if isand else any(x.v for x in ts)
    if all(x.s is not None for x in ts) and sum(len(x.s)+1 for x in ts)<=256:
        terms=sorted(set(x.s for x in ts));s=terms[0] if len(terms)==1 else ('(and ' if isand else '(or ')+' '.join(terms)+')'
        return B.atom(v,s)
    if v==isand:req=frozenset().union(*(x.req for x in ts))
    else:req=min((x.req for x in ts if x.v==v),key=lambda q:sum(map(len,q)))
    return B(v,None,req)
def conj(xs):return bop(xs,True)
def disj(xs):return bop(xs,False)
def cmp(a,b,op):
    if isinstance(a,int):a=A.k(a)
    if isinstance(b,int):b=A.k(b)
    c=a-b;g=reduce(gcd,c.c,0)
    if g>1:c=A(tuple(x//g for x in c.c),1)
    else:c=A(c.c,1)
    if op=='=' and next((x for x in c.c if x),0)<0:c=-c
    v=c.num();ans=v==0 if op=='=' else v<=0 if op=='<=' else v<0
    return B.const(ans) if c.constant() else B.atom(ans,f'({op} {c.expr()} 0)')
def eq(a,b):return cmp(a,b,'=')
def le(a,b):return cmp(a,b,'<=')
def lt(a,b):return cmp(a,b,'<')
def inte(a):return B.const(a.integral()) if a.d==1 or a.constant() else B.atom(a.integral(),f'(= (mod {a.expr()} {a.d}) 0)')
def peq(a,b):return eq(a[0],b[0])&eq(a[1],b[1])
def has(ps,p):return disj(peq(z,p) for z in ps)
N,a,b,p,q,t=(A.var(i) for i in range(V))
def inside(z):return conj([inte(z[0]),inte(z[1]),le(0,z[0]),le(0,z[1]),lt(z[0],N),lt(z[1],N)])
def legal(z,X,O):return inside(z)&~has(X,z)&~has(O,z)
def numeric(z):return tuple(v.val() for v in z)
def ptint(z):return all(v.integral() for v in z)
def P(x,y):return A.k(x) if isinstance(x,int) else x,A.k(y) if isinstance(y,int) else y

def raw(P,Q):
    x,y=P;u,v=Q;dx=u-x;dy=v-y
    row=eq(dx,0)&~eq(dy,0);col=eq(dy,0)&~eq(dx,0);diag=~eq(dx,0)&(eq(dx,dy)|eq(dx,-dy))
    return [((x+dy,y),(x+dy,v),row),((x-dy,y),(x-dy,v),row),((x,y+dx),(u,y+dx),col),((x,y-dx),(u,y-dx),col),((x,v),(u,y),diag)]
def rawall(X):return [(u,v,g) for P,Q in combinations(X,2) for u,v,g in raw(P,Q) if g.s!='false']
def edges(X,O):
    out=[]
    for u,v,g in rawall(X):
        g=conj([g,legal(u,X,O),legal(v,X,O)])
        if g.s!='false':out.append((u,v,g))
    return out

def comps(X,O):
    out=[]
    for u,v,g in rawall(X):
        for z,w in ((u,v),(v,u)):
            h=conj([g,has(X,w),legal(z,X,O)])
            if h.s!='false':out.append((z,h))
    return out

def noc(X,O):return conj(~g for _,g in comps(X,O))
def activec(X,O):return [(z,g) for z,g in comps(X,O) if g.v]
def unique(seq):return list(dict.fromkeys(seq))
def activeends(X,O,guards=None):
    out=[]
    for u,v,g in edges(X,O):
        if g.v:out.extend((u,v))
        elif guards is not None:add(guards,~g)
    return unique(out)
def activecomp(X,O,guards=None):
    out=[]
    for z,g in comps(X,O):
        if g.v:out.append(z)
        elif guards is not None:add(guards,~g)
    return unique(out)
def overlap(u,v,x,y):return disj([peq(u,x)&~peq(v,y),peq(u,y)&~peq(v,x),peq(v,x)&~peq(u,y),peq(v,y)&~peq(u,x)])
def nofork(E):
    terms=[]
    for (u,v,g),(x,y,h) in combinations(E,2):
        ov=overlap(u,v,x,y)
        if ov.s!='false':terms.append(~conj([g,h,ov]))
    return conj(terms)
def noforkat(E,f):
    neighbors=[]
    for u,v,g in E:
        if g.v:
            if peq(u,f).v:neighbors.append(v)
            if peq(v,f).v:neighbors.append(u)
    if neighbors:assert all(peq(z,neighbors[0]).v for z in neighbors)
    terms=[]
    for u,v,g in E:
        a=peq(u,f);b=peq(v,f)
        if neighbors:a=a&~peq(v,neighbors[0]);b=b&~peq(u,neighbors[0])
        terms.append(~(g&(a|b)))
    return conj(terms)
def add(G,g):assert g.v;G.update(g.req)
def crit(X,O,G=None):
    old=activeends(X,O,G);out=old+activeends(O,X,G)+activecomp(X,O,G)+activecomp(O,X,G)
    for p0,q0 in product(X,old):
        for u,v,g in raw(p0,q0):
            if g.v:out.extend((u,v))
            elif G is not None:add(G,~g)
    for A0,B0 in combinations(X,2):
        for tr in (0,1):
            x,y=A0[::(-1 if tr else 1)];u,v=B0[::(-1 if tr else 1)]
            d=u-x;h=d/2;m=x+h;dy=v-y;common=~eq(d,0)&inte(h);same=common&eq(dy,0);diff=common&(eq(dy,h)|eq(dy,-h))
            if same.v:
                for z in (y-h,y,y+h):out.append((z,m) if tr else (m,z))
                if G is not None:add(G,inte(h))
            elif diff.v:
                for z in (y,v):out.append((z,m) if tr else (m,z))
                if G is not None:add(G,~same);add(G,inte(h))
            elif G is not None:add(G,~(same|diff))
    return unique(out)

# Independent literal sparse numeric witness search (never relied on for a negative result).
def nraw(a,b):
    x,y=a;u,v=b;dx=u-x;dy=v-y
    if not dx and dy:return [((x+dy,y),(x+dy,v)),((x-dy,y),(x-dy,v))]
    if not dy and dx:return [((x,y+dx),(u,y+dx)),((x,y-dx),(u,y-dx))]
    if dx and abs(dx)==abs(dy):return [((x,v),(u,y))]
    return []
def nin(z):return 0<=z[0]<MODEL[0] and 0<=z[1]<MODEL[0]
def nlegal(z,X,O):return nin(z) and z not in X and z not in O
def ntac(X,O):
    C=set();E=set()
    for u,v in combinations(X,2):
        for s,t in nraw(u,v):
            if not nin(s) or not nin(t) or s in O or t in O:continue
            if s in X:
                if t not in X:C.add(t)
            elif t in X:C.add(s)
            else:E.add(tuple(sorted((s,t))))
    return C,E
def nends(E):return {z for e in E for z in e}
def nneigh(E,z):return {v if u==z else u for u,v in E if z in (u,v)}
def nforks(E):return {z for z in nends(E) if len(nneigh(E,z))>=2}
def fallback(X,O):
    for z in product(range(min(MODEL[0],4)),repeat=2):
        if nlegal(z,X,O):return z
    return None
def nlast(X,O):
    C,E=ntac(X,O)
    if C:return False
    D,F=ntac(O,X)
    if len(D)>=2:return True
    if D:return len(nneigh(E,next(iter(D))))<2
    return not nforks(E)
def ndef4(X,O):
    C,E=ntac(X,O);D,F=ntac(O,X)
    if D:return min(D)
    if len(C)>=2:return None
    if C:
        z=next(iter(C));return z if nlast(X,O+[z]) else None
    fs=nforks(E)
    if not fs:return fallback(X,O)
    cand=nends(F)|fs|{v for z in fs for v in nneigh(E,z)}
    return next((z for z in sorted(cand) if nlegal(z,X,O) and nlast(X,O+[z])),None)
def ncrit(X,O):
    C,E=ntac(X,O);D,F=ntac(O,X);old=nends(E);s=old|nends(F)|C|D
    for p0,q0 in product(X,old):
        for u,v in nraw(p0,q0):s.update((u,v))
    for A0,B0 in combinations(X,2):
        for tr in (0,1):
            x,y=A0[::(-1 if tr else 1)];u,v=B0[::(-1 if tr else 1)];d=u-x
            if not d or d%2:continue
            h=abs(d//2);m=x+d//2
            ys=(y-h,y,y+h) if y==v else (y,v) if abs(y-v)==h else ()
            s.update((z,m) if tr else (m,z) for z in ys)
    return s
def nafter3(X,O):
    C,E=ntac(X,O);D,F=ntac(O,X)
    if C:return False
    if D:return ndef4(X+[min(D)],O) is not None
    cand=ncrit(X,O)
    if nforks(E):
        z=ndef4(X,O)
        if z is None:return False
        cand.add(z)
    return all(ndef4(X+[z],O) is not None for z in cand if nlegal(z,X,O))
def tactical(X,O):return unique(activeends(X,O)+activeends(O,X)+activecomp(X,O)+activecomp(O,X))
def o4choice(X,O):
    z=ndef4(list(map(numeric,X)),list(map(numeric,O)))
    if z is None:return None
    cs=tactical(X,O)
    for u,v in O:
        for i,j in product(range(-1,2),repeat=2):cs.append((u+i,v+j))
    return next((x for x in cs if ptint(x) and numeric(x)==z),P(*z))
def prove_last(X,O,G):
    nc=noc(X,O)
    if not nc.v:return False
    add(G,nc);x,o=list(map(numeric,X)),list(map(numeric,O));C,E=ntac(x,o);D,F=ntac(o,x)
    if len(D)>=2:
        for (u,g),(v,h) in combinations(activec(O,X),2):
            if not peq(u,v).v:add(G,g);add(G,h);add(G,~peq(u,v));return True
        raise AssertionError('missing completion')
    se=edges(X,O)
    if not nforks(E):add(G,nofork(se));return True
    if D and len(nneigh(E,next(iter(D))))<2:
        u,g=activec(O,X)[0];add(G,g);add(G,noforkat(se,u));return True
    return False
def prove_o4(X,O,z,G):
    if z is None:return False
    ok=legal(z,X,O)
    if not ok.v:return False
    add(G,ok)
    for u,g in activec(O,X):
        if peq(u,z).v:add(G,g);add(G,peq(u,z));return True
    return prove_last(X,O+[z],G)
def prove_o4any(X,O,G):
    oc=activec(O,X)
    if oc:add(G,oc[0][1]);return True
    x,o=list(map(numeric,X)),list(map(numeric,O));C,E=ntac(x,o)
    if not C and not nforks(E):add(G,noc(X,O));add(G,nofork(edges(X,O)));return True
    return prove_o4(X,O,o4choice(X,O),G)
def prove_o3(X,O,z):
    G=set();add(G,legal(z,X,O));OO=O+[z];nc=noc(X,OO)
    if not nc.v:return None
    add(G,nc);oc=activec(OO,X)
    if oc:
        u,g=oc[0];add(G,g)
        return G if prove_o4any(X+[u],OO,G) else None
    add(G,noc(OO,X));cand=crit(X,OO,G);x,o=list(map(numeric,X)),list(map(numeric,OO));C,E=ntac(x,o)
    if not nforks(E):add(G,nofork(edges(X,OO)))
    else:
        base=o4choice(X,OO)
        if not prove_o4(X,OO,base,G):return None
        cand.append(base)
    for u in unique(cand):
        l=legal(u,X,OO)
        if not l.v:add(G,~l);continue
        if not prove_o4any(X+[u],OO,G):return None
    return G

def cells(spec):
    P0=(a,b);Q=(a+p,b+q);O1=(a+1,b+1);O2=(a+1,b)
    Z=[(a,b+t),(a+p,b+t),(a+t,b),(a+t,b+q),(a+(p+q)/2,b+(p+q)/2),(a+(p-q)/2,b+(q-p)/2),(a+p/2,b-q),(a+p/2,b+2*q),(a-p,b+q/2),(a+2*p,b+q/2)][spec]
    return [P0,Q,Z],[O1,O2]
def certificate(spec):
    X,O=cells(spec);x,o=list(map(numeric,X)),list(map(numeric,O));C,E=ntac(x,o)
    # First try all O edge endpoints, X completions, X edge endpoints, critical cells, then local offsets.
    cand=activecomp(X,O)+activeends(O,X)+activeends(X,O)+crit(X,O)
    for u,v in O+X:
        for i,j in product(range(-3,4),repeat=2):cand.append((u+i,v+j))
    # Constant fallback candidate cells; search failure never certifies a region.
    for i,j in product(range(min(MODEL[0],8)),repeat=2):cand.append(P(i,j))
    seen=set()
    for z in unique(cand):
        if not ptint(z):continue
        w=numeric(z)
        if w in seen or not nlegal(w,x,o):continue
        seen.add(w)
        if C and (len(C)!=1 or w not in C):continue
        if not nafter3(x,o+[w]):continue
        G=prove_o3(X,O,z)
        if G is not None:return 'true' if not G else next(iter(G)) if len(G)==1 else '(and '+' '.join(sorted(G))+')'
    # Exhaustive sample fallback if modest board.
    if MODEL[0]<=60:
        for w in product(range(MODEL[0]),repeat=2):
            if w in seen or not nlegal(w,x,o) or (C and (len(C)!=1 or w not in C)):continue
            if nafter3(x,o+[w]):
                G=prove_o3(X,O,P(*w))
                if G is not None:return 'true' if not G else next(iter(G)) if len(G)==1 else '(and '+' '.join(sorted(G))+')'
    raise RuntimeError(f'no defense spec={spec}, model={MODEL}, X={x}, O={o}')

# Z3 exact integer coverage, no board upper bound.
z=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4');Ptr=C.c_void_p;S=C.c_char_p;I=C.c_int
def api(name,restype,*args):
    f=getattr(z,name);f.restype=restype;f.argtypes=list(args);return f
mk_config=api('Z3_mk_config',Ptr);set_config=api('Z3_set_param_value',None,Ptr,S,S);mk_context=api('Z3_mk_context',Ptr,Ptr);del_config=api('Z3_del_config',None,Ptr);del_context=api('Z3_del_context',None,Ptr);mk_solver=api('Z3_mk_solver',Ptr,Ptr);solver_inc_ref=api('Z3_solver_inc_ref',None,Ptr,Ptr);solver_dec_ref=api('Z3_solver_dec_ref',None,Ptr,Ptr);solver_from_string=api('Z3_solver_from_string',None,Ptr,Ptr,S);check=api('Z3_solver_check',I,Ptr,Ptr);get_model=api('Z3_solver_get_model',Ptr,Ptr,Ptr);model_to_string=api('Z3_model_to_string',S,Ptr,Ptr);reason=api('Z3_solver_get_reason_unknown',S,Ptr,Ptr);solver_push=api('Z3_solver_push',None,Ptr,Ptr);solver_pop=api('Z3_solver_pop',None,Ptr,Ptr,C.c_uint)
DECL=''.join(f'(declare-const {x} Int)\n' for x in NAMES)
class Solver:
    def __init__(self):
        cfg=mk_config();set_config(cfg,b'timeout',b'120000');self.ctx=mk_context(cfg);del_config(cfg);self.s=mk_solver(self.ctx);solver_inc_ref(self.ctx,self.s);solver_from_string(self.ctx,self.s,DECL.encode())
    def close(self):solver_dec_ref(self.ctx,self.s);del_context(self.ctx)
    def add(self,e):solver_from_string(self.ctx,self.s,('(assert '+e+')\n').encode())
    def model(self):
        r=check(self.ctx,self.s)
        if r==0:raise RuntimeError('Z3 UNKNOWN: '+reason(self.ctx,self.s).decode())
        if r==-1:return None
        assert r==1;s=model_to_string(self.ctx,get_model(self.ctx,self.s)).decode();d={k:int(re.sub(r'[()\s]','',v)) for k,v in re.findall(r'\b(\w+)\s*->\s*(\(-\s*\d+\)|-?\d+)',s)}
        if any(k not in d for k in NAMES):raise RuntimeError(s)
        return tuple(d[k] for k in NAMES)

def domain(spec):
    # Use exact numerator comparisons and explicit divisibility, never sampled B guards.
    def fullint(a):return 'true' if a.d==1 else f'(= (mod {a.expr()} {a.d}) 0)'
    def same(a,b):return f'(= { (a-b).expr() } 0)'
    def inbound(P):return '(and '+' '.join([fullint(P[0]),fullint(P[1]),f'(<= 0 {P[0].expr()})',f'(< {P[0].expr()} (* {P[0].d} n))',f'(<= 0 {P[1].expr()})',f'(< {P[1].expr()} (* {P[1].d} n))'])+')'
    X,O=cells(spec);allp=X+O
    cs=['(>= n 5)','(<= 0 a)','(<= 0 b)','(< (* 2 a) n)','(< (* 2 b) n)','(not (= p 0))','(not (= q 0))','(not (= p q))','(not (= p (- q)))','(not (and (= p 2) (or (= q 4) (= q (- 4)))))']
    if spec>=4:cs.append('(= t 0)')
    if spec in (6,7):cs.append('(or (= p (* 2 q)) (= p (* (- 2) q)))')
    if spec in (8,9):cs.append('(or (= q (* 2 p)) (= q (* (- 2) p)))')
    cs += [inbound(P) for P in allp]
    cs += [f'(not (and {same(u[0],v[0])} {same(u[1],v[1])}))' for u,v in combinations(allp,2)]
    return '(and '+' '.join(cs)+')'
def run(spec,outdir,limit):
    global MODEL
    s=Solver();s.add(domain(spec));start=time.monotonic();i=0;total=0;maxn=0
    path=Path(outdir)/f'fixed-{spec}.jsonl'
    try:
        with path.open('w') as f:
            while i<limit:
                MODEL=s.model()
                if MODEL is None:break
                g=certificate(spec)
                solver_push(s.ctx,s.s);s.add('(and '+g+' '+' '.join(f'(= {k} {smt(v)})' for k,v in zip(NAMES,MODEL))+')');assert s.model()==MODEL;solver_pop(s.ctx,s.s,1)
                f.write(json.dumps(MODEL)+'\n');f.flush();s.add('(not '+g+')');i+=1;total+=len(g);maxn=max(maxn,MODEL[0])
                if i%50==0:print(f'domain {spec}: {i} regions {time.monotonic()-start:.1f}s',flush=True)
            else:raise RuntimeError('region limit')
        print(f'domain {spec}: UNSAT, {i} regions, {total} guard bytes, max n={maxn}, {time.monotonic()-start:.1f}s',flush=True);return (spec,i,total,maxn)
    finally:s.close()
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--domain',type=int,nargs='*',default=list(range(10)));ap.add_argument('--jobs',type=int,default=4);ap.add_argument('--limit',type=int,default=10000);ap.add_argument('--out',default='/tmp/agent23-square/traces');args=ap.parse_args();Path(args.out).mkdir(exist_ok=True,parents=True)
    with concurrent.futures.ProcessPoolExecutor(max_workers=args.jobs) as ex:rs=[f.result() for f in [ex.submit(run,s,args.out,args.limit) for s in args.domain]]
    print('PASS',rs,flush=True)
