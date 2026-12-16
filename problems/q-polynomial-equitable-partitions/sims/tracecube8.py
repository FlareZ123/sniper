#!/usr/bin/env python3
"""Exact pair-sum residue arithmetic for the six-primary degree-four residual.

Necessary conditions only. Uses pinned A8/A65 grade-cube builders; all
reported UNSAT results refer to the full generated QF_BV formula.
"""
import argparse, concurrent.futures, itertools as it, json, math, hashlib, time
from strongcube65 import stronger
from gradecube8 import And, Or, Not, Eq, Ne, Imp, Ite, solve

PAIRS=list(it.combinations_with_replacement(range(1,5),2))
DIAG=[PAIRS.index((i,i)) for i in range(1,5)]
MODULI=(53,3,5,7)

def normalized_difference(ab,cd):
    c=tuple(ab.count(i)-cd.count(i) for i in range(1,5))
    g=math.gcd(*c)
    return tuple(x//g for x in c)

def row_minor_certificate():
    """All nonzero minors use only exceptional prime divisors 2,3,5,7."""
    rows=set()
    for a,b in it.combinations(PAIRS,2):
        c=normalized_difference(a,b)[1:]
        if next(x for x in c if x)<0: c=tuple(-x for x in c)
        rows.add(c)
    rows=sorted(rows)
    d1={abs(x) for row in rows for x in row}
    d2={abs(r[i]*s[j]-r[j]*s[i]) for r,s in it.combinations(rows,2)
        for i,j in it.combinations(range(3),2)}
    def det(x,y,z):
        return x[0]*(y[1]*z[2]-y[2]*z[1])-x[1]*(y[0]*z[2]-y[2]*z[0])+x[2]*(y[0]*z[1]-y[1]*z[0])
    d3={abs(det(*t)) for t in it.combinations(rows,3)}
    assert len(rows)==21 and d1==set(range(3)) and d2==set(range(5)) and d3==set(range(8))
    return dict(rows=len(rows),minors=[sorted(d1),sorted(d2),sorted(d3)])

def patterns(p):
    """Exact nonconstant pair-sum equivalence patterns modulo odd prime p.

    Translate first label to 0; multiply by inverse of first nonzero label.
    Canonical color is the index of the first pair with that sum.
    """
    out=set()
    for i in range(1,4):
        for tail in it.product(range(p),repeat=3-i):
            z=(0,)*i+(1,)+tail
            v=tuple((z[a-1]+z[b-1])%p for a,b in PAIRS)
            out.add(tuple(v.index(x) for x in v))
    return out

def pattern_certificate():
    row_minor_certificate()
    tables=[patterns(p) for p in MODULI]
    assert list(map(len,tables))==[83,13,31,51]
    assert len(set.union(*tables))==103
    glob=sorted(x for x in tables[0] if len({x[j] for j in DIAG})==4)
    assert len(glob)==52
    return tables,glob

def compositions(s,k):
    if k==1:
        if s>0:yield (s,)
    else:
        for i in range(1,s-k+2):
            for tail in compositions(s-i,k-1):yield (i,)+tail

def build_tracecube(a,timeout,axes=None,small_energy=True,word=True,symmetry=True):
    assert a in (0,3)
    w=6;d=4;N=1<<w
    # Replace the earlier maximal real-witness relaxation by the exact
    # rational equality-pattern table. Keep every other stronger() gate.
    s,names=stronger(w,d,a,timeout,axes,trace4=False,symmetry=symmetry)
    tables,glob=pattern_certificate()
    ptypes={pat:[i for i,t in enumerate(tables) if pat in t]
            for pat in sorted(set.union(*tables))}
    width=max(4,(2*d+2).bit_length())
    tw=max(4,((d+1)*(d+2)//2).bit_length())
    B=lambda v:f'(_ bv{v} {width})';T=lambda v:f'(_ bv{v} {tw})'
    K=lambda v:f'(_ bv{v} 2)'
    bits=[1<<i for i in range(w)]
    f=lambda p,i:f'f{p}_{i}'
    t=[f't{i}_{j}' for i,j in PAIRS]
    rt=lambda p,j:f'rt{p}_{j}'
    kind=lambda p:f'kind{p}'
    sl=lambda p,m:f'slab{p}_{m}'
    out=[]
    def ass(x):out.append('(assert '+x+')')
    def decl(n,sz):out.append(f'(declare-fun {n} () (_ BitVec {sz}))')
    def define(n,x,sz):out.append(f'(define-fun {n} () (_ BitVec {sz}) {x})')
    def table_row(vs,pat):
        return And(*(Eq(v,T(x)) for v,x in zip(vs,pat)))

    # Exact global pair-sum equality pattern with distinct integer labels.
    ass(Or(*(table_row(t,pat) for pat in glob)))
    # Exact finite overapproximation of local additive residue equalities.
    # kind=0 means an arbitrary actual prime >=11; kind=1,2,3 means 3,5,7.
    for p in range(w):
        decl(kind(p),2)
        for j in range(len(PAIRS)):decl(rt(p,j),tw)
        ass(Or(*(And(Or(*(Eq(kind(p),K(k)) for k in ks)),
                      table_row([rt(p,j) for j in range(len(PAIRS))],pat))
                 for pat,ks in ptypes.items())))
        for i,j in it.combinations(range(1,5),2):
            ass(Eq(Eq(f(p,i),f(p,j)),Eq(rt(p,DIAG[i-1]),rt(p,DIAG[j-1]))))
        for m in range(1,N):
            z=rt(p,len(PAIRS)-1)
            for k,(i,j) in reversed(list(enumerate(PAIRS[:-1]))):
                z=Ite(And(Eq(f'l{m}',B(i)),Eq(f'h{m}',B(j))),rt(p,k),z)
            define(sl(p,m),z,tw)
    for k in (1,2,3):
        for p,q in it.combinations(range(w),2):
            ass(Not(And(Eq(kind(p),K(k)),Eq(kind(q),K(k)))))

    # All trace differences have magnitude < n by nonprincipal energy and
    # m_i>=8 in these two cases. Thus exact trace equality iff congruent
    # modulo every prime. The converse is not merely pair-multiset equality.
    for i,j in it.combinations(range(len(PAIRS)),2):
        ass(Eq(Eq(t[i],t[j]),And(*(Eq(rt(p,i),rt(p,j)) for p in range(w)))))

    # Strengthen the partial Fourier digit lemma: actual sum residues, not
    # only residue multisets. A p-unit trace slab must vary modulo p.
    for p,b in enumerate(bits):
        ass(Or(*(Ne(sl(p,b),sl(p,m)) for m in range(1,N) if m&b and m!=b)))
        for q,c in enumerate(bits):
            if p==q:continue
            edges=[(m,m|c) for m in range(1,N) if m&b and not m&c]
            ass(Imp(And(*(Eq(sl(p,m),sl(p,k)) for m,k in edges)),
                    And(*(Eq(f'trace{m}',f'trace{k}') for m,k in edges))))

    if word:
        # Removing a primary coordinate costs at most one extra projected
        # first-frequency letter, even on a sheet with no first axis.
        for b in bits:
            for m in range(1,N):
                if m&b:continue
                k=m|b
                for g in 'xy':
                    ass(f'(bvule {g}{m} (bvadd {g}{k} {B(1)}))')

    if small_energy:
        # A mask of cardinality s has orbit size >= product of the s
        # smallest (odd prime minus 1) values. Count grade multiplicities
        # from BOTH entries of each nonprincipal Fourier block.
        weights=[1]
        for x in (2,4,6,10,12,16):weights.append(weights[-1]*x)
        total=2*sum(weights[m.bit_count()] for m in range(1,N))
        mw=total.bit_length();M=lambda v:f'(_ bv{v} {mw})'
        def add(xs):
            if len(xs)==1:return xs[0]
            k=len(xs)//2
            return f'(bvadd {add(xs[:k])} {add(xs[k:])})'
        for i in range(1,5):
            terms=[Ite(Eq(f'{g}{m}',B(i)),M(weights[m.bit_count()]),M(0))
                   for m in range(1,N) for g in ('l','h')]
            define(f'multLB{i}',add(terms),mw)
        def ge(i,L):
            if L<=(50 if i<=2 else 8):return 'true'
            if L>total:return 'false'
            return f'(bvuge multLB{i} {M(L)})'
        # Omit an exceptional set S of small primes from the congruence
        # intersection. If |reduced trace difference|<n/product(S), the
        # remaining congruences still force equality. Allocate the Cauchy
        # reciprocal budget by positive integer eighths; no approximation
        # or floating arithmetic.
        for i,j in it.combinations(range(len(PAIRS)),2):
            c=normalized_difference(PAIRS[i],PAIRS[j])
            active=[(k+1,x*x) for k,x in enumerate(c) if x]
            for size in (1,2,3):
                for ks in it.combinations((1,2,3),size):
                    Q=math.prod(MODULI[k] for k in ks)
                    cert=Or(*(And(*(ge(k,(8*v*Q*Q+b-1)//b)
                                    for (k,v),b in zip(active,alloc)))
                              for alloc in compositions(8,len(active))))
                    same=And(*(Imp(Not(Or(*(Eq(kind(p),K(k)) for k in ks))),
                                   Eq(rt(p,i),rt(p,j))) for p in range(w)))
                    ass(Imp(And(cert,same),Eq(t[i],t[j])))

    assert s.endswith('(check-sat)\n')
    return s[:-len('(check-sat)\n')]+'\n'.join(out)+'\n(check-sat)\n',names

def solve_case(args):
    a,axes,timeout,small_energy,word,symmetry=args
    start=time.monotonic()
    s,names=build_tracecube(a,timeout,axes,small_energy,word,symmetry)
    built=time.monotonic()
    ans=solve(s).strip()
    row=dict(w=6,d=4,absent=a,axes=axes,small_energy=small_energy,
             word=word,symmetry=symmetry,result=ans,bytes=len(s),
             sha256=hashlib.sha256(s.encode()).hexdigest(),
             build_seconds=round(built-start,3),seconds=round(time.monotonic()-start,3))
    if ans=='sat':
        extra=[f'kind{i}' for i in range(6)]+[f'rt{i}_{j}' for i in range(6) for j in range(10)]
        row['model']=solve(s+'(get-value ('+' '.join(names+extra)+'))\n')
    return row

def shapes(a):
    w=6-a
    return ['M'*m+'L'*l+'R'*r for m in range(w+1)
            for r in range((w-m)//2+1) for l in [w-m-r]
            if not (a==0 and m==0)]

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--absent',type=int,nargs='+',choices=(0,3),default=[0,3])
    p.add_argument('--axes')
    p.add_argument('--split-axes',action='store_true')
    p.add_argument('--timeout',type=int,default=300000)
    p.add_argument('--workers',type=int,default=1)
    p.add_argument('--no-small-energy',action='store_true')
    p.add_argument('--no-word',action='store_true')
    p.add_argument('--no-symmetry',action='store_true')
    p.add_argument('--patterns-only',action='store_true')
    z=p.parse_args()
    if z.patterns_only:
        tables,glob=pattern_certificate()
        print(json.dumps(dict(**row_minor_certificate(),local_counts=list(map(len,tables)),
                              union=len(set.union(*tables)),global_count=len(glob)),sort_keys=True))
        return
    cases=[(a,ax,z.timeout,not z.no_small_energy,not z.no_word,not z.no_symmetry)
           for a in z.absent for ax in (shapes(a) if z.split_axes else [z.axes])]
    with concurrent.futures.ProcessPoolExecutor(max_workers=z.workers) as e:
        for fut in concurrent.futures.as_completed([e.submit(solve_case,x) for x in cases]):
            print(json.dumps(fut.result(),sort_keys=True),flush=True)

if __name__=='__main__':main()
