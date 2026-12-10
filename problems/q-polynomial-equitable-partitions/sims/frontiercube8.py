#!/usr/bin/env python3
"""Compact squarefree grade frontier, with finite modular trace witnesses.

All constraints are necessary, not a sufficient graph model. Imports the
analytic A65 gates while replacing only the base product/word block by the
all-grade interval version. Actual primes have no numerical upper bound.
"""
import argparse, concurrent.futures, itertools as it, json, math, hashlib, time
from fractions import Fraction
import intervalcube8
import sixcube65, solecube65
from strongcube65 import stronger
from gradecube8 import And, Or, Eq, Ne, Not, Imp, Ite, Pair, solve
from tracecube8 import pattern_certificate, compositions, MODULI

sixcube65.build=intervalcube8.build
solecube65.build=intervalcube8.build

def primes(w):
    out=[]
    k=3
    while len(out)<w:
        if all(k%p for p in range(2,math.isqrt(k)+1)):out.append(k)
        k+=2
    return out

def difference(a,b,d):
    v=[a.count(i)-b.count(i) for i in range(1,d+1)]
    g=math.gcd(*v)
    return tuple(x//g for x in v)

def build_frontier(w,d,a,common,timeout,axes=None,arithmetic='auto',rectangles=False,symmetry=True,small_energy=True):
    assert w>=3 and d>=4 and 0<=a<w
    if arithmetic=='auto':arithmetic='table' if d==4 else 'witness' if d<=6 else 'abstract'
    assert arithmetic in ('table','witness','abstract')
    assert arithmetic!='table' or d==4
    assert not rectangles or arithmetic=='witness'
    if common:
        s,names=sixcube65.augmented(w,d,a,True,timeout,axes)
    else:
        s,names=stronger(w,d,a,timeout,axes,trace4=False,symmetry=symmetry)
    N=1<<w
    bits=[1<<i for i in range(w)]
    width=max(4,(2*d+2).bit_length());tw=max(4,((d+1)*(d+2)//2).bit_length())
    B=lambda v:f'(_ bv{v} {width})';T=lambda v:f'(_ bv{v} {tw})'
    f=lambda p,i:f'f{p}_{i}'
    l=lambda m:f'x{m}' if common else f'l{m}'
    h=lambda m:f'h{m}'
    pairs=[(i,j) for i in range(1,d+1) for j in range(i,d+1) if not common or j<=i+1]
    t=lambda ab:f't{ab[0]}_{ab[1]}'
    out=[]
    def ass(x):out.append('(assert '+x+')')
    def decl(n,sz):out.append(f'(declare-fun {n} () (_ BitVec {sz}))');return n
    def define(n,x,sz):out.append(f'(define-fun {n} () (_ BitVec {sz}) {x})');return n
    def add(x,y):return f'(bvadd {x} {y})'
    def le(x,y):return f'(bvule {x} {y})'
    def choose(m,vals):
        z=vals[pairs[-1]]
        for i,j in reversed(pairs[:-1]):
            z=Ite(And(Eq(l(m),B(i)),Eq(h(m),B(j))),vals[i,j],z)
        return z

    # These two necessary arithmetic restrictions also hold for common support.
    ass(Or(*(Ne(f(p,2),f(p,3)) if p<a else Ne(f(p,1),f(p,2)) for p in range(w))))
    for p in range(w):
        ass(Or(*(And(Eq(f(q,i),f(q,j)),Ne(f(p,i),f(p,j))) for q in range(w) if q!=p for i,j in it.combinations(range(1,d+1),2))))
    if common and symmetry:
        for p in range(w-1):
            q=p+1
            if q==a:continue
            def cat(xs):return '(concat '+' '.join(xs)+')'
            dp,dq=(cat([f(k,i) for i in range(1,d+1)]) for k in (p,q))
            ass(le(dp,dq))
            swaps=[m for m in range(1,N) if bool(m&bits[p])!=bool(m&bits[q])]
            v=cat([f'{g}{m}' for m in swaps for g in 'xh'])
            u=cat([f'{g}{m^bits[p]^bits[q]}' for m in swaps for g in 'xh'])
            ass(Imp(Eq(dp,dq),le(v,u)))

    rt={};global_numeric=None;mods={}
    if arithmetic=='table':
        allpairs=list(it.combinations_with_replacement(range(1,5),2))
        tables,glob=pattern_certificate()
        K=lambda v:f'(_ bv{v} 2)'
        def table_row(vs,pat):return And(*(Eq(v,T(x)) for v,x in zip(vs,pat)))
        idx=[allpairs.index(ab) for ab in pairs]
        ass(Or(*(table_row([t(ab) for ab in pairs],[pat[j] for j in idx]) for pat in glob)))
        ptypes={pat:[i for i,tab in enumerate(tables) if pat in tab] for pat in sorted(set.union(*tables))}
        for p in range(w):
            kind=decl(f'kind{p}',2)
            v=[decl(f'rt{p}_{j}',tw) for j in range(len(allpairs))]
            ass(Or(*(And(Or(*(Eq(kind,K(k)) for k in ks)),table_row(v,pat)) for pat,ks in ptypes.items())))
            rt[p]={ab:v[allpairs.index(ab)] for ab in pairs}
            for i,j in it.combinations(range(1,5),2):
                ass(Eq(Eq(f(p,i),f(p,j)),Eq(v[allpairs.index((i,i))],v[allpairs.index((j,j))])))
        for k in (1,2,3):
            for p,q in it.combinations(range(w),2):
                ass(Not(And(Eq(f'kind{p}',K(k)),Eq(f'kind{q}',K(k)))))
        rw=tw
    elif arithmetic=='witness':
        # A pointed rational cone with d variables and row norms <=C has
        # integral extreme ray generators bounded by C^(d-1). Sum at most d
        # rays in a conic Caratheodory representation: all signs preserved.
        # C=3 for 2-sums; C=7 for 4-sums and their +/-3 modulus comparisons.
        C=7 if rectangles else 3
        bound=d*C**(d-1);rw=(4*bound).bit_length()
        V=lambda v:f'(_ bv{v} {rw})'
        z=[None]+[decl(f'gz{i}',rw) for i in range(1,d+1)]
        for i in range(1,d+1):ass(le(z[i],V(bound)))
        ass(Or(*(Eq(z[i],V(0)) for i in range(1,d+1))))
        ass('(distinct '+' '.join(z[1:])+')')
        global_numeric={ab:define(f'gs{ab[0]}_{ab[1]}',add(z[ab[0]],z[ab[1]]),rw) for ab in pairs}
        for u,v in it.combinations(pairs,2):
            ass(Eq(Eq(t(u),t(v)),Eq(global_numeric[u],global_numeric[v])))
        def modsum(x,y,p):
            q=add(x,y);return Ite(le(mods[p],q),f'(bvsub {q} {mods[p]})',q)
        for p in range(w):
            mod=decl(f'pm{p}',rw);mods[p]=mod
            ass(And(le(V(2),mod),le(mod,V(bound))))
            v=[None,V(0)]+[decl(f'pv{p}_{i}',rw) for i in range(2,d+1)]
            for i in range(2,d+1):ass(f'(bvult {v[i]} {mod})')
            for i,j in it.combinations(range(1,d+1),2):
                ass(Eq(Eq(f(p,i),f(p,j)),Eq(v[i],v[j])))
            rt[p]={ab:define(f'rt{p}_{ab[0]}_{ab[1]}',modsum(v[ab[0]],v[ab[1]],p),rw) for ab in pairs}
    else:
        # Abstract local pair-sum colors: true additive equality is always
        # a legal assignment. Sharing one summand or taking two diagonals
        # gives an exact equality test, even modulo an unknown odd prime.
        rw=tw
        for p in range(w):
            rt[p]={ab:decl(f'rt{p}_{ab[0]}_{ab[1]}',rw) for ab in pairs}
            for u,v in it.combinations(pairs,2):
                col=Eq(rt[p][u],rt[p][v])
                ass(Imp(Pair(f(p,u[0]),f(p,u[1]),f(p,v[0]),f(p,v[1])),col))
                shared=set(u)&set(v)
                if shared:
                    x=next(iter(shared));i=list(u);j=list(v);i.remove(x);j.remove(x)
                    ass(Eq(col,Eq(f(p,i[0]),f(p,j[0]))))
                if u[0]==u[1] and v[0]==v[1]:
                    ass(Eq(col,Eq(f(p,u[0]),f(p,v[0]))))

    # Integer multiplicity lower bounds; grade 3 is the only exceptional
    # small multiplicity (one absent axis). All >=4 grades are nonaxial.
    ps=primes(w);weights=[1]
    for p in ps:weights.append(weights[-1]*(p-1))
    base=[0,sum(p-1 for p in ps),sum(p-1 for p in ps),
          min(8,sum(p-1 for p in ps[:a])) if a else 8]+[8]*(d-3)
    total=2*sum(weights[m.bit_count()] for m in range(1,N))
    mw=total.bit_length();M=lambda v:f'(_ bv{v} {mw})'
    defined=set()
    def balanced(xs):
        if len(xs)==1:return xs[0]
        k=len(xs)//2
        return add(balanced(xs[:k]),balanced(xs[k:]))
    def ge(i,L):
        if L<=base[i]:return 'true'
        if L>total:return 'false'
        if i not in defined:
            terms=[Ite(Eq(g(m),B(i)),M(weights[m.bit_count()]),M(0)) for m in range(1,N) for g in (l,h)]
            define(f'multLB{i}',balanced(terms),mw);defined.add(i)
        return f'(bvuge multLB{i} {M(L)})'
    for u,v in it.combinations(pairs,2):
        c=difference(u,v,d)
        eq=Eq(t(u),t(v))
        alls=And(*(Eq(rt[p][u],rt[p][v]) for p in range(w)))
        ass(Imp(eq,alls))
        # Normalize gcd 2: all actual primes are odd, so congruence of the
        # original and normalized difference is equivalent.
        q=sum(Fraction(c[i-1]**2,base[i]) for i in range(1,d+1))
        if q<=1:ass(Imp(alls,eq))
        else:
            rest=q-Fraction(c[2]**2,base[3])
            if rest<1 and c[2]:
                need=math.ceil(Fraction(c[2]**2)/(1-rest))
                ass(Imp(And(alls,ge(3,need)),eq))
        if arithmetic=='table' and small_energy:
            active=[(i+1,x*x) for i,x in enumerate(c) if x]
            for size in (1,2,3):
                for ks in it.combinations((1,2,3),size):
                    Q=math.prod(MODULI[k] for k in ks)
                    cert=Or(*(And(*(ge(i,(8*v2*Q*Q+b-1)//b) for (i,v2),b in zip(active,alloc))) for alloc in compositions(8,len(active))))
                    same=And(*(Imp(Not(Or(*(Eq(f'kind{p}',K(k)) for k in ks))),Eq(rt[p][u],rt[p][v])) for p in range(w)))
                    ass(Imp(And(cert,same),eq))

    sl={p:{m:define(f'slab{p}_{m}',choose(m,rt[p]),rw) for m in range(1,N)} for p in range(w)}
    gn={m:define(f'gtrace{m}',choose(m,global_numeric),rw) for m in range(1,N)} if rectangles else None
    for p,b in enumerate(bits):
        ass(Or(*(Ne(sl[p][b],sl[p][m]) for m in range(1,N) if m&b and m!=b)))
        for q,c in enumerate(bits):
            if p==q:continue
            edges=[(m,m|c) for m in range(1,N) if m&b and not m&c]
            condition=And(*(Eq(sl[p][m],sl[p][k]) for m,k in edges))
            conclusion=And(*(Eq(f'trace{m}',f'trace{k}') for m,k in edges))
            ass(Imp(condition,conclusion))
            # Direct partition dominance propagation (a redundant useful
            # consequence of the digit lemma and residue-pair edges).
            dominates=And(*(Imp(Eq(f(q,i),f(q,j)),Eq(f(p,i),f(p,j))) for i,j in it.combinations(range(1,d+1),2)))
            ass(Imp(dominates,conclusion))
        if rectangles:
            # If every q,r mixed difference on the p-unit slab vanishes
            # modulo p, the ternary Fourier digit lemma removes that whole
            # mixed interaction, not merely a single coordinate dependence.
            for q,r in it.combinations([j for j in range(w) if j!=p],2):
                c,e=bits[q],bits[r]
                rect=[(m,m|c,m|e,m|c|e) for m in range(1,N) if m&b and not m&(c|e)]
                antecedent=And(*(Eq(modsum(sl[p][i],sl[p][v],p),modsum(sl[p][j],sl[p][k],p)) for i,j,k,v in rect))
                consequent=And(*(Eq(add(gn[i],gn[v]),add(gn[j],gn[k])) for i,j,k,v in rect))
                ass(Imp(antecedent,consequent))

    # Projected word deletion inequality (one extra letter).
    for b in bits:
        for m in range(1,N):
            if m&b:continue
            for g in ('x',) if common else ('x','y'):
                ass(le(f'{g}{m}',add(f'{g}{m|b}',B(1))))
    assert s.endswith('(check-sat)\n')
    return s[:-len('(check-sat)\n')]+'\n'.join(out)+'\n(check-sat)\n',names,arithmetic

def check(args):
    w,d,a,common,timeout,axes,arithmetic,rectangles,symmetry,small_energy,model=args
    start=time.monotonic()
    s,names,mode=build_frontier(w,d,a,common,timeout,axes,arithmetic,rectangles,symmetry,small_energy)
    built=time.monotonic()
    result=solve(s).strip()
    row=dict(w=w,d=d,absent=a,common=common,axes=axes,arithmetic=mode,rectangles=rectangles,
             symmetry=symmetry,small_energy=small_energy,result=result,bytes=len(s),sha256=hashlib.sha256(s.encode()).hexdigest(),
             build_seconds=round(built-start,3),seconds=round(time.monotonic()-start,3))
    if result=='sat' and model:
        row['model']=solve(s+'(get-value ('+' '.join(names)+'))\n').strip()
    return row

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--w',type=int,default=7);p.add_argument('--d',type=int,nargs='+',required=True)
    p.add_argument('--absent',type=int,nargs='+',required=True)
    p.add_argument('--shape',choices=('mixed','pure'),required=True)
    p.add_argument('--timeout',type=int,default=120000);p.add_argument('--workers',type=int,default=1)
    p.add_argument('--axes');p.add_argument('--arithmetic',choices=('auto','table','witness','abstract'),default='auto')
    p.add_argument('--rectangles',action='store_true');p.add_argument('--no-symmetry',action='store_true')
    p.add_argument('--no-small-energy',action='store_true');p.add_argument('--model',action='store_true')
    args=p.parse_args()
    ts=[(args.w,d,a,args.shape=='mixed',args.timeout,args.axes,args.arithmetic,args.rectangles,not args.no_symmetry,not args.no_small_energy,args.model) for a in args.absent for d in args.d]
    with concurrent.futures.ProcessPoolExecutor(max_workers=args.workers) as e:
        for fut in concurrent.futures.as_completed([e.submit(check,t) for t in ts]):
            print(json.dumps(fut.result(),sort_keys=True),flush=True)

if __name__=='__main__':main()
