"""Exact replay of the finite boundary table and literal first-free examples."""
from itertools import product
from math import comb
from functools import lru_cache

def step(d, l, released, pref):
    a = l + (1-released)
    if pref == 0 and a > 0:
        return a-1, 0
    if a < d+1:
        return a, 1
    return None

def boundary(d, pre, out_releases, h):
    coeff = [0]*7
    for w in product((0, 1), repeat=6):
        l, out = 0, []
        for y, p in zip(pre, w):
            v = step(d, l, y, p)
            if v is None:
                break
            l, z = v
            out.append(z)
        else:
            assert l <= 2
            l = max(l-h, 0)
            releases = [0, 0]+out[:out_releases]
            for y, p in zip(releases, w[len(pre):]):
                v = step(d, l, y, p)
                if v is None:
                    break
                l, _ = v
            else:
                coeff[sum(w)] += 1
    return coeff

def literal(n, t, word):
    q = []
    for p in word:
        y = next((a for a in range(p, n+1) if a not in q), None)
        if y is None:
            return False
        q.append(y)
        if len(q)>t:
            q.pop(0)
    return True

def formula(k):
    d = [0]*(k+7)
    for j in range(k+1):
        d[4+j] -= comb(k,j)
    d[k+3] += k+4
    d[k+4] += 2*k+7
    d[k+5] += k+2
    return d

def carrier(T, d, B, q, m):
    mask = (1<<T)-1
    @lru_cache(None)
    def p(q,k):
        if k==0:
            return (1,)
        c=B-q.bit_count()+((q>>(T-1))&1)
        r=(q<<1)&mask
        a=p(r+(c>d),k-1)
        b=p(r+1,k-1) if c else (0,)*k
        return tuple(x+y for x,y in zip(a+(0,),(0,)+b))
    return p(q,m)

def main():
    expected = [[0,0,0,4,6,2,0],[0,0,0,0,0,2,1],[0,0,0,0,-1,0,0]]
    for h,e in enumerate(expected):
        a=boundary(2,[1,0,0],1,h)
        b=boundary(3,[0,0],2,h)
        assert [y-x for x,y in zip(a,b)]==e
    cases=0
    for k in range(1,9):
        n,s=k+7,k+4
        pre=[5,1,1]+[5]*k+[1,1]
        a=[0]*(k+7);b=[0]*(k+7)
        for w in product((1,5),repeat=k+6):
            h=w.count(5)
            a[h]+=literal(n,s,pre+list(w))
            b[h]+=literal(n,s-1,pre+list(w))
            cases+=1
        assert [y-x for x,y in zip(a,b)]==formula(k)
        if k==2:
            assert sum(x*9**(k+6-i) for i,x in enumerate(a))==99994500
            assert sum(x*9**(k+6-i) for i,x in enumerate(b))==99991701
        if k==6:
            assert (sum(a),sum(b))==(4052,4025)
    for k in range(1,23):
        T=k+5;B=k+3;q=int('100'+'1'*k+'00',2)
        a=carrier(T,2,B,q,k+6)
        b=carrier(T-1,3,B,q&((1<<(T-1))-1),k+6)
        assert [y-x for x,y in zip(a,b)]==formula(k)
        assert sum(b)-sum(a)==4*k+13-2**k
    print(f'PASS: 384 boundary cases, {cases} literal full-word pairs, 22 carrier polynomial identities')

if __name__=='__main__':
    main()
