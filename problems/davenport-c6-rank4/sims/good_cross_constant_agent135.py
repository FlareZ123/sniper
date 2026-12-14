"""Certificate checker for the constant-projection good-cross exclusion.

Uses only the standard library and good_cross_two_inactive_agent135.py for
the already-published exact affine normalization and Krawtchouk primitives.
No Gaussian rank search is performed. Proof note: good-cross-constant-agent135.md.
"""
import good_cross_two_inactive_agent135 as core
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import gcd
from pathlib import Path
import json

def placement(g):return ((4,8,12),(8,4,12),(8,12,4))[g]

def descriptor(key):
    kind,g,c,side=key
    if kind=='one_equal':
        I,J,G=(4,8,12) if g==0 else (8,12,4)
        groups=((I,3,(0,1)),(J,3,(2,-1)),(5,1,(3,0)),(G,1,(3,0)))
        return groups,2,3,((0,1),(2,-1),(-1,1),(-3,1),(1,1)),()
    if kind=='zero_equal':
        I,J,G=placement(g)
        return ((I,1,(0,-3)),(J,3,(0,1)),(5,3,(1,0)),(G,3,(1,0))),3,1,((0,1),(-1,1),(1,3)),()
    if kind=='zero_one':
        I,J,G=placement(g)
        if side==0:
            groups=((I,1,(1,0,-1)),(J,3,(0,0,1)),(5,2*c,(0,1,0)),(5,1,(2*c,-2*c,-2)),(G,3,(1,0,0)))
            forbidden=((0,1,0),(-1,1,0),(0,0,1),(1,0,-1),(2*c,1-2*c,-2))
            root=((2*c,-2*c-1,-2),)
        else:
            groups=((I,1,(0,1,-1)),(J,3,(0,0,1)),(G,2*c,(0,1,0)),(G,1,(0,1,0)),(5,2,(1,0,0)),(5,1,(2*c+2,-2*c-2,-2)))
            forbidden=((0,1,0),(-1,1,0),(0,0,1),(0,1,-1),(2*c+3,-2*c-2,-2))
            root=((2*c+1,-2*c-2,-2),)
        return groups,c+2,1,forbidden,root
    if kind=='one_one':
        I,J,G=(4,8,12) if g==0 else (8,12,4)
        if side==0:
            a,d=2*c,2*c+1
            groups=((I,3,(0,1)),(J,3,(d,-1)),(5,2*c,(a,0)),(5,1,(a,0)),(G,3,(d,0)))
            forbidden=((0,1),(d,-1),(a,0),(d,0))
        else:
            a,d=2*c+3,2*c+4
            groups=((I,3,(0,1)),(J,3,(a,-1)),(G,2*c,(a,0)),(G,1,(a,0)),(5,3,(d,0)))
            forbidden=((0,1),(a,-1),(a,0),(d,0))
        return groups,c+3,d,forbidden,()
    assert kind=='all_small'
    if g==0:
        groups=((4,1,(3,-3,-3)),(8,3,(0,1,0)),(12,3,(0,0,1)),(5,3,(1,0,0)))
        return groups,3,1,((3,-3,-3),(0,1,0),(0,0,1)),()
    if g==1:
        groups=((4,3,(0,1,0)),(8,1,(3,-3,-3)),(12,3,(0,0,1)),(5,3,(1,0,0)))
        return groups,3,1,((3,-3,-3),(0,1,0),(0,0,1)),()
    groups=((4,3,(0,3,0)),(8,3,(0,0,3)),(12,3,(5,-3,-3)),(5,3,(3,0,0)))
    return groups,4,3,((0,1,0),(0,0,1),(5,-3,-3)),()

@lru_cache(None)
def rows(key):
    groups,C,factor,forbidden,root=descriptor(key);ns=[n for t,n,a in groups];out=[]
    total=tuple(sum(n*a[j] for t,n,a in groups) for j in range(len(groups[0][2])))
    assert total==(2*factor*C,)+(0,)*(len(total)-1)
    for k in product(*(range(n+1) for n in ns)):
        if k>tuple(n-i for n,i in zip(ns,k)):continue
        S=tuple(sum(i*a[j] for i,(t,n,a) in zip(k,groups)) for j in range(len(total)))
        out.append((k,tuple((S[0]-2*factor*h,)+S[1:] for h in range(1,C))))
    return tuple(out)

@lru_cache(None)
def matrix(key,Q):
    groups,C,factor,forbidden,root=descriptor(key);ns=[n for t,n,a in groups];ts=[t for t,n,a in groups]
    assert len(set(Q))==len(Q) and set(Q)<=set(core.U)
    r=len(Q);G=tuple(sum(core.hit(w,g)*(1-2*(g in Q)) for g in core.U) for w in range(16))
    assert 0<=r<=4 and min(G)>=0
    cols=tuple(j for j in product(*(range(n+1) for n in ns))
               if sum(j)%2==r%2 and any(G[w]+sum(n-v if core.hit(w,t) else v
               for n,v,t in zip(ns,j,ts))<=4-r for w in range(16)))
    return tuple(tuple(core.mul(core.kraw(n,jj,kk) for n,jj,kk in zip(ns,j,k))
                       for j in cols) for k,_ in rows(key))

def admissible(key,p):
    kind,g,c,side=key
    return p>=7 and (p>2*c if kind=='zero_one' else p>=2*c+3 if kind=='one_one' else True)

def check_tree(data):
    key=tuple(data['key']);p=data['p'];groups,C,factor,forbidden,root=descriptor(key)
    assert data['ok'] and not data['leaves']
    if p:
        assert admissible(key,p) and core.factors(p)=={p}
        assert 0<p-C<p and all(0<n<p for t,n,a in groups) and gcd(factor,p)==1
    certs={}
    for R,vi,Q,weights,rhs,branches in data['certs']:
        R=tuple(tuple(F(*x) for x in row) for row in R) if not p else tuple(map(tuple,R))
        assert R not in certs and vi==0
        certs[R]=(tuple(Q),tuple(map(tuple,weights)),rhs,tuple(map(tuple,branches)))
    exc=set();visited=set();used=set();void=0
    def visit(forms):
        nonlocal void
        R,ex=core.rref(forms,p);exc.update(ex)
        if R in visited:return
        visited.add(R)
        if any(row[0] and not any(row[1:]) for row in R) or any(not any(core.reduce(f,R,p)) for f in forbidden):
            void+=1;return
        assert R in certs,('unclosed affine leaf',key,p,R)
        used.add(R);Q,weights,rhs,claimed=certs[R];M=matrix(key,Q)
        assert len(dict(weights))==len(weights) and all(a for i,a in weights)
        assert all(0<=i<len(M) for i,a in weights)
        endpoint=sum(a for i,a in weights if i==0)
        lhs=[sum(a*M[i][j] for i,a in weights) for j in range(len(M[0]))]
        if p:assert all(x%p==0 for x in lhs) and endpoint%p==rhs%p!=0
        else:assert not any(lhs) and endpoint==rhs!=0
        if not p:exc.update(core.factors(rhs))
        branches=set()
        for i,a in weights:
            for f in rows(key)[i][1]:
                f=core.reduce(f,R,p);assert any(f),('unavailable row',key,p,R,i)
                if any(f[1:]):branches.add(core.canonical(f,p,exc))
                elif not p:exc.update(core.factors(f[0].numerator)|core.factors(f[0].denominator))
        assert branches==set(claimed)
        rr=tuple(core.canonical(row,p,exc) for row in R)
        for f in sorted(branches):visit(rr+(f,))
    visit(root)
    assert used==set(certs) and len(visited)==data['nodes']
    if not p:assert exc<=set(data['exceptions'])
    return len(visited),len(used),void

def interval_remainder_two():
    count=0
    for c in range(8,24):
        for p in range(2*c+2,7*(c+1)+1):
            for d in range(1,p):
                if d==p-1 or gcd(d,p)!=1:continue
                assert sum(1<=d*x%p<=p-c-2 for x in range(1,c+1))>=3
                count+=1
    assert count==63482
    return count

def main():
    assert __debug__
    packet=json.loads(Path(__file__).with_suffix('.json').read_text())
    expected={('zero_equal',g,0,0) for g in range(3)}|{('all_small',g,0,0) for g in range(3)}|{('one_equal',g,0,0) for g in range(2)}
    expected|={('zero_one',g,c,s) for g in range(3) for c in range(1,7) for s in (0,1) if c>=2 or s==0}
    expected|={('one_one',g,c,s) for g in range(2) for c in range(1,8) for s in (0,1) if c>=2 or s==0}
    rats={tuple(d['key']):d for d in packet['rational']};mods={(tuple(d['key']),d['p']):d for d in packet['modular']}
    assert set(rats)==expected and len(rats)==len(packet['rational'])==67
    needed={(k,p) for k,d in rats.items() for p in d['exceptions'] if admissible(k,p)}
    assert set(mods)==needed and len(mods)==len(packet['modular'])
    rn=rd=mn=md=void=0
    for d in rats.values():
        n,c,v=check_tree(d);rn+=n;rd+=c;void+=v
    for d in mods.values():
        n,c,v=check_tree(d);mn+=n;md+=c;void+=v
    print('PASS:',len(rats),'rational trees,',rn,'nodes,',rd,'integer duals;',len(mods),
          'exceptional-field trees,',mn,'nodes,',md,'modular duals;',void,'void leaves;',
          interval_remainder_two(),'two-deficit interval cases')

if __name__=='__main__':main()
