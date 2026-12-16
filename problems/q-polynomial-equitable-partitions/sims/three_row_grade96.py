#!/usr/bin/env python3
"""Three-row grade witness relaxation for one repeated odd primary.

Rows 0,1,2 mean zero, an arbitrary intermediate order, and unit order,
NOT exponents 0,1,2. A maximum-grade witness can always be retained.
Run: python3 three_row_grade96.py K D --timeout 120000
K thin primes; d is the maximum nonprincipal grade. All other axes present,
common sheet support, fully alternating missing primary. See proof dossier.
"""
import argparse,itertools,time
from repeated_grade96 import solve,And,Or,Not,Imp,Eq,Ne,Ite,Pair,masktargets

def build(k,d,timeout=60000):
    M=1<<k;N=3*M;cells=range(1,N);W=max(4,(2*d+2).bit_length())
    B=lambda i:f'(_ bv{i} {W})';Le=lambda x,y:f'(bvule {x} {y})';Add=lambda x,y:f'(bvadd {x} {y})'
    sort=f'(_ BitVec {W})'
    lines=['(set-logic QF_BV)',f'(set-option :timeout {timeout})','(set-option :produce-models true)']
    def decl(n):lines.append(f'(declare-fun {n} () {sort})');return n
    def df(n,e,s=sort):lines.append(f'(define-fun {n} () {s} {e})');return n
    def ass(x):lines.append('(assert '+x+')')
    L={};H={};F={}
    for m in cells:
        l=decl(f'l{m}');h=decl(f'h{m}');L[m]=l;H[m]=h
        ass(And(Le(B(1),l),Le(l,h),Le(h,B(d)),Le(h,Add(l,B(1)))))
        F[m]=df(f'first{m}',Eq(l,B(1)),'Bool')
    sig=decl('sigma');ass(Or(Eq(sig,B(1)),Eq(sig,B(2))))
    L[0]=B(0);H[0]=sig
    # Axis grades and a retained witness of the maximum grade.
    for q in range(k):
        m=1<<q;ass(And(Eq(L[m],B(1)),Eq(H[m],B(2))))
    ass(And(Le(L[M],B(2)),Eq(H[M],Add(L[M],B(1))),Eq(L[2*M],B(2)),Eq(H[2*M],B(3))))
    ass(Not(F[N-1]));ass(Or(*(Eq(H[m],B(d)) for m in cells)))
    ass(Or(*(F[m] for m in range(2*M+1,N))))
    # Two members of a unit first orbit cover all p ranks and any subset
    # of its thin mask. Remaining coordinates use thin axis first letters.
    for A in range(1,M-1):
        u=2*M+A
        for m in cells:
            r,b=divmod(m,M);outside=(b&~A).bit_count()
            ass(Imp(F[u],Le(L[m],B(2+outside))))
            if r==2 and A&b==A:ass(Imp(F[u],Le(L[m],B(1+outside))))
    for m in range(1,M):ass(Le(L[m],B(m.bit_count())))
    for m in cells:
        r,b=divmod(m,M)
        for s in range(1,r+1):ass(Imp(And(F[m],Eq(L[s*M],B(2))),Eq(H[m],B(2))))
    # Product inequalities on retained ranks. Equal ranks can add to any
    # rank not exceeding that rank; unequal ranks add to the larger one.
    for x in cells:
        r,b=divmod(x,M)
        for y in range(x,N):
            s,c=divmod(y,M);rows=range(r+1) if r==s else [max(r,s)]
            for t in rows:
                for u in masktargets(b,c):
                    v=t*M+u
                    if v:ass(And(Le(L[v],Add(L[x],L[y])),Le(H[v],Add(H[x],L[y])),Le(H[v],Add(L[x],H[y]))))
    # Lowering the primary order costs at most one first letter, by
    # cancelling or splitting a maximum-order letter of a shortest word.
    for r in range(1,3):
        for b in range(1,M):
            for s in range(r):ass(Le(L[s*M+b],Add(L[r*M+b],B(1))))
    # Canonical residue partitions and coordinate-switch equalities.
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
            for r in range(2):
                for b in range(M):
                    x=r*M+b;y=x+M;ass(Pair(rr[x],ss[x],rr[y],ss[y]))
        else:
            bit=1<<(i-1)
            for x in range(N):
                if x%M&bit:continue
                y=x|bit;ass(Pair(rr[x],ss[x],rr[y],ss[y]))
    # Missing primary alternates, every present prime has a first departure
    # or first nonalternation, and its corresponding ordered cut is fixed.
    ass(Ne(fs[0][1],fs[0][2]))
    for t in range(3,d+1):ass(Eq(fs[0][t],fs[0][t-2]))
    for i in range(1,k+1):
        f=fs[i];ass(Not(And(Ne(f[1],f[2]),*(Eq(f[t],f[t-2]) for t in range(3,d+1)))))
        bit=1<<(i-1)
        for t in range(3,d+1):
            A=And(*(Eq(f[j],f[1]) for j in range(2,t)),Ne(f[t],f[1]))
            S=And(Ne(f[1],f[2]),*(Eq(f[j],f[j-2]) for j in range(3,t)),Ne(f[t],f[t-2]))
            for x in cells:
                if x%M&bit:continue
                y=x|bit
                ass(Imp(A,Eq(Le(B(t),H[x]),Le(B(t),H[y]))))
                ass(Imp(S,Eq(Le(B(t-1),L[x]),Le(B(t-1),L[y]))))
    # No greatest residue partition, independently of retained rows.
    for i in range(k+1):
        ass(Or(*(And(Eq(fs[j][u],fs[j][v]),Ne(fs[i][u],fs[i][v])) for j in range(k+1) if j!=i for u in range(1,d+1) for v in range(u+1,d+1))))
    # Only the missing p-unit slab digit implications are used. Three
    # p trace residues (odd scalar, even scalar, mixed) are distinct.
    # With one q-axis step, equal traces force identical grade states.
    def color(m):
        return Ite(Ne(L[m],H[m]),B(0),Ite(Eq(fsel(m),fs[0][1]),B(1),B(2)))
    def fsel(m):return rl[0][m]
    pcolor={m:df(f'pc{m}',color(m)) for m in range(2*M,N)}
    ass(Or(*(Ne(pcolor[2*M],pcolor[m]) for m in range(2*M+1,N))))
    for q in range(k):
        bit=1<<q;pairs=[(m,m|bit) for m in range(2*M,N) if not m%M&bit]
        cond=And(*(Eq(pcolor[x],pcolor[y]) for x,y in pairs))
        ass(Imp(cond,And(*(And(Eq(L[x],L[y]),Eq(H[x],H[y])) for x,y in pairs))))
    names=[sig]+[L[m] for m in cells]+[H[m] for m in cells]+[x for f in fs for x in f]
    lines.append('(check-sat)')
    return '\n'.join(lines)+'\n',names

def main():
    p=argparse.ArgumentParser();p.add_argument('k',type=int);p.add_argument('d',type=int);p.add_argument('--timeout',type=int,default=60000);p.add_argument('--dump');args=p.parse_args();t=time.time();s,names=build(args.k,args.d,args.timeout);print('SMT bytes',len(s),'build',round(time.time()-t,3),flush=True)
    if args.dump:open(args.dump,'w').write(s)
    out=solve(s);print(out.strip(),'elapsed',round(time.time()-t,3),flush=True)
    if out.strip()=='sat':print(solve(s+'(get-value ('+' '.join(names)+'))\n'),flush=True)
if __name__=='__main__':main()
