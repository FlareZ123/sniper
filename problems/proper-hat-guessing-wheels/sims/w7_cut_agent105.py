#!/usr/bin/env python3
"""Exact unrestricted W7/q8 via two Boolean cut layers. No solver dependency."""
import argparse
from itertools import combinations, product
from pathlib import Path

M = 7
ROWS = (
    '6666636666765455472526677233664723444472346646234',
    '6666742666364375257526665622634374453437436665652',
    '6656325644544166561557612121637333374777456666343',
    '6766632716771161166117117711611161177777356166642',
    '7455354645631174527116161111616111177277726366636',
    '4322333511531141124115115311411241153222224322333',
    '5555444511113141111413363331212223221233313422232',
)


def raw(q, i, h, a, b, x):
    return ((((i*q+h)*q+a)*q+b)*q+x)+1


def legal(q):
    for i, h, a, b in product(range(M), range(q), range(q), range(q)):
        if a != h and b != h:
            yield (i,h,a,b), tuple(x for x in range(q) if x not in (h,a,b))


def paths(d, length):
    """All proper strings of exactly length, not cyclic."""
    def visit(w):
        if len(w) == length:
            yield w
        else:
            for x in d:
                if not w or x != w[-1]:
                    yield from visit(w+(x,))
    yield from visit(())


def hit(q,h,k,i,a,x,b):
    return raw(q,i,h,a,b,x), raw(q,i,k,a,b,x)


class Pair:
    def __init__(self,q,p,h,k):
        self.q,self.h,self.k=q,h,k
        self.d=tuple(x for x in range(q) if x not in (h,k))
        self.states=tuple((a,x) for a in self.d for x in self.d if a!=x)
        self.idx={s:i for i,s in enumerate(self.states)}
        self.n=len(self.states)
        self.offset=M*q**4+2*p*self.n**2+1

    def cut(self,layer,s,t):
        return self.offset+((layer*self.n+self.idx[s])*self.n+self.idx[t])

    def hits(self,i,a,x,b):
        return hit(self.q,self.h,self.k,i,a,x,b)

    def prefix(self,w):
        # w=(w6,w0,w1,w2,w3), source state (w6,w0), phase-3 state (w2,w3).
        return tuple(v for i in range(3) for v in self.hits(i,*w[i:i+3]))+(self.cut(0,w[:2],w[-2:]),)

    def bridge(self,s,a,x,b):
        # phase-3 state (w2,w3), phase-4 state (w3,w4), middle site 3.
        return (-self.cut(0,s,(a,x)),)+self.hits(3,a,x,b)+(self.cut(1,s,(x,b)),)

    def suffix(self,w):
        # w=(w3,w4,w5,w6,w0), phase-4 state (w3,w4), source (w6,w0).
        return tuple(v for j in range(3) for v in self.hits(j+4,*w[j:j+3]))+(-self.cut(1,w[-2:],w[:2]),)

    def clauses(self):
        for w in paths(self.d,5):
            yield self.prefix(w)
            yield self.suffix(w)
        for s in self.states:
            for a,x,b in paths(self.d,3):
                yield self.bridge(s,a,x,b)

    def cycle_clauses(self,w):
        s=(w[6],w[0]); a,x,b=w[2:5]
        return self.prefix(s+w[1:4]), self.bridge(s,a,x,b), self.suffix(w[3:]+w[:1])

    def raw_word(self,w):
        return tuple(v for i in range(M) for v in self.hits(i,w[i-1],w[i],w[(i+1)%M]))


def pairs(q):
    return [Pair(q,p,h,k) for p,(h,k) in enumerate(combinations(range(q),2))]


def counts(q):
    d=q-2; n=d*(d-1); p=q*(q-1)//2
    local=M*q*((q-1)+(q-1)*(q-2))
    mutex=M*q*((q-1)*(q-2)*(q-3)//2+(q-1)*(q-2)*(q-3)*(q-4)//2)
    return M*q**4+2*p*n*n, local+mutex+p*(2*d*(d-1)**4+n*d*(d-1)**2)


def all_clauses(q):
    for (i,h,a,b),xs in legal(q):
        vs=tuple(raw(q,i,h,a,b,x) for x in xs)
        yield vs
        yield from ((-v,-w) for v,w in combinations(vs,2))
    for pair in pairs(q):
        yield from pair.clauses()


def generate(q,out):
    nv,nc=counts(q); n=lit=0
    with open(out,'w') as f:
        f.write(f'p cnf {nv} {nc}\n')
        for c in all_clauses(q):
            assert c and len(c)==len(set(c)) and max(map(abs,c))<=nv
            f.write(' '.join(map(str,c))+' 0\n')
            n+=1;lit+=len(c)
    assert n==nc
    print(f'CNF q={q}: variables={nv}, clauses={n}, literals={lit}',flush=True)


def seed(q):
    assert q==8
    return {key: int(ROWS[key[0]][7*((key[2]^key[1])-1)+(key[3]^key[1])-1])^key[1]
            for key,xs in legal(q)}


def truth_raw(table,q):
    return {raw(q,*key,x) for key,x in table.items()}


def audit_table(q,table):
    """For every pair, compare actual closed words with the canonical cut assignment.
    Also check that all literal cycle clauses are exact three-clause resolvents.
    No SAT solver or assumption about a winning strategy is needed.
    """
    positives=truth_raw(table,q); closed=violations=0
    for p in pairs(q):
        # Reachable phase-3 and phase-4 cuts computed from actual misses.
        pos=set(positives)
        for w in paths(p.d,5):
            c=p.prefix(w)
            if not any(v in positives for v in c[:-1]):
                pos.add(c[-1])
        for s in p.states:
            for a,x,b in paths(p.d,3):
                c=p.bridge(s,a,x,b)
                if -c[0] in pos and not any(v in positives for v in c[1:3]):
                    pos.add(c[-1])
        failed=[]
        for c in p.clauses():
            if not any((v in pos) if v>0 else (-v not in pos) for v in c):
                # With this canonical assignment only suffix clauses can fail.
                assert c[-1]<0 and all(v>0 for v in c[:-1])
                failed.append(c)
        bad=0
        for w in paths(p.d,M):
            if w[-1]==w[0]: continue
            c=p.raw_word(w)
            if not any(v in positives for v in c):
                bad+=1
                a,b,e=p.cycle_clauses(w)
                assert a[-1]==-b[0] and b[-1]==-e[-1]
                assert set(a[:-1]+b[1:-1]+e[:-1])==set(c)
                assert e in failed
        assert bool(bad)==bool(failed), (q,p.h,p.k,bad,len(failed))
        closed+=bad; violations+=len(failed)
    return closed,violations


def audit():
    from random import Random
    r=Random(105)
    for q in (4,5,6):
        for _ in range(4):
            table={key:r.choice(xs) for key,xs in legal(q)}
            bad,viol=audit_table(q,table)
            print(f'random q={q}: closed={bad}, failed canonical suffixes={viol}')
    bad,viol=audit_table(8,seed(8))
    assert bad==16, bad
    assert counts(8)==(79072,368144)
    print(f'near seed q=8: closed={bad}, failed canonical suffixes={viol}')
    print('PASS exact cut/closed-word equivalence regressions')


if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('--q',type=int,default=8)
    ap.add_argument('--out',type=Path); ap.add_argument('--audit',action='store_true')
    args=ap.parse_args(); assert args.q>=4
    if args.audit: audit()
    if args.out: generate(args.q,args.out)
    if not args.audit and not args.out: ap.error('choose --audit or --out')
