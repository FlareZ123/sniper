#!/usr/bin/env python3
"""Independent greedy-DFA and literal word checks; proof is the threshold factorization."""
from collections import defaultdict
from itertools import product
from functools import lru_cache


def patterns(a,b,h):
    return [tuple([l]*a+[u]*h+[l]*b) for l,u in ((0,1),(0,2),(1,2))]

def double_counts(a,b,h,N):
    p=patterns(a,b,h); L=a+b+h
    nxt=[[[i+int(i<L and q[i]==x) for x in range(3)] for i in range(L+1)] for q in p]
    dp={(0,0,0,3):1}; out=[]
    for _ in range(N+1):
        out.append(sum(v for (i,j,k,last),v in dp.items() if k==L and (i==L or j==L)))
        q=defaultdict(int)
        for (i,j,k,last),v in dp.items():
            for x in range(3):
                if x!=last:
                    q[nxt[0][i][x],nxt[1][j][x],nxt[2][k][x],x]+=v
        dp=q
    return out


def literal_words(n):
    if n==0:
        yield (); return
    for x in range(3):
        for bits in product(range(2),repeat=n-1):
            w=[x]
            for bit in bits:
                w.append((w[-1]+1+bit)%3)
            yield w


def contains(w,p):
    i=0
    for x in w:
        if x==p[i]:
            i+=1
            if i==len(p): return True
    return False


def literal_count(a,b,h,n):
    p,q,r=patterns(a,b,h)
    return sum(contains(w,r) and (contains(w,p) or contains(w,q)) for w in literal_words(n))


@lru_cache(None)
def prefix(a,b,c,last):
    if min(a,b,c)<0: return 0
    if a+b+c==0:return 1
    return sum(prefix(a-(x==0),b-(x==1),c-(x==2),x) for x in range(3) if x!=last)


def prefix_formula(t,c,l):
    u=t-1
    return {(0,1):1,(1,1):3*t-2,(1,2):u,(2,1):5*u*u,
            (2,2):u*(5*t-8)//2,(2,3):u*(u-1)//2}.get((c,l),0)


def main():
    cases=[(1,3,13,1098),(2,2,13,1098),(1,3,14,4987),(2,2,14,4986),
           (1,4,16,9457),(2,3,16,9455)]
    for a,b,n,v in cases:
        assert double_counts(a,b,2,n)[n]==literal_count(a,b,2,n)==v
    pp=0
    for t in range(1,14):
        for c in range(3):
            for l in range(1,c+2):
                assert prefix(t-1,t-l,c,0)==prefix_formula(t,c,l)
                pp+=1
    tested=0
    for s in range(4,11):
        for h in range(2,9):
            base=2*s+2*h-1; e=3 if h==2 else 2
            rows=[double_counts(a,s-a,h,base+e) for a in range(1,s//2+1)]
            for row in rows:
                assert all(x==0 for x in row[:base])
                assert row[base]==5*2**(h-1)+2
            for a,(r,t) in enumerate(zip(rows,rows[1:]),1):
                assert r[:-1]==t[:-1]
                assert r[-1]-t[-1]==(s-2*a-1)*(1 if h==2 else 5*2**(h-2)-6)
                tested+=1
    print(f'PASS {len(cases)} literal/DFA height-two values, {pp} prefix counts, {tested} adjacent split first-difference tests')
if __name__=='__main__':main()
