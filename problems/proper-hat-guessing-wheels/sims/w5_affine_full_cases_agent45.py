#!/usr/bin/env python3
"""Exact W5 affine model, with the low multipliers fixed."""
from itertools import product, combinations
from pathlib import Path
import sys
Q=range(8); R=range(2,8)
def mul(a,b):
    z=0
    while b:
        if b&1:z^=a
        b>>=1; a<<=1
        if a&8:a^=11
    return z
DIV={(a,b):next(c for c in Q if mul(c,b)==a) for a in Q for b in Q if b}
def div(a,b):return DIV[a,b]
def orbit(p):
    out=set()
    for _ in range(3):
        for q in (p,p[::-1]):
            out.update(q[i:]+q[:i] for i in range(5))
        p=tuple(mul(t,t) for t in p)
    return out

def cases():
    P=[p for p in product(R,repeat=5) if all(p[i]!=(p[(i+1)%5]^1) for i in range(5))]
    C=sorted({min(orbit(p)) for p in P})
    assert len(P)==3126 and len(C)==130
    assert set().union(*(orbit(p) for p in C))==set(P)
    return C

K=[(i,u,t) for i in range(5) for u in R for t in R if t!=u]
V={k:j+1 for j,k in enumerate(K)}
W=[]
for c,d,e in product(Q,repeat=3):
    w=(0,1,c,d,e)
    if all(w[i]!=w[(i+1)%5] for i in range(5)):W.append(w)
assert len(W)==300

def lit(w,h,i,p):
    a,b,c=w[(i-1)%5],w[(i+1)%5],w[i]
    if a==b:return div(h^a,c^a)==p[i]
    return V[i,div(h^a,b^a),div(c^a,b^a)]

def atmost(C,X,k,new):
    # Sinz sequential counter, with forward implications only; auxiliaries
    # express at least j inputs among first i. Overflow is forbidden.
    if k>=len(X):return
    if k<0:C.append([]);return
    if k==0:C.extend([[-x] for x in X]);return
    prev=[]
    for i,x in enumerate(X):
        cur=[new() for j in range(min(i+1,k))]
        C.append([-x,cur[0]])
        for j,y in enumerate(prev):
            C.append([-y,cur[j]])
            if j+1<len(cur):C.append([-x,-y,cur[j+1]])
            else:C.append([-x,-y])
        prev=cur

def generate(p,mode='pld'):
    n=len(K);C=[]
    def new():
        nonlocal n
        n+=1;return n
    for i in range(5):
        for u in R:
            row=[V[i,u,t] for t in R if t!=u];C.append(row)
            C.extend([-x,-y] for x,y in combinations(row,2))
    for w in W:
        residual=[]
        for h in sorted(set(Q)-set(w)):
            H=[lit(w,h,i,p) for i in range(5)]
            if any(x is True for x in H):continue
            residual.append([x for x in H if type(x)==int])
        if 'p' in mode:
            C.extend(sorted(set(a+b)) for a,b in combinations(residual,2))
        if 'l' in mode and len(residual)>1:
            L=[new() for a in residual]
            C.extend([-x,-y] for x,y in combinations(L,2))
            C.extend(a+[z] for a,z in zip(residual,L))
    if 'd' in mode:
        # For each 3-color orbit pattern, low rules have ten distinct hits;
        # the 3 high rules have eighteen hits in total. At most four may
        # be wasted (low-covered world or a duplicate in a residual world).
        for r in range(5):
            D=[]
            for c in R:
                u=(0,1,0,1,c);w=u[r:]+u[:r]
                for h in sorted(set(Q)-set(w)):
                    H=[lit(w,h,i,p) for i in range(5)]
                    L=[x for x in H if type(x)==int]
                    if any(x is True for x in H):D.extend(L)
                    else:
                        for j in range(2,len(L)+1):
                            z=new();D.append(z);C.extend([-x for x in t]+[z] for t in combinations(L,j))
            atmost(C,D,4,new)
    return n,C

def write(path,p,mode='pld'):
    n,C=generate(p,mode)
    Path(path).write_text(f'p cnf {n} {len(C)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in C))
    return n,len(C)
if __name__=='__main__':
    i=int(sys.argv[1]);p=cases()[i];print(i,p,write(sys.argv[2],p,sys.argv[3] if len(sys.argv)>3 else 'pld'))
