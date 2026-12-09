import itertools as it
import random


def edges(x, r, h):
    n = len(x)
    return {(i, j) for i in range(n) for j in range(i+1, n) if x[j] < r[i] and h[i] < h[j]}


def good(s, c, h):
    a = [c[i] for i in sorted(s, key=h.__getitem__)]
    b = [v for i, v in enumerate(a) if i == 0 or v != a[i-1]]
    return len(b) <= 2


def witness(s, c, h):
    for t in it.combinations(sorted(s, key=h.__getitem__), 3):
        a, b, d = (c[i] for i in t)
        if len({a, b, d}) == 3 or a == d != b:
            return t
    raise AssertionError('no witness')


def remaining(n, e, c, selected):
    L = [{0, 1, 2} for _ in range(n)]
    for i in selected:
        L[i] = {c[i]}
    q = list(selected)
    removed = set()
    while q:
        u = q.pop()
        if u in removed:
            continue
        assert L[u] == {c[u]}
        removed.add(u)
        for v in range(n):
            if v not in removed and tuple(sorted((u, v))) in e:
                L[v].discard(c[u])
                assert c[v] in L[v]
                if len(L[v]) == 1:
                    q.append(v)
    return {(i,j) for i,j in e if i not in removed and j not in removed}


def check(x,r,h,c,parts,i):
    e=edges(x,r,h)
    assert all(c[a]!=c[b] for a,b in e)
    m=len(parts[i]); U=set(parts[i-1]); W=set(parts[(i+1)%len(parts)])
    Q=parts[i]
    def adjacent(a,b):
        return tuple(sorted((a,b))) in e
    if i == 0:
        def S(t): return {b for b in Q[t:] if any(adjacent(b,u) for u in U)}
        t=next(t for t in range(m+1) if good(S(t),c,h))
        selected=S(t) if t==0 else S(t-1)
    elif i == len(parts)-1:
        def S(t): return {u for u in U if any(adjacent(u,b) for b in Q[t:])}
        t=next(t for t in range(m+1) if good(S(t),c,h))
        selected=S(t) if t==0 else S(t)|set(witness(S(t-1),c,h))
    else:
        def S(t): return {b for b in Q[:t] if any(adjacent(b,w) for w in W)}
        t=next((t for t in range(m+1) if not good(S(t),c,h)),m)
        selected=S(t)
    ee=remaining(len(x), e,c,selected)
    assert not any((a in U and b in Q[t:]) or (b in U and a in Q[t:]) for a,b in ee), (x,r,h,c,parts,i,t,selected,ee)
    assert not any((a in W and b in Q[:t]) or (b in W and a in Q[:t]) for a,b in ee), (x,r,h,c,parts,i,t,selected,ee)
    return (len(selected), t)


def main():
    rng=random.Random(137)
    count=0; nontrivial=0; badcase=[0,0,0]
    for _ in range(50000):
        n=rng.randrange(3,18); x=list(range(n)); h=list(range(n)); rng.shuffle(h)
        r=[rng.randrange(i+1,n+1)+0.5 for i in range(n)]
        # Construct a random legal coloring by decreasing each right endpoint as needed.
        c=[rng.randrange(3) for _ in x]
        for i in x:
            for j in range(i+1,n):
                if x[j] < r[i] and h[i]<h[j] and c[i]==c[j]:
                    r[i]=x[j]-0.5
                    break
        cuts=sorted(rng.sample(range(1,n),2)); parts=[x[:cuts[0]],x[cuts[0]:cuts[1]],x[cuts[1]:]]
        for i in range(3):
            s,t=check(x,r,h,c,parts,i)
            count+=1
            nontrivial+=0<t<len(parts[i]); badcase[i]+=0<t<len(parts[i])
    print('PASS',count,'refinements; interior cuts',nontrivial,'by position',badcase)

if __name__=='__main__': main()
