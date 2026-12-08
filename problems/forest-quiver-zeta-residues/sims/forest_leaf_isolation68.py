#!/usr/bin/env python3
"""Independent ideal-chain Laurent check for the largest-mass leaf-deletion ideal.

No numerical limits. Each check is in a finite prime field with an exactly
verified primitive K-th root. This is diagnostic, not a premise of the proof.
Requires Python >=3.10, sympy, networkx.
"""
from collections import Counter
from itertools import product
from math import comb
import random
import sympy as sy
import networkx as nx


def mul(a,b,lo,hi,p):
    out={}
    for i,x in a.items():
        for j,y in b.items():
            if lo<=i+j<=hi:
                out[i+j]=(out.get(i+j,0)+x*y)%p
    return {i:x for i,x in out.items() if x}


def add(a,b,p):
    for i,x in b.items():
        a[i]=(a.get(i,0)+x)%p
        if not a[i]: del a[i]
    return a


def geometric(E,xi,p,N):
    # z=X^(-E), z/(1-z)=1/(X^E-1). Expand about X=xi.
    assert E
    a=abs(E)
    q=[(comb(a,i)*pow(xi,a-i,p))%p if i<=a else 0 for i in range(N+3)]
    q[0]=(q[0]-1)%p
    shift=0 if q[0] else 1
    assert q[shift]
    q=q[shift:]
    h=[pow(q[0],-1,p)]
    for i in range(1,N+shift+1):
        h.append(-h[0]*sum(q[j]*h[i-j] for j in range(1,i+1))%p)
    out={i-shift:h[i] for i in range(len(h)) if h[i]}
    if E<0:
        out={i:-x%p for i,x in out.items()}
        add(out,{0:p-1},p)
    return out


def check(tree,arrows,weights,n):
    N=len(weights); M=sum(weights); allmask=(1<<N)-1
    leaves={v for v in tree if tree.degree(v)==1}
    assert len(leaves)>=2 and N>=3
    assert all(a not in leaves for a,b in arrows)
    S=sum(weights[v] for v in leaves)
    B=(n-1)*(len(leaves)-1)-1
    K=B*M+S
    if B<1 or n*M%K==0: return None
    I=allmask-sum(1<<v for v in leaves)
    outdeg=Counter(a for a,b in arrows)
    E=[weights[v]+M*(n-1)*(1-outdeg[v]) for v in range(N)]
    def exponent(mask):
        return sum(E[v] for v in range(N) if mask>>v&1)
    ideals=[]; connected=[]; exp={}
    for mask in range(1,allmask):
        if any(mask>>b&1 and not mask>>a&1 for a,b in arrows): continue
        exp[mask]=exponent(mask)
        assert exp[mask]
        ideals.append(mask)
        if nx.is_connected(tree.subgraph(v for v in range(N) if mask>>v&1)):
            connected.append(mask)
    assert I in connected and exp[I]==-K
    assert [J for J in connected if exp[J]%K==0]==[I]
    # Large finite-field prime ell=1 mod K, all Laurent denominator zeros simple.
    bound=max([N*M]+[abs(e) for e in exp.values()])
    k=max(1,bound//K+1)
    while not sy.isprime(k*K+1): k+=1
    p=k*K+1
    xi=pow(int(sy.primitive_root(p)),k,p)
    assert pow(xi,K,p)==1
    assert all(pow(xi,K//l,p)!=1 for l in sy.factorint(K))
    # Ordinary chain formula, including disconnected ideals. Such ideals may
    # have spurious multiple poles; Laurent cancellation is tested explicitly.
    F={}; H={0:1}
    for J in sorted(ideals,key=int.bit_count):
        s=J.bit_count()
        u={0:1}
        for Q,h in F.items():
            if Q&J==Q: add(u,h,p)
        F[J]=mul(u,geometric(exp[J],xi,p,N),-s,N-s,p)
        add(H,F[J],p)
    assert all(e>=-1 for e in H), (tree.edges(),arrows,weights,n,H)
    # Product prediction from the isolated connected-ideal residue.
    numerator=(1-pow(xi,-n*M,p))%p
    assert numerator
    inner=tree.subgraph(v for v in range(N) if I>>v&1).copy()
    factors=[]
    for a,b in arrows:
        if a in inner and b in inner:
            inner.remove_edge(a,b)
            mask=sum(1<<v for v in nx.node_connected_component(inner,a))
            factors.append(exponent(mask))
            inner.add_edge(a,b)
    factors.extend(E[v] for v in leaves)
    for e in factors:
        den=(1-pow(xi,-e,p))%p
        assert den
        numerator=numerator*pow(den,-1,p)%p
    got=H.get(-1,0)*(-K*pow(xi,K-1,p))%p
    assert got==numerator!=0,(tree.edges(),arrows,weights,n,got,numerator)
    inner_sinks=sum(outdeg[v]==0 and v not in leaves for v in range(N))
    return (len(leaves),inner_sinks,n)


def main():
    rng=random.Random(6804081)
    # Every nonisomorphic tree on 3..7 vertices, every leaf-sink orientation,
    # three ranks, deterministic independent random weights.
    ct=Counter()
    for N in range(3,8):
        for tree in nx.nonisomorphic_trees(N):
            fixed=[]; free=[]
            for a,b in tree.edges():
                if tree.degree(a)==1: fixed.append((b,a))
                elif tree.degree(b)==1: fixed.append((a,b))
                else: free.append((a,b))
            for bits in product(range(2),repeat=len(free)):
                arrows=fixed+[(b,a) if bit else (a,b) for (a,b),bit in zip(free,bits)]
                for n in (2,3,4):
                    for trial in range(2):
                        w=[rng.randint(1,5) for _ in range(N)]
                        r=check(tree,arrows,w,n)
                        if r is not None: ct[r[0]>=3,r[1]>0,r[2]]+=1
    # Additional random weighted 8/9-vertex shapes; include pure ternary totals.
    for _ in range(500):
        N=rng.randrange(5,10)
        tree=nx.from_prufer_sequence([rng.randrange(N) for _ in range(N-2)])
        arrows=[]
        for a,b in tree.edges():
            if tree.degree(a)==1: arrows.append((b,a))
            elif tree.degree(b)==1: arrows.append((a,b))
            elif rng.randrange(2): arrows.append((a,b))
            else: arrows.append((b,a))
        M=27 if rng.randrange(2) else rng.randrange(N,45)
        cuts=[0]+sorted(rng.sample(range(1,M),N-1))+[M]
        w=[b-a for a,b in zip(cuts,cuts[1:])]
        n=rng.randrange(2,6)
        r=check(tree,arrows,w,n)
        if r is not None: ct[r[0]>=3,r[1]>0,r[2]]+=1
    print('branching, internal sink, rank -> exact residue checks:')
    for key,count in sorted(ct.items()): print(key,count)
    print('PASS',sum(ct.values()),'ordinary-chain Laurent residues,',sum(v for k,v in ct.items() if k[1]),'with internal sinks')

if __name__=='__main__': main()
