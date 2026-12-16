"""Exact witnesses for the locally-regular three-ballot template (Agent 48)."""
from bisect import bisect_right
from collections import Counter


def carousel(r):
    assert r % 2 == 1
    h = (r - 1) // 2
    return [(i, (i+h) % r, 3*h-i-(i+h) % r) for i in range(r)]


def heap_deficits(q):
    # G(n)=2q-F(n), H(k)=G(k-2).
    H = [0, 2*q]
    for k in range(2, 4*q+2):
        H.append((H[k//2] - k%2)//2)
    return H


def binary_merges(q):
    assert q >= 1 and (q & (q-1) == 0 or (q+1) & q == 0)
    H = heap_deficits(q)
    F = [2*q-H[i+2] for i in range(4*q)]
    assert F[2*q-1] == 2*q and F[2*q-2] == 2*q-1
    assert F[q-1] == 2*q-1 and all(x==2*q for x in F[2*q-1:])
    a = []
    old = 0
    for i, f in enumerate(F[:2*q]):
        assert f >= old
        a.extend([i]*(f-old))
        old = f
    assert len(a)==2*q and a[-1]==2*q-1 and a[-2]<=q-1
    c = 2*q+1
    u1 = [0]*(q+1) + [c]*(2*q) + [4*q-a[8*q+1-2*i] for i in range(3*q+1, 4*q+1)]
    u2 = [0]*q + [c]*(2*q+1) + [4*q-a[8*q-2*i] for i in range(3*q+1, 4*q+1)]
    u3 = a + [4*q]*(2*q+1)
    return (u1,u2,u3), (q+1,q,2*q), (2*q,2*q,1)


def merge(r, U, p, m):
    R = carousel(r)
    V = [[bisect_right(u,l) for l in range(r)] for u in U]
    for j,u in enumerate(U):
        assert len(u)==r and list(u)==sorted(u) and min(u)>=0 and max(u)<=r
        assert (p[j]==0 or u[p[j]-1]<=r-m[j]) and (p[j]==r or u[p[j]]>=r-m[j])
    for ranks in R:
        assert sum(ranks[j]<p[j] for j in range(3))==1
        assert sum(ranks[j]>=r-m[j] for j in range(3))==1
        assert sum(U[j][ranks[j]] for j in range(3))==(3*r-1)//2
        assert sum(V[j][ranks[j]] for j in range(3))==(3*r+1)//2
    P = [tuple(k+U[j][k]+(k>=p[j]) for j,k in enumerate(Ri)) for Ri in R]
    M = [tuple(l+V[j][l]+(l>=r-m[j]) for j,l in enumerate(Ri)) for Ri in R]
    z = tuple(p[j]+r-m[j] for j in range(3))
    return P+M+[z]


def check(R, pairwise=True):
    r=(len(R)-1)//2; n=2*r+1; z=R[-1]
    assert all(sum(x)==3*r for x in R)
    assert all(sorted(x[j] for x in R)==list(range(n)) for j in range(3))
    P=[i for i in range(n-1) if sum(z[j]<R[i][j] for j in range(3))==2]
    M=[i for i in range(n-1) if sum(z[j]>R[i][j] for j in range(3))==2]
    assert len(P)==len(M)==r
    if pairwise:
        wins=lambda i,k: sum(R[i][j]<R[k][j] for j in range(3))
        for i in range(n):
            votes=[wins(i,k) for k in range(n) if k!=i]
            assert all(v in (1,2) for v in votes) and votes.count(2)==r
        for C in (P,M):
            for i in C:
                assert sum(wins(i,k)==2 for k in C if k!=i)==(r-1)//2
    return P,M


def extra7():
    return [(0,8,13),(1,9,11),(2,5,14),(3,11,7),(4,12,5),(5,14,2),
            (7,10,4),(8,13,0),(9,0,12),(10,1,10),(11,2,8),(12,3,6),
            (13,7,1),(14,4,3),(6,6,9)]


def extra15():
    u=[0,0,1,1,1,1,9,9,9,9,9,9,9,9,13]
    w=[0,0,4,12,12,12,12,12,12,12,12,13,13,13,13]
    return merge(15,(u,u,w),(6,6,3),(6,6,3))


def check_weights(R):
    P,M=check(R); r=len(P)
    S=lambda i,k: (2*(sum(R[i][j]<R[k][j] for j in range(3))>=2)-1) if i!=k else 0
    for g in (1,3,5,9,17):
        for t in range((g+1)//2):
            m=[g+2*t if i in P else g-2*t if i in M else g for i in range(2*r+1)]
            N=sum(m); assert N==(2*r+1)*g and min(m)>0
            d=[(N-1+sum(S(i,k)*m[k] for k in range(2*r+1)))//2 for i in range(2*r+1)]
            observed=Counter()
            for x,w in zip(d,m): observed[x]+=w
            expected=Counter()
            expected[(N-1)//2-t]+=2*r*g; expected[(N-1)//2+2*r*t]+=g
            assert observed==expected


if __name__=='__main__':
    # Exhaustive scalar feasibility of the specified merge ansatz, not all templates.
    for q in range(1,1001):
        H=heap_deficits(q)
        feasible=all(H[i]>=H[i+1] for i in range(1,len(H)-1)) and H[2*q]==1 and H[2*q+1]==0
        expected=q&(q-1)==0 or q&(q+1)==0
        assert feasible==expected,(q,H)
    Q=sorted({2**s for s in range(10)}|{2**s-1 for s in range(1,11)})
    for q in Q:
        R=merge(4*q+1,*binary_merges(q))
        check(R,pairwise=q<=32)
    for R in [extra7(),extra15()]+[merge(4*q+1,*binary_merges(q)) for q in Q if q<=8]:
        check_weights(R)
    print('PASS: q<=1000 exact restricted recurrence; binary templates through q=1023; pairwise checks through q=32 and both exceptional templates; 160 weighted parameter tests')
