"""Exact prefixification when all SP residuals are powers of one word.

Implements the residue-bucket construction proved in power-residual-agent37.md.
Uses Python's standard library only.
"""
from collections import Counter
from itertools import combinations, product
from one_residual import residuals, parikh, prefixfree
import json, random

def primitive_root(w):
    for k in range(1,len(w)+1):
        if len(w)%k==0 and w==w[:k]*(len(w)//k):return w[:k]
    raise AssertionError(w)

def exponent(w,u):
    if len(w)%len(u):return None
    k=len(w)//len(u)
    return k if w==u*k else None

def common_power(R):
    if not R:return None
    u=primitive_root(min(R,key=len))
    return u if all(exponent(r,u) is not None for r in R) else None

def transform(code,R=None,u=None):
    code=tuple(code)
    if R is None:R=residuals(code)
    assert R is not None
    if not R:
        assert prefixfree(code)
        return list(code),{'base':None,'minimum_exponent':None,'power_code_exponent':None,'map':[]}
    if u is None:u=common_power(R)
    assert u and all(exponent(r,u) is not None for r in R)
    d=min(exponent(r,u) for r in R)
    power_words=[(c,exponent(c,u)) for c in code if exponent(c,u) is not None]
    assert len(power_words)<=1
    m=power_words[0][1] if power_words else None
    S={c for c in code if not any(c!=s and c.startswith(s) for s in code)}
    out=[];details=[]
    for w in code:
        if exponent(w,u) is not None:
            target=w;details.append({'source':w,'target':target,'power_word':True})
        else:
            roots=[s for s in S if w.startswith(s)]
            assert len(roots)==1
            s=roots[0];r=exponent(w[len(s):],u)
            assert r is not None
            i=0
            while s.startswith(u*(i+1)):i+=1
            assert i<d
            v=s[len(u)*i:]
            assert not v.startswith(u) and not u.startswith(v)
            e=r%m if m else r
            q=d*(e//d)
            assert 0<=q<=r
            if m:assert q+i<m
            target=u*q+s+u*(r-q)
            details.append({'source':w,'target':target,'root':s,'tail_exponent':r,
                            'initial_root_exponent':i,'bucket_shift':q,'power_word':False})
        out.append(target)
    assert len(out)==len(code) and prefixfree(out),(code,R,u,out)
    assert parikh(code)==parikh(out)
    if all('b' in w for w in code):
        assert prefixfree(out+['a'*(max(map(len,code),default=0)+1)])
    return out,{'base':u,'minimum_exponent':d,'power_code_exponent':m,'map':details}

def run():
    counts=Counter();examples=[]
    words=[''.join(w) for k in range(1,5) for w in product('ab',repeat=k)]
    for n in range(1,6):
        for C in combinations(words,n):
            counts['exhaustive_codes']+=1
            R=residuals(C)
            if R is None:continue
            counts['exhaustive_ud']+=1
            u=common_power(R)
            if u is None:continue
            P,detail=transform(C,R,u);counts['exhaustive_nonprefix_qualifying']+=1
            if len(R)>1:counts['exhaustive_nonantichain']+=1
            if detail['power_code_exponent']:counts['exhaustive_with_power_codeword']+=1
            if len(R)>1 and len(examples)<8:examples.append({'code':C,'residuals':sorted(R),'prefix':P,**detail})
    rng=random.Random(3707)
    words=[''.join(w) for k in range(1,11) for w in product('ab',repeat=k)]
    for _ in range(50000):
        C=rng.sample(words,rng.randrange(2,26));counts['random_codes']+=1
        R=residuals(C)
        if R is None:continue
        u=common_power(R)
        if u is None:continue
        P,detail=transform(C,R,u);counts['random_nonprefix_qualifying']+=1
        if len(R)>1:counts['random_nonantichain']+=1
    family=[]
    for d in range(2,13):
        u,s='ba','ab';m=3*d-1
        C=[u*i+s for i in range(d)]+[u*i+s+u*(2*d-1-i) for i in range(d)]
        R=residuals(C)
        assert R=={u*r for r in range(d,2*d)}
        P,detail=transform(C,R,u)
        family.append({'d':d,'source_words':len(C),'residual_words':len(R),
                       'max_length':max(map(len,C)),'power_codeword':False})
        C=[u*i+s for i in range(d)]+[u*i+s+u*(2*d-1-i+i*m) for i in range(d)]+[u*m]
        R=residuals(C)
        P,detail=transform(C,R,u)
        assert detail['minimum_exponent']==d and detail['power_code_exponent']==m
        family.append({'d':d,'source_words':len(C),'residual_words':len(R),
                       'max_length':max(map(len,C)),'power_codeword':True})
    C=['ab','ab'+'ba'*3,'ba'*2];R=residuals(C)
    P,detail=transform(C,R,'ba')
    wrap={'code':C,'residuals':sorted(R),'prefix':P,**detail}
    return {'counts':dict(counts),'examples':examples,'wrap_example':wrap,
            'unbounded_family_diagnostics':family}

if __name__=='__main__':print(json.dumps(run(),indent=2))
