"""Exhaustive integer-sign certificate for the planar Fano cap lemma.
Run: python3 fano_cap_signs_agent77.py
All constraints are necessary; see the companion proof for the geometry.
A domain bit mask uses bits 1,2,4 for signs -1,0,+1.
"""
from itertools import combinations, product
from collections import deque, Counter
import time

P = range(1, 8)
L = [(1,2,3),(1,4,5),(1,6,7),(2,4,6),(2,5,7),(3,4,7),(3,5,6)]
V = list(combinations(P, 3))
idx = {v:i for i,v in enumerate(V)}
values = (-1,0,1)

def parity(a):
    return (-1)**sum(a[i]>a[j] for i in range(len(a)) for j in range(i+1,len(a)))

def var(*a):
    return idx[tuple(sorted(a))], parity(a)

class CSP:
    def __init__(self):
        self.constraints = []
        self.adj = [[] for _ in V]
        self.nodes = 0
        self.sol = 0
        self.counts = Counter()

    def add(self, vs, pred, name):
        # Encode allowed local tuples; masks[j][k] selects tuples with
        # sign values[k] at position j (before alternating the triple).
        ids = [v for v,s in vs]
        assert len(set(ids)) == len(ids)
        masks = [[0]*3 for _ in vs]
        full = 0
        t = 0
        for a in product(range(3), repeat=len(vs)):
            x = tuple(values[k]*s for k,(v,s) in zip(a,vs))
            if pred(x):
                bit = 1 << t
                full |= bit
                for j,k in enumerate(a):
                    masks[j][k] |= bit
                t += 1
        c = len(self.constraints)
        self.constraints.append((ids,masks,full,name))
        for v in ids:
            self.adj[v].append(c)

    def propagate(self, dom, cs):
        queue = deque(cs)
        inside = set(cs)
        while queue:
            c = queue.popleft()
            inside.remove(c)
            ids,masks,full,name = self.constraints[c]
            bits = full
            for v,ms in zip(ids,masks):
                d = dom[v]
                if d != 7:
                    bits &= (ms[0] if d&1 else 0)|(ms[1] if d&2 else 0)|(ms[2] if d&4 else 0)
                    if not bits:
                        self.counts[name] += 1
                        return False
            for v,ms in zip(ids,masks):
                d = dom[v]
                new = (1 if bits&ms[0] else 0)|(2 if bits&ms[1] else 0)|(4 if bits&ms[2] else 0)
                if new != d:
                    assert new&d == new
                    dom[v] = new
                    for j in self.adj[v]:
                        if j != c and j not in inside:
                            queue.append(j)
                            inside.add(j)
        return True

    def search(self, dom, cs):
        self.nodes += 1
        if not self.propagate(dom, cs):
            return
        cand = [v for v in range(len(V)) if dom[v].bit_count()>1]
        if not cand:
            self.sol += 1
            return
        v = min(cand, key=lambda v:(dom[v].bit_count(),
            -sum(sum(dom[w].bit_count()>1 for w in self.constraints[c][0])
                 for c in self.adj[v])))
        for d in (1,2,4):
            if dom[v]&d:
                x = dom.copy()
                x[v] = d
                self.search(x, self.adj[v])

def make():
    c = CSP()
    for q in combinations(P,4):
        ls = [t for t in L if set(t)<=set(q)]
        assert len(ls)<=1
        outside = q.index(next(i for i in q if i not in ls[0])) if ls else -1
        vs = [(idx[tuple(j for j in q if j!=i)],(-1)**k)
              for k,i in enumerate(q)]
        def pred(x, outside=outside):
            a,b = x.count(1),x.count(-1)
            if a+b==0:
                return True
            if a==0 or b==0 or a+b<3:
                return False
            if outside<0:
                return not(a==b==2)
            s = x[outside]
            return not(s and all(t*s<=0 for j,t in enumerate(x) if j!=outside))
        c.add(vs,pred,'quad')
    for a in P:
        for b,d,e,f in combinations([i for i in P if i!=a],4):
            vs = [var(a,b,d),var(a,e,f),var(a,b,e),var(a,d,f),
                  var(a,b,f),var(a,d,e)]
            def pred(x):
                t = [x[0]*x[1],-x[2]*x[3],x[4]*x[5]]
                return not any(t) or min(t)<0<max(t)
            c.add(vs,pred,'GP')
    for a,b in combinations(P,2):
        c.add([var(a,b,j) for j in P if j not in (a,b)],
              lambda x:any(x),'distinct')
    for q in combinations(P,4):
        ls = [t for t in L if set(t)<=set(q)]
        if not ls:
            continue
        t = ls[0]
        o = next(i for i in q if i not in t)
        for e in P:
            if e in q:
                continue
            vs = [var(*a) for a in combinations(q,3)] + [var(e,o,a) for a in t]
            def pred(x):
                if any(x[:4]):
                    return True
                r = x[4:]
                return not any(r) or all(z==1 for z in r) or all(z==-1 for z in r)
            c.add(vs,pred,'collinear')
    assert Counter(c0[3] for c0 in c.constraints) == {
        'quad':35,'GP':105,'distinct':21,'collinear':84}
    return c

def solve(hull):
    c = make()
    dom = [7]*len(V)
    def restrict(a,d):
        v,s = var(*a)
        if s<0:
            d = ((d&1)<<2)|(d&2)|((d&4)>>2)
        dom[v] &= d
        assert dom[v]
    for a,b in zip(hull,hull[1:]+hull[:1]):
        for j in P:
            if j not in (a,b):
                restrict((a,b,j),4 if j in hull else 6)
    st = time.time()
    c.search(dom,range(len(c.constraints)))
    print('HULL',hull,'nodes',c.nodes,'solutions',c.sol,
          'seconds',round(time.time()-st,3),'failed constraints',dict(c.counts))
    return c.nodes,c.sol

if __name__ == '__main__':
    assert solve((1,2,4)) == (830,0)
    assert solve((1,2,3,4)) == (15,0)
    print('PASS: no sign assignment in either normalized hull case.')
