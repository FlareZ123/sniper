#!/usr/bin/env python3
"""Finite checks for lossless nearest-codeword reduction and subdivided wheel.
Prime-field test arithmetic; analytic theorem holds over every finite field.
"""
from itertools import product, combinations
from random import Random
from shifted_wheel31 import rank, norm, wt


def evaluate(cols, x, q):
    return tuple(sum(a*b for a,b in zip(c,x)) % q for c in cols)


def labels(cols,q):
    return product(range(q),repeat=len(cols[0]))


def marked_min(cols,q):
    return min(wt(evaluate(cols,x,q)) for x in labels(cols,q) if x[0]==1)


def null_vector(rows,r,q):
    """One nonzero solution of rows*x=0, or None."""
    piv={}
    for row in rows:
        x=list(row)
        for j in sorted(piv):
            b=x[j]
            if b: x=[(u-b*v)%q for u,v in zip(x,piv[j])]
        if any(x):
            j=next(i for i,t in enumerate(x) if t)
            b=pow(x[j],-1,q); piv[j]=[b*t%q for t in x]
    free=next((i for i in range(r) if i not in piv),None)
    if free is None: return None
    x=[0]*r; x[free]=1
    for j in sorted(piv,reverse=True):
        x[j]=-sum(a*b for a,b in zip(piv[j],x))%q
    return tuple(x)


def independent_rows(cols,q):
    """Keep distinguished coefficient row 0 and select other independent rows."""
    rows=list(zip(*cols)); keep=[0]; base=[rows[0]]
    for j in range(1,len(rows)):
        if rank(base+[rows[j]],q)>len(base):
            keep.append(j); base.append(rows[j])
    # Row 0 independent from ordinary rows is the actual invariant.
    assert rank([rows[j] for j in range(1,len(rows))],q)==len(base)-1
    return [tuple(c[j] for j in keep) for c in cols]


def cosimplify(cols,q):
    d=marked_min(cols,q); assert d>=3
    steps=0; check=0
    while True:
        cols=[c for c in cols if any(c)]
        r=len(cols[0]); n=len(cols)
        w=None
        for i,j in combinations(range(n),2):
            x=null_vector([c for k,c in enumerate(cols) if k not in (i,j)],r,q)
            if x is not None:
                assert x[0]==0
                w=evaluate(cols,x,q); break
        if w is None: break
        S=[i for i,a in enumerate(w) if a]; assert len(S) in (1,2)
        i=S[0]
        if len(S)==1:
            def image(v): return v[:i]+v[i+1:]
            new=cols[:i]+cols[i+1:]
        else:
            j=S[1]
            def image(v):
                return v[:i]+((w[j]*v[i]-w[i]*v[j])%q,)+v[i+1:j]+v[j+1:]
            new=cols[:i]+[tuple((w[j]*a-w[i]*b)%q for a,b in zip(cols[i],cols[j]))]+cols[i+1:j]+cols[j+1:]
        best={}
        for x in labels(cols,q):
            v=evaluate(cols,x,q); y=image(v); key=x[0],y
            best[key]=min(best.get(key,len(v)+1),wt(v))
        for (a,y),z in best.items():
            assert wt(y)==z
            check+=1
        cols=independent_rows(new,q)
        assert marked_min(cols,q)==d
        steps+=1
    assert min(wt(evaluate(cols,x,q)) for x in labels(cols,q) if any(x))>=3
    return cols,steps,check


def prefix_ternary(cols,q):
    r=len(cols[0]); ext=[]; chains=[]; R=r
    for c in cols:
        terms=[(j,a) for j,a in enumerate(c) if j and a]
        if not terms:
            ext.append({0:c[0]}); chains.append([]); continue
        last=None; chain=[]
        for j,a in terms:
            z=R; R+=1; step={z:1,j:-a%q}
            if last is not None: step[last]=-1%q
            ext.extend([step.copy() for _ in range(3)])
            chain.append((z,j,a,last)); last=z
        ext.append({last:1,0:c[0]}); chains.append(chain)
    out=[tuple(c.get(j,0) for j in range(R)) for c in ext]
    assert rank(out,q)==R and max(map(wt,out))<=3 and all(any(c) for c in out)
    def extension(x):
        y=list(x)+[0]*(R-r)
        for chain in chains:
            for z,j,a,last in chain:
                y[z]=(a*y[j]+(0 if last is None else y[last]))%q
        return tuple(y)
    return out,extension


def one_copy(cols,q):
    n=len(cols); r=len(cols[0]); R=r+2*n
    assert n>=3 and all(any(c) for c in cols)
    U=[]; W=[]; anchors=[]
    for i,c in enumerate(cols):
        u=[0]*R; w=[0]*R
        u[r+2*i]=1; w[r+2*i+1]=1
        j=next((j for j,a in enumerate(c) if a),None) if wt(c)>=3 else None
        if j is not None: u[j]=-c[j]%q
        U.append(tuple(u)); W.append(tuple(w)); anchors.append(j)
    add=lambda a,b: tuple((x+y)%q for x,y in zip(a,b))
    sub=lambda a,b: tuple((x-y)%q for x,y in zip(a,b))
    out=[]
    for i,c in enumerate(cols):
        out.extend([add(c+(0,)*(2*n),U[i]), U[i],sub(U[i],W[i]),sub(W[i],W[(i+1)%n])])
    assert rank(out,q)==r+2*n
    assert len({norm(c,q) for c in out})==len(out) and max(map(wt,out))<=max(3,max(map(wt,cols)))
    assert all(wt(row)==3 for row in list(zip(*out))[r:])
    def extension(x):
        y=list(x)+[0]*(2*n)
        for i,j in enumerate(anchors):
            if j is not None: y[r+2*i]=cols[i][j]*x[j]%q
        return tuple(y)
    return out,extension


def main():
    rng=Random(311213); reductions=0; checks=0; cases=0; prefixes=0
    for q in (2,3,5):
        for _ in range(80):
            r=rng.randrange(1,5); n=rng.randrange(max(3,r),11)
            C=[tuple(rng.randrange(q) for _ in range(r)) for _ in range(n)]
            if rank(C,q)!=r or marked_min(C,q)<3: continue
            D,a,b=cosimplify(C,q); reductions+=a; checks+=b; cases+=1
            B,extend=prefix_ternary(D,q)
            for x in labels(D,q):
                assert wt(evaluate(B,extend(x),q))==wt(evaluate(D,x,q)); prefixes+=1
            for _ in range(30):
                y=tuple(rng.randrange(q) for _ in range(len(B[0])))
                assert wt(evaluate(B,y,q))>=wt(evaluate(D,y[:len(D[0])],q)); prefixes+=1
                if any(y): assert wt(evaluate(B,y,q))>=3
    print('PASS cosimplification:',cases,'codes;',reductions,'contractions;',checks,'exact image minima;',prefixes,'prefix checks')
    # Small cosimple inputs, deliberately allowing parallel columns.
    tests=[(2,[(1,)]*3),(3,[(1,)]*3),(2,[(1,0),(1,0),(0,1),(0,1),(1,1)]),
           (3,[(1,0),(1,0),(0,1),(0,1),(1,1)]),(2,[(1,1,1)]*3+[(1,0,0)]*3+[(0,1,0)]*3)]
    parts=0; words=0; counts=0
    for q,C in tests:
        assert min(wt(evaluate(C,x,q)) for x in labels(C,q) if any(x))>=3
        D,extend=one_copy(C,q); r=len(C[0]); m=len(D); R=len(D[0]); E=set(range(m)); skeleton={i for i in E if i%4}; extern=E-skeleton
        for x in labels(C,q): assert wt(evaluate(D,extend(x),q))==wt(evaluate(C,x,q))
        if q**R<=100000:
            assert marked_min(D,q)==marked_min(C,q)
            for y in labels(D,q):
                assert wt(evaluate(D,y,q))>=wt(evaluate(C,y[:r],q)); words+=1
        for _ in range(300):
            y=tuple(rng.randrange(q) for _ in range(R))
            assert wt(evaluate(D,y,q))>=wt(evaluate(C,y[:r],q)); words+=1
        def test(X):
            nonlocal parts
            if not X or X==E: return
            Y=E-X
            lam=rank([D[i] for i in X],q)+rank([D[i] for i in Y],q)-R
            assert lam>=min(2,len(X),len(Y)),(q,C,X,lam)
            parts+=1
        for _ in range(300): test({i for i in E if rng.getrandbits(1)})
        # Every external-only partition and all choices of zero, one or two local spoke edges.
        for mask in range(1<<len(C)):
            X={4*i for i in range(len(C)) if mask>>i&1}
            test(X)
            for i in range(len(C)):
                test(X|{4*i+1}); test(X|{4*i+1,4*i+2})
                if len(C)>6 and i==1: break
        counts+=1
    print('PASS one-copy wheel:',counts,'codes;',words,'literal weights;',parts,'rank partitions')

if __name__=='__main__': main()
