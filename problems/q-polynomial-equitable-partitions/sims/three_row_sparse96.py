#!/usr/bin/env python3
"""Sparse three retained p-order rows; exact necessary grade model with fusion gate.
No external Python packages. Uses system libz3 through ctypes.
"""
import argparse,ctypes,ctypes.util,time,hashlib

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

def build(k,d,timeout=60000):
    M=1<<k;N=3*M;cells=range(1,N);W=max(4,(2*d+2).bit_length())
    B=lambda i:f'(_ bv{i} {W})';Le=lambda x,y:f'(bvule {x} {y})';Add=lambda x,y:f'(bvadd {x} {y})'
    sort=f'(_ BitVec {W})'
    lines=['(set-logic QF_BV)',f'(set-option :timeout {timeout})','(set-option :produce-models true)']
    def decl(n):lines.append(f'(declare-fun {n} () {sort})');return n
    def df(n,e,s=sort):lines.append(f'(define-fun {n} () {s} {e})');return n
    def ass(x):lines.append('(assert '+x+')')
    L={};H={};F={};S={}
    for m in cells:
        l=decl(f'l{m}');h=decl(f'h{m}');L[m]=l;H[m]=h
        ass(And(Le(B(1),l),Le(l,h),Le(h,B(d)),Le(h,Add(l,B(1)))))
        F[m]=df(f'first{m}',Eq(l,B(1)),'Bool');S[m]=df(f'scalar{m}',Eq(l,h),'Bool')
    L[0]=B(0);H[0]=B(1) # projector gate: sigma=theta
    for q in range(k):
        m=1<<q;ass(And(Eq(L[m],B(1)),Eq(H[m],B(2))))
    ass(And(Le(L[M],B(2)),Eq(H[M],Add(L[M],B(1))),Eq(L[2*M],B(2)),Eq(H[2*M],B(3))))
    ass(Not(F[N-1]));ass(Or(*(Eq(H[m],B(d)) for m in cells)))
    ass(Or(*(F[m] for m in range(2*M+1,N))))
    # High-rank full first orbit impossible; two members would fill W2 of unit axis.
    for m in cells:
        r,b=divmod(m,M)
        for s in range(1,r+1):ass(Imp(And(F[m],Eq(L[s*M],B(2))),Eq(H[m],B(2))))
    # Explicit first-cover and rank-lowering inequalities.
    for A in range(1,M-1):
        u=2*M+A
        for m in cells:
            r,b=divmod(m,M);outside=(b&~A).bit_count()
            if 2+outside<d:ass(Imp(F[u],Le(L[m],B(2+outside))))
            if r==2 and A&b==A and 1+outside<d:ass(Imp(F[u],Le(L[m],B(1+outside))))
    for m in range(1,M):
        if m.bit_count()<d:ass(Le(L[m],B(m.bit_count())))
    for r in range(1,3):
        for b in range(1,M):
            for s in range(r):ass(Le(L[s*M+b],Add(L[r*M+b],B(1))))
    # Only self-sums and axis-involving product inequalities are needed.
    # Omitted product inequalities only weaken the necessary conditions.
    for x in cells:
        r,b=divmod(x,M)
        for y in range(x,N):
            s,c=divmod(y,M);rows=range(r+1) if r==s else [max(r,s)]
            for t in rows:
                for u in masktargets(b,c):
                    v=t*M+u
                    if not v or v==x or v==y:continue
                    if not (x==y or b.bit_count()+bool(r)<=1 or c.bit_count()+bool(s)<=1):continue
                    ass(And(Le(L[v],Add(L[x],L[y])),Le(H[v],Add(H[x],L[y])),Le(H[v],Add(L[x],H[y]))))
    # Canonical residue partitions: principal and eta coincide at every prime.
    fs=[];rl=[];rh=[]
    for i in range(k+1):
        f=[decl(f'f{i}_{j}') for j in range(d+1)];fs.append(f);ass(Eq(f[0],B(0)));ass(Eq(f[2],B(0)))
        for j in range(1,d+1):
            ass(Le(f[j],B(j)))
            for b in range(j):ass(Imp(Eq(f[j],B(b)),Eq(f[b],B(b))))
        def lookup(g):
            out=f[d]
            for j in range(d-1,-1,-1):out=Ite(Eq(g,B(j)),f[j],out)
            return out
        rr={0:f[0]};ss={0:f[1]}
        for m in cells:rr[m]=df(f'rl{i}_{m}',lookup(L[m]));ss[m]=df(f'rh{i}_{m}',lookup(H[m]))
        rl.append(rr);rh.append(ss)
        if i==0:
            for r in range(2):
                for b in range(M):
                    x=r*M+b;y=x+M;ass(Pair(rr[x],ss[x],rr[y],ss[y]))
        else:
            bit=1<<(i-1)
            for x in range(N):
                if x%M&bit:continue
                y=x|bit;ass(Pair(rr[x],ss[x],rr[y],ss[y]))
    ass(Eq(fs[0][1],B(1)))
    for t in range(3,d+1):ass(Eq(fs[0][t],fs[0][t-2]))
    # Sort thin residue partitions other than distinguished unattached q=k-1.
    # Relabeling these k-1 primes preserves the necessary-condition system.
    def lex(a,b):
        return Or(*(And(*(Eq(a[j],b[j]) for j in range(1,t)),f'(bvult {a[t]} {b[t]})') for t in range(1,d+1)),And(*(Eq(a[j],b[j]) for j in range(1,d+1))))
    for i in range(1,k-1):ass(lex(fs[i],fs[i+1]))
    for i in range(1,k+1):
        f=fs[i];ass(Not(And(Ne(f[1],f[2]),*(Eq(f[t],f[t-2]) for t in range(3,d+1)))))
        bit=1<<(i-1)
        for t in range(3,d+1):
            A=And(*(Eq(f[j],f[1]) for j in range(2,t)),Ne(f[t],f[1]))
            S0=And(Ne(f[1],f[2]),*(Eq(f[j],f[j-2]) for j in range(3,t)),Ne(f[t],f[t-2]))
            for x in cells:
                if x%M&bit:continue
                y=x|bit
                ass(Imp(A,Eq(Le(B(t),H[x]),Le(B(t),H[y]))))
                ass(Imp(S0,Eq(Le(B(t-1),L[x]),Le(B(t-1),L[y]))))
    # No greatest nonprincipal residue partition.
    for i in range(k+1):
        ass(Or(*(And(Eq(fs[j][u],fs[j][v]),Ne(fs[i][u],fs[i][v])) for j in range(k+1) if j!=i for u in range(1,d+1) for v in range(u+1,d+1))))
    # Missing-primary unit trace digit variation / exact independence.
    pcolor={m:df(f'pc{m}',Ite(Ne(L[m],H[m]),B(0),Ite(Eq(rl[0][m],fs[0][1]),B(1),B(2)))) for m in range(2*M,N)}
    ass(Or(*(Ne(pcolor[2*M],pcolor[m]) for m in range(2*M+1,N))))
    for q in range(k):
        bit=1<<q;pairs=[(m,m|bit) for m in range(2*M,N) if not m%M&bit]
        cond=And(*(Eq(pcolor[x],pcolor[y]) for x,y in pairs))
        ass(Imp(cond,And(*(And(Eq(L[x],L[y]),Eq(H[x],H[y])) for x,y in pairs))))
    # Some thin prime does not divide the common nonzero p-axis contrast.
    # By symmetry designate the last thin prime. Both exact transfer tests
    # must fail there. Every p-unit first orbit is retained.
    bit=1<<(k-1)
    def M2(x):return And(Eq(L[x],B(2)),Eq(H[x],B(3)))
    for a in range(M):
        if a&bit:continue
        x=2*M+a;y=x|bit
        ass(Not(And(F[y],M2(x)))) # strip-M2
        # Separated reverse two-product: y must not be a target of two p-unit first masks.
        for b in range(1,M):
            for c in range(b,M):
                if (b^c)&~(a|bit) or (a|bit)&~(b|c):continue
                ass(Not(And(Ne(fs[k][1],fs[k][2]),F[x],M2(y),F[2*M+b],F[2*M+c])))
    names=[L[m] for m in cells]+[H[m] for m in cells]+[x for f in fs for x in f]
    lines.append('(check-sat)')
    return '\n'.join(lines)+'\n',names

def main():
    p=argparse.ArgumentParser();p.add_argument('k',type=int);p.add_argument('d',type=int);p.add_argument('--timeout',type=int,default=60000);p.add_argument('--dump');args=p.parse_args();t=time.time();s,names=build(args.k,args.d,args.timeout);print('SMT bytes',len(s),'sha256',hashlib.sha256(s.encode()).hexdigest(),'build',round(time.time()-t,3),flush=True)
    if args.dump:open(args.dump,'w').write(s)
    out=solve(s);print(out.strip(),'elapsed',round(time.time()-t,3),flush=True)
    if out.strip()=='sat':print(solve(s+'(get-value ('+' '.join(names)+'))\n'),flush=True)
if __name__=='__main__':main()
