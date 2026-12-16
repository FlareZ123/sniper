"""Literal weighted-ticket bijection check, all natural posets on <=3 vertices.
Each ticket is numbered in owner/index order. A permutation labels tickets in
coarse order; output records fine map, root-last permutation and root tickets.
"""
from itertools import permutations, product, combinations
from collections import Counter
from math import factorial

def posets(n):
    E=list(combinations(range(n),2))
    for mask in range(1<<len(E)):
        le={(x,x) for x in range(n)}|{e for i,e in enumerate(E) if mask>>i&1}
        if all((x,z) in le for x,y in le for y1,z in le if y==y1):yield le

def surjs(n,le):
    for k in range(1,n+1):
        for f in product(range(k),repeat=n):
            if len(set(f))==k and all(f[x]<=f[y] for x,y in le):yield f

def blocks(f):return [tuple(x for x,b in enumerate(f) if b==j) for j in range(max(f)+1)]
def weighted_type(f,w):return tuple(sum(w[x] for x in B) for B in blocks(f))
def merge(alpha,beta):
    j=s=0;out=[]
    for a in alpha:
        if j==len(beta) or s+a>beta[j]:return None
        out.append(j);s+=a
        if s==beta[j]:j+=1;s=0
    return tuple(out) if j==len(beta) and s==0 else None

def forward(sigma,f,le,owner):
    C=sorted(range(len(owner)),key=lambda a:(f[owner[a]],a))
    l=dict(zip(C,sigma))
    m=[max(l[a] for a,x in enumerate(owner) if f[x]==f[y] and (x,y) in le) for y in range(len(f))]
    keys=sorted(set(zip(f,m)));g=tuple(keys.index(z) for z in zip(f,m));tau=[];mark=[]
    for B in blocks(g):
        A=[a for a,x in enumerate(owner) if x in B]
        a=max(A,key=l.get);mark.append(a);tau.extend(l[t] for t in A if t!=a);tau.append(l[a])
    return tuple(tau),g,tuple(mark)

def inverse(tau,g,mark,beta,w,owner):
    a=weighted_type(g,w);mer=merge(a,beta);assert mer is not None
    f=tuple(mer[gx] for gx in g);l={};i=0
    for B,m in zip(blocks(g),mark):
        A=[a for a,x in enumerate(owner) if x in B and a!=m]+[m]
        for t in A:l[t]=tau[i];i+=1
    return tuple(l[a] for a in sorted(range(len(owner)),key=lambda a:(f[owner[a]],a))),f

def all_outputs(beta,w,owner,le,surj):
    for g in surj:
        alpha=weighted_type(g,w);mer=merge(alpha,beta)
        if mer is None:continue
        roots=[]
        for B in blocks(g):
            rs=[r for r in B if all((r,x) in le for x in B)]
            if len(rs)!=1:break
            roots.append(rs[0])
        if len(roots)!=len(alpha):continue
        ends=[];s=0
        for a in alpha:s+=a;ends.append(s)
        for tau in permutations(range(len(owner))):
            prev=0;ok=True
            for i,end in enumerate(ends):
                if tau[end-1]!=max(tau[prev:end]) or (i>0 and mer[i]==mer[i-1] and tau[end-1]<tau[ends[i-1]-1]):ok=False;break
                prev=end
            if ok:
                for mark in product(*(tuple(a for a,x in enumerate(owner) if x==r) for r in roots)):
                    yield tau,g,mark

def main():
    total=0;cases=0
    for n in range(1,4):
        for le in posets(n):
            S=list(surjs(n,le))
            for w in product((1,2),repeat=n):
                owner=tuple(x for x in range(n) for _ in range(w[x]));N=len(owner)
                bybeta={}
                for f in S:
                    beta=weighted_type(f,w);bybeta.setdefault(beta,[]).append(f)
                for beta,fs in bybeta.items():
                    I=set()
                    for f in fs:
                        for sigma in permutations(range(N)):
                            out=forward(sigma,f,le,owner)
                            assert inverse(*out,beta,w,owner)==(sigma,f)
                            assert out not in I;I.add(out);total+=1
                    O=set(all_outputs(beta,w,owner,le,S));assert I==O
                    cases+=1
    print('PASS; literal weighted domain elements:',total,'poset/weight/beta cases:',cases)
if __name__=='__main__':main()
