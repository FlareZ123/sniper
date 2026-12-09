"""Circuit-SAT reduction to shifted one-arm green-cover baseline selection.
Dependency: green_cover62.py (networkx).  No SAT solver package required.
The direct port CSP is checked independently by a small exact DPLL solver.
"""
from collections import defaultdict, Counter
from itertools import product, combinations
from math import gcd
import random
import networkx as nx
from green_cover62 import edge, prepare, resource, construct, random_case

R = frozenset((0,1,4,5))


def evaluate(n_inputs, gates, out, assignment):
    v = list(assignment)
    def get(lit):
        i, neg = lit
        return v[i] ^ neg
    for a,b in gates:
        v.append(get(a) & get(b))
    return get(out),v


class PortCSP:
    def __init__(self):
        self.nodes = []
        self.checks = []
        self.used = set()
        self.metadata = {}

    def node(self, kind, pins=()):
        j = len(self.nodes)
        self.nodes.append(kind)
        for p, bit in pins:
            self.check([(j,p)],bit)
        return j

    def check(self, ports, bit):
        assert len(ports) in (1,2)
        assert len(set(j for j,p in ports))==len(ports)
        assert not self.used.intersection(ports)
        self.used.update(ports)
        self.checks.append((tuple(ports),bit))

    def terminal(self):
        return self.node('free',[(i,0) for i in range(1,5)])

    def eq3(self):
        return self.node('eq3',[(3,0),(4,1)])

    def wire(self, occurrences):
        # occurrences are (node,port,negation) and each padded leaf is a new node.
        leaves=list(occurrences)
        while len(leaves)<3:
            leaves.append((self.terminal(),0,0))
        active=[]
        # Construct a trivalent tree with n-2 equality nodes.  The first has
        # three spare ports.  Every further node replaces one spare by two.
        j=self.eq3(); active=[(j,0),(j,1),(j,2)]
        for _ in range(len(leaves)-3):
            v=active.pop(); j=self.eq3()
            self.check([v,(j,0)],0)
            active.extend([(j,1),(j,2)])
        for (u,p,sgn),v in zip(leaves,active):
            self.check([(u,p),v],sgn)

    def finish(self):
        assert self.used==set(product(range(len(self.nodes)),range(5)))


def reduction(n_inputs,gates,out):
    csp=PortCSP(); occurrences=defaultdict(list)
    for i,(b,c) in enumerate(gates):
        j=csp.node('and',[(4,0)])
        occurrences[n_inputs+i].extend([(j,0,0),(j,1,0)])
        for p,(k,neg) in enumerate((b,c),start=2):
            occurrences[k].append((j,p,neg))
    # Active bit at this terminal must be 1: weight is 3 + bit.
    j=csp.node('assert1',[(1,1),(2,1),(3,1),(4,0)])
    k,neg=out; occurrences[k].append((j,0,neg))
    for k in sorted(occurrences):
        csp.wire(occurrences[k])
    csp.finish()
    return csp


def clauses(csp):
    var=lambda u,p:5*u+p+1
    cls=[]
    for j in range(len(csp.nodes)):
        for bits in product((0,1),repeat=5):
            if sum(bits) not in R:
                cls.append(tuple(var(j,p) if not b else -var(j,p) for p,b in enumerate(bits)))
    for ports,bit in csp.checks:
        for bits in product((0,1),repeat=len(ports)):
            if sum(bits)%2!=bit:
                cls.append(tuple(var(*v) if not b else -var(*v) for v,b in zip(ports,bits)))
    return cls


def solve_cnf(cls):
    """Independent exact DPLL with unit propagation, shortest-clause split."""
    def rec(cls,vals):
        while True:
            if not cls:return vals
            if any(not c for c in cls):return None
            unit=next((c[0] for c in cls if len(c)==1),None)
            if unit is None:break
            if abs(unit) in vals and vals[abs(unit)]!=(unit>0):return None
            vals[abs(unit)]=int(unit>0)
            cls=[tuple(x for x in c if x!=-unit) for c in cls if unit not in c]
        lit=min(cls,key=len)[0]
        for l in (lit,-lit):
            found=rec(cls+[(l,)],vals.copy())
            if found is not None:return found
        return None
    return rec(cls,{})


def realize(csp):
    H=nx.Graph(); A=set();B=set();C=set(); F=set(); port_edge={}
    def fresh(S):
        j=len(H); H.add_node(j);S.add(j);return j
    xs=[fresh(A) for _ in csp.nodes]
    for x in xs:
        b=fresh(B); H.add_edge(x,b)
    for ports,p in csp.checks:
        c=fresh(C); k=len(ports); g=p+1
        for j,i in ports:
            x=xs[j];H.add_edge(x,c);port_edge[j,i]=edge(x,c)
        for _ in range(g):
            b=fresh(B);a=fresh(A);H.add_edge(b,c);H.add_edge(b,a);F.add(edge(b,c))
        if (k+g)%2:
            b=fresh(B);cc=fresh(C);H.add_edge(b,c);H.add_edge(b,cc);F.add(edge(b,cc))
        assert H.degree(c)%2==0
    return H,A,B,C,dict.fromkeys(H,1),F,port_edge,xs


def unique_cover(H,A,B,C,F):
    # Every B with degree >=2 is forced to use one BC edge.  All have
    # one C neighbor, except the optional parity leaf gadget where the
    # second C neighbor is a degree-one vertex that forces the choice.
    forced=set()
    for b in B:
        ns=set(H[b])&C
        if H.degree(b)==1 and not ns:continue
        assert H.degree(b)==2
        if len(ns)==1:
            c=next(iter(ns))
        else:
            assert len(ns)==2
            leaves=[c for c in ns if H.degree(c)==1]
            assert len(leaves)==1
            c=leaves[0]
        forced.add(edge(b,c))
    assert forced==F


def check_instance(n,gates,out):
    expected=any(evaluate(n,gates,out,bits)[0] for bits in product((0,1),repeat=n))
    csp=reduction(n,gates,out)
    result=solve_cnf(clauses(csp))
    assert (result is not None)==expected,(n,gates,out,result)
    H,A,B,C,lengths,F,pe,xs=realize(csp)
    assert nx.is_bipartite(H) and max(dict(H.degree()).values())==6
    assert all(H.degree(x)==6 for x in xs)
    unique_cover(H,A,B,C,F)
    args=(H,A,B,C,lengths,F)
    X,Y,*_=prepare(*args,set())
    assert not Y and X==A
    if result is None:
        return False,len(H),0,0
    bits={(j,i):result.get(5*j+i+1,0) for j,i in pe}
    E={pe[v] for v,b in bits.items() if b}
    for j in range(len(xs)):
        assert sum(bits[j,p] for p in range(5)) in R
    assert all(sum(bits[v] for v in ports)%2==p for ports,p in csp.checks)
    q=construct(*args,E)
    assert q is not None and q[2]==0 and q[3]==0
    # All-or-none baseline chosen by the local majority bit.  Every X has
    # at most one discrepancy from the satisfying CSP solution.
    E0={pe[j,p] for j in range(len(xs)) for p in range(5)
        if sum(bits[j,i] for i in range(5))>=4}
    setup=prepare(*args,E0)
    assert max(setup[5].values())<=1
    q2=construct(*args,E0)
    assert q2 is not None
    return True,len(H),q[0]+q2[0],q2[2]


def check_prime_capacity(rng):
    # Verify the full-capacity claim against brute local interval search.
    for d in range(1,101):
        for b in range(1,d+1):
            c=d-b
            feas={t for t in range(c+1) if any(gcd(t+s,d)==1 and t+s>=1 for s in range(b+1))}
            assert 0 in feas and c in feas
            units=[a for a in range(1,d) if gcd(a,d)==1]
            gap=max((v-u-1 for u,v in zip(units,units[1:])),default=0)
            assert (len(feas)==c+1)==(gap<=b)
    # Random green-cover cases with each X full capacity.  Baseline may change
    # the D0 set; check that a successful shifted solution implies empty success.
    tested=accepted=0
    for _ in range(2000):
        H,A,B,C,lengths,F,E0=random_case(rng,small=True)
        setup=prepare(H,A,B,C,lengths,F,E0)
        X=setup[0]; quotas=setup[5]
        if any(quotas[x]!=len(set(H[x])&C) for x in X):continue
        tested+=1
        if resource(H,setup[2],X,quotas,setup[7],setup[8]) is not None:
            accepted+=1
            setup0=prepare(H,A,B,C,lengths,F,set())
            assert resource(H,setup0[2],X,setup0[5],setup0[7],setup0[8]) is not None
    return tested,accepted


def main():
    rng=random.Random(62120709)
    for a,b,c in product((0,1),repeat=3):
        assert (2*a+b+c in R)==(a==(b&c))
        assert (a+b+c+1 in R)==(a==b==c)
    assert {t for t in range(6) if any(gcd(t+s,6)==1 for s in (0,1))}==R
    instances=[(1,[],(0,0)),(1,[((0,0),(0,1))],(1,0)),(1,[((0,0),(0,1))],(1,1))]
    for _ in range(300):
        n=rng.randrange(1,5); m=rng.randrange(0,7)
        gates=[tuple((rng.randrange(n+j),rng.randrange(2)) for _ in range(2)) for j in range(m)]
        out=(rng.randrange(n+m),rng.randrange(2)); instances.append((n,gates,out))
    sat=verts=edges=toggles=0
    for n,gates,out in instances:
        b,v,e,t=check_instance(n,gates,out);sat+=b;verts+=v;edges+=e;toggles+=t
    tested,accepted=check_prime_capacity(rng)
    print(f'PASS {len(instances)} circuit reductions ({sat} SAT, {len(instances)-sat} UNSAT); {verts} core vertices; {edges} expanded edges checked; {toggles} monochromatic-baseline toggles')
    print(f'PASS 5050 local interval-gap equivalences; {tested} full-capacity random cases, {accepted} shifted feasible imply empty feasible')

if __name__=='__main__':main()
