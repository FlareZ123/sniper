#!/usr/bin/env python3
"""Necessary-condition representative cube for 4 nonprincipal labels.
One representative actual prime per distinct residue type. No shortest-word or
full-grade-occurrence assertion on this restricted cube. See accompanying proof.
"""
from fractions import Fraction as F
import argparse, ctypes, ctypes.util, hashlib, itertools as it, json, math, time, multiprocessing as mp

def partitions(n):
    if n==0:yield ();return
    for p in partitions(n-1):
        for k in range(max(p,default=-1)+2):yield p+(k,)
def canonical(p):
    d={};return tuple(d.setdefault(x,len(d)) for x in p)
def name(p):return '/'.join(''.join(str(j) for j in range(len(p)) if p[j]==x) for x in sorted(set(p)))
def roles(p,sigma):
    if len(set(p[1:]))<2:return ''
    target=sorted((p[0],p[sigma]));out=''
    if sorted((p[1],p[2]))==target:out+='P'
    if sorted((p[2],p[3]))==target and (sigma==1 or p[1]==p[2]) and (p[1]==p[2] or p[3]==p[sigma]):out+='A'
    return out

def refines(a,b):return all(a[i]!=a[j] or b[i]==b[j] for i,j in it.combinations(range(1,5),2))

def cases():
    out=[]
    for sigma in (1,2):
      for plus,zero in it.permutations(range(1,5),2):
        v=(1,)+tuple(1 if j==plus else 0 if j==zero else -1 for j in range(1,5))
        options=[(p,roles(p,sigma)) for p in partitions(5) if all(sum(v[j] for j in range(5) if p[j]==x)==0 for x in set(p)) and roles(p,sigma)]
        for r in it.product(*[('-',*rr) for p,rr in options]):
            s=tuple((p,t) for (p,rr),t in zip(options,r) if t!='-')
            if not any(t=='P' for p,t in s) or not any(t=='A' for p,t in s):continue
            if len({canonical(p[1:]) for p,t in s})<len(s):continue
            if any(all(p[j]==p[k] for p,t in s) for j,k in it.combinations(range(5),2)):continue
            if any(all(refines(q,p) for q,t in s) for p,r in s):continue
            out.append((sigma,plus,zero,s))
    assert len(out)==649
    return tuple(out)

PAIRS=tuple(it.combinations_with_replacement(range(1,5),2))
# states (projection grades x,y; purity grades p0,p1; sorted eigenpair)
STATES=tuple([(i,i,i,i,(i,i)) for i in range(1,5)]+[(i,i,i+1,i+1,(i,i+1)) for i in range(1,4)]+[(i,j,i,j,tuple(sorted((i,j)))) for i,j in it.permutations(range(1,5),2)])
C=lambda i:STATES.index((i,i,i,i,(i,i)))
M=lambda i:STATES.index((i,i,i+1,i+1,(i,i+1)))
D=lambda i,j:STATES.index((i,j,i,j,tuple(sorted((i,j)))))
FIRST=tuple(i for i,s in enumerate(STATES) if min(s[:2])==1)
DIAG=tuple(i for i,s in enumerate(STATES) if s[0]!=s[1] or s[0]==s[2])
PAIRIDX=tuple(PAIRS.index(s[4]) for s in STATES)

def trace_patterns(sigma,sep):
    # Exact equality patterns of sums of four distinct real labels. The
    # normalized ordered labels are 0<x<y<1, with five coincidence lines.
    samples=[(F(1,7),F(3,7)),(F(1,2),F(2,3)),(F(1,3),F(1,2)),(F(1,5),F(2,5)),(F(1,5),F(4,5)),(F(1,5),F(3,5)),(F(1,4),F(1,2)),(F(1,3),F(2,3)),(F(1,2),F(3,4))]
    pats=set()
    for x,y in samples:
      for vals in it.permutations((F(0),x,y,F(1))):
        a,b,c,d=vals
        if 2*a==b+c or a+b==2*c or a+c==2*b:continue # A8 progression exclusions with an absent axis
        if sigma==1 and sep and a+b==c+d:continue
        pats.add(canonical(tuple(vals[i-1]+vals[j-1] for i,j in PAIRS)))
    return tuple(sorted(pats))

def And(*xs):
    xs=[x for x in xs if x!='true'];return 'false' if 'false' in xs else 'true' if not xs else xs[0] if len(xs)==1 else '(and '+' '.join(xs)+')'
def Or(*xs):
    xs=[x for x in xs if x!='false'];return 'true' if 'true' in xs else 'false' if not xs else xs[0] if len(xs)==1 else '(or '+' '.join(xs)+')'
def Not(x):return '(not '+x+')'
def Eq(a,b):return '(= '+a+' '+b+')'
def Ne(a,b):return Not(Eq(a,b))
def Imp(a,b):return '(=> '+a+' '+b+')'
def Ite(a,b,c):return '(ite '+a+' '+b+' '+c+')'
def B(n,w=5):return f'(_ bv{n} {w})'
def Le(a,b):return '(bvule '+a+' '+b+')'
def Add(a,b):return '(bvadd '+a+' '+b+')'
def lookup(x,vals,w=5):
    out=B(vals[-1],w)
    for i in range(len(vals)-2,-1,-1):out=Ite(Eq(x,B(i)),B(vals[i],w),out)
    return out

def targets(a,b):
    z=a&b;t=z
    while True:
        m=(a^b)|t
        if m:yield m
        if not t:break
        t=(t-1)&z

def build(case,timeout=10000,products=0,fusion=False):
    sigma,plus,zero,axes=case;w=len(axes);bits=tuple(1<<j for j in range(w));masks=tuple(range(1,1<<w));N=masks[-1]
    A=sum(p for p,(t,r) in zip(bits,axes) if r=='A')
    lines=['(set-logic QF_BV)',f'(set-option :timeout {timeout})','(set-option :produce-models true)']
    def decl(n,sort='(_ BitVec 5)'):lines.append(f'(declare-fun {n} () {sort})');return n
    def df(n,x,sort='(_ BitVec 5)'):lines.append(f'(define-fun {n} () {sort} {x})');return n
    def ass(x):lines.append('(assert '+x+')')
    s={m:decl(f's{m}') for m in masks}
    X=[[None]*(N+1) for _ in range(2)];P=[[None]*(N+1) for _ in range(2)];lo={};hi={};pair={};first={};diag={}
    def inset(m,inds):return Or(*(Eq(s[m],B(i)) for i in inds))
    for m in masks:
        ass(Le(s[m],B(len(STATES)-1)))
        for j in range(2):
            X[j][m]=df(f'x{j}_{m}',lookup(s[m],[st[j] for st in STATES]));P[j][m]=df(f'p{j}_{m}',lookup(s[m],[st[j+2] for st in STATES]))
        lo[m]=df(f'l{m}',lookup(s[m],[st[4][0] for st in STATES]));hi[m]=df(f'h{m}',lookup(s[m],[st[4][1] for st in STATES]));pair[m]=df(f'b{m}',lookup(s[m],PAIRIDX));first[m]=df(f'f{m}',inset(m,FIRST),'Bool');diag[m]=df(f'd{m}',inset(m,DIAG),'Bool')
        if m&A:ass(Imp(first[m],Eq(s[m],B(M(1)))))
    for p,(t,r) in zip(bits,axes):
        if r=='A':ass(Eq(s[p],B(M(2))))
        else:ass(inset(p,[M(1)] if t[1]!=t[2] else [M(1),D(1,2),D(2,1)]))
    ass(Not(first[N]))
    # All actual absent-only cuts have a crossing first mask; its firstness
    # transfers to the representative cube by A8's radial incidence theorem.
    cut=A
    while cut:
        ass(Or(*(first[m] for m in masks if m&cut and m&(N^cut))))
        cut=(cut-1)&A
    # Global exact trace pattern with distinct integer labels.
    tc=tuple(decl(f't{j}') for j in range(len(PAIRS)))
    pats=trace_patterns(sigma,any(r=='A' and t[1]!=t[2] for t,r in axes))
    ass(Or(*(And(*(Eq(v,B(x)) for v,x in zip(tc,p))) for p in pats)))
    tr={}
    for m in masks:
        z=tc[-1]
        for j in range(len(tc)-2,-1,-1):z=Ite(Eq(pair[m],B(j)),tc[j],z)
        tr[m]=df(f'trace{m}',z)
    # Per-axis pair-residue encodings: unordered pair, and ordered diagonals.
    residues=[]
    for i,(p,(t,r)) in enumerate(zip(bits,axes)):
        rp=[tuple(sorted(t[j] for j in st[4])) for st in STATES]
        rpkeys=sorted(set(rp));rr={m:df(f'r{i}_{m}',lookup(s[m],[rpkeys.index(x) for x in rp])) for m in masks};residues.append(rr)
        rr0=tuple(sorted((t[0],t[sigma])))
        ass(Eq(rr[p],B(rpkeys.index(rr0))))
        for m in masks:
            if m&p:continue
            k=m|p
            ass(Eq(rr[m],rr[k]))
            # Matrix reduction is entrywise for diagonal blocks.
            for j in range(2):
                ass(Imp(And(diag[m],diag[k]),Eq(lookup(s[m],[t[st[j]] for st in STATES]),lookup(s[k],[t[st[j]] for st in STATES]))))
            # Coordinate multiplication and inverses at a nonzero anchor.
            for u,v in ((m,k),(k,m)):
                for j in range(2):
                    for g in (X[j],P[j]):
                        ass(Le(g[v],Add(g[u],B(2))))
                        if r=='P':ass(Imp(Eq(X[j][p],B(1)),Le(g[v],Add(g[u],B(1)))))
                    if r=='P':
                        ass(Le(P[j][v],Add(X[j][u],B(2))))
                        ass(Imp(Eq(P[j][p],B(1)),Le(P[j][v],Add(X[j][u],B(1)))))
                        if t[1]!=t[2]:ass(Imp(Eq(P[j][u],B(1)),Eq(X[j][v],B(1))))
                if r=='A':ass(Imp(first[u],Imp(first[v],And(Eq(s[u],B(M(1))),Eq(s[v],B(M(1)))))))
        # Nonconstant modulo-p trace on p-unit slab implies nonconstant
        # unordered residue pair on representative cube (trace radiality).
        ass(Or(*(Ne(rr[m],rr[p]) for m in masks if m&p and m!=p)))
    # Strict refinement absorption, and partial digit rigidity transported
    # through radial trace (not through unproved oriented state radiality).
    for i,j in it.permutations(range(w),2):
        p,q=bits[i],bits[j];ee=[(m,m|q) for m in masks if m&p and not m&q]
        if refines(axes[j][0],axes[i][0]):
            for m,k in ee:ass(Eq(pair[m],pair[k]))
        ass(Imp(And(*(Eq(residues[i][m],residues[i][k]) for m,k in ee)),And(*(Eq(tr[m],tr[k]) for m,k in ee))))
    # Pure product and mixed upgrade constraints. Level 0: two equal
    # first-orbit factors only. Level 1: all first-factor projections and
    # purity bounds. Level 2: all projection/purity products.
    for a in masks:
      for b in (masks if products else (a,)):
        if products==2 and b<a:continue
        for m in targets(a,b):
            if m==a or m==b:continue
            for j in range(2):
                if products==2:
                    ass(Le(X[j][m],Add(X[j][a],X[j][b])))
                    ass(Le(P[j][m],Add(P[j][a],X[j][b])))
                    ass(Le(P[j][m],Add(X[j][a],P[j][b])))
                else:
                    ass(Imp(Eq(X[j][a],B(1)),And(Le(X[j][m],Add(X[j][b],B(1))),Le(P[j][m],Add(P[j][b],B(1))))))
                    ass(Imp(Eq(P[j][a],B(1)),Le(P[j][m],Add(X[j][b],B(1)))))
    if fusion:
        # G-only fusion. Every G edge between types lifts to every prime
        # of those types because absent-containing first incidence is radial.
        edge={}
        for i,j in it.combinations(range(w),2):
            p,q=bits[i],bits[j]
            if p&A and q&A:edge[i,j]=Or(*(first[m] for m in masks if m&p and m&q))
            elif (p&A)!=(q&A):
                if p&A:a,b=p,q
                else:a,b=q,p
                edge[i,j]=Or(*(And(first[m],Eq(s[m^b],B(M(2)))) for m in masks if m&a and m&b))
            else:edge[i,j]='false'
        col=tuple(decl(f'col{i}','Bool') for i in range(w));ass(Or(*col));ass(Or(*(Not(x) for x in col)))
        for i,j in edge:ass(Imp(edge[i,j],Eq(col[i],col[j])))
    lines.append('(check-sat)')
    return '\n'.join(lines)+'\n',tuple(s.values())

def solve(smt):
    z=ctypes.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
    z.Z3_mk_config.restype=ctypes.c_void_p
    z.Z3_mk_context.argtypes=[ctypes.c_void_p];z.Z3_mk_context.restype=ctypes.c_void_p
    z.Z3_del_context.argtypes=[ctypes.c_void_p];z.Z3_del_config.argtypes=[ctypes.c_void_p]
    z.Z3_eval_smtlib2_string.argtypes=[ctypes.c_void_p,ctypes.c_char_p];z.Z3_eval_smtlib2_string.restype=ctypes.c_char_p
    cfg=z.Z3_mk_config();ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg)
    try:return z.Z3_eval_smtlib2_string(ctx,smt.encode()).decode().strip()
    finally:z.Z3_del_context(ctx)

def run(arg):
    idx,c,timeout,products,fusion,model=arg;t=time.monotonic();s,names=build(c,timeout,products,fusion);built=time.monotonic();res=solve(s);end=time.monotonic()
    out=dict(index=idx,sigma=c[0],plus=c[1],zero=c[2],axes=[(name(p),r) for p,r in c[3]],result=res,build=round(built-t,3),solve=round(end-built,3),bytes=len(s),sha256=hashlib.sha256(s.encode()).hexdigest())
    if res=='sat' and model:out['model']=solve(s+'(get-value ('+' '.join(names)+'))\n')
    return out

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--timeout',type=int,default=10000);ap.add_argument('--products',type=int,choices=(0,1,2),default=0);ap.add_argument('--fusion',action='store_true');ap.add_argument('--jobs',type=int,default=1);ap.add_argument('--model',action='store_true');ap.add_argument('--indices');ap.add_argument('--from-results');ap.add_argument('--list',action='store_true');args=ap.parse_args()
    cs=cases();idxs=set(range(len(cs)))
    if args.indices:idxs&=set(map(int,args.indices.split(',')))
    if args.from_results:idxs&={d['index'] for d in map(json.loads,open(args.from_results)) if d['result']!='unsat'}
    jobs=[(i,c,args.timeout,args.products,args.fusion,args.model) for i,c in enumerate(cs) if i in idxs]
    if args.list:
        for i,c,*_ in jobs:print(i,c[0:3],[(name(p),r) for p,r in c[3]])
        return
    if args.jobs==1:
        for j in jobs:print(json.dumps(run(j),sort_keys=True),flush=True)
    else:
        with mp.Pool(args.jobs) as p:
            for x in p.imap_unordered(run,jobs):print(json.dumps(x,sort_keys=True),flush=True)
if __name__=='__main__':main()
