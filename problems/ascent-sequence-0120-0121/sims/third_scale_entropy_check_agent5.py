"""Finite diagnostics for the release, convolution and marked-tree lemmas."""
from fractions import Fraction
from itertools import product, permutations, combinations, combinations_with_replacement
from math import comb
from random import Random

def comps(n, k):
    if k == 1:
        yield (n,); return
    for a in range(n+1):
        for b in comps(n-a,k-1): yield (a,)+b

def ordered_maxima(p,groups):
    vals=[max(p[i] for i in g) for g in groups]
    return all(x>y for x,y in zip(vals,vals[1:]))

def check_releases(slots, rel, pp, max_groups=4):
    n=len(slots)
    valid=[p for p in pp if all(rel[x]<=slots[i] for i,x in enumerate(p))]
    if not valid: return 0,0
    checks=0
    for k in range(2,min(n,max_groups)+1):
        for cuts in combinations(range(1,n),k-1):
            lim=(0,)+cuts+(n,)
            groups=[tuple(range(a,b)) for a,b in zip(lim,lim[1:])]
            sizes=list(map(len,groups)); bound=Fraction(1)
            for j in range(k-1): bound*=Fraction(sizes[j],sum(sizes[j:]))
            good=sum(ordered_maxima(p,groups) for p in valid)
            assert Fraction(good,len(valid))<=bound,(slots,rel,groups,good,len(valid),bound)
            checks+=1
    return checks,len(valid)

def release_test():
    checks=assignments=0
    for n in range(2,7):
        pp=list(permutations(range(n)))
        for rel in combinations_with_replacement(range(n),n):
            a,b=check_releases(tuple(range(n)),rel,pp)
            checks+=a;assignments+=b
    rng=Random(283205)
    for _ in range(200):
        n=rng.randint(2,7);slots=sorted(rng.sample(range(12),n))
        rel=sorted(rng.randrange(slots[-1]+1) for _ in range(n))
        a,b=check_releases(slots,rel,permutations(range(n)))
        checks+=a;assignments+=b
    return checks,assignments

def dm_test():
    checks=0
    for k in range(2,5):
        for theta in product(range(1,4),repeat=k):
            cap=Fraction(1)
            for i in range(k-1):cap*=Fraction(theta[i],sum(theta[i:]))
            for m in range(11):
                total=0;mean=Fraction(0)
                for s in comps(m,k):
                    w=1;val=Fraction(1)
                    for t,z in zip(theta,s):w*=comb(t+z-1,z)
                    total+=w
                    for i in range(k-1):
                        if not sum(s[i:]):val=Fraction(0);break
                        val*=Fraction(s[i],sum(s[i:]))
                    mean+=w*val
                assert total==comb(sum(theta)+m-1,m)
                assert mean/total<=cap
                checks+=1
    return checks

# Nodes have chronological labels and at most one marked (discarded) child.
def encode(s,actions):
    stack=[(0,())];disc=None;real_special=s;pure=0;extra=[];flags=[]
    for i,(a,o) in enumerate(actions,1):
        p=max(0,a-pure);b=min(a,pure)
        assert p<=real_special
        pure-=b;v=b+bool(p)
        if v:
            ch=tuple((False,x) for x in stack[-v:]);del stack[-v:]
        else: ch=()
        if disc is not None:ch+=((True,disc),);disc=None
        node=(i,ch)
        if p:
            real_special-=p-o;stack.append(node)
        elif o:stack.append(node);pure+=1
        else:disc=node
        extra.append(max(p-1,0));flags.append(o)
    children=tuple((False,x) for x in stack)
    if disc is not None:children+=((True,disc),)
    return (len(actions)+1,children),tuple(extra),tuple(flags)

def decode(code):
    tree,extra,flags=code;childmap={};contains={}
    def walk(t):
        i,ch=t;cs=[]
        for mark,x in ch:
            walk(x)
            if not mark:cs.append(x[0])
        childmap[i]=cs;contains[i]=(i==0 or any(contains[j] for j in cs))
    walk(tree)
    return tuple((len(childmap[i])+(extra[i-1] if any(contains[j] for j in childmap[i]) else 0),o) for i,o in enumerate(flags,1))

def stack_test():
    checked=0
    for s in range(4):
        for n in range(1,7):
            def visit(depth,actions):
                nonlocal checked
                if len(actions)==n:
                    assert decode(encode(s,actions))==actions;checked+=1;return
                for a in range(depth+1):
                    for o in (0,1):visit(depth-a+o,actions+((a,o),))
            visit(s,())
    return checked

if __name__=='__main__':
    print('release inequalities / total admissible permutations:',release_test())
    print('Dirichlet-multinomial product checks:',dm_test())
    print('marked-tree collapse round trips:',stack_test())
