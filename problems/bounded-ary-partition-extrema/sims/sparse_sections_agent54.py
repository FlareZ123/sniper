#!/usr/bin/env python3
"""Exact section-state witnesses for Agent54's all-scale obstruction.
No finite-prefix acceptance is asserted. Run with Python 3, no dependencies.
"""
from collections import Counter

def section(u, s, L, r):
    out = Counter()
    for i, a in s.items():
        for j, b in u.items():
            if (i+j) % L == r:
                out[(i+j)//L] += a*b
    return {i:a for i,a in sorted(out.items()) if a}

def state(u,L,word):
    s={0:1}
    for r in word:
        s=section(u,s,L,r)
    return s

def passes(s):
    return not s or (sum(s.values())>0 and s[min(s)]>0 and s[max(s)]>0)

def levels(u,L,k):
    curr=Counter({((0,1),):1})
    c=sum(u.values())
    for i in range(1,k+1):
        nxt=Counter()
        for s,m in curr.items():
            for r in range(L):
                t=section(u,dict(s),L,r)
                if t:nxt[tuple(t.items())]+=m
        assert sum(m*sum(a for _,a in s) for s,m in nxt.items())==c**i
        yield i,nxt
        curr=nxt

def check_binary(u,L):
    p=Counter()
    for j,b in u.items():
        for i in range(L):p[i+j]+=b
    assert all(v in (0,1) for v in p.values()) and p[0]==1
    assert sum(p.values())==L*sum(u.values())

def first_negative(u,L,N):
    rows=[[(j//L,a) for j,a in u.items() if j%L==r] for r in range(L)]
    b=[1]
    for n in range(1,N+1):
        b.append(sum(a*b[n//L-j] for j,a in rows[n%L] if n//L>=j))
        if b[-1]<0:return n,b[-1]
    return None

def main():
    u={0:1,6:1,26:1,30:-1,31:1,40:1}
    v={0:1,5:1,26:1,30:-1,31:1,55:1}
    for x,depth,word,witness,negative in [
        (u,2,(0,1),{5:1,6:1,7:1,9:-1},(60,-1)),
        (v,3,(0,1,2),{1:1,3:-1,8:2,12:1,13:-1},(430,-1)),
    ]:
        check_binary(x,5)
        for k,states in levels(x,5,depth):
            if k<depth: assert all(passes(dict(s)) for s in states)
            else: assert any(not passes(dict(s)) for s in states)
        assert state(x,5,word)==witness
        assert first_negative(x,5,negative[0])==negative
        print("PASS",x,"first failing section depth",depth,"word",word,"first negative",negative)

if __name__=="__main__":main()
