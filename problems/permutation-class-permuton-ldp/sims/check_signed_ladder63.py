"""Independent exact diagnostics for signed-ladder-agent63.md.
Tests the literal permutation classes against a component parser, its rejected
subsequence bound, and uniqueness of marked representations. No numerical
LDP claim depends on this finite diagnostic.
"""
from functools import lru_cache
from itertools import product, permutations, combinations
from collections import Counter

@lru_cache(None)
def layer(n):
    if n == 0: return ((),)
    out = []
    for bits in product((False, True), repeat=n-1):
        c = [0] + [i for i, b in enumerate(bits, 1) if b] + [n]
        out.append(tuple(x for a,b in zip(c,c[1:]) for x in range(b,a,-1)))
    return tuple(out)

@lru_cache(None)
def block(sign,n):
    return frozenset(layer(n) if sign == '+' else (tuple(n+1-x for x in p) for p in layer(n)))

@lru_cache(None)
def literal(w,n):
    if not w: return frozenset([()]) if n == 0 else frozenset()
    return frozenset(p+tuple(m+x for x in q) for m in range(n+1)
                     for p in block(w[0],m) for q in literal(w[1:],n-m))

def decreasing(p): return all(x>y for x,y in zip(p,p[1:]))

def parts(p):
    a=0; mx=0
    for b,x in enumerate(p,1):
        mx=max(mx,x)
        if mx==b:
            yield tuple(y-a for y in p[a:b]); a=b

def types(p):
    out=[]
    for q in parts(p):
        if len(q)==1: out.append('S')
        elif decreasing(q): out.append('D')
        elif q in block('-',len(q)): out.append('N')
        else: return None
    return ''.join(out)

def step(w,a):
    if not w: return None
    m=w[0]
    if m=='+': return w if a!='N' else step(w[1:],a)
    if m=='-': return 'r'+w[1:] if a=='S' else w[1:]
    return w if a=='S' else step(w[1:],a)

def accepts(w,s):
    if s is None: return False
    for a in s:
        w=step(w,a)
        if w is None: return False
    return True

def bad_subword(w,s):
    saved=[]
    for a in s:
        v=step(w,a)
        if v is None:
            saved.append(a);return ''.join(saved)
        if v!=w:saved.append(a)
        w=v
    raise ValueError('accepted')

@lru_cache(None)
def split(w,s):
    if not w:return not s
    for i in range(len(s)+1):
        t=s[:i]
        ok=(set(t)<={'S','D'}) if w[0]=='+' else (set(t)<={'S'} or t in ('D','N'))
        if ok and split(w[1:],s[i:]): return True
    return False

@lru_cache(None)
def compositions(n,k):
    if k==0:return ((),) if n==0 else ()
    return tuple((m,)+r for m in range(n+1) for r in compositions(n-m,k-1))

def marked(w,n):
    seen=set();count=0
    for lens in compositions(n,len(w)):
        if any(m==0 for m in lens):continue
        choices=[]
        for sig,m in zip(w,lens):
            c=block(sig,m)
            if sig=='-': c=[p for p in c if not decreasing(p) and p!=tuple(range(1,m+1))]
            choices.append(c)
        for seq in product(*choices):
            p=();off=0
            for q in seq:
                p+=tuple(off+x for x in q);off+=len(q)
            assert p not in seen,(w,n,p)
            seen.add(p);count+=1
    return count

def main():
    words=[''.join(w) for k in range(1,5) for w in product('+-',repeat=k) if '++' not in ''.join(w)]
    tests=0;abstract=0;witnesses=0;good=0
    for w in words:
        for m in range(8):
            for s in map(''.join,product('SDN',repeat=m)):
                ok=accepts(w,s);assert ok==split(w,s),(w,s)
                abstract+=1
                if not ok:
                    sub=bad_subword(w,s)
                    assert not accepts(w,sub) and len(sub)<=len(w)+w.count('-')+1
                    it=iter(s);assert all(a in it for a in sub)
                    witnesses+=1
        for n in range(8):
            actual=literal(w,n)
            for p in permutations(range(1,n+1)):
                assert accepts(w,types(p))==(p in actual),(w,p)
                tests+=1
            good+=marked(w,n)
    print('PASS:',len(words),'sign words;',tests,'literal comparisons;',abstract,'grammar comparisons;',witnesses,'short rejection certificates;',good,'distinct marked representations')

if __name__=='__main__':main()
