#!/usr/bin/env python3
"""Exact cover/endpoint certificate for odd r*p^2*q^2. No dependencies.
With --lean emit the finite Boolean cover implication (kernel checkable).
Each polynomial is a dict exponent-triple -> integer coefficient.
"""
from itertools import product, combinations_with_replacement
import sys

B=list(product(range(2),range(3),range(3)))
N=len(B)
idx={v:i for i,v in enumerate(B)}

def minimal(xs):
    out=[]
    for s in sorted(set(xs),key=lambda x:(x.bit_count(),x)):
        if not any(t&s==t for t in out):out.append(s)
    return sorted(out)

def requirements():
    req=[[] for _ in B]
    for i,j in combinations_with_replacement(range(N),2):
        x,y=B[i],B[j]
        for z in product(*(range(a+1) if a==b else [max(a,b)] for a,b in zip(x,y))):
            req[idx[z]].append((1<<i)|(1<<j))
    req += [[1<<i for i,x in enumerate(B) if x[k]==[1,2,2][k] and sum(a>0 for a in x)>=2] for k in range(3)]
    return [minimal(row) for row in req]

R=requirements()
# Antichain product, starting from the empty conjunction.
M=[0]
for row in R:M=minimal(s|t for s in M for t in row)
assert len(M)==101

def con(n):return {(0,0,0):n}
def var(i):return {tuple(int(j==i) for j in range(3)):1}
def add(*ps):
    v={}
    for p in ps:
        for e,c in p.items():v[e]=v.get(e,0)+c
    return {e:c for e,c in v.items() if c}
def neg(p):return {e:-c for e,c in p.items()}
def sub(p,q):return add(p,neg(q))
def mul(*ps):
    v=con(1)
    for p in ps:
        w={}
        for e,c in v.items():
            for f,d in p.items():
                g=tuple(x+y for x,y in zip(e,f));w[g]=w.get(g,0)+c*d
        v={e:c for e,c in w.items() if c}
    return v
def phi(p,a):return con(1) if a==0 else sub(p,con(1)) if a==1 else mul(p,sub(p,con(1)))
def rank(s,r,p,q):return add(*(mul(*(phi(v,a) for v,a in zip((r,p,q),B[i]))) for i in range(N) if s>>i&1))
def small(r,p,q):return add(mul(p,p,r),mul(q,q),con(-1))
def large(r,p,q):return add(mul(p,p,q,q),r,con(-1))
def gap(s,r,p,q,f):return sub(rank(s,r,p,q),f(r,p,q))

def check():
    x,y,z=map(var,range(3));p=add(x,con(3));q=add(p,y,con(2));r=add(p,y,con(2));qmid=add(r,z,con(2))
    rsmall=add(x,con(3));psmall=add(rsmall,y,con(2));qsmall=add(psmall,z,con(2))
    q2=mul(q,q);lo=add(q,con(2));mid=add(q2,con(-2));hi=add(q2,con(2))
    failures=[]
    for s in M:
        tests=[gap(s,r,p,qmid,small),gap(s,lo,p,q,small),gap(s,mid,p,q,small),gap(s,hi,p,q,large),sub(gap(s,con(2),p,q,large),gap(s,con(1),p,q,large)),gap(s,rsmall,psmall,qsmall,small)]
        for i,t in enumerate(tests):
            if any(c<0 for c in t.values()):failures.append((s,i,t))
    assert {(s,i) for s,i,_ in failures}=={(4592,3),(36976,2)}
    for s,i,t in failures:
        assert t[(0,0,0)]==-1 and t[(1,0,0)]>=23
        assert all(c>=0 for e,c in t.items() if any(e))
    # Verify the explicit endpoint polynomials and their r slopes.
    r,p,q=map(var,range(3))
    assert rank(4592,r,p,q)==add(mul(p,p,q,q),mul(p,r),mul(con(-2),p),neg(mul(q,q)),neg(r),con(2))
    assert rank(36976,r,p,q)==add(mul(p,p,r),mul(p,q,q),mul(con(-2),p),neg(mul(q,q)),neg(r),con(2))
    # Subgroup projection of the only possible subtarget minimal mask.
    assert { (i,max(j-1,0),k) for n,(i,j,k) in enumerate(B) if 36976>>n&1 }=={(0,0,1),(0,0,2),(0,1,0),(1,0,0),(1,1,0)}
    # Independent exhaustive truth-table check of the antichain implication.
    count=0
    for s in range(1<<N):
        a=all(any(t&s==t for t in row) for row in R)
        b=any(t&s==t for t in M)
        assert a==b
        count+=a
    assert count==235608
    print('101 minimal masks; 235608 admissible masks; 606 exact polynomial tests; two endpoint exceptions; projection verified')

def emit_lean():
    args=' '.join(f'b{i}' for i in range(N))
    def dnf(row):return '('+' || '.join('('+' && '.join(f'b{i}' for i in range(N) if s>>i&1)+')' for s in row)+')'
    print('import Lean\n\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n\nnamespace SquareSquare36\n')
    print(f'def admissible ({args} : Bool) : Bool :=\n    '+' &&\n    '.join(map(dnf,R)))
    print(f'def containsMinimal (_b0 {args[3:]} : Bool) : Bool :=\n    '+dnf(M))
    print(f'theorem covers_minimal ({args} : Bool)\n    (hc : admissible {args} = true) :\n    containsMinimal {args} = true := by')
    def emit(t,f,indent):
        sp=' '*indent
        if any(not any(not(s&f) for s in row) for row in R):print(sp+'simp [admissible] at hc');return
        if any(s&t==s for s in M):print(sp+'simp [containsMinimal]');return
        left=[s&~t for s in M if not(s&f)]
        candidates=[i for i in range(N) if not((t|f)>>i&1)]
        i=max(candidates,key=lambda i:(sum(2**(8-s.bit_count()) for s in left if s>>i&1),i))
        print(sp+f'cases b{i}');print(sp+'·');emit(t,f|1<<i,indent+2);print(sp+'·');emit(t|1<<i,f,indent+2)
    emit(0,0,2)
    print('\n#print axioms covers_minimal\nend SquareSquare36')

if __name__=='__main__':
    emit_lean() if '--lean' in sys.argv else check()
