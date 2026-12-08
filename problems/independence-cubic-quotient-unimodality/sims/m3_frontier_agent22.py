"""Exact scalar and support restrictions for M=3, n<=48. Python 3, stdlib only.
FFK shadow inputs are the Frohmader/Frankl-Furedi-Kalai colored-colex bounds.
"""
from bisect import bisect_right
from itertools import combinations


def shadows(r, k, cap):
    seen = [set() for _ in range(k)]
    table = [[0] for _ in range(k)]
    count = n = 0
    while count < cap:
        n += 1
        for s in sorted(combinations(range(n-1), k-1), key=lambda t: t[::-1]):
            face = s + (n-1,)
            if len({v % r for v in face}) != k:
                continue
            for j in range(1, k):
                seen[j].update(combinations(face, j))
                table[j].append(len(seen[j]))
            count += 1
            if count == cap:
                break
    return table


def scalar_screen():
    N = 48
    emax = 3*N-7
    top = shadows(6, 6, 2048)
    assert top[2][-1] > emax
    pmax = bisect_right(top[2], emax)-1
    pmin = next(p for p in range(1, pmax+1) if top[5][p] < 3*p)
    assert pmin == 86
    caps = {2: emax, 3: 3*N-11+pmax,
            4: N-6+3*pmax, 5: 3*pmax-1, 6: pmax}
    S = {i: shadows(6, i, cap) for i, cap in caps.items()}
    survivors = []
    for n in range(6, N+1):
        for p in range(pmin, pmax+1):
            for D in range(1, min(3*n-6, 3*p-S[6][5][p])+1):
                c = [1, n, 3*n-6-D, 3*n-8-3*D+p,
                     n-3-3*D+3*p, 3*p-D, p]
                if min(c) < 0:
                    continue
                if all(c[j] >= S[i][j][c[i]]
                       for i in range(2, 7) for j in range(1, i)):
                    survivors.append(tuple(c))
    expected = [(1,46,131,255,424,383,128),
                (1,47,134,258,425,383,128),
                (1,48,137,260,423,380,127),
                (1,48,137,261,426,383,128),
                (1,48,137,305,558,515,172)]
    assert survivors == expected, survivors
    print('scalar p cap', pmax, 'survivors', survivors)
    return survivors


def support_bound(q, r, t):
    # J is the induced support of all K5s. q is exact, r and t are upper bounds.
    S = shadows(6, 5, q)
    L = shadows(5, 4, q)
    allowed = [x for x in range(1,q+1) if L[3][x]+S[4][q-x] <= r]
    assert allowed and min(allowed) >= 108
    assert S[1][q] == 14
    assert L[1][min(allowed)] == 11 and L[2][min(allowed)] == 48
    assert 3*t//48 <= 16
    for v in range(16, 3*t//48+1):
        cap = 3*t-48*v
        dp = [-1]*(cap+1)
        dp[0] = 0
        for _ in range(v):
            nxt = [-1]*(cap+1)
            for x in allowed:
                cost = L[2][x]-48
                if cost > cap:
                    break
                for z in range(cap-cost+1):
                    if dp[z] >= 0:
                        nxt[z+cost] = max(nxt[z+cost], dp[z]+x)
            dp = nxt
        assert max(dp) < 5*q, (q,r,t,v,max(dp))
        print('support',q,'order',v,'max incidence',max(dp),'required',5*q)
    print('support',q,'14<=v<=15, minimum degree >=11; degree 11 links are Turan')



def last_row_bounds():
    q,r,t,p,n = 515,558,305,172,48
    S=shadows(6,5,q)
    L=shadows(5,4,q)
    P=shadows(5,5,22)
    assert all(P[4][y]>=3*y for y in range(1,22))
    assert P[4][22]==65
    allowed=[x for x in range(1,q+1) if L[3][x]+S[4][q-x]<=r]
    low=[x for x in allowed if x<65]
    high=[x for x in allowed if x>=65]
    assert low==list(range(1,10)) and min(high)==122
    assert L[2][122]==54 and P[4][3]>9
    cap=3*t
    def extend(dp,vals):
        nxt=[-1000000]*(cap+1)
        for x in vals:
            w=L[2][x]
            for i in range(cap-w+1):
                if dp[i]>=0:
                    nxt[i+w]=max(nxt[i+w],dp[i]+x)
        return nxt
    initial=[0]+[-1000000]*cap
    hs=[initial]
    for _ in range(cap//54):hs.append(extend(hs[-1],high))
    ls=[initial]
    for _ in range(min(n-13,cap//6)):ls.append(extend(ls[-1],low))
    from itertools import accumulate
    from math import prod
    possible=[]
    for m in range(13,cap//54+1):
        valid=[]
        for ell in range(min(n-m,len(ls)-1)+1):
            b=list(accumulate(ls[ell],max))
            mx=max(hs[m][i]+b[cap-i] for i in range(cap+1))
            if mx>=5*q:valid.append(ell)
        possible.append((m,max(valid,default=-1)))
    assert possible==[(13,17),(14,10),(15,4),(16,-1)],possible
    assert prod((13+i)//6 for i in range(6))+2*17 < p
    assert prod((14+i)//6 for i in range(6))+2*10 < p
    assert L[1][122-4*9]==11
    assert L[2][95]==47
    print('last row: heavy count 15, at most four low vertices, minimum degree 11; support bounds PASS')

if __name__ == '__main__':
    scalar_screen()
    support_bound(383,426,261)
    support_bound(380,423,260)
    last_row_bounds()
    print('PASS: all five scalar rows reduced to exact small-support censuses')
