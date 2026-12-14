"""Exact Parikh prefixification for a prefix-free SP residual closure.

No numerical or external-library dependency. The theorem is proved in
prefix-residual-agent37.md. Exhaustive/random checks are diagnostics only.
"""
from collections import Counter
from itertools import combinations, product
from one_residual import residuals, parikh, prefixfree
import json, random

def minimal(words):
    words=set(words)
    return {w for w in words if not any(w!=s and w.startswith(s) for s in words)}

def factors(word, atoms):
    seq=[];rem=word
    while rem:
        roots=[u for u in atoms if rem.startswith(u)]
        assert len(roots)==1, (word,atoms,rem)
        seq.append(roots[0]);rem=rem[len(roots[0]):]
    return seq

def transform(code,R=None):
    code=tuple(code)
    if R is None: R=residuals(code)
    assert R is not None and prefixfree(list(R))
    U=minimal(set(code)|R)
    B=U&set(code);T=U&R
    assert B|T==U and not B&T
    records=[];one={t:set() for t in T}
    for w in code:
        fs=factors(w,U)
        reds=[i for i,u in enumerate(fs) if u in T]
        if not reds:
            assert len(fs)==1 and fs[0] in B
            records.append(('blue',w,fs))
        elif len(reds)==1:
            assert reds==[len(fs)-1] and len(fs)>=2
            t=fs[-1];beta=tuple(fs[:-1]);one[t].add(beta)
            records.append(('one',w,(beta,t)))
        else:
            assert reds==[0,len(fs)-1]
            records.append(('two',w,(fs[0],tuple(fs[1:-1]),fs[-1])))
    def blocked(t,beta):
        return any(len(delta)<=len(beta) and beta[-len(delta):]==delta
                   for delta in one[t])
    out=[];details=[]
    for kind,w,data in records:
        flip=False
        if kind=='blue': seq=data
        elif kind=='one':
            beta,t=data;seq=[t]+list(beta[::-1])
        else:
            t,beta,u=data
            flip=blocked(t,beta)
            if flip:
                assert not blocked(u,beta), (code,R,t,beta,u)
                seq=[u]+list(beta[::-1])+[t]
            else: seq=[t]+list(beta[::-1])+[u]
        target=''.join(seq)
        out.append(target);details.append({'source':w,'target':target,'kind':kind,'flip':flip})
    assert len(out)==len(code) and prefixfree(out), (code,R,out)
    assert parikh(code)==parikh(out)
    if all('b' in w for w in code):
        assert prefixfree(out+['a'*(max(map(len,code),default=0)+1)])
    return out,{'atoms':sorted(U),'source_atoms':sorted(B),'residual_atoms':sorted(T),'map':details}

def run():
    counts=Counter();examples=[]
    words=[''.join(w) for k in range(1,5) for w in product('ab',repeat=k)]
    for n in range(1,6):
        for C in combinations(words,n):
            counts['exhaustive_codes']+=1
            R=residuals(C)
            if R is None:continue
            counts['exhaustive_ud']+=1
            if not prefixfree(list(R)):continue
            P,detail=transform(C,R)
            counts['exhaustive_qualifying']+=1
            if R:counts['exhaustive_nonprefix']+=1
            if any(r.startswith(c) for r in R for c in C):
                counts['exhaustive_strict_extension']+=1
                if len(examples)<8:examples.append({'code':C,'residuals':sorted(R),'prefix':P,**detail})
    rng=random.Random(3706)
    words=[''.join(w) for k in range(1,11) for w in product('ab',repeat=k)]
    for _ in range(50000):
        C=rng.sample(words,rng.randrange(2,26));counts['random_codes']+=1
        R=residuals(C)
        if R is None or not prefixfree(list(R)):continue
        P,detail=transform(C,R);counts['random_qualifying']+=1
        if R:counts['random_nonprefix']+=1
        if any(r.startswith(c) for r in R for c in C):counts['random_strict_extension']+=1
    # This defeats the naive reversed-blue construction that fixes every S root.
    C=['aa','ab','abaab','baaabb'];R=residuals(C)
    P,detail=transform(C,R)
    special={'code':C,'residuals':sorted(R),'prefix':P,**detail}
    C=['ab','abba','baabbba'];R=residuals(C)
    P,detail=transform(C,R)
    orientation={'code':C,'residuals':sorted(R),'prefix':P,**detail}
    assert any(step['flip'] for step in detail['map'])
    family=[]
    for m in range(2,9):
        x,y,z='ab','baab','bbab'
        C=[x,y]+[''.join(beta)+z for beta in product([x,y],repeat=m)]
        R=residuals(C)
        expected={''.join(gamma)+z for k in range(m) for gamma in product([x,y],repeat=k)}
        assert R==expected
        P,detail=transform(C,R)
        assert len(C)==2**m+2 and max(map(len,C))==4*m+4
        family.append({'m':m,'source_words':len(C),'residual_words':len(R),'max_length':max(map(len,C))})
    return {'counts':dict(counts),'examples':examples,'dependent_residual_example':special,
            'orientation_example':orientation,'unbounded_family_diagnostics':family}

if __name__=='__main__':print(json.dumps(run(),indent=2))
