#!/usr/bin/env python3
"""Certificate discovery, not trusted by the proof. NumPy/SciPy required.
Use: python search.py 5 20 ; python search.py 6 20 ; python search.py 7 20 --lift
Prints exact group counts. Writes best partial/full JSON to current directory.
"""
import argparse
from fractions import Fraction
import json
from pathlib import Path
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import maximum_bipartite_matching
from verify import compositions, tails, load

def data(d, limit):
    safe, inc, exc = [], [], []
    for n in range(limit+1):
        for a in compositions(n,d):
            c = np.array(tails(a))
            inside = n < d or (n == d and next((x for x in a if x != 1), 2) > 1)
            if inside:
                (safe if max(c)<=0 else inc).append((a,c))
            elif min(c)<0:
                exc.append((a,c))
    return safe,inc,exc

def certify(weights, cs):
    return all(sum(weights[i]*int(cs[i,j]) for i in range(len(weights)))<=0
               for j in range(len(cs[0])))

def build(d, limit, tries, lift):
    safe,inc,exc = data(d,limit)
    fixed = []
    if lift:
        prev = load(d-1)
        assert max(sum(a) for G in prev for a,n,m in G)<=d
        fixed = [[((d-sum(a),*a),n,m) for a,n,m in G] for G in prev]
        used0 = {a for G in fixed for a,n,m in G}
        safe = [(a,c) for a,c in safe if sum(a)<d]
        inc = [(a,c) for a,c in inc if sum(a)<d]
        exc = [(a,c) for a,c in exc if a not in used0]
    A = np.array([c for a,c in inc])
    B = np.array([c for a,c in exc])
    neighbors = []
    for a in A:
        valid = np.all((B<0)|(a<=0),axis=1)
        lo = np.max(np.where(B<0,a/np.where(B<0,-B,1),-np.inf),axis=1)
        hi = np.min(np.where(B>0,-a/np.where(B>0,B,1),np.inf),axis=1)
        neighbors.append(np.flatnonzero(valid&(hi>0)&(np.maximum(0,lo)<=hi)))
    zero = [i for i in range(len(A)) if not len(neighbors[i])]
    rng = np.random.default_rng(42+d)
    best = 0
    target = len(fixed)+len(safe)+len(inc)
    for trial in range(tries):
        used,done = set(),set()
        groups = fixed + [[(a,1,1)] for a,c in safe]
        def lp(i):
            a = A[i]
            js = np.array([j for j in range(len(B)) if j not in used and
                           (lift or a[0]<0 or B[j,0]==0)],dtype=int)
            if len(js)==0:
                return False
            z = linprog(0.5+rng.random(len(js)),A_ub=B[js].T,b_ub=-a,
                        bounds=(0,None),method="highs")
            if not z.success:
                return False
            inds=np.flatnonzero(z.x>1e-8)
            idx=js[inds]
            w=[Fraction(float(z.x[j])).limit_denominator(100000) for j in inds]
            if not certify([1,*w],np.array([a,*B[idx]])):
                return False
            used.update(idx.tolist())
            groups.append([(inc[i][0],1,1),*[(exc[j][0],v.numerator,v.denominator)
                                             for j,v in zip(idx,w)]])
            done.add(i)
            return True
        hard=zero.copy()
        rng.shuffle(hard)
        hard.sort(key=lambda i:-A[i,0])
        for i in hard:
            lp(i)
        rest=[i for i in range(len(A)) if i not in done]
        rng.shuffle(rest)
        available=[j for j in range(len(B)) if j not in used]
        rng.shuffle(available)
        jmap={j:k for k,j in enumerate(available)}
        rows,cols=[],[]
        for k,i in enumerate(rest):
            js=[jmap[j] for j in neighbors[i] if j in jmap]
            rows.extend([k]*len(js))
            cols.extend(js)
        m=maximum_bipartite_matching(csr_matrix((np.ones(len(rows)),(rows,cols)),
                   shape=(len(rest),len(available))),perm_type="column")
        unmatched=[]
        for k,l in enumerate(m):
            i=rest[k]
            if l>=0:
                j=available[l]
                a,b=A[i],B[j]
                low=max([Fraction(int(a[k]),int(-b[k])) for k in range(d) if b[k]<0]+[Fraction(0)])
                assert low>0 and certify([1,low],np.array([a,b]))
                groups.append([(inc[i][0],1,1),(exc[j][0],low.numerator,low.denominator)])
                used.add(j)
                done.add(i)
            else:
                unmatched.append(i)
        rng.shuffle(unmatched)
        unmatched.sort(key=lambda i:-A[i,0])
        for i in unmatched:
            lp(i)
        if len(groups)>best:
            best=len(groups)
            print("trial",trial,"groups",best,"target",target,flush=True)
            Path(f"groups-search-{d}.json").write_text(json.dumps(groups,separators=(",",":")))
        if best==target:
            return

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("d",type=int)
    p.add_argument("tries",type=int)
    p.add_argument("--lift",action="store_true")
    p.add_argument("--limit",type=int)
    a=p.parse_args()
    build(a.d,a.limit or a.d+1,a.tries,a.lift)
