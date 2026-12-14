"""Literal certificate for a 3+1 arbitrary mass-one triple.

Agent135, 14 December 2026. No rank search. The only imported repository
code consists of exact affine/Krawtchouk arithmetic primitives; E and U
are explicitly the 3+1 support, not the good-cross support.

The eight-position construction requires p>=7, m4>=1, m8>=0,
m5=0, m6=1, and total marked mass p. Types4 and8 are pure with
their common quotient scalar normalized to1. One type4 pair is split;
the other p-2 bulk pairs form the pool.

Pure leaves a=b=c use the FULL constant-projection 3+1 exclusion,
obtained from the pure one-large-row and all-small-pure theorems.
See the companion analytic bridge for those mathematical dependencies.
"""
import good_cross_two_inactive_agent135 as core
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from pathlib import Path
import json

E=(4,5,6,8)
U=tuple(g for g in range(4,16) if g not in E)
GROUPS=((4,3,(1,0,0,0)),(5,1,(0,-1,-1,-1)),
        (6,1,(0,1,0,0)),(6,1,(0,0,1,0)),
        (6,1,(0,0,0,1)),(8,1,(1,0,0,0)))
C=2
FORBIDDEN=((0,1,1,1),)
PURE=((0,1,-1,0),(0,1,0,-1))

def freeze(x):
    return tuple(map(freeze,x)) if isinstance(x,list) else x

@lru_cache(None)
def rows():
    ns=[n for t,n,a in GROUPS];out=[]
    total=tuple(sum(n*a[j] for t,n,a in GROUPS) for j in range(4))
    assert total==(2*C,0,0,0)
    for k in product(*(range(n+1) for n in ns)):
        if k>tuple(n-i for n,i in zip(ns,k)):continue
        S=tuple(sum(i*a[j] for i,(t,n,a) in zip(k,GROUPS)) for j in range(4))
        out.append((k,(S[0]-2,)+S[1:]))
    assert len(out)==64 and out[0][0]==(0,)*6
    return tuple(out)

@lru_cache(None)
def matrix(Q):
    ns=[n for t,n,a in GROUPS];ts=[t for t,n,a in GROUPS]
    assert len(set(Q))==len(Q) and set(Q)<=set(U)
    r=len(Q);G=tuple(sum(core.hit(w,g)*(1-2*(g in Q)) for g in U) for w in range(16))
    assert 0<=r<=4 and min(G)>=0
    cols=tuple(j for j in product(*(range(n+1) for n in ns))
               if sum(j)%2==r%2 and any(G[w]+sum(n-v if core.hit(w,t) else v
               for n,v,t in zip(ns,j,ts))<=4-r for w in range(16)))
    return tuple(tuple(core.mul(core.kraw(n,jj,kk) for n,jj,kk in zip(ns,j,k))
                       for j in cols) for k,_ in rows())

def read_subspace(R,p):
    return tuple(tuple(F(*x) for x in row) for row in R) if not p else tuple(map(tuple,R))

def check_tree(data):
    p=data['p'];assert p in (0,7)
    assert data['ok'] and not data['leaves']
    assert freeze(data['groups'])==GROUPS and data['C']==C
    assert freeze(data['forbidden'])==FORBIDDEN
    if p:assert 0<p-C<p and all(0<n<p for t,n,a in GROUPS)
    certs={}
    for R,vi,Q,weights,rhs,branches in data['certs']:
        R=read_subspace(R,p);assert R not in certs and vi==0
        certs[R]=(tuple(Q),tuple(map(tuple,weights)),rhs,tuple(map(tuple,branches)))
    pure={read_subspace(R,p) for R in data['pure']}
    assert len(pure)==len(data['pure'])==6
    exc=set();visited=set();used=set();used_pure=set();void=0
    def visit(forms=()):
        nonlocal void
        R,ex=core.rref(forms,p);exc.update(ex)
        if R in visited:return
        visited.add(R)
        # Match the generator's order: pure leaves were cut before its
        # ordinary-node counter and before its forbidden-form check.
        if all(not any(core.reduce(f,R,p)) for f in PURE):
            assert R in pure;used_pure.add(R);return
        if any(row[0] and not any(row[1:]) for row in R) or any(not any(core.reduce(f,R,p)) for f in FORBIDDEN):
            void+=1;return
        assert R in certs,('unclosed affine leaf',p,R)
        used.add(R);Q,weights,rhs,claimed=certs[R];M=matrix(Q)
        assert len(dict(weights))==len(weights) and all(a for i,a in weights)
        assert all(0<=i<len(M) for i,a in weights)
        endpoint=sum(a for i,a in weights if i==0)
        lhs=[sum(a*M[i][j] for i,a in weights) for j in range(len(M[0]))]
        if p:assert all(x%p==0 for x in lhs) and endpoint%p==rhs%p!=0
        else:assert not any(lhs) and endpoint==rhs!=0
        if not p:exc.update(core.factors(rhs))
        branches=set()
        for i,a in weights:
            f=core.reduce(rows()[i][1],R,p)
            assert any(f),('unavailable row',p,R,i)
            if any(f[1:]):branches.add(core.canonical(f,p,exc))
            elif not p:exc.update(core.factors(f[0].numerator)|core.factors(f[0].denominator))
        assert branches==set(claimed)
        rr=tuple(core.canonical(row,p,exc) for row in R)
        for f in sorted(branches):visit(rr+(f,))
    visit()
    assert used==set(certs) and used_pure==pure
    assert len(visited)==data['nodes']+len(used_pure)
    assert data['nodes']==len(used)+void
    if not p:assert exc<=set(data['exceptions'])=={2,3,5,7}
    return data['nodes'],len(used),len(used_pure),void,len(visited)

def main():
    if not __debug__:raise RuntimeError('Run without -O: certificate assertions must be enabled')
    packet=json.loads(Path(__file__).with_suffix('.json').read_text())
    assert packet['support']==list(E) and packet['minimum_prime']==7
    trees={d['p']:d for d in packet['trees']};assert set(trees)=={0,7} and len(packet['trees'])==2
    assert {p for p in trees[0]['exceptions'] if p>=7}=={7}
    r=check_tree(trees[0]);m=check_tree(trees[7])
    assert r==(413,403,6,10,419) and m==(334,326,6,8,340)
    print('PASS: rational',r[0],'ordinary nodes,',r[1],'integer duals,',r[2],'pure leaves,',r[3],'void leaves;',
          'F7',m[0],'ordinary nodes,',m[1],'modular duals,',m[2],'pure leaves,',m[3],'void leaves;',
          r[4]+m[4],'total subspaces; all-prime exceptions {2,3,5,7}')

if __name__=='__main__':main()
