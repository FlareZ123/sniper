"""Quadratic-size parsimonious CNF compiler using parallel crossing rounds."""
from pathlib import Path
import importlib.util
from itertools import product
from random import Random
spec=importlib.util.spec_from_file_location('satmask',Path(__file__).with_name('satmask-agent11.py'))
s=importlib.util.module_from_spec(spec);spec.loader.exec_module(s)
g=s.g

def cross_gate(sign):
    """Local (variable x,scratch=0,accumulator a) -> (a OR literal(x),0,x).
    sign=0 absent, 1 positive, -1 negative, 2 tautological occurrence.
    """
    ts=[]
    if sign:
        ts+=s.reset(3,1)
        for p in sorted(s.TRIPLES):
            x,z,a=p
            truth=1 if sign==2 else x if sign==1 else 1-x
            if z!=(a|truth):ts+=s.exclusion3(3,0,p)
        ts+=s.copy_bit(3,1,2)+s.reset(3,1,0)
    ts+=s.swap_data(3,0)
    return ts

GATES={sign:cross_gate(sign) for sign in (-1,0,1,2)}
T=max(map(len,GATES.values()))
for ts in GATES.values():ts.extend([g.guard(3)]*(T-len(ts)))

def compile_parallel(v,clauses):
    """Arbitrary CNF; each clause a sequence of signed variable indices.
    Returns physical wire count and masks in path direction.
    """
    assert v>=1
    c=len(clauses);logical=v+c;m=2*logical-1
    R=[]
    for i in range(m):R.append(g.EQ if i%2==0 and i//2<v else {(0,0)})
    ts=[g.guard(m)]+s.guard_unary(m,R)
    order=[('X',i) for i in range(1,v+1)]+[('C',j) for j in range(c)]
    sets=[set(clause) for clause in clauses]
    assert all(1<=abs(l)<=v for cl in sets for l in cl)
    pairs=0;rounds=0
    while True:
        active=[]
        for i in range(logical-1):
            a,b=order[i:i+2]
            if a[0]=='X' and b[0]=='C':
                x,j=a[1],b[1]
                pos=x in sets[j];neg=-x in sets[j]
                sign=2 if pos and neg else 1 if pos else -1 if neg else 0
                active.append((i,sign))
        if not active:break
        assert all(b[0]-a[0]>=2 for a,b in zip(active,active[1:]))
        busy={w for i,_ in active for w in range(2*i,2*i+3)}
        for t in range(T):
            groups=[(w,('01','10')) for w in range(m) if w not in busy]
            groups += [(2*i,GATES[sign][t]) for i,sign in active]
            ts.append(g.blockdiag(m,groups))
        for i,_ in active:order[i],order[i+1]=order[i+1],order[i]
        rounds+=1;pairs+=len(active)
    assert pairs==v*c and rounds<=v+c-1
    assert order==[('C',j) for j in range(c)]+[('X',i) for i in range(1,v+1)]
    R=[{(1,1)} if i%2==0 and i//2<c else g.EQ for i in range(m)]
    ts+=s.guard_unary(m,R)
    if len(ts)%2:ts.append(g.guard(m))
    return m,ts

def brute_cnf(v,C):return s.brute_cnf(v,C)

if __name__=='__main__':
    # The local crossing gate is tested as a relation on all split inputs.
    split=[tuple(2*i+b for i,b in enumerate(bits)) for bits in product(range(2),repeat=3)]
    def outputs(inp,ts):
        from collections import defaultdict
        dp={inp:1}
        for M in ts:
            nxt=defaultdict(int)
            for S,w in dp.items():
                a=sorted(set(range(6))-set(S))
                for t in product(*(tuple(j for j,x in enumerate(M[i]) if x) for i in a)):
                    if all(x<y for x,y in zip(t,t[1:])):nxt[t]+=w
            dp=nxt
        return {t:w for t,w in dp.items() if t in split}
    for sign,ts in GATES.items():
        for x,a in product(range(2),repeat=2):
            inp=(x,2,4+a)
            truth=0 if sign==0 else 1 if sign==2 else x if sign==1 else 1-x
            want=(a|truth,2,4+x)
            assert outputs(inp,ts)=={want:1}
    print('16 local crossing-gate paths verified; padded length',T,flush=True)
    rng=Random(513002);tested=0
    for v in range(1,4):
      for c in range(0,4):
        if v+c>5:continue
        for _ in range(4):
            C=[tuple(rng.choice((-1,1))*rng.randint(1,v) for _ in range(rng.randint(0,4))) for _ in range(c)]
            m,ts=compile_parallel(v,C)
            got=s.fast_state_count(m,ts);want=brute_cnf(v,C)
            assert got==want,(v,C,got,want)
            # Independently inspect actual mask degrees.
            A=g.anchored_mask(m,ts);degs=[0]*len(A)
            for row in A:
                for j in row:degs[j]+=1
            assert max(map(len,A),default=0)<=4 and max(degs,default=0)<=4
            tested+=1
    print(tested,'parallel compiler truth comparisons and degree checks passed',flush=True)
