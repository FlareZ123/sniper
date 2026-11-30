#!/usr/bin/env python3
"""Exhaustive proof-producing quotient-cover test for rotation + one shift.
Python standard library; CaDiCaL 2.1.2 with LRAT; Lean 4.36.0-rc2.
Each case is checked by the sound LRAT checker in Lean's Std library.
"""
import argparse, concurrent.futures, hashlib, itertools, json, os, pathlib, subprocess, tempfile

F = (1 << 27) - 1
X = range(27)
Y = range(9)

def hd(a, b, n):
    return sum(a // (3**i) % 3 != b // (3**i) % 3 for i in range(n))

def rot(x):
    return x // 3 + 9 * (x % 3)

B = [sum(1 << j for j in X if hd(x, j, 3) <= 1 or j in {rot(x), rot(rot(x))}) for x in X]
N = [{y for y in Y if hd(x, y, 2) == 1} for x in Y]
assert all((B[x] >> y & 1) == (B[y] >> x & 1) for x in X for y in X)

def transform(c, p):
    return sum(1 << p[x] for x in X if c >> x & 1)

# Exact internal symmetries: coordinate permutations and a common alphabet permutation.
S = []
for a in itertools.permutations(range(3)):
    for b in itertools.permutations(range(3)):
        p = tuple(sum(a[x // (3**b[i]) % 3] * 3**i for i in range(3)) for x in X)
        assert all(transform(B[x], p) == B[p[x]] for x in X)
        S.append(p)
# The 72 H(2,3) automorphisms, constructed directly.
L = []
for a in itertools.permutations(range(3)):
    for b in itertools.permutations(range(3)):
        for sw in (False, True):
            p = tuple(a[x // 3 if sw else x % 3] + 3*b[x % 3 if sw else x // 3] for x in Y)
            assert all({p[y] for y in N[x]} == N[p[x]] for x in Y)
            L.append(p)
assert len(set(S)) == 36 and len(set(L)) == 72

# Positive occupancies suffice: an empty layer sees <=24 outside centers.
# We deliberately enumerate singleton layers too, checking their exclusion.
def compositions(n, k):
    if k == 1:
        if n >= 1: yield (n,)
        return
    for a in range(1, n-k+2):
        for tail in compositions(n-a, k-1): yield (a,) + tail

def profiles():
    P = []
    count = 0
    for m in compositions(24, 9):
        if not all(min(27,9*m[z]) + sum(m[y] for y in N[z]) >= 27 for z in Y): continue
        count += 1
        assert min(m) == 2
        if m != min(tuple(m[p[z]] for z in Y) for p in L): continue
        P.append(m)
    assert count == 2364 and len(P) == 52
    return P

P = profiles()

def cases():
    for p,m in enumerate(P):
        ex = [sum(m[y] for y in N[z]) for z in Y]
        anchor = min((z for z in Y if m[z] == 2), key=lambda z: (ex[z],z))
        A = []
        for i,j in itertools.combinations(X,2):
            c = 1<<i | 1<<j
            if (B[i] | B[j]).bit_count()+ex[anchor] < 27: continue
            if c != min(transform(c,q) for q in S): continue
            A.append(c)
        for k,c in enumerate(A): yield p,k,anchor,c

class CNF:
    def __init__(self): self.clauses=[]; self.nv=243
    def add(self,*ls):
        c=[]
        for x in ls:
            if x is True: return
            if x is not False: c.append(x)
        if any(-x in c for x in c): return
        self.clauses.append(tuple(dict.fromkeys(c)))
    def exact(self,xs,k):
        # s[i,j] iff at least j of the first i variables are selected.
        def neg(x): return not x if isinstance(x,bool) else -x
        prev=[True]+[False]*(k+1)
        for x in xs:
            cur=[True]
            for j in range(1,k+2):
                self.nv+=1; y=self.nv; a,b=prev[j],prev[j-1]; cur.append(y)
                self.add(neg(a),y); self.add(-x,neg(b),y)
                self.add(-y,a,x); self.add(-y,a,b)
            prev=cur
        self.add(prev[k]); self.add(neg(prev[k+1]))
    def dump(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.nv} {len(self.clauses)}\n')
            f.writelines(' '.join(map(str,c))+' 0\n' for c in self.clauses)

def make(case,path):
    p,k,z0,anchor=case; m=P[p]; ex=[sum(m[y] for y in N[z]) for z in Y]
    C=CNF()
    for z in Y:
        C.exact([27*z+i+1 for i in X],m[z])
        for x in X:
            C.add(*([27*z+y+1 for y in X if B[x]>>y&1]+[27*y+x+1 for y in sorted(N[z])]))
    for i in X: C.add(27*z0+i+1 if anchor>>i&1 else -(27*z0+i+1))
    # Redundant, mathematically valid capacity cuts for size-two layers.
    D={}
    for z in Y:
        if m[z]!=2: continue
        D[z]=[]
        for i,j in itertools.combinations(X,2):
            c=(1<<i)|(1<<j); u=F^(B[i]|B[j]); a=(27*z+i+1,27*z+j+1)
            if u.bit_count()>ex[z]: C.add(*(-v for v in a))
            elif z!=z0 or c==anchor: D[z].append((c,u,a))
    for x,y in itertools.combinations(D,2):
        shared=sum(m[z] for z in N[x]&N[y]); adj=y in N[x]
        e=ex[x]+ex[y]-(m[x]+m[y] if adj else 0)
        for c,u,a in D[x]:
            for d,v,b in D[y]:
                u2=u&~d if adj else u; v2=v&~c if adj else v
                if u2.bit_count()+v2.bit_count()+max(0,shared-(u2&v2).bit_count())>e:
                    C.add(*(-q for q in a+b))
    for x,y,z in itertools.combinations(D,3):
        if y in N[x] or z in N[x] or z in N[y] or z0 not in (x,y,z): continue
        for c,u,a in D[x]:
            for d,v,b in D[y]:
                for e,w,h in D[z]:
                    if u.bit_count()+v.bit_count()+w.bit_count()+(u^v^w).bit_count()>36:
                        C.add(*(-q for q in a+b+h))
    C.dump(path)
    return C.nv,len(C.clauses)

def verify_sat(case,stdout):
    p,k,z0,anchor=case; m=P[p]
    lits=[int(a) for line in stdout.splitlines() if line.startswith('v ') for a in line[2:].split()]
    selected={a-1 for a in lits if 1<=a<=243}
    assert len(selected)==24
    for z in Y:
        A={x for x in X if 27*z+x in selected}; assert len(A)==m[z]
        if z==z0: assert sum(1<<x for x in A)==anchor
        for x in X:
            assert any(B[x]>>y&1 for y in A) or any(27*y+x in selected for y in N[z])
    # Lift using original word encoding, then check all 729 Hamming distances.
    def g(w):
        x=w%27; a=w//27%3; z=w//81
        return rot(x)+27*((a+1)%3)+81*z
    reps=[v%27+81*(v//27) for v in selected]
    code=sorted({w for v in reps for w in (v,g(v),g(g(v)))})
    assert len(code)==72 and {g(w) for w in code}==set(code)
    assert all(min(hd(w,c,6) for c in code)<=1 for w in range(729))
    return code

def sha(path):
    h=hashlib.sha256()
    with open(path,'rb') as f:
        for b in iter(lambda:f.read(1<<20),b''): h.update(b)
    return h.hexdigest()

def solve(case, args):
    p,k,z0,anchor=case
    result=dict(profile=p,case=k,anchor_layer=z0,anchor=anchor)
    with tempfile.TemporaryDirectory(prefix=f'rot1-{p}-{k}-',dir=args.tmp) as tmp:
        f=pathlib.Path(tmp); cnf=f/'input.cnf'; lrat=f/'proof.lrat'
        nv,nc=make(case,cnf); result.update(variables=nv,clauses=nc,cnf_sha256=sha(cnf))
        cmd=[args.cadical,'--lrat']+([] if args.binary else ['--no-binary'])+['-t',str(args.seconds),str(cnf),str(lrat)]
        r=subprocess.run(cmd,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
        if r.returncode==10:
            result.update(status='SAT',code=verify_sat(case,r.stdout));return result
        if r.returncode!=20:
            result.update(status='UNKNOWN',exit=r.returncode);return result
        result.update(proof_bytes=lrat.stat().st_size,proof_sha256=sha(lrat))
        r=subprocess.run([args.lean,'--run',str(args.checker),str(cnf),str(lrat)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
        if r.returncode!=0 or 'LRAT VERIFIED' not in r.stdout:
            result.update(status='CHECK_FAILED',checker_output=r.stdout[-1000:]);return result
        result.update(status='UNSAT_LRAT',checker_output=r.stdout.strip()); return result

def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--cadical',default='cadical');ap.add_argument('--lean',default='lean');ap.add_argument('--checker',type=pathlib.Path,default=pathlib.Path(__file__).with_name('rotation_lrat.lean'));ap.add_argument('--seconds',type=int,default=180);ap.add_argument('--jobs',type=int,default=1);ap.add_argument('--tmp',default=None);ap.add_argument('--from-profile',type=int,default=0);ap.add_argument('--to-profile',type=int,default=52);ap.add_argument('--binary',action='store_true');ap.add_argument('--list',action='store_true');ap.add_argument('--cases',help='comma-separated profile.case selectors');args=ap.parse_args()
    allcases=list(cases()); sel=[c for c in allcases if args.from_profile<=c[0]<args.to_profile and (not args.cases or f'{c[0]}.{c[1]}' in args.cases.split(','))]
    print(json.dumps(dict(profiles=len(P),all_cases=len(allcases),selected=len(sel))),flush=True)
    if args.list:
        for c in sel:print(*c)
        return
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as ex:
        fut={ex.submit(solve,c,args):c for c in sel}
        for f in concurrent.futures.as_completed(fut):
            r=f.result();print(json.dumps(r,sort_keys=True),flush=True)
            if r['status']=='SAT':
                for h in fut:h.cancel()
                return
if __name__=='__main__': main()
