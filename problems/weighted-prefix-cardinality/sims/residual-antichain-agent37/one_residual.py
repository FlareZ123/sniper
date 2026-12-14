"""Exact SP residual closure and proposed one-residual prefix rotation.

No numerical solver or random premise enters the theorem. Enumeration is
regression evidence only; all-letter and unbounded-length proof is separate.
"""
from itertools import combinations, product
from collections import Counter
import json, random

def residuals(code):
    code = tuple(code)
    if '' in code or len(set(code)) != len(code):
        return None
    found = {y[len(x):] for x in code for y in code
             if x != y and y.startswith(x)}
    todo = list(found)
    while todo:
        r = todo.pop()
        for c in code:
            if r == c:
                return None
            nxt = []
            if r.startswith(c): nxt.append(r[len(c):])
            if c.startswith(r): nxt.append(c[len(r):])
            for s in nxt:
                if s not in found:
                    found.add(s)
                    todo.append(s)
    return found

def transform(code, r):
    code = set(code)
    return [r + c[:-len(r)] if c.endswith(r) and c[:-len(r)] in code
            else c for c in sorted(code)]

def parikh(code):
    return Counter((w.count('a'), w.count('b')) for w in code)

def prefixfree(code):
    return len(code) == len(set(code)) and all(
        x == y or not y.startswith(x) for x in code for y in code)

def check(code, r):
    out = transform(code, r)
    assert prefixfree(out), (code, r, out)
    assert parikh(code) == parikh(out)
    if all('b' in x for x in code):
        assert prefixfree(out + ['a' * (max(map(len, code)) + 1)])
    return out

def run():
    words = [''.join(w) for k in range(1,5) for w in product('ab', repeat=k)]
    counts = Counter()
    examples = []
    for size in range(1,6):
        for code in combinations(words,size):
            counts['codes'] += 1
            rs = residuals(code)
            if rs is None: continue
            counts['ud'] += 1
            if len(rs) != 1: continue
            r = next(iter(rs))
            out = check(code,r)
            counts['one_residual'] += 1
            counts['residual_length_'+str(len(r))] += 1
            if len({len(w) for w in code})>=3 and len(examples)<10:
                examples.append({'code':code,'residual':r,'prefix':out})
    rng=random.Random(3701)
    words = [''.join(w) for k in range(1,8) for w in product('ab', repeat=k)]
    for _ in range(30000):
        code = rng.sample(words,rng.randrange(2,16))
        rs=residuals(code)
        if rs is not None and len(rs)==1:
            check(code,next(iter(rs)))
            counts['random_one_residual']+=1
    return {'counts':dict(counts),'examples':examples}

if __name__ == '__main__':
    print(json.dumps(run(),indent=2))
