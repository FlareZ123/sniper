from collections import Counter

R = [(0,0),(0,1),(0,7),(0,13),(0,14),(3,0),(3,2),(3,4),(3,6),
     (8,0),(8,2),(8,4),(8,6),(11,0),(11,1),(11,2)]

def family(t):
    return ['b'*(t*i+r)+'a'+'b'*(t*j) for i,j in R for r in range(t)]

def sharp(t):
    n = Counter(map(len, family(t)))
    s, r = 2*t+1, (t+1)//2
    chosen, P, p = set(), [], 1
    for k in range(1,15*t+1):
        if 7*t < k <= 7*t+r:
            assert n[k] == 2
            P.append('b'*(s-1)+'a'+'b'*(k-s-1)+'a')
            continue
        for _ in range(n[k]):
            while p in chosen or (p == s and k <= 8*t):
                p += 1
            if k > 8*t and s not in chosen:
                i = s
            else:
                i = p
                p += 1
            assert 1 <= i <= k and i not in chosen
            chosen.add(i)
            P.append('b'*(i-1)+'a'+'b'*(k-i))
    return P

def profile(C):
    result = Counter()
    for w in C:
        result[len(w)] += 1 << w.count('a')
    return result

def pf(C):
    s = sorted(C)
    return all(not y.startswith(x) for x,y in zip(s,s[1:]))

if __name__ == '__main__':
    for t in range(1,101):
        C, P = family(t), sharp(t)
        assert len(C) == 16*t and len(set(C)) == len(C)
        assert pf(P) and profile(C) == profile(P)
        assert len(P) == 16*t-(t+1)//2
    print('Exact sharp witnesses checked for t=1..100')
