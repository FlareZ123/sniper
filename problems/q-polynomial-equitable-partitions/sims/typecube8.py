#!/usr/bin/env python3
"""Degree-four common-support cube on distinct residue-partition TYPES.

Sound for any number of actual squarefree primes per type by the analytic
compression proof. In particular one present TYPE is not one present PRIME.
No representative-only gap/multiplicity estimate, no sole-prime gate.
"""
import argparse,itertools as it,math,json,time,hashlib
import gradecube_extrema8 as ex
from gradecube8 import And,Or,Not,Eq,Ne,Imp,Ite,Pair,solve
from tracecube8 import PAIRS,DIAG,pattern_certificate

def build(w,a,timeout=120000,exact=True,digit=True):
    assert 2<=w<=14 and 1<=a<w
    d=4
    s,names=ex.build(w,d,a,True,timeout,True,None,False,True,True,True)
    N=1<<w; bits=[1<<i for i in range(w)]; A=(1<<a)-1
    B=lambda v:f'(_ bv{v} 4)'; T=B
    f=lambda p,i:f'f{p}_{i}'; F=lambda m:f'first{m}'; L=lambda m:f'x{m}'; H=lambda m:f'h{m}'
    tr=lambda m:f'trace{m}'; sep=lambda p:Ne(f(p,1),f(p,2))
    eqs=list(it.combinations(range(1,5),2)); xs=[]
    def ass(x):xs.append('(assert '+x+')')
    def df(n,x):xs.append(f'(define-fun {n} () Bool {x})');return n
    def decl(n):xs.append(f'(declare-fun {n} () (_ BitVec 4))');names.append(n)
    ass(Eq('sigma',B(1)))
    ass(Ne('t1_2','t3_4'));ass(Ne('t1_2','t3_3'))
    for i,j in eqs:ass(Or(*(Ne(f(p,i),f(p,j)) for p in range(w))))
    for p in range(w):
        if p<a:ass(Imp(sep(p),And(Eq(f(p,0),f(p,2)),Eq(f(p,3),f(p,1)))))
        ass(Or(*(And(Eq(f(q,i),f(q,j)),Ne(f(p,i),f(p,j)))
                 for q in range(w) if q!=p for i,j in eqs)))
    for p,q in it.combinations(range(w),2):
        ass(Or(*(Ne(Eq(f(p,i),f(p,j)),Eq(f(q,i),f(q,j))) for i,j in eqs)))
    code=lambda p:'(concat '+' '.join(Ite(Eq(f(p,i),f(p,j)),'(_ bv1 1)','(_ bv0 1)') for i,j in eqs)+')'
    for p in range(w-1):
        if p==a-1:continue
        ass(f'(bvult {code(p)} {code(p+1)})')
    for m in range(1,N):
        ass(Imp(Eq(H(m),B(4)),Or(*(And(sep(p),Or(*(Eq(f(p,4),f(p,i)) for i in range(1,4))))
                                 for p in range(a) if m&bits[p]))))
    ass(Or(*(Ne(f(p,2),f(p,3)) if p<a else sep(p) for p in range(w))))

    # Separated present one-step prefix and direct dominance propagation.
    for p in range(w):
        for q in range(w):
            if p==q:continue
            ref=df(f'refine{q}_{p}',And(*(Imp(Eq(f(q,i),f(q,j)),Eq(f(p,i),f(p,j))) for i,j in eqs)))
            for m in range(1,N):
                if not(m&bits[p]) or m&bits[q]:continue
                k=m|bits[q]
                ass(Imp(ref,Eq(tr(m),tr(k))))
                if q>=a:ass(Imp(ref,And(Eq(L(m),L(k)),Eq(H(m),H(k)))))
        if p<a:continue
        for m in range(1,N):
            if m&bits[p]:continue
            for u,v in [(m,m|bits[p]),(m|bits[p],m)]:
                jump=And(sep(p),Eq(L(v),f'(bvadd {L(u)} {B(1)})'))
                ass(Imp(jump,And(Eq(H(u),f'(bvadd {L(u)} {B(1)})'),
                                  Eq(H(v),f'(bvadd {L(v)} {B(1)})'),Eq(f(p,3),f(p,1)))))
                ass(Imp(And(jump,Eq(H(v),B(4))),Eq(f(p,4),f(p,2))))

    # Arithmetic fusion graph, lifted to all actual primes in each type.
    m2=lambda m:And(Eq(L(m),B(2)),Eq(H(m),B(3)))
    edges={}
    for i,p in enumerate(bits[:a]):
        for j,q in enumerate(bits[i+1:a],i+1):
            edges[i,j]=df(f'fusion{i}_{j}',Or(*(F(m) for m in range(1,N-1) if m&p and m&q)))
        for j,q in enumerate(bits[a:],a):
            fw=[And(F(m),m2(m^q)) for m in range(1,N-1) if m&p and m&q]
            rv=[]
            for b in range(1,N):
                if not b&p or b&q:continue
                comp=Or(*(F(m) for m in range(1,N-1) if m&p and m&q and ((m^q)&b==b or (m^q)&b==m^q)))
                rv.append(And(sep(j),F(b),m2(b|q),comp))
            edges[i,j]=df(f'fusion{i}_{j}',Or(*fw,*rv))
    ass(Or(*(Not(Or(*(e for (i,j),e in edges.items()
                        if bool(c&bits[i])!=bool(c&bits[j]))))
                for c in range(1,N-1) if c&1)))

    # Actual four-label sum patterns. No converse from congruence at only
    # the representatives, since equal label partitions can have distinct
    # additive patterns at different actual primes.
    if exact:
        tables,glob=pattern_certificate()
        local=sorted(set.union(*tables))
        t=[f't{i}_{j}' for i,j in PAIRS]
        for i,j in PAIRS:
            if j>i+1:decl(f't{i}_{j}')
        row=lambda vs,pat:And(*(Eq(v,T(x)) for v,x in zip(vs,pat)))
        ass(Or(*(row(t,pat) for pat in glob)))
        rt=lambda p,j:f'rt{p}_{j}'
        for p in range(w):
            for j in range(len(PAIRS)):decl(rt(p,j))
            ass(Or(*(row([rt(p,j) for j in range(len(PAIRS))],pat) for pat in local)))
            for i,j in eqs:ass(Eq(Eq(f(p,i),f(p,j)),Eq(rt(p,DIAG[i-1]),rt(p,DIAG[j-1]))))
            for i,j in it.combinations(range(len(PAIRS)),2):
                ass(Imp(Eq(t[i],t[j]),Eq(rt(p,i),rt(p,j))))
            for m in range(1,N):
                z=rt(p,len(PAIRS)-1)
                for k,(i,j) in reversed(list(enumerate(PAIRS[:-1]))):
                    z=Ite(And(Eq(L(m),B(i)),Eq(H(m),B(j))),rt(p,k),z)
                xs.append(f'(define-fun sl{p}_{m} () (_ BitVec 4) {z})')
            ass(Or(*(Ne(f'sl{p}_{bits[p]}',f'sl{p}_{m}') for m in range(1,N) if m&bits[p] and m!=bits[p])))
    def eqmod(p,m,k):
        if exact:return Eq(f'sl{p}_{m}',f'sl{p}_{k}')
        return Pair(f'rl{p}_{m}',f'rh{p}_{m}',f'rl{p}_{k}',f'rh{p}_{k}')

    if digit:
        # S-unit slabs at representatives: product lower bound by distinct
        # smallest odd primes. Higher-order first slab cannot be constant.
        odd=[];p=3
        while len(odd)<w:
            if all(p%q for q in range(2,math.isqrt(p)+1)):odd.append(p)
            p+=2
        for S in range(1,N-1):
            inds=[p for p,b in enumerate(bits) if S&b]
            slab=[m for m in range(1,N) if m&S==S]
            first=Or(*(F(m) for m in slab))
            ass(Imp(first,Or(*(Ne(tr(S),tr(m)) for m in slab if m!=S))))
            k=next(k for k in range(1,len(inds)+1) if math.prod(odd[:k])>2**len(inds))
            tests={p:df(f'const{p}_{S}',And(*(eqmod(p,S,m) for m in slab if m!=S))) for p in inds}
            for C in it.combinations(inds,k):ass(Imp(first,Not(And(*(tests[p] for p in C)))))
        for p,b in enumerate(bits):
            for q,c in enumerate(bits):
                if p==q:continue
                es=[(m,m|c) for m in range(1,N) if m&b and not m&c]
                ass(Imp(And(*(eqmod(p,m,k) for m,k in es)),And(*(Eq(tr(m),tr(k)) for m,k in es))))
    return s[:-len('(check-sat)\n')]+'\n'.join(xs)+'\n(check-sat)\n',names

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--types',type=int,required=True);p.add_argument('--absent',type=int,required=True)
    p.add_argument('--timeout',type=int,default=120000);p.add_argument('--no-exact',action='store_true');p.add_argument('--no-digit',action='store_true')
    p.add_argument('--dump');p.add_argument('--model',action='store_true');z=p.parse_args()
    start=time.monotonic();s,names=build(z.types,z.absent,z.timeout,not z.no_exact,not z.no_digit)
    if z.dump:open(z.dump,'w').write(s)
    r=solve(s).strip();row=dict(types=z.types,absent=z.absent,d=4,common=True,sigma=1,
                                 result=r,seconds=round(time.monotonic()-start,3),bytes=len(s),sha256=hashlib.sha256(s.encode()).hexdigest(),
                                 exact=not z.no_exact,digit=not z.no_digit)
    if r=='sat' and z.model:row['model']=solve(s+'(get-value ('+' '.join(names)+'))\n')
    print(json.dumps(row,sort_keys=True),flush=True)
if __name__=='__main__':main()
