#!/usr/bin/env python3
"""Independent polynomial quotient and relation certificates for the exact sieve.
Reads completed full_degree53.cpp shards; independently checks each reported
finalist's old-core ranks, finds a literal determinant-relation witness in an
outside direction, and emits exact Lean-readable data. Does not itself prove
that the optimized C++ sieve emitted every finalist.
"""
from pathlib import Path
from itertools import product
from collections import Counter
import sys, re, json, argparse
Q=3**8
P=[3**i for i in range(9)]

def coeff(a,n=8): return [(a//3**i)%3 for i in range(n)]
def enc(a): return sum((v%3)*3**i for i,v in enumerate(a))
def add(a,b): return enc([x+y for x,y in zip(coeff(a),coeff(b))])
def sub(a,b): return enc([x-y for x,y in zip(coeff(a),coeff(b))])
def scale(a,c): return enc([c*x for x in coeff(a)])
def mul(a,b):
    z=[0]*15
    for i,x in enumerate(coeff(a)):
        for j,y in enumerate(coeff(b)): z[i+j]+=x*y
    for i in range(14,7,-1):
        z[i-8]+=z[i]; z[i-5]+=2*z[i]
    return enc(z[:8])
def power(a,k):
    b=1
    while k:
        if k&1: b=mul(a,b)
        a=mul(a,a); k//=2
    return b

def lin(xs,u):
    t=0
    for x,c in zip(xs,u): t=add(t,scale(x,c))
    return t

def normalized(n):
    for u in product(range(3),repeat=n):
        if next((c for c in u if c),0)==1: yield u

def columns(r,x,y,u):
    a,b=lin(x,u),lin(y,u)
    j=next(i for i,c in enumerate(u) if c)
    I=[i for i in range(5) if i!=j]
    d=[sub(mul(a,y[i]),mul(b,x[i])) for i in I]
    return j,I,d+[mul(r,v) for v in d]

def elimination(xs):
    """Returns rank and one nonzero relation using independent coefficient rows."""
    piv={}; rel=None
    for i,x in enumerate(xs):
        z=coeff(x); a=[int(j==i) for j in range(len(xs))]
        for j in range(8):
            c=z[j]%3
            if not c: continue
            if j not in piv:
                piv[j]=([(c*v)%3 for v in z],[(c*v)%3 for v in a]); break
            w,b=piv[j]; z=[(v-c*t)%3 for v,t in zip(z,w)]; a=[(v-c*t)%3 for v,t in zip(a,b)]
        else:
            assert any(a)
            if rel is None: rel=a
    return len(piv),rel

def verify_row(row):
    i,r,b,c,d,bad,rr=row
    x=[power(r,j) for j in range(5)]; y=[0,1,b,c,d]
    # The outer-direction certificate alone is enough to reject each finalist.
    # The checks of all 40 core directions are additional independent diagnostics.
    assert all(elimination(columns(r,x,y,u+(0,))[2])[0]==8 for u in normalized(4)),row
    if bad==-1:
        assert rr==8 and all(elimination(columns(r,x,y,u)[2])[0]==8 for u in normalized(5))
        return None
    u=coeff(bad,5); j,I,A=columns(r,x,y,u)
    assert u[-1] and u[j]==1
    rank,rel=elimination(A); assert rank==rr<8 and rel is not None
    v=[0]*5; w=[0]*5
    for k,index in enumerate(I): v[index]=rel[k]; w[index]=rel[4+k]
    assert v[j]==w[j]==0 and (any(v) or any(w))
    a,b0=lin(x,u),lin(y,u)
    X=add(lin(x,v),mul(r,lin(x,w))); Y=add(lin(y,v),mul(r,lin(y,w)))
    assert sub(mul(a,Y),mul(b0,X))==0
    return [r,b,c,d,bad,enc(v),enc(w),j]

def orbit_representatives():
    cycle=[1]
    for _ in range(1,Q-1): cycle.append(mul(cycle[-1],3))
    assert len(set(cycle))==Q-1 and 0 not in cycle and mul(cycle[-1],3)==1
    inverse={a:cycle[(-i)%(Q-1)] for i,a in enumerate(cycle)}
    cube=[mul(mul(a,a),a) for a in range(Q)]
    full={a for a in range(Q) if cube[cube[cube[cube[a]]]]!=a}
    assert len(full)==6480
    unseen=set(full); reps=[]; sizes=[]
    while unseen:
        a=min(unseen); orbit={a}; todo=[a]
        for b in todo:
            for c in (add(b,1),scale(b,2),inverse[b],cube[b]):
                assert c in full
                if c not in orbit: orbit.add(c); todo.append(c)
        assert orbit<=unseen
        reps.append(a); sizes.append(len(orbit)); unseen-=orbit
    assert len(reps)==38 and sum(sizes)==6480
    return reps,sizes

def main(paths, cert_path):
    rows=[]; seen=set(); records=[]; stats=Counter(); totals=[]
    for path in sorted(paths,key=lambda p:int(re.search(r'ratio-(\d+)',str(p)).group(1))):
        lines=Path(path).read_text().splitlines(); m=re.fullmatch(r'ratio index=(\d+) r=(\d+) start=0 end=6561',lines[0]); assert m,path
        i,r=map(int,m.groups()); assert 0<=i<38 and i not in seen; seen.add(i)
        s={k:int(v) for k,v in re.findall(r'(\w+)=(\d+)(?: |$)',lines[-1])}
        fs=[]
        for ln in lines[1:-1]:
            assert ln.startswith('FINALIST ')
            row=tuple(map(int,ln.split()[1:])); assert len(row)==7 and row[:2]==(i,r); fs.append(row)
        assert len(fs)==s['fullcore'] and len(fs)==len(set(fs)) and sum(row[5]==-1 for row in fs)==s['good']
        totals.append((i,r,s)); records.extend(fs); stats.update(s)
    # Independent polynomial-basis orbit coverage, including all omitted ratios.
    reps,sizes=orbit_representatives()
    assert all(r==reps[idx] for idx,r,s in totals)
    print('orbit_representatives',','.join(map(str,reps)),flush=True)
    print('orbit_sizes',','.join(map(str,sizes)),flush=True)
    certs=[]
    for n,row in enumerate(sorted(records)):
        a=verify_row(row)
        if a is not None: certs.append(a)
        if (n+1)%100==0: print('verified',n+1,flush=True)
    assert len({tuple(a[:5]) for a in certs})==len(certs)
    print('complete_ratio_indices',','.join(str(i) for i in sorted(seen)),flush=True)
    print('finalists',len(records),'negative',len(certs),'positive',len(records)-len(certs),flush=True)
    keys=['cores3','f3visit','split3','cores4','f4after','fullcore','good','maskcalls']
    print('index r '+' '.join(keys),flush=True)
    for i,r,s in totals: print(i,r,*(s[k] for k in keys),flush=True)
    print('TOTAL',*(stats[k] for k in keys),flush=True)
    Path(cert_path).write_text(json.dumps(certs,separators=(',',':'))+'\n')
    if len(seen)!=38: print('INCOMPLETE CENSUS',flush=True)
if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('paths',nargs='+')
    parser.add_argument('--certs',default='full-degree-certs53.json')
    args=parser.parse_args()
    main(args.paths,args.certs)
