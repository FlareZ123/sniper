"""Exact symbolic complementary component compatibility for all offsets."""
from itertools import product, combinations
from math import gcd
from functools import reduce
from collections import Counter
Z=(0,0,0)
def add(x,y):return tuple(a+b for a,b in zip(x,y))
def neg(x):return tuple(-a for a in x)
def sub(x,y):return add(x,neg(y))
def mul(k,x):return tuple(k*a for a in x)
def div(x,k):
    assert all(a%k==0 for a in x),(x,k)
    return tuple(a//k for a in x)
def sm(xs):return reduce(add,xs,Z)
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def cross(x,y):return (x[1]*y[2]-x[2]*y[1],x[2]*y[0]-x[0]*y[2],x[0]*y[1]-x[1]*y[0])
def norm(x):
    if x==Z:return Z
    y=div(x,gcd(*x))
    return y if next(a for a in y if a)>0 else neg(y)
def sabs(x):return min(x,neg(x))
def tile(v,C):return tuple(add(C if i<2 else neg(C),mul(s,x)) for i,x in enumerate(v) for s in (-1,1))
def frame(v):
    return (v,tuple(div(sm(mul(s,x) for s,x in zip(w,v)),2) for w in [(-1,-1,1,-1),(1,-1,1,1),(-1,-1,-1,1),(1,-1,-1,-1)]),tuple(div(sm(mul(s,x) for s,x in zip(w,v)),2) for w in [(-1,1,-1,1),(-1,-1,-1,-1),(1,1,-1,-1),(-1,1,1,-1)]))
def shape(v):return tuple(sorted(tuple(sorted(sabs(x) for x in v[i:i+2])) for i in (0,2)))
def variants(v):
    seen=set()
    perms=tuple(p+q for p in (v[:2],v[:2][::-1]) for q in (v[2:],v[2:][::-1]))+tuple(p+q for p in (v[2:],v[2:][::-1]) for q in (v[:2],v[:2][::-1]))
    for a,b,c,d in perms:
        for s in product((1,-1),repeat=3):
            F=frame((a,mul(s[0],b),mul(s[1],c),mul(s[2],d)))
            k=tuple(sorted(map(shape,F)))
            if k not in seen:
                seen.add(k)
                yield F

def opts(v,allowed):
    seen=set()
    for a,b,c,d in (v,v[2:]+v[:2]):
        for sg in (-1,1):
            C0=div(add(c,mul(sg,d)),2)
            P=div(sub(c,mul(sg,d)),2)
            for t in (-1,1):
                C=mul(t,C0)
                poss=[p for p in allowed if dot(C,p)%2==0]
                if not poss:continue
                S=tuple(sorted([add(C,mul(s,x)) for x in (a,b) for s in (-1,1)]+[add(mul(-2,C),mul(s,P)) for s in (-1,1)]))
                k=(S,sabs(P))
                if k in seen:continue
                seen.add(k)
                yield S,P,C,tuple(poss)

def completion(i,j):
    r,a,b=(1,0,0),(0,1,0),(0,0,1)
    x,y,z=r,add(r,mul(4,a)),add(r,mul(4,add(a,b)))
    u=[sub(add(x,y),z),sub(add(x,z),y),sub(add(y,z),x)]
    cs=[div(add(x,y),2),div(add(x,z),2),div(add(y,z),2)]
    Q=sm((x,y,z,u[i],u[j]));F=[];base=[]
    for k,l in [(i,j),(j,i)]:
        C=cs[k];P=div(add(u[l],Q),2)
        vs=(x,y,z,u[k]);diffs=sorted({sabs(sub(q,C)) for q in vs})
        assert len(diffs)==2
        w=tuple(diffs)+(add(C,P),sub(C,P))
        F.append(w);base.extend(tile(w,C if k==i else neg(C)))
    allowed=[(1,aa,bb) for aa,bb in product((0,1),repeat=2) if dot(sub(cs[i],cs[j]),(1,aa,bb))%4==2]
    return F,tuple(base),allowed

# A rank-one row represents a plane, rank two a line direction.
def spaces(S,T):
    S=tuple(S);T=tuple(T);out=set();visited=set()
    def dfs(i,used,row):
        state=(i,used,row)
        if state in visited:return
        visited.add(state)
        if i==len(S):
            out.add((0,Z) if row==Z else (1,row));return
        for j,t in enumerate(T):
            if (used>>j)&1:continue
            d=norm(sub(S[i],t))
            if d==Z or d==row:dfs(i+1,used|(1<<j),row)
            elif row==Z:dfs(i+1,used|(1<<j),d)
            else:
                n=norm(cross(row,d))
                assert n!=Z
                if sorted(dot(x,n) for x in S)==sorted(dot(x,n) for x in T):out.add((2,n))
    dfs(0,0,Z)
    return out

def collision_forms(F,G,base,S,P,T,R):
    labels=base+S+(P,neg(P))+T+(R,neg(R))
    forbidden={norm(sub(x,y)) for x,y in combinations(labels,2)}
    for w in F+G:
        forbidden.update(norm(x) for x in w)
        forbidden.update(norm(add(x,y)) for x,y in combinations(w,2))
        forbidden.update(norm(sub(x,y)) for x,y in combinations(w,2))
    return forbidden

def classify(sp,allowed,forbidden):
    rank,n=sp
    if Z in forbidden:return 'collision'
    if rank==2:
        r,a,b=n
        if a*b<=0:return 'positive'
        if tuple(x%2 for x in n) not in allowed:return 'parity'
        if any(dot(d,n)==0 for d in forbidden):return 'collision'
        return 'survive'
    if rank==1:
        if n in forbidden:return 'collision'
        if n[0]==0 and n[1]*n[2]>=0:return 'positive'
        if not any(dot(n,p)%2==0 for p in allowed):return 'parity'
        return 'survive'
    return 'survive'

def run():
    counts=Counter();examples=[]
    for i,j in [(0,1),(0,2),(1,2)]:
        (v,w),base,allowed=completion(i,j)
        FF=list(variants(v));GG=list(variants(w))
        assert len(FF)==len(GG)==2
        print('case',i,j,'variants',len(FF),len(GG),'allowed',allowed,flush=True)
        for F,G in product(FF,GG):
            for k,l in product((1,2),repeat=2):
                for (S,P,C,A),(T,R,D,B) in product(opts(F[k],allowed),opts(G[l],allowed)):
                    A=tuple(set(A)&set(B))
                    if not A:continue
                    counts['center_pairs']+=1
                    sol=spaces(S,tuple(map(neg,T)))
                    if not sol:
                        counts['no_subspace']+=1
                        continue
                    forbidden=collision_forms(F,G,base,S,P,T,R)
                    for sp in sol:
                        counts['spaces_rank'+str(sp[0])]+=1
                        why=classify(sp,A,forbidden)
                        counts[why]+=1
                        if why=='survive':
                            examples.append((i,j,F,G,k,l,S,P,C,T,R,D,A,sp))
                            print('SURVIVOR',examples[-1],flush=True)
    assert not examples
    assert counts==Counter(spaces_rank2=2610,collision=1992,center_pairs=768,positive=680,spaces_rank1=102,parity=40),counts
    print('PASS',counts,'survivors',len(examples),flush=True)
if __name__=='__main__':run()
