#!/usr/bin/env python3
"""Mixed-prime Fourier-digit and exact trace-residue necessary conditions.

Every UNSAT row excludes the stated symbolic squarefree case (prime sizes
unrestricted), conditional on the cited analytic bridges. SAT/UNKNOWN does
not prove a graph exists. Imported base hashes are checked by the CI workflow.
"""
import argparse, itertools as it, math, hashlib, json, time, fractions
import sixcube65, solecube65, strongcube65, gradecube_extrema8 as ex
from gradecube8 import And, Or, Not, Eq, Ne, Imp, Ite, Pair, solve
from tracecube8 import PAIRS, DIAG, MODULI, pattern_certificate, normalized_difference, compositions

# Preserve all analytic augmentations while replacing only the word-metric
# encoder; original pinned gradecube8.py stays unchanged.
sixcube65.build=ex.build
solecube65.build=ex.build

def primes(k,lower=3):
    out=[]
    p=lower
    while len(out)<k:
        if p>=2 and all(p%d for d in range(2,math.isqrt(p)+1)):out.append(p)
        p+=1
    return out

def build(w,d,a,common,timeout,axes=None,exact4=True,energy=True,mixed=True):
    assert 2<=w and 0<=a<w and d>=4
    if common:
        s,names=sixcube65.augmented(w,d,a,True,timeout,axes)
    else:
        s,names=strongcube65.stronger(w,d,a,timeout,axes,trace4=not exact4)
    N=1<<w; bits=[1<<i for i in range(w)]; absentmask=(1<<a)-1
    width=max(4,(2*d+2).bit_length())
    tw=max(4,((d+1)*(d+2)//2).bit_length())
    B=lambda v:f'(_ bv{v} {width})'; T=lambda v:f'(_ bv{v} {tw})'; K=lambda v:f'(_ bv{v} 2)'
    L=lambda m:f'x{m}' if common else f'l{m}'
    H=lambda m:f'h{m}'
    f=lambda p,i:f'f{p}_{i}'
    tr=lambda m:f'trace{m}'
    kind=lambda p:f'kind{p}'
    rt=lambda p,j:f'rt{p}_{j}'
    sl=lambda p,m:f'slab{p}_{m}'
    F=lambda m:f'first{m}'
    out=[];extra=[]
    def ass(x):out.append('(assert '+x+')')
    def decl(n,sz):out.append(f'(declare-fun {n} () (_ BitVec {sz}))');extra.append(n)
    def define(n,x,sz):out.append(f'(define-fun {n} () (_ BitVec {sz}) {x})')
    def boolean(n,x):out.append(f'(define-fun {n} () Bool {x})');return n
    def table_row(vs,pat):return And(*(Eq(v,T(x)) for v,x in zip(vs,pat)))
    # These descriptors are only lower bounds on actual numerical primes.
    # At most one each of 3, 5, 7; generic primes are distinct >=11.
    for p in range(w):decl(kind(p),2)
    for k in (1,2,3):
        for p,q in it.combinations(range(w),2):
            ass(Not(And(Eq(kind(p),K(k)),Eq(kind(q),K(k)))))
    use4=exact4 and d==4
    if use4:
        tables,glob=pattern_certificate()
        ptypes={pat:[i for i,t in enumerate(tables) if pat in t]
                for pat in sorted(set.union(*tables))}
        t=[f't{i}_{j}' for i,j in PAIRS]
        if common:
            for i,j in PAIRS:
                if j>i+1:decl(f't{i}_{j}',tw)
        ass(Or(*(table_row(t,pat) for pat in glob)))
        for p in range(w):
            for j in range(len(PAIRS)):decl(rt(p,j),tw)
            ass(Or(*(And(Or(*(Eq(kind(p),K(k)) for k in ks)),
                         table_row([rt(p,j) for j in range(len(PAIRS))],pat))
                     for pat,ks in ptypes.items())))
            for i,j in it.combinations(range(1,5),2):
                ass(Eq(Eq(f(p,i),f(p,j)),Eq(rt(p,DIAG[i-1]),rt(p,DIAG[j-1]))))
            for m in range(1,N):
                z=rt(p,len(PAIRS)-1)
                for k,(i,j) in reversed(list(enumerate(PAIRS[:-1]))):
                    z=Ite(And(Eq(L(m),B(i)),Eq(H(m),B(j))),rt(p,k),z)
                define(sl(p,m),z,tw)
        # Equality of actual traces always implies local sum equality.
        # The converse uses the exact normalized energy gate below.
        for i,j in it.combinations(range(len(PAIRS)),2):
            same=And(*(Eq(rt(p,i),rt(p,j)) for p in range(w)))
            ass(Imp(Eq(t[i],t[j]),same))
        # Nonconstant local trace residues on every primary slab.
        for p,b in enumerate(bits):
            ass(Or(*(Ne(sl(p,b),sl(p,m)) for m in range(1,N) if m&b and m!=b)))
    def eqmod(p,m,k):
        if use4:return Eq(sl(p,m),sl(p,k))
        return Pair(f'rl{p}_{m}',f'rh{p}_{m}',f'rl{p}_{k}',f'rh{p}_{k}')

    # One-step cost to delete an active coordinate, even without a first axis.
    for b in bits:
        for m in range(1,N):
            if m&b:continue
            for g in ('x' if common else 'xy'):
                ass(f'(bvule {g}{m} (bvadd {g}{m|b} {B(1)}))')

    # Product-of-primes digit threshold. For a subset of constant modular
    # tests use the exact smallest possible distinct generic primes. Stop
    # once every subset of that cardinality already exceeds the bound.
    odd=primes(w);generic=primes(w,11)
    def threshold(indices,tests,bound):
        clauses=[]
        for k in range(1,len(indices)+1):
            universal=math.prod(odd[:k])>bound
            for A in it.combinations(indices,k):
                con=And(*(tests[p] for p in A))
                if universal:
                    clauses.append(con);continue
                allowed=[]
                for ks in it.product(range(4),repeat=k):
                    nonzero=[x for x in ks if x]
                    if len(nonzero)!=len(set(nonzero)):continue
                    prod=math.prod(generic[:ks.count(0)])*math.prod(MODULI[x] for x in nonzero)
                    if prod>bound:
                        allowed.append(And(*(Eq(kind(p),K(x)) for p,x in zip(A,ks))))
                if allowed:clauses.append(And(con,Or(*allowed)))
            if universal:break
        return Or(*clauses)

    if mixed:
        # Every q-edge in the S-unit slab: simultaneous constancy modulo a
        # product of active primes >2^|S| forces exact trace constancy.
        for q,b in enumerate(bits):
            for S in range(1,N):
                if S&b:continue
                inds=[p for p,c in enumerate(bits) if S&c]
                edges=[(m,m|b) for m in range(1,N) if m&S==S and not m&b]
                # For singleton slabs this includes the stronger exact
                # additive residue version, not just unordered multisets.
                tests={p:boolean(f'modconst{p}_{S}_{q}',
                            And(*(eqmod(p,m,k) for m,k in edges))) for p in inds}
                actual=And(*(Eq(tr(m),tr(k)) for m,k in edges))
                ass(Imp(threshold(inds,tests,1<<len(inds)),actual))
                if common and q>=a:
                    # For a present mixed axis, both min and full grade
                    # shift by <=1 and scalar/mixed pairs are consecutive;
                    # distinct allowed pairs with that bound have distinct sums.
                    for m,k in edges:
                        ass(Imp(Eq(tr(m),tr(k)),And(Eq(L(m),L(k)),Eq(H(m),H(k)))))
        # Nonconstant higher-order slab if it contains a maximal first mask
        # with pair (1,2), or any first mask under common support/absent S.
        for S in range(1,N-1):
            inds=[p for p,c in enumerate(bits) if S&c]
            slab=[m for m in range(1,N) if m&S==S]
            if common or S&absentmask:
                antecedent=Or(*(F(m) for m in slab))
            else:
                antecedent=Or(*(And(F(m),Eq(H(m),B(2)),
                                    *(Not(F(k)) for k in slab if k!=m and k&m==m))
                                for m in slab if m!=N-1))
            same=And(*(Eq(tr(S),tr(m)) for m in slab if m!=S))
            ass(Imp(antecedent,Not(same)))
            tests={p:boolean(f'slabconst{p}_{S}',
                        And(*(eqmod(p,S,m) for m in slab if m!=S))) for p in inds}
            ass(Imp(antecedent,Not(threshold(inds,tests,1<<len(inds)))))

    if use4 and energy:
        # Every nonprincipal grade has multiplicity >=2. Grades 1,2
        # cover all primary axes; grade 3 is either absent-axis or nonaxis.
        # Grade 4 occurs at a nonaxis orbit. Weight both entries of each block.
        weights=[1]
        for p in odd:weights.append(weights[-1]*(p-1))
        total=2*sum(weights[m.bit_count()] for m in range(1,N))
        mw=total.bit_length(); M=lambda v:f'(_ bv{v} {mw})'
        static={1:sum(p-1 for p in odd),2:sum(p-1 for p in odd),
                3:8 if a==0 else sum(p-1 for p in odd[:a]),4:8}
        def add(xs):
            if len(xs)==1:return xs[0]
            k=len(xs)//2
            return f'(bvadd {add(xs[:k])} {add(xs[k:])})'
        for i in range(1,5):
            terms=[Ite(Eq(g(m),B(i)),M(weights[m.bit_count()]),M(0))
                   for m in range(1,N) for g in (L,H)]
            define(f'multLB{i}',add(terms),mw)
        def ge(i,L):
            if L<=static[i]:return 'true'
            if L>total:return 'false'
            return f'(bvuge multLB{i} {M(L)})'
        for i,j in it.combinations(range(len(PAIRS)),2):
            c=normalized_difference(PAIRS[i],PAIRS[j])
            active=[(k+1,x*x) for k,x in enumerate(c) if x]
            for size in (0,1,2,3):
                for ks in it.combinations((1,2,3),size):
                    Q=math.prod(MODULI[k] for k in ks)
                    if sum(fractions.Fraction(v*Q*Q,static[k]) for k,v in active)<=1:
                        cert='true'
                    else:
                        cert=Or(*(And(*(ge(k,(8*v*Q*Q+b-1)//b)
                                        for (k,v),b in zip(active,alloc)))
                                  for alloc in compositions(8,len(active))))
                    same=And(*(Imp(Not(Or(*(Eq(kind(p),K(k)) for k in ks))),
                                   Eq(rt(p,i),rt(p,j))) for p in range(w)))
                    ass(Imp(And(cert,same),Eq(t[i],t[j])))

    assert s.endswith('(check-sat)\n')
    return s[:-len('(check-sat)\n')]+'\n'.join(out)+'\n(check-sat)\n',names+extra

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--w',type=int,default=7)
    p.add_argument('--d',type=int,required=True)
    p.add_argument('--absent',type=int,required=True)
    p.add_argument('--common',action='store_true')
    p.add_argument('--axes')
    p.add_argument('--timeout',type=int,default=240000)
    p.add_argument('--no-mixed',action='store_true')
    p.add_argument('--no-energy',action='store_true')
    p.add_argument('--no-exact4',action='store_true')
    p.add_argument('--dump')
    p.add_argument('--model',action='store_true')
    z=p.parse_args()
    start=time.monotonic()
    s,names=build(z.w,z.d,z.absent,z.common,z.timeout,z.axes,
                  not z.no_exact4,not z.no_energy,not z.no_mixed)
    built=time.monotonic()
    if z.dump:
        with open(z.dump,'w') as f:f.write(s)
    ans=solve(s).strip()
    row=dict(w=z.w,d=z.d,absent=z.absent,common=z.common,axes=z.axes,
             exact4=not z.no_exact4,energy=not z.no_energy,mixed=not z.no_mixed,
             result=ans,bytes=len(s),sha256=hashlib.sha256(s.encode()).hexdigest(),
             build_seconds=round(built-start,3),seconds=round(time.monotonic()-start,3))
    if ans=='sat' and z.model:
        row['model']=solve(s+'(get-value ('+' '.join(names)+'))\n')
    print(json.dumps(row,sort_keys=True),flush=True)

if __name__=='__main__':main()
