"""Exact diagnostics for mixed-order cyclic-Sylow-2 pure-odd deletions.
No external dependencies. The infinite classification is analytic, not inferred
from these finite checks.
"""
from itertools import product, combinations
from math import comb, gcd, prod


def signed_moment(L):
    # Four times the half-prefix second moment; integer, L odd >= 3.
    return sum((-1)**q*comb(L,q)*(L-2*q)**2 for q in range((L+1)//2))


def scalar_checks():
    count=0
    for L in range(3,202,2):
        h=(L-1)//2
        assert (L-2)*signed_moment(L)==(-1)**(h+1)*L*comb(L-1,h)
        assert (L-1)*abs(signed_moment(L))==4*L*comb(L-3,h-1)
        count+=2
    for L in range(9,202,2):
        assert 4*L*(L-2)>2*(L+2)*(L+1)
        count+=1
    assert -signed_moment(9)==90
    assert signed_moment(3)==6
    assert signed_moment(9)+2*3**2*signed_moment(3)==18
    assert comb(12,6)*6>15*14*8 # W(15)>8/6
    return count+4


def group(f):
    G=list(product(*map(range,f)))
    ix={a:i for i,a in enumerate(G)}
    add=[[ix[tuple((x+y)%d for x,y,d in zip(a,b,f))] for b in G] for a in G]
    inv=[ix[tuple(-x%d for x,d in zip(a,f))] for a in G]
    return G,ix,add,[add[t] for t in inv]


def profile(f, G, ix, add, shift, a):
    n=len(G);k=n//2-1;U=[i for i in range(n) if i not in (0,a)]
    dp=[[0]*n for _ in range(k+1)];dp[0][0]=1
    for y in U:
        sy=shift[y]
        for j in range(k,0,-1):
            prev=dp[j-1]; dp[j]=[v+prev[z] for v,z in zip(dp[j],sy)]
    eligible=[x for x,v in enumerate(dp[k]) if v>0]
    # Exact removal recurrence: dp_j = no_y_j + shift(no_y_(j-1)).
    for y in U:
        sy=shift[y];r=[0]*n
        for j in range(1,k+1):
            r=[dp[j-1][z]-r[z] for z in sy]
        eligible=[x for x in eligible if 2*r[x]==dp[k][x]]
    expect=[]
    for b in (f[0]//4,3*f[0]//4):
        c=tuple((-z*pow(2,-1,d))%d for z,d in zip(G[a][1:],f[1:]))
        expect.append(ix[(b,)+c])
    assert eligible==sorted(expect),(f,G[a],list(map(G.__getitem__,eligible)),expect)
    if n==12:
        B=[0]*n; R=[[0]*n for _ in range(n)]
        for block in combinations(U,k):
            t=0
            for y in block:t=add[t][y]
            B[t]+=1
            for y in block:R[y][t]+=1
        assert B==dp[k]
        assert [x for x,v in enumerate(B) if v and all(2*R[y][x]==v for y in U)]==eligible
    return n,len(eligible),min(dp[k][x] for x in eligible)


def main():
    types=[(4,3),(4,5),(4,7),(4,9),(4,3,3),(4,15),(4,25),(4,27),(4,9,3),(4,5,5),
           (8,3),(8,5),(8,7),(8,9),(8,3,3),(8,15),(16,3),(16,5),(32,3)]
    directions=profiles=positive=0;least=None
    for f in types:
        G,ix,add,shift=group(f);n=len(G)
        # All directions at small orders; product-unit representatives otherwise.
        if n<=36: ds=[x for x in G if x[0]==0 and any(x[1:])]
        else: ds=[(0,)+x for x in product(*[sorted({gcd(y,d)%d for y in range(d)}) for d in f[1:]]) if any(x)]
        for a in ds:
            q,p,z=profile(f,G,ix,add,shift,ix[a]);directions+=1;profiles+=q;positive+=p
            least=z if least is None else min(least,z)
    print('scalar checks PASS',scalar_checks())
    print('exact DP PASS: types, directions, profiles, positive, minimum positive block count',len(types),directions,profiles,positive,least)

if __name__=='__main__':main()
