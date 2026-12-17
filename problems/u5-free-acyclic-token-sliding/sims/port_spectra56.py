#!/usr/bin/env python3
"""Exact local augmentation/frozen rank spectra under tournament substitution."""
from itertools import combinations, product
import random
import argparse

def bits(x):
    while x:
        b=x&-x; x-=b; yield b.bit_length()-1

def rev(out):
    n=len(out);return tuple(((1<<n)-1)^((1<<i)|out[i]) for i in range(n))

def transitive_masks(out):
    n=len(out);tris=[]
    for i,j,h in combinations(range(n),3):
        x=(1<<i)|(1<<j)|(1<<h)
        if all((out[v]&x).bit_count()==1 for v in (i,j,h)):tris.append(x)
    return {x for x in range(1<<n) if all(x&t!=t for t in tris)}

def substitute(Q,children):
    starts=[0]
    for T in children:starts.append(starts[-1]+len(T))
    out=[]
    for i,T in enumerate(children):
        cross=sum(((1<<len(children[j]))-1)<<starts[j] for j in bits(Q[i]))
        out.extend((a<<starts[i])|cross for a in T)
    return tuple(out)

def literal(out, intervals=False):
    n=len(out);S=transitive_masks(out);alpha=max(x.bit_count() for x in S)
    by=[set() for _ in range(alpha+1)]
    for x in S:by[x.bit_count()].add(x)
    slides={x:set() for x in S};adds={x:set() for x in S};frozen=[set(),set()]
    for x in S:
        for j in range(n):
            b=1<<j
            if x&b:continue
            if x|b in S:adds[x].add(x|b)
            for i in bits(x):
                y=x^(1<<i)^b
                if out[i]&b and y in S:slides[x].add(y)
        if not slides[x]:frozen[int(bool(adds[x]))].add(x.bit_count())
    def backward(vertices, targets, var):
        v=set(vertices);r={x:[] for x in v}
        for x in v:
            for y in slides[x]:
                if y in v:r[y].append(x)
            if var:
                for y in adds[x]:
                    if y in v:r[y].append(x);r[x].append(y)
        seen=set(targets)&v;q=list(seen)
        for x in q:
            for y in r[x]:
                if y not in seen:seen.add(y);q.append(y)
        return seen
    B=set()
    for k,X in enumerate(by):
        extend={x for x in X if adds[x]}
        if backward(X,extend,False)!=X:B.add(k)
    if not intervals:return B,frozen,alpha
    table=[];strong=[]
    for l in range(alpha+1):
        v=set.union(*by[l:]);bad=set()
        for m in range(l,alpha+1):
            target=set.union(*by[m+1:]) if m<alpha else set()
            if not by[m]<=backward(v,target,True):bad.add(m)
        table.append(bad)
        x=next(iter(v));incoming=backward(v,{x},True)
        rr={y:[] for y in v}
        for y in v:
            for z in slides[y]:
                if z in v:rr[y].append(z)
            for z in adds[y]:
                if z in v:rr[y].append(z);rr[z].append(y)
        seen={x};q=[x]
        for y in q:
            for z in rr[y]:
                if z not in seen:seen.add(z);q.append(z)
        strong.append(incoming==v and seen==v)
    return B,frozen,alpha,table,strong

def sums(sets):
    a={0}
    for b in sets:a={x+y for x in a for y in b}
    return a

def augmentation(Q, children, B):
    q=len(Q);T=transitive_masks(Q);maximal={s for s in T if all(s|(1<<j) not in T for j in range(q) if not s>>j&1)}
    pred={s:[] for s in maximal};exits=set()
    for s in maximal:
        for i in bits(s):
            if len(children[i])!=1:continue
            for j in bits(Q[i]&~s):
                z=s^(1<<i)^(1<<j)
                if z not in T:continue
                if len(children[j])!=1 or z not in maximal:exits.add(s)
                else:pred[z].append(s)
    seen=set(exits);todo=list(seen)
    for s in todo:
        for a in pred[s]:
            if a not in seen:seen.add(a);todo.append(a)
    result=set()
    for s in maximal-seen:result |= sums(B[i] for i in bits(s))
    return result

def frozen_spectra(Q, children, F):
    q=len(Q);T=transitive_masks(Q);ans=[set(),set()]
    opts=[]
    for i in range(q):
        cur=[(0,False,{0})]
        for e in (0,1):
            for typ in (1,2):
                r={r for r in F[i][e] if (r==1 if typ==1 else r>=2)}
                if r:cur.append((typ,bool(e),r))
        opts.append(cur)
    for c in product(*opts):
        s=sum(1<<i for i in range(q) if c[i][0])
        if s not in T:continue
        legal=False
        for i in bits(s):
            for j in bits(Q[i]):
                if c[j][0]:
                    if c[j][1]:legal=True
                else:
                    z=(s^(1<<i) if c[i][0]==1 else s)|(1<<j)
                    if z in T:legal=True
        if legal:continue
        e=any(c[i][1] for i in bits(s)) or any(s|(1<<j) in T for j in range(q) if not s>>j&1)
        ans[int(e)] |= sums(x[2] for x in c)
    return ans

def interval_sum(children, local):
    alpha=sum(x[2] for x in local);B=[set() for _ in range(alpha+1)]
    for d in range(alpha+1):
        vals=sums({r for r in range(x[2]+1) if r in x[3][max(0,r-d)]} for x in local)
        for m in vals:
            if m>=d:B[m-d].add(m)
    return B

def rand_t(n,rng):
    out=[0]*n
    for i,j in combinations(range(n),2):
        if rng.randrange(2):out[i]|=1<<j
        else:out[j]|=1<<i
    return tuple(out)

def main():
    parser=argparse.ArgumentParser();parser.add_argument("--cases",type=int,default=300);args=parser.parse_args()
    rng=random.Random(56020261215);instances=states=intervals=0
    for it in range(args.cases):
        q=rng.randrange(2,6);sizes=[rng.randrange(1,5) for _ in range(q)]
        while sum(sizes)>11:
            i=max(range(q),key=lambda j:sizes[j]);sizes[i]-=1
        Q=rand_t(q,rng);children=[rand_t(s,rng) for s in sizes]
        if it%3==0:Q=tuple(sum(1<<j for j in range(i+1,q)) for i in range(q))
        P=substitute(Q,children);tables=[]
        for reverse in (False,True):
            qr=rev(Q) if reverse else Q;cr=[rev(T) for T in children] if reverse else children;pr=rev(P) if reverse else P
            is_sum=it%3==0
            local=[literal(T,is_sum) for T in cr];g=literal(pr,is_sum)
            B=augmentation(qr,cr,[x[0] for x in local]);F=frozen_spectra(qr,cr,[x[1] for x in local])
            assert B==g[0],('augmentation',Q,sizes,reverse,B,g[0]);assert F==g[1],('frozen',Q,sizes,reverse,F,g[1])
            states+=len(transitive_masks(pr));instances+=1
            if is_sum:
                I=interval_sum(cr,local);assert I==g[3],('interval',Q,sizes,reverse,I,g[3]);intervals+=len(I)
                tables.append((I,local,g))
        if tables:
            I,local,g=tables[0];J=tables[1][0];alpha=g[2]
            for l in range(alpha+1):
                want=I[l]=={alpha} and J[l]=={alpha} and all(x[4][max(0,l-alpha+x[2])] for x in local)
                assert want==g[4][l],('strong interval',Q,sizes,l,want,g[4][l])
        if it%100==99:print('checked',it+1,flush=True)
    print(f'PASS substitutions_orientations={instances} transitive_states={states} interval_rows={intervals}',flush=True)
if __name__=='__main__':main()
