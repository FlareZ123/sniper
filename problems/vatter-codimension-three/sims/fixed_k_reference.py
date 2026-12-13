#!/usr/bin/env python3
"""Exact reference algorithm for sparse-danger counting.
Deletion classes use explicit words and bitsets here; see the proof for the
polylogarithmic deletion comparator and class range trees.
"""
from itertools import combinations, combinations_with_replacement, permutations, product
from collections import defaultdict, Counter
from math import comb, factorial

def standardize(v):
    ranks={x:i+1 for i,x in enumerate(sorted(v))}
    return tuple(ranks[x] for x in v)

class Overlap:
    def __init__(self,beta,k=3):
        self.beta=tuple(beta); self.m=m=len(beta); self.tables={}
        for s in range(1,min(k,m)+1):
            groups=defaultdict(int); keys={}
            pm=[[0]*(s+1) for _ in range(m+1)]
            vm=[[0]*(s+1) for _ in range(m+1)]
            for i,I in enumerate(combinations(range(1,m+1),s)):
                excluded=set(I); V=sorted(beta[j-1] for j in I)
                key=standardize([x for j,x in enumerate(beta,1) if j not in excluded])
                bit=1<<i;groups[key]|=bit;keys[I]=key
                for p in range(m+1):
                    pm[p][sum(j<=p for j in I)]|=bit
                    vm[p][sum(v<=p for v in V)]|=bit
            self.tables[s]=(groups,keys,pm,vm)
    def earlier(self,M):
        # M=(p tuple in extra position order, q tuple in same label order,
        #     value order permutation of 0-based extra labels)
        p,q,vo=M;s=len(p);m=self.m;beta=self.beta
        if not s or s>m or p[0]>=m:return False
        vr=[0]*s
        for i,j in enumerate(vo,1):vr[j]=i
        groups,keys,pm,vm=self.tables[s]
        # The first selected extra must precede every omitted base point.
        opts=[[p[0]+1]]+[range(max(1,p[i]+i+1-s),min(m,p[i]+i+1)+1) for i in range(1,s)]
        for J in product(*opts):
            if any(J[i]>=J[i+1] for i in range(s-1)):continue
            vals=[beta[j-1] for j in J]
            if any(vals[vo[i]]>=vals[vo[i+1]] for i in range(s-1)):continue
            c=[p[i]+i+1-J[i] for i in range(s)]
            d=[q[i]+vr[i]-vals[i] for i in range(s)]
            if any(t<0 or t>s for t in c+d):continue
            mask=groups[keys[J]]
            for i in range(s):
                mask&=pm[p[i]][c[i]]&vm[q[i]][d[i]]
                if not mask:break
            if mask:return True
        return False

def danger(beta,k):
    m=len(beta)
    return {(p,q) for j,v in enumerate(beta,1) for p in range(max(0,j-k),min(m,j+k-1)+1) for q in range(max(0,v-k),min(m,v+k-1)+1)}

def singles(beta):
    return {(j-1,q) for j,v in enumerate(beta,1) for q in (v-1,v)}

def configs(G,r):
    rows=defaultdict(list)
    for p,q in sorted(G):rows[p].append(q)
    for p in combinations_with_replacement(sorted(rows),r):
        for q in product(*(rows[x] for x in p)):
            # Any relative value order respecting q is allowed.
            for vo in permutations(range(r)):
                if all(q[vo[i]]<=q[vo[i+1]] for i in range(r-1)):
                    yield p,q,vo

def restrict(M,E):
    p,q,vo=M;E=tuple(E);index={j:i for i,j in enumerate(E)}
    return tuple(p[j] for j in E),tuple(q[j] for j in E),tuple(index[j] for j in vo if j in index)

def brute(beta,k):
    # Enumerates all superpermutations by independently choosing retained
    # position and value sets, then all extra-value assignments.
    m=len(beta);n=m+k;out=set()
    for P in combinations(range(n),m):
        Q=tuple(i for i in range(n) if i not in P)
        for V in combinations(range(1,n+1),m):
            R=tuple(i for i in range(1,n+1) if i not in V)
            w=[0]*n
            for i,p in enumerate(P):w[p]=V[beta[i]-1]
            for order in permutations(R):
                for i,p in enumerate(Q):w[p]=order[i]
                out.add(tuple(w))
    return len(out)

def canonical(M,ov):
    return not any(ov.earlier(restrict(M,E)) for t in range(1,len(M[0])+1) for E in combinations(range(len(M[0])),t))


def extension_direct(m,D,M,s):
    """Independent labeled-cell sum; factorial merge weights."""
    if s==0:return 1
    S=sorted(set(product(range(m+1),repeat=2))-D)
    p,q,_=M;r=Counter(p);c=Counter(q);answer=0
    for cells in product(S,repeat=s):
        rp=r.copy();cq=c.copy();w=1
        for x,y in cells:
            rp[x]+=1;cq[y]+=1;w*=rp[x]*cq[y]
        answer+=w
    assert answer%factorial(s)==0
    return answer//factorial(s)


def forests(anchors,s):
    """Expansion of product_t (1 + sum_{j<t} [gap_j=gap_t]).
    Return a root assignment for each new label; each root is an anchor or
    an unanchored new label. Distinct roots are NOT constrained unequal.
    Duplicate root lists must keep their multiplicities.
    """
    r=len(anchors)
    def go(t,roots):
        if t==r+s:
            yield tuple(roots);return
        yield from go(t+1,roots+[t])
        for j in range(t):yield from go(t+1,roots+[roots[j]])
    yield from go(r,list(range(r)))


def extension_sparse(m,D,M,s):
    """Sparse-complement evaluation: forest expansions and inclusion-exclusion.
    Worst-case O_k(m^s) arithmetic operations when |D|=O_k(m).
    """
    if s==0:return 1
    if len(D)==(m+1)**2:return 0
    p,q,_=M;r=len(p);labels=range(r,r+s);D=sorted(D);answer=0
    for rp in forests(p,s):
        for cq in forests(q,s):
            basep={i:p[i] for i in range(r)};baseq={i:q[i] for i in range(r)}
            allp=set(rp);allq=set(cq)
            for t in range(s+1):
                sign=(-1)**t
                for E in combinations(labels,t):
                    for forced in product(D,repeat=t):
                        ap=basep.copy();aq=baseq.copy()
                        for j,(x,y) in zip(E,forced):
                            a,b=rp[j],cq[j]
                            if (a in ap and ap[a]!=x) or (b in aq and aq[b]!=y):break
                            ap[a]=x;aq[b]=y
                        else:
                            answer+=sign*(m+1)**(len(allp-set(ap))+len(allq-set(aq)))
    assert answer>=0 and answer%factorial(s)==0,(m,D,M,s,answer)
    return answer//factorial(s)


def count(beta,k,sparse=True,detail=False):
    m=len(beta);D=danger(beta,k);ov=Overlap(beta,k);answer=0;counts=[]
    ext=extension_sparse if sparse else extension_direct
    for r in range(k+1):
        subtotal=0;nvalid=0
        for M in configs(D,r) if r else [((),(),())]:
            if canonical(M,ov):
                subtotal+=ext(m,D,M,k-r);nvalid+=1
        counts.append((r,nvalid,subtotal));answer+=subtotal
    return (answer,counts) if detail else answer


def check():
    import random,time
    random.seed(113);t0=time.time();trials=0
    for m in range(1,5):
        cells=list(product(range(m+1),repeat=2))
        for t in range(20):
            D=set(random.sample(cells,random.randrange(0,min(len(cells),7)+1)))
            for r in range(3):
                marked=random.choices(cells,k=r);marked.sort();p,q=zip(*marked) if r else ((),());M=(p,q,tuple(sorted(range(r),key=lambda j:q[j])))
                for s in range(3):
                    a=extension_sparse(m,D,M,s);b=extension_direct(m,D,M,s)
                    assert a==b,(m,D,M,s,a,b);trials+=1
    print('Sparse extension vs independent direct sum:',trials,'PASS',round(time.time()-t0,3),'seconds',flush=True)
    n=0
    for m in range(1,5):
        for beta in permutations(range(1,m+1)):
            for k in range(0,4):
                a=count(beta,k,sparse=True);b=brute(beta,k)
                assert a==b,(beta,k,a,b);n+=1
        print('m',m,'count vs brute cases',n,'PASS',round(time.time()-t0,3),'seconds',flush=True)
    for m in range(1,4):
        for beta in permutations(range(1,m+1)):
            a=count(beta,4);b=brute(beta,4);assert a==b,(beta,4,a,b);n+=1
    print('including k=4:',n,'PASS',round(time.time()-t0,3),'seconds',flush=True)

if __name__=='__main__':
    import sys
    if len(sys.argv)>1 and sys.argv[1]=='check':check()
    else:print(count(tuple(map(int,sys.argv[2:])) or (2,4,1,3),int(sys.argv[1]),detail=True))
