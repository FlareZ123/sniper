from functools import reduce
from math import gcd
from collections import Counter

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def neg(a): return tuple(-x for x in a)
def mul(a,c): return tuple(x*c for x in a)

def project(vs,rel):
    p=next(i for i,t in enumerate(rel) if t)
    q=rel[p]
    out=tuple(tuple(q*v[i]-v[p]*rel[i] for i in range(len(rel)) if i!=p) for v in vs)
    g=reduce(gcd,(abs(x) for v in out for x in v),0)
    return tuple(tuple(x//g for x in v) for v in out) if g>1 else out

def run(m,center):
    d=m+1
    basis=[tuple(int(i==j) for j in range(d)) for i in range(d)]
    B=tuple(basis[:m])+tuple(neg(v) for v in basis[:m])+((0,)*d,)*center
    x=basis[m]
    initial=B+(x,)
    seen=set(); stats=Counter(); winners=[]
    def dfs(vs):
        d=len(vs[0]);stats['calls']+=1
        if d<2:stats['low_dimension']+=1;return
        if vs in seen:stats['duplicate']+=1;return
        seen.add(vs);stats['states_d'+str(d)]+=1
        if len(set(vs))!=len(vs):stats['coincidence']+=1;return
        B,x=vs[:-1],vs[-1]
        sums={add(b,c) for b in B for c in B}
        if add(x,x) in sums:stats['forbidden_double']+=1;return
        missing=[add(x,b) for b in B if add(x,b) not in sums]
        if not missing:stats['witness']+=1;winners.append(vs);return
        if d==2:stats['no_room']+=1;return
        z=missing[0]
        for t in sorted(sums):dfs(project(vs,sub(z,t)))
    if center:
        dfs(project(initial,sub(x,mul(basis[0],2))))
        if m>=2:dfs(project(initial,sub(x,add(basis[0],basis[1]))))
    else:dfs(initial)
    print(m,center,dict(sorted(stats.items())),flush=True)
    assert not winners
    return stats

if __name__=='__main__':
    a=run(4,0); b=run(4,1)
    assert (a['calls'], a['duplicate'], a['coincidence'], a['forbidden_double'], a['no_room']) == (14807,3617,3435,3019,4260)
    assert (b['calls'], b['duplicate'], b['coincidence'], b['forbidden_double'], b['no_room']) == (1540,283,343,323,553)
    print("PASS: exact symmetric-plus-one rank-two exclusion")
