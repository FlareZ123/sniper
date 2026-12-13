#!/usr/bin/env python3
"""Finite obstruction for isolated degree-two centers in WVC graphs of girth >=7.
Requires CaDiCaL with LRAT support.  Solver output is NOT trusted: the RUP
certificate is independently replayed.  The dependency-trimmed proof is independently replayed as well.
See the accompanying mathematical reduction and the encoding description.
"""
from itertools import combinations, permutations
from pathlib import Path
import argparse, hashlib, subprocess, tempfile, time

class CNF:
    def __init__(self):
        self.names = {}
        self.clauses = []
    def var(self, *key):
        if key not in self.names:
            self.names[key] = len(self.names) + 1
        return self.names[key]
    def add(self, *lits):
        assert all(isinstance(x, int) and x != 0 for x in lits)
        self.clauses.append(tuple(dict.fromkeys(lits)))
    def equiv_or(self, x, ys):
        ys = list(ys)
        self.add(-x, *ys)
        for y in ys: self.add(x, -y)
    def equiv_and(self, x, ys):
        ys = list(ys)
        self.add(x, *(-y for y in ys))
        for y in ys: self.add(-x, y)
    def dimacs(self):
        return ('p cnf %d %d\n' % (len(self.names), len(self.clauses)) +
                ''.join(' '.join(map(str, c)) + ' 0\n' for c in self.clauses))

def cases():
    # p=|A|<=q=|B|; all A centers cubic. b is cubic count in B.
    # c_i = center degree minus one = #non-d ports.
    for p in range(1, 5):
        for q in range(p, p+4):
            for b in range(q-p+1, min(4,q)+1):
                for h in range(q-b+1) if p == 2 else [0]:
                    c = (2,)*(p+b) + (3,)*(q-b-h) + (4,)*h
                    if all((v-2)*p <= b for v in c[p:]):
                        yield p, q, b, c

def formula(p, q, c, canonical=False):
    n = p+q
    A, B = range(p), range(p,n)
    F = CNF()
    def E(i,j): return F.var('E',min(i,j),max(i,j))
    def P(i,j,k): return F.var('P',i,j,k)
    def S(i,j,k): return F.var('S',i,min(j,k),max(j,k))
    def cross(i,j): return (i<p) != (j<p)
    # Edge exists iff each orientation has exactly one assigned non-d port.
    for i,j in combinations(range(n),2):
        e = E(i,j)
        if cross(i,j): F.add(e)
        for u,v in ((i,j),(j,i)):
            xs = [P(u,v,k) for k in range(c[u])]
            F.equiv_or(e, xs)
            for a,b in combinations(xs,2): F.add(-a,-b)
    # Optional harmless local port relabeling, not needed in strict run.
    if canonical:
        for i in range(n):
            js = [j for j in range(n) if cross(i,j)] + [j for j in range(n) if i!=j and not cross(i,j)]
            for ix,j in enumerate(js):
                for k in range(1,c[i]):
                    F.add(-P(i,j,k), *(P(i,l,k-1) for l in js[:ix]))
    # S(i,j,k) iff j,k use the same port at i. Define via witness W.
    for i in range(n):
        for j,k in combinations([j for j in range(n) if j!=i],2):
            ss=[]
            for a in range(c[i]):
                w=F.var('W',i,j,k,a)
                F.equiv_and(w, [P(i,j,a),P(i,k,a)])
                ss.append(w)
            F.equiv_or(S(i,j,k),ss)
    # A cycle of distinct blocks of length l lifts to length l+2t,
    # where t is the number of vertices at which its ports differ.
    # Hence a triangle permits at most 1 repeated-port vertex, a
    # quadrilateral at most 2, and a pentagon at most 4.
    for l in (3,4,5):
        forbidden = {3:2,4:3,5:5}[l]
        for X in combinations(range(n),l):
            for Y in permutations(X[1:]):
                if Y[0]>Y[-1]: continue
                V = X[:1]+Y
                absent = [-E(V[i-1],V[i]) for i in range(l)]
                repeats = [-S(V[i],V[i-1],V[(i+1)%l]) for i in range(l)]
                for bad in combinations(repeats, forbidden):
                    F.add(*absent,*bad)
    # For every cross e--f and every other port a at e, there must
    # be a cubic third block h with e--h using a, f--h using the
    # same port as f--e, and two different non-d ports at h.
    # Likewise with the roles of e and f exchanged.  Witness
    # variables need only imply these properties, not their converse.
    for e in A:
        for f in B:
            for i,j in ((e,f),(f,e)):
                for a in range(c[i]):
                    ws=[]
                    for h in range(n):
                        if h in (i,j) or c[h]!=2: continue
                        w=F.var('B',i,j,a,h);ws.append(w)
                        F.add(-w,P(i,h,a))
                        F.add(-w,S(j,i,h))
                        F.add(-w,-S(h,i,j))
                    F.add(P(i,j,a),*ws)
    return F

def rup_check(clauses, proof):
    """Strict ordered LRAT-RUP replay; also returns a dependency-trimmed proof."""
    db = {i+1:tuple(c) for i,c in enumerate(clauses)}
    records = {}
    final = None
    for line in proof.splitlines():
        z=line.split()
        if not z or z[0]=='c':continue
        idx=int(z[0])
        if z[1]=='d':
            assert z[-1]=='0'
            for x in map(int,z[2:-1]):
                assert x in db
                del db[x]
            continue
        vals=list(map(int,z[1:]));sep=vals.index(0)
        assert vals[-1]==0
        c=tuple(vals[:sep]);hints=tuple(vals[sep+1:-1])
        assert idx not in db and idx>len(clauses) and idx not in records
        assert all(h>0 and h in db and h<idx for h in hints), ('non-RUP or invalid hint',idx,hints)
        # Assume every literal of the candidate clause false.
        ass=set(-x for x in c)
        conflict=any(-x in ass for x in ass)
        for h in hints:
            if conflict: break
            d=db[h]
            assert not any(x in ass for x in d), ('satisfied hint',idx,h)
            free=[x for x in dict.fromkeys(d) if -x not in ass]
            if not free:conflict=True
            else:
                assert len(free)==1, ('not unit',idx,h,free)
                ass.add(free[0])
        assert conflict, ('RUP failed',idx)
        db[idx]=c;records[idx]=(c,hints)
        if not c:
            final=idx;break
    assert final is not None, 'no verified empty clause'
    # Keep only transitive dependencies of the empty clause.  Deletions can
    # be omitted: ordered positive RUP hints are unaffected by extra clauses.
    used=set();todo=[final]
    while todo:
        i=todo.pop()
        if i in used:continue
        used.add(i)
        if i in records:todo.extend(records[i][1])
    core=[i for i in sorted(used) if i<=len(clauses)]
    deriv=[i for i in sorted(used) if i>len(clauses)]
    ren={v:i+1 for i,v in enumerate(core+deriv)}
    # Renumber variables densely, preserving polarity.
    atoms=sorted({abs(x) for i in core for x in clauses[i-1]} | {abs(x) for i in deriv for x in records[i][0]})
    vren={v:i+1 for i,v in enumerate(atoms)}
    def cv(xs):return tuple(vren[abs(x)]*(1 if x>0 else -1) for x in xs)
    cc=[cv(clauses[i-1]) for i in core]
    dd=[(ren[i],cv(records[i][0]),[ren[h] for h in records[i][1]]) for i in deriv]
    return len(records),core,cc,dd

def main():
    p=argparse.ArgumentParser();p.add_argument('--cadical',default='cadical');p.add_argument('--out',type=Path);p.add_argument('--p',type=int);p.add_argument('--q',type=int);p.add_argument('--b',type=int);p.add_argument('--canonical',action='store_true');args=p.parse_args()
    passed=0
    with tempfile.TemporaryDirectory() as td:
        out=args.out or Path(td);out.mkdir(parents=True,exist_ok=True)
        for a,b,c,cs in cases():
            if any(u is not None and u!=v for u,v in [(args.p,a),(args.q,b),(args.b,c)]):continue
            start=time.monotonic();name=f'{a}_{b}_{c}_{cs.count(4)}';F=formula(a,b,cs,args.canonical)
            cnf=out/(name+'.cnf');lrat=out/(name+'.lrat');cnf.write_text(F.dimacs())
            r=subprocess.run([args.cadical,'--lrat','--no-binary','--plain','-q',str(cnf),str(lrat)],capture_output=True,text=True)
            assert r.returncode==20 and 'UNSATISFIABLE' in r.stdout, (name,r.returncode,r.stdout,r.stderr)
            nsteps,core,cc,dd=rup_check(F.clauses,lrat.read_text())
            # Independently replay the trimmed proof, too.
            small='\n'.join(f'{i} '+(' '.join(map(str,c))+' ' if c else '')+'0 '+' '.join(map(str,h))+' 0' for i,c,h in dd)
            rup_check(cc,small)
            digest=hashlib.sha256(cnf.read_bytes()).hexdigest()
            print(name,'ports',cs,'vars',len(F.names),'clauses',len(F.clauses),'RUP',nsteps,'core',len(core),'core_RUP',len(dd),'CNFsha256',digest,'sec',round(time.monotonic()-start,3),flush=True)
            passed+=1
    print('PASS',passed,'cases: all verified RUP certificates',flush=True)
if __name__=='__main__':main()
