#!/usr/bin/env python3
"""Exact local certificates for three-row defect-two cuts in rank-three sparse paving.

No random sampling or reliance on a negative search: every admissible normalized
profile is certified by an adversarial DAG, with a special two-transfer route
for the repeated-filler profile.  Literal sets replay all path and branch checks.
Optionally generate kernel-checkable Lean declarations using --lean-dir PATH.
"""
from collections import Counter, deque
from itertools import combinations, permutations, product
from hashlib import sha256
from pathlib import Path
import argparse
import json
import time

EDGES = [(i, j) for i in range(3) for j in range(3) if i != j]
PERMS = list(permutations(range(3)))
SPECIAL = (((0,1,7),(2,3,7),(4,5,6)), ((2,3,4),(5,6,8),(0,1,8)))


def matrix_types():
    """All zero-diagonal matching matrices up to simultaneous index permutation."""
    for m in product(range(3), repeat=6):
        if sum(m) != 7:
            continue
        if any(sum(v for v, (i,j) in zip(m,EDGES) if i==r)>3 or
               sum(v for v, (i,j) in zip(m,EDGES) if j==r)>3 for r in range(3)):
            continue
        if any(m[EDGES.index((i,j))]+m[EDGES.index((j,i))]>3 for i,j in EDGES):
            continue
        if m != min(tuple(m[EDGES.index((p[i],p[j]))] for i,j in EDGES) for p in PERMS):
            continue
        yield m


def profiles(m):
    """Assign seven distinct shared labels, then all excess-label equalities."""
    X, Y = [set() for _ in range(3)], [set() for _ in range(3)]
    lab = 0
    for (i,j), v in zip(EDGES,m):
        for _ in range(v):
            X[i].add(lab); Y[j].add(lab); lab += 1
    assert lab == 7
    slots = [(i,0) for i in range(3) for _ in range(3-len(X[i]))] + [
             (i,1) for i in range(3) for _ in range(3-len(Y[i]))]
    assert len(slots) == 4
    initial = ([r.copy() for r in X], [r.copy() for r in Y])
    def rec(p,lab):
        if p == len(slots):
            cx,cy = Counter(e for r in X for e in r),Counter(e for r in Y for e in r)
            if sum((cx&cy).values()) != 7:
                return
            if any(len(X[i]&Y[j])>2 or len(X[i]&Y[j])+len(X[j]&Y[i])>3 for i,j in EDGES):
                return
            assert all(len(r)==3 for r in X+Y)
            assert all(not (X[i]&Y[i]) for i in range(3))
            yield tuple(tuple(sorted(r)) for r in X),tuple(tuple(sorted(r)) for r in Y)
            return
        i,t=slots[p]
        a,b=(Y,X) if t else (X,Y)
        for v in range(lab+1):
            if v in a[i] or v in b[i]:
                continue
            if p>0 and slots[p-1]==slots[p] and v<max(a[i]-initial[t][i]):
                continue
            a[i].add(v)
            yield from rec(p+1,max(lab,v+1))
            a[i].remove(v)
    yield from rec(0,lab)


def mask(r):
    return sum(1<<v for v in r)


def literal(m):
    return frozenset(i for i in range(m.bit_length()) if (m>>i)&1)


def bits(m):
    while m:
        b=m&-m;yield b;m-=b


def path_search(X,Y,F,transfer=False):
    """Complete finite BFS, used only to discover positive paths."""
    max_depth = 7 if transfer else 6
    q=deque([X]);par={X:None};d={X:0}
    while q:
        S=q.popleft();depth=d[S]
        fixed=sum(x==y for x,y in zip(S,Y))
        gain=sum((x&y).bit_count() for x,y in zip(S,Y))
        goal=(S==Y) if transfer else ((fixed and depth<=3*fixed) or gain>=depth+3)
        if goal:
            path=[]
            while par[S] is not None:
                path.append(S);S=par[S]
            return path[::-1]
        if depth==max_depth:
            continue
        for i,j in combinations(range(3),2):
            for a in bits(S[i]&~S[j]):
                for b in bits(S[j]&~S[i]):
                    x,y=S[i]^a^b,S[j]^a^b
                    if x in F or y in F:
                        continue
                    z=list(S);z[i]=x;z[j]=y;T=tuple(z)
                    if T not in par:
                        par[T]=S;d[T]=depth+1;q.append(T)
        if transfer:
            for i in range(3):
                if S[i]&128 and not S[i]&256:
                    x=S[i]^128^256
                    if x in F:
                        continue
                    z=list(S);z[i]=x;T=tuple(z)
                    if T not in par:
                        par[T]=S;d[T]=depth+1;q.append(T)
    return None


def certificate(X,Y,transfer=False):
    """Bottom-up adversarial DAG; every leaf is a positively verified route."""
    K=set(X+Y);memo={};nodes=[]
    def rec(F):
        if F in memo:
            return memo[F]
        path=path_search(X,Y,F,transfer);reverse=False
        if path is None and not transfer:
            path=path_search(Y,X,F);reverse=True
        if path is None:
            raise AssertionError(('unproved branch',X,Y,sorted(F),transfer))
        U=set(t for s in path for t in s)-K-F
        U={t for t in U if all((t&f).bit_count()<2 for f in F)}
        children=[]
        for t in sorted(U):
            children.append((t,rec(F|{t})))
        idx=len(nodes);nodes.append((tuple(sorted(F)),reverse,path,children));memo[F]=idx
        return idx
    root=rec(frozenset())
    assert root == len(nodes)-1
    return nodes


def replay(X,Y,nodes,transfer=False):
    """Independent literal-set verification, not the mask-based path search."""
    def rows(s):
        return tuple(literal(t) for t in s)
    K=set(rows(X)+rows(Y))
    assert all(len(t)==3 and max(t)<11 for t in K)
    assert all(not (a&b) for a,b in zip(rows(X),rows(Y)))
    for idx,(fm,rev,path,children) in enumerate(nodes):
        F=set(map(literal,fm))
        assert len(F)==len(fm) and not (F&K)
        assert all(len(f)==3 for f in F)
        assert all(len(f&g)<2 for f,g in combinations(F,2))
        S,T=rows(Y if rev else X),rows(X if rev else Y)
        V=set();transfers=0
        for stm in path:
            Z=rows(stm)
            assert all(len(t)==3 and max(t)<11 for t in Z)
            assert not (set(Z)&F)
            changed=[i for i in range(3) if S[i]!=Z[i]]
            if len(changed)==2:
                i,j=changed
                a,b=S[i]-Z[i],S[j]-Z[j]
                assert len(a)==len(b)==1 and Z[i]-S[i]==b and Z[j]-S[j]==a
            elif transfer and len(changed)==1:
                i=changed[0]
                assert S[i]-Z[i]=={7} and Z[i]-S[i]=={8}
                transfers+=1
            else:
                raise AssertionError(('not a literal step',S,Z))
            V.update(Z);S=Z
        if transfer:
            assert not rev and S==T and transfers==2 and len(path)<=7
        else:
            fixed=sum(a==b for a,b in zip(S,T));gain=sum(len(a&b) for a,b in zip(S,T))
            assert (fixed>0 and len(path)<=3*fixed) or gain>=len(path)+3
        unknown={t for t in V-K if all(len(t&f)<2 for f in F)}
        cdict=dict(children)
        assert len(cdict)==len(children)
        assert set(map(literal,cdict))==unknown
        for tm,j in children:
            assert 0<=j<idx
            assert set(map(literal,nodes[j][0])) <= F|{literal(tm)}
    assert nodes[-1][0]==()


def lean_state(s):
    return '⟨'+','.join(map(str,s))+'⟩'


def lean_node(n):
    F,rev,path,kids=n
    return '⟨['+','.join(map(str,F))+'],'+str(rev).lower()+',['+','.join(map(lean_state,path))+'],['+','.join(f'({t},{i})' for t,i in kids)+']⟩'


def emit_lean(path,group,cases):
    p=Path(path)/f'ThreeCut32Cases{group}.lean'
    with p.open('w') as f:
        f.write('import ThreeCut32\nopen ThreeCut32\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\n')
        for i,(X,Y,transfer,nodes) in enumerate(cases):
            name=f'c{group}_{i}'
            f.write(f'def {name} : List Node := [\n'+',\n'.join(map(lean_node,nodes))+'\n]\n')
            mode='.transfer' if transfer else '.ordinary'
            x,y=lean_state(X),lean_state(Y)
            f.write(f'theorem check_{name} : check {mode} {x} {y} {name} = true := by decide\n')
            f.write(f'theorem witness_{name} (bad : Row → Prop) (p : Packing bad) (g : Good bad (({x} : State).rows ++ ({y} : State).rows)) : Witness {mode} {x} {y} bad := checkSound {mode} {x} {y} bad p g {name} check_{name}\n')
            f.write(f'#print axioms witness_{name}\n')


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--group',type=int,choices=range(6));ap.add_argument('--lean-dir');args=ap.parse_args()
    if args.lean_dir:Path(args.lean_dir).mkdir(parents=True,exist_ok=True)
    h=sha256();cnt=0;totalnodes=0;trans=0;start=time.time()
    mats=list(matrix_types());assert len(mats)==6
    for group,m in enumerate(mats):
        if args.group is not None and group!=args.group:continue
        cases=[];gnodes=0;gt=0
        for x,y in profiles(m):
            transfer=(x,y)==SPECIAL
            X,Y=tuple(map(mask,x)),tuple(map(mask,y))
            ns=certificate(X,Y,transfer);replay(X,Y,ns,transfer)
            cases.append((X,Y,transfer,ns));gnodes+=len(ns);gt+=transfer
            h.update(json.dumps((m,x,y,transfer,ns),separators=(',',':')).encode());h.update(b'\n')
        if args.lean_dir:emit_lean(args.lean_dir,group,cases)
        cnt+=len(cases);totalnodes+=gnodes;trans+=gt
        print('matrix',m,'profiles',len(cases),'transfer',gt,'nodes',gnodes,flush=True)
    if args.group is None:assert cnt==137 and trans==1
    print('PASS',cnt,'profiles',totalnodes,'DAG nodes',trans,'transfer profiles','sha256',h.hexdigest(),'seconds',round(time.time()-start,3),flush=True)

if __name__=='__main__':main()
