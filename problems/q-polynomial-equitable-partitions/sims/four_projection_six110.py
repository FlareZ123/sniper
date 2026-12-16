#!/usr/bin/env python3
"""Exact necessary QF_BV test for a projection-six word, four repeated primes.
Rank labels 0..7 encode order only, not the numerical prime or exponent.
See four-repeated-projection-five-agent110.md for the analytic reduction.
"""
import argparse, ctypes, ctypes.util, itertools as it, time

def solve(smt):
    z=ctypes.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
    z.Z3_mk_config.restype=ctypes.c_void_p
    z.Z3_mk_context.argtypes=[ctypes.c_void_p]; z.Z3_mk_context.restype=ctypes.c_void_p
    z.Z3_del_context.argtypes=[ctypes.c_void_p]; z.Z3_del_config.argtypes=[ctypes.c_void_p]
    z.Z3_eval_smtlib2_string.argtypes=[ctypes.c_void_p,ctypes.c_char_p]; z.Z3_eval_smtlib2_string.restype=ctypes.c_char_p
    z.Z3_get_full_version.restype=ctypes.c_char_p
    c=z.Z3_mk_config(); ctx=z.Z3_mk_context(c); z.Z3_del_config(c)
    try: return z.Z3_eval_smtlib2_string(ctx,smt.encode()).decode().strip(),z.Z3_get_full_version().decode()
    finally: z.Z3_del_context(ctx)

def And(*xs):
    xs=list(dict.fromkeys(x for x in xs if x!='true')); return 'false' if 'false' in xs else 'true' if not xs else xs[0] if len(xs)==1 else '(and '+' '.join(xs)+')'
def Or(*xs):
    xs=list(dict.fromkeys(x for x in xs if x!='false')); return 'true' if 'true' in xs else 'false' if not xs else xs[0] if len(xs)==1 else '(or '+' '.join(xs)+')'
def Not(x): return 'false' if x=='true' else 'true' if x=='false' else f'(not {x})'
def Imp(a,b): return 'true' if a=='false' or b=='true' else b if a=='true' else f'(=> {a} {b})'
def Eq(a,b): return 'true' if a==b else f'(= {a} {b})'
def Ne(a,b): return Not(Eq(a,b))
def Ite(a,b,c): return b if a=='true' or b==c else c if a=='false' else f'(ite {a} {b} {c})'
def Le(a,b): return 'true' if a==b else f'(bvule {a} {b})'
def Lt(a,b): return 'false' if a==b else f'(bvult {a} {b})'
def Max(a,b): return Ite(Le(a,b),b,a)
def Min(a,b): return Ite(Le(a,b),a,b)
def Add(a,b): return f'(bvadd {a} {b})'
def Pair(a,b,c,d): return Or(And(Eq(a,c),Eq(b,d)),And(Eq(a,d),Eq(b,c)))
def B(n,w=4): return f'(_ bv{n} {w})'
def R(n): return B(n,3)
Z,TOP=R(0),R(7)

def maxlist(ls):
    m=Z
    for x in ls: m=Max(m,x)
    return m

def lookup(g,f):
    t=f[-1]
    for k in range(len(f)-2,-1,-1): t=Ite(Eq(g,B(k)),f[k],t)
    return t

def sumrank(a,b,c): return Ite(Eq(a,b),Le(c,a),Eq(c,Max(a,b)))

def build(kind,timeout=120000):
    lines=['(set-logic QF_BV)',f'(set-option :timeout {timeout})']
    def decl(n,w=4): lines.append(f'(declare-fun {n} () (_ BitVec {w}))'); return n
    def df(n,e,s='(_ BitVec 4)'): lines.append(f'(define-fun {n} () {s} {e})'); return n
    def ass(x):
        if x!='true': lines.append('(assert '+x+')')
    sigma=decl('sigma'); ass(Or(Eq(sigma,B(1)),Eq(sigma,B(2))))
    if kind=='axes': caps=(2,2,2); owns=[(0,),(1,),(2,)]; inactive=3
    elif kind=='cover': caps=(2,2,2); owns=[(0,1),(2,),(3,)]; inactive=None
    elif kind=='singles': caps=(1,1,2,2); owns=[(0,),(1,),(2,),(3,)]; inactive=None
    else: raise ValueError(kind)
    k=len(caps); r=[[decl(f'r{j}_{i}',3) for i in range(4)] for j in range(k)]; b=[decl(f'b{i}',3) for i in range(4)]
    for i,v in enumerate(b): ass(Eq(v,Z) if i==inactive else Ne(v,Z))
    for j,cap in enumerate(caps):
        for i in range(4):
            if i==inactive: continue
            if i in owns[j]: ass(Eq(r[j][i],b[i]) if cap==1 else Le(b[i],r[j][i]))
            elif kind!='cover' or i>=2 or j==0: ass(Lt(r[j][i],b[i]))
            else: ass(Le(r[j][i],r[0][i]))
        if cap==2 and (kind!='cover' or j>0): ass(Eq(r[j][owns[j][0]],TOP))
        if kind=='singles' and cap==2: ass(Lt(b[owns[j][0]],TOP))
        ass(Or(*(Ne(x,Z) for x in r[j])))
    unit=[df(f'unit{j}',Or(*(Eq(a,TOP) for a in r[j])),'Bool') for j in range(k)]
    # Exact reachability of multisets of the selected first orbits.
    words={}
    for count in it.product(range(7),repeat=k):
        if not 1<=sum(count)<=6: continue
        tag=''.join(map(str,count)); desc=[]
        for i in range(4):
            ls=[r[j][i] for j,n in enumerate(count) for _ in range(n)]
            mx=df(f'wmax{tag}_{i}',maxlist(ls),'(_ BitVec 3)')
            rep=df(f'wrep{tag}_{i}',Or(*(And(Eq(a,mx),Eq(c,mx)) for a,c in it.combinations(ls,2))),'Bool')
            desc.append((mx,rep))
        words[count]=desc
    def reach(desc,ranks): return And(*(Ite(rep,Le(v,mx),Eq(v,mx)) for (mx,rep),v in zip(desc,ranks)))
    ass(reach(words[caps],b))
    cells=[]
    # Maximum-order subword cells of the canonical axis-sum realization.
    for count in it.product(*(range(c+1) for c in caps)):
        t=sum(count)
        if not t: continue
        tag=''.join(map(str,count)); rr=[]
        for i in range(4):
            ls=[r[j][i] if n==1 else b[i] for j,n in enumerate(count) if n==1 or n==2 and i in owns[j]]
            rr.append(df(f'am{tag}_{i}',maxlist(ls),'(_ BitVec 3)'))
        xx=B(t); y=decl('y_'+tag); h=decl('h_'+tag)
        l=df('l_'+tag,Min(xx,y)); px=df('px_'+tag,Ite(Lt(xx,y),xx,h)); py=df('py_'+tag,Ite(Lt(y,xx),y,h))
        diag=df('diag_'+tag,Or(Ne(xx,y),Eq(l,h)),'Bool')
        ass(Or(*(Ne(v,Z) for v in rr))); ass(And(Le(B(1),y),Le(y,xx),Le(h,B(6))))
        ass(Imp(Eq(xx,y),And(Le(xx,h),Le(h,Add(xx,B(2)))))); ass(Imp(Lt(y,xx),Eq(h,xx)))
        ass(Imp(And(Eq(xx,y),Or(Eq(sigma,B(1)),*(Eq(v,TOP) for v in rr))),Le(h,Add(xx,B(1)))))
        ass(Imp(And(Eq(xx,y),Eq(h,Add(xx,B(2)))),Le(xx,B(4))))
        ass(Imp(Or(*(unit[j] for j,n in enumerate(count) if n)),Le(h,Add(xx,B(1)))))
        if t==1: ass(And(Eq(y,B(1)),Lt(B(1),h)))
        for w,desc in words.items():
            if sum(w)<t: ass(Not(reach(desc,rr)))
        cells.append(dict(tag=tag,r=rr,x=xx,y=y,h=h,l=l,px=px,py=py,diag=diag,t=t))
    # Residue equivalence partitions for each prime, including the principal label.
    f=[]; coarse={}
    for i in range(4):
        fi=[decl(f'f{i}_{j}',3) for j in range(7)]; f.append(fi); ass(Eq(fi[0],Z))
        for j in range(1,7):
            ass(Le(fi[j],R(j)))
            for k0 in range(j): ass(Imp(Eq(fi[j],R(k0)),Eq(fi[k0],R(k0))))
        ass(Or(*(Ne(fi[1],fi[j]) for j in range(2,7))))
    for i in range(4):
        for j in range(4):
            if i==j: continue
            coarse[i,j]=df(f'coarse{i}_{j}',And(*(Imp(Eq(f[j][u],f[j][v]),Eq(f[i][u],f[i][v])) for u,v in it.combinations(range(1,7),2))),'Bool')
        ass(Or(*(Not(coarse[i,j]) for j in range(4) if j!=i)))
    # Trace equality colors: at most 21 unordered pairs. Relaxation of exact sums.
    tc={(a,b0):decl(f't{a}_{b0}',5) for a in range(1,7) for b0 in range(a,7)}
    for a,b0 in it.combinations(tc,2):
        if set(a)&set(b0) or a[0]==a[1] and b0[0]==b0[1]: ass(Ne(tc[a],tc[b0]))
    for c in cells:
        name=c['tag']
        for i in range(4):
            for g in ('l','h','x','y'): c[f'{g}r{i}']=df(f'{g}r{i}_{name}',lookup(c[g],f[i]),'(_ BitVec 3)')
        t0=tc[6,6]
        for (a,b0),v in reversed(list(tc.items())[:-1]): t0=Ite(And(Eq(c['l'],B(a)),Eq(c['h'],B(b0))),v,t0)
        c['trace']=df('trace_'+name,t0,'(_ BitVec 5)')
        for i in range(4):
            axis=And(Ne(c['r'][i],Z),*(Eq(c['r'][j],Z) for j in range(4) if j!=i))
            ass(Imp(axis,And(Le(c['x'],B(2)),Le(c['y'],B(2)),Le(c['h'],B(3)),Pair(c[f'lr{i}'],c[f'hr{i}'],f[i][0],lookup(sigma,f[i])))))
            ass(Imp(And(axis,c['diag']),Eq(c[f'xr{i}'],c[f'yr{i}'])))
        ass(Imp(And(*(Eq(v,TOP) for v in c['r'])),Lt(B(1),c['l'])))
    for a,c in it.combinations(cells,2):
        equal=[Eq(x,y) for x,y in zip(a['r'],c['r'])]; same=And(*equal)
        if a['t']!=c['t']: ass(Not(same))
        else: ass(Imp(same,And(Eq(a['y'],c['y']),Eq(a['h'],c['h']))))
        for i in range(4):
            fiber=And(*(equal[j] for j in range(4) if j!=i))
            ass(Imp(fiber,Pair(a[f'lr{i}'],a[f'hr{i}'],c[f'lr{i}'],c[f'hr{i}'])))
            ass(Imp(And(fiber,a['diag'],c['diag']),And(Eq(a[f'xr{i}'],c[f'xr{i}']),Eq(a[f'yr{i}'],c[f'yr{i}']))))
            for j in range(4):
                if j!=i: ass(Imp(And(fiber,Eq(a['r'][j],TOP),coarse[j,i]),Eq(a['trace'],c['trace'])))
            ass(Imp(And(fiber,Lt(a['r'][i],c['r'][i])),And(Le(a['x'],Add(c['x'],B(1))),Le(a['y'],Add(c['y'],B(1))))))
            ass(Imp(And(fiber,Lt(c['r'][i],a['r'][i])),And(Le(c['x'],Add(a['x'],B(1))),Le(c['y'],Add(a['y'],B(1))))))
        # Known mixed first orbits: exact rank-sum edges in both directions.
        for j in range(k):
            cond=And(*(sumrank(a['r'][i],r[j][i],c['r'][i]) for i in range(4)))
            ass(Imp(cond,And(*(v for g in ('x','y','px','py') for v in (Le(a[g],Add(c[g],B(1))),Le(c[g],Add(a[g],B(1))))))))
            ass(Imp(And(cond,unit[j]),And(Le(a['px'],Add(c['x'],B(2))),Le(a['py'],Add(c['y'],B(2))),Le(c['px'],Add(a['x'],B(2))),Le(c['py'],Add(a['y'],B(2))))))
    return '\n'.join(lines+['(check-sat)'])+'\n',len(cells)

def main():
    p=argparse.ArgumentParser(description=__doc__); p.add_argument('kind',choices=['axes','cover','singles']); p.add_argument('--timeout',type=int,default=120000); p.add_argument('--dump'); args=p.parse_args(); t=time.monotonic()
    s,n=build(args.kind,args.timeout); print(args.kind,'cells',n,'SMT bytes',len(s),'build',round(time.monotonic()-t,3),flush=True)
    if args.dump: open(args.dump,'w').write(s)
    ans,version=solve(s); print(args.kind,ans,'Z3',version,'seconds',round(time.monotonic()-t,3),flush=True)
    if ans!='unsat': raise SystemExit(1)
if __name__=='__main__': main()
