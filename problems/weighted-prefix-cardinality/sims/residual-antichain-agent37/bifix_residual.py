"""Literal verifier for the residual-antichain prefixification theorem.

Run with Python standard library. The exhaustive/seeded loops are diagnostics;
the accompanying proof has no length, alphabet-size, or sample hypothesis.
"""
from collections import Counter
from itertools import combinations, product
import json, random
from one_residual import residuals, parikh, prefixfree

def suffixfree(words):
    return prefixfree([w[::-1] for w in words])

def hypotheses(code, residues):
    return (residues is not None and prefixfree(list(residues))
            and all(not r.startswith(c) for r in residues for c in code))

def rotate(code, residues=None):
    if residues is None: residues = residuals(code)
    assert hypotheses(code,residues)
    out = []
    moved = []
    for word in sorted(code):
        roots = [c for c in code if c != word and word.startswith(c)]
        assert len(roots) <= 1
        if not roots:
            out.append(word)
            continue
        root = roots[0]
        rem = word[len(root):]
        assert rem in residues
        target = rem + root
        out.append(target)
        moved.append((word,root,rem,target))
    assert prefixfree(out), (code,residues,out)
    assert parikh(code) == parikh(out)
    assert len(code) == len(out)
    if all('b' in c for c in code):
        marker = 'a' * (max(map(len,code),default=0)+1)
        assert prefixfree(out+[marker])
    return out,moved

def run():
    counts=Counter()
    witnesses=[]
    words=[''.join(w) for k in range(1,5) for w in product('ab',repeat=k)]
    for size in range(1,6):
        for code in combinations(words,size):
            counts['exhaustive_codes']+=1
            R=residuals(code)
            if R is None: continue
            counts['exhaustive_ud']+=1
            if R and prefixfree(list(R)) and suffixfree(list(R)):
                counts['exhaustive_bifix_residual']+=1
                assert hypotheses(code,R)
            if not hypotheses(code,R): continue
            out,moved=rotate(code,R)
            counts['exhaustive_qualifying']+=1
            if moved: counts['exhaustive_nonprefix_qualifying']+=1
            if moved and len(R)>1 and len(witnesses)<12:
                witnesses.append({'code':code,'residues':sorted(R),'prefix':out})
    rng=random.Random(3702)
    words=[''.join(w) for k in range(1,9) for w in product('ab',repeat=k)]
    for _ in range(50000):
        code=rng.sample(words,rng.randrange(2,20))
        counts['random_codes']+=1
        R=residuals(code)
        if not hypotheses(code,R): continue
        out,moved=rotate(code,R)
        counts['random_qualifying']+=1
        if moved: counts['random_nonprefix_qualifying']+=1
    # Three lengths and a nonbifix prefix-minimal part; all words are mixed.
    C=['ab','baab','abbaba']
    P,moved=rotate(C)
    counts['explicit_three_length_example']=1
    return {'counts':dict(counts),'examples':witnesses,
            'outside_two_length_and_bifix_short':{'code':C,'residues':sorted(residuals(C)),'prefix':P}}

if __name__=='__main__':
    print(json.dumps(run(),indent=2))
