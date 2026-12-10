#!/usr/bin/env python3
"""Exact compressed signed forest sieve for the clique-gap templates.

Uses the small distinguished-edge forest plus the path-incidence matching
formula for mixed core/outside forced blocks.  All arithmetic is integer.
Run --self-test for independent labelled path counts and direct subset checks.
"""
from functools import lru_cache
from itertools import combinations
from math import comb, factorial, prod
import argparse
from clique_gap64 import Template, shapes, edge


def ff(n,k):
    if n < 0 or k < 0 or k > n:
        return 0
    return prod(range(n-k+1,n+1))


@lru_cache(None)
def u_values(s, gmax):
    """U_s(g)=sum_c C(s,c)(g)_c; generating-function recurrence."""
    vals = [1]
    prev = 0
    for g in range(gmax):
        prev, val = vals[-1], (s+1-g)*vals[-1]+g*prev
        vals.append(val)
    return vals


@lru_cache(None)
def block_words(K,A,u,v,j,a):
    """Optional K core and A outside, mandatory u CC, v OO, j mixed blocks.

    Boundary core count a.  Each CC/OO block is non-singleton and has two
    orientations, each mixed block's orientation is fixed by its placement.
    Count includes an empty word if allowed; boundary extensions are already
    removed from availability.  See proof in signed-clique-phase-agent64.md.
    """
    if min(K,A,u,v,j) < 0 or not 0 <= a <= 2:
        return 0
    gmax=A+v+1-a-u
    if gmax < 0:
        return 0
    U=u_values(K,gmax)
    z=0
    w=factorial(v)  # C(A,l)*(l+v)!, l=0
    for l in range(A+1):
        g=l+v+1-a
        if g >= u:
            x=2*(l+v)+j+1-a
            z+=w*ff(x,j)*ff(g,u)*U[g-u]
        if l < A:
            w=w*(A-l)*(l+v+1)//(l+1)
    return z << (u+v)


def signature(T,s,t,forced):
    """Forced path forest; return block_words arguments, or full-path case.

    None means impossible; True means one full s-t path and no other forced
    components, so no additional words/forced blocks can be chosen.
    """
    adj={}
    for x,y in forced:
        adj.setdefault(x,[]).append(y)
        adj.setdefault(y,[]).append(x)
    if any(len(ns) > (1 if v in (s,t) else 2) for v,ns in adj.items()):
        return None
    a=int(s<T.q)+int(t<T.q)
    u=v=j=0
    seen=set()
    for w in adj:
        if w in seen:
            continue
        todo=[w]; comp=set()
        while todo:
            z=todo.pop()
            if z in comp:
                continue
            comp.add(z)
            todo.extend(adj[z])
        seen.update(comp)
        ends=[x for x in comp if len(adj[x])==1]
        if len(ends)!=2:
            return None
        if s in comp and t in comp:
            return True if len(comp)==len(adj) else None
        if s in comp or t in comp:
            b=s if s in comp else t
            assert b in ends
            other=ends[0] if ends[1]==b else ends[1]
            a+=int(other<T.q)-int(b<T.q)
        else:
            k=sum(x<T.q for x in ends)
            if k==2: u+=1
            elif k==1: j+=1
            else: v+=1
    used=set(adj)|{s,t}
    K=T.q-sum(x<T.q for x in used)
    A=T.b-T.q-sum(x>=T.q for x in used)
    return K,A,u,v,j,a


def subset_count(T,s,t,forced):
    sig=signature(T,s,t,forced)
    if sig is None: return 0
    if sig is True: return 1
    return block_words(*sig)


def anchored(T,s,t,*,grouped=True):
    """Count an anchor in the full signed graph by exact inclusion-exclusion."""
    if s==T.b or t==T.b:
        assert T.p
        return anchored(T,*T.p,grouped=grouped)
    assert T.adj(s,t)
    p=T.p
    positive=p if p and edge(s,t)!=edge(*p) else None
    # Include the direct word in every no-force sum, then subtract it once.
    # The p=e triangle cancels that subtraction for the full graph.
    ans=0 if p and edge(s,t)==edge(*p) else -1
    if not grouped:
        explicit=list(T.J); P=D=0
    else:
        explicit=[]; P=D=0
        mark=set(p)|{s,t}
        for f in T.J:
            if mark.intersection(f):
                explicit.append(f)
            elif (f[0]<T.q)!=(f[1]<T.q):
                P+=1
            else:
                D+=1
    for mask in range(1<<len(explicit)):
        F=[f for i,f in enumerate(explicit) if (mask>>i)&1]
        sign=(-1)**len(F)
        for pos in range(1+bool(positive)):
            sig=signature(T,s,t,F+([positive] if pos else []))
            if sig is None: continue
            if sig is True:
                ans+=sign
                continue
            K,A,u,v,j,a=sig
            for i in range(P+1):
                si=sign*(-1)**i*comb(P,i)
                for d in range(D+1):
                    ans+=si*(-1)**d*comb(D,d)*block_words(K-i,A-i-2*d,u,v+d,j+i,a)
    return ans


def cap(T):
    return max((anchored(T,s,t) for s,t in T.anchor_reps()),default=0)


def test():
    total=anchors=0
    for n in range(6,11):
        for C in range(1,min(n-3,10)+1):
            for kind,T in shapes(n,C,all_ordinary=True):
                total+=1
                for s,t in T.anchor_reps():
                    a,b,c=anchored(T,s,t),anchored(T,s,t,grouped=False),T.literal(s,t)
                    assert a==b==c,(T,s,t,a,b,c)
                    anchors+=1
    print(f'PASS {total} templates, {anchors} grouped/ungrouped/literal exact anchor comparisons')
    print('block cache',block_words.cache_info())


def describe(T):
    """Isomorphism-invariant local gadget signature and ordinary pair counts."""
    if not T.p:
        return ('ordinary',sum((u<T.q)!=(v<T.q) for u,v in T.J))
    local=[]
    for s in T.p:
        ns=[v if u==s else u for u,v in T.J if s in (u,v)]
        local.append((int(s<T.q),sum(v<T.q for v in ns),sum(v>=T.q for v in ns)))
    pairs=[f for f in T.J if not set(T.p).intersection(f)]
    return tuple(sorted(local)),sum((u<T.q)!=(v<T.q) for u,v in pairs),sum(u>=T.q and v>=T.q for u,v in pairs)


def solve(n,C):
    best=None; winners=[]; checked=0
    for kind,T in shapes(n,C):
        # eventual signed-degree filter, except the ordinary candidates.
        if T.p and T.q*(T.q-1)//2<C+1:
            d=[0]*T.b
            for u,v in T.J:
                d[u]+=1;d[v]+=1
            sd=[x-int(i in T.p) for i,x in enumerate(d)]
            k=max(sd[u]+sd[v] for u in range(T.q) for v in range(T.q,T.b) if T.adj(u,v))
            # k=2 competitors have all ordinary pendants or o(h) matching;
            # do not drop those without a proof.  Only exact eventual k bound.
            m=C-T.q*(T.q-1)//2
            if k>(1 if m==1 else 2):
                continue
        a=cap(T);checked+=1
        if best is None or a<best:
            best=a;winners=[]
        if a==best:
            winners.append(describe(T))
    return best, sorted(set(winners),key=repr), checked


def cutoff_test():
    """Exact anchored P+/D+ comparisons at the two cutoff neighbors."""
    count=0
    for h in range(5,26):
        q=h+1
        for m in range(2,h):
            C=h*(h+1)//2+m
            w=m+1
            for ell in (3,4):
                b=(2*h-1)*w+ell
                M=b-2
                # Rational strict interior window (avoids evaluating alpha).
                # 79681213/10^8 < alpha.
                if not (M < 2*C and 100000000*C < 79681213*M) or q+2*w+2>b:
                    continue
                P=Template(b,q,tuple((i,q+i) for i in range(w)),(q+w,q+w+1))
                D=Template(b,q,tuple((q+2*i,q+2*i+1) for i in range(w)),(q+2*w,q+2*w+1))
                p,d=anchored(P,0,q+1),anchored(D,0,q)
                assert p!=d and ((p<d)==(ell==3)),(h,m,ell)
                count+=1
                block_words.cache_clear();u_values.cache_clear()
    print(f'PASS {count} exact signed cutoff-neighbor comparisons')


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('n',type=int,nargs='?')
    ap.add_argument('C',type=int,nargs='?')
    ap.add_argument('--self-test',action='store_true')
    ap.add_argument('--cutoff-test',action='store_true')
    args=ap.parse_args()
    if args.self_test:
        test();return
    if args.cutoff_test:
        cutoff_test();return
    if args.n is None or args.C is None:
        ap.error('supply n C or --self-test')
    best,winners,checked=solve(args.n,args.C)
    print('candidates:',checked,'winners:',winners,'cap:',best)

if __name__=='__main__':
    main()
