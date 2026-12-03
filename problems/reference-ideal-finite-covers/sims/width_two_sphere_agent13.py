"""Exact diagnostics for sharp width-two, thick-rank-one sphere theorem.
Standard library; no computational premise in the analytic proof.
"""
from collections import Counter


def expected(N,R):
    if R<N: return 4*R if R else 1
    return 2*N+min(R-1,2*N-2)


def conflict(a,b,N):
    return ((b[0]-a[0]>=N and a[1]-b[1]>=N) or
            (a[0]-b[0]>=N and b[1]-a[1]>=N))


def sphere(R):
    return [(x,y) for x in range(-R,R+1) for y in range(-R,R+1)
            if abs(x)+abs(y)==R]


def max_pairwise_compatible(N,R):
    # The forbidden-crossing relation is a strict partial order.
    # Its maximum antichain is computed independently using Dilworth.
    S=[p for p in sphere(R) if not conflict(p,(0,0),N)]
    edges=[[j for j,b in enumerate(S) if b[0]-a[0]>=N and a[1]-b[1]>=N]
           for a in S]
    match=[-1]*len(S)
    def aug(i,seen):
        for j in edges[i]:
            if j in seen: continue
            seen.add(j)
            if match[j]<0 or aug(match[j],seen):
                match[j]=i
                return True
        return False
    for i in range(len(S)): aug(i,set())
    return len(S)-sum(x>=0 for x in match)


def strip(N,R):
    lower=-R; upper=R if R<N else 2*N-2-R
    return [(x,y) for x in range(-R,R+1) for y in range(-R,R+1)
            if lower<=x-y<=upper]


def macro(N,R):
    t=N-1; L=R-2*t
    assert L>=1
    # Each tuple is (interval start, interval end, block weight).
    A=[(0,2,t),(3,4*L+10,t)]
    A += [(4*L+12+3*j,4*L+13+3*j,1) for j in range(L)]
    A += [(7*L+14,7*L+18,t)]
    B=[(1,4,t)]
    B += [(5+3*j,6+3*j,1) for j in range(L)]
    B += [(4*L+9,7*L+15,t),(7*L+16,7*L+20,t)]
    A=[(l,r) for l,r,w in A for _ in range(w)]
    B=[(l,r) for l,r,w in B for _ in range(w)]
    # Chain order within blocks is already enforced by prefix coordinates.
    reqA=[0]+[max([0]+[j+1 for j,(l,r) in enumerate(B) if r<a[0]]) for a in A]
    reqB=[0]+[max([0]+[i+1 for i,(l,r) in enumerate(A) if r<b[0]]) for b in B]
    assert reqA==sorted(reqA) and reqB==sorted(reqB)
    D=[(x-t,y-R) for x in range(len(A)+1) for y in range(len(B)+1)
       if y>=reqA[x] and x>=reqB[y]]
    return D


def check(N,R):
    target=expected(N,R)
    assert max_pairwise_compatible(N,R)==target,(N,R,'antichain')
    D=strip(N,R) if R<=2*N-2 else macro(N,R)
    assert (0,0) in D
    assert sum(abs(x)+abs(y)==R for x,y in D)==target,(N,R,'construction')
    # Any opposing N-sized chain-coordinate changes would give 2 independent N-chains.
    # Min/max y by x, using monotonicity of the profile.
    ylims={}
    for x,y in D:
        if x not in ylims: ylims[x]=[y,y]
        else: ylims[x]=[min(ylims[x][0],y),max(ylims[x][1],y)]
    xs=sorted(ylims)
    assert xs==list(range(xs[0],xs[-1]+1))
    assert all(ylims[x][0]<=ylims[x+1][0] and ylims[x][1]<=ylims[x+1][1] for x in xs[:-1])
    assert all(ylims[x][1]-ylims[x+N][0]<N for x in xs if x+N in ylims),(N,R,'m_N')
    return len(D)


def main():
    cases=points=0
    for N in range(2,13):
        for R in range(1,31):
            points+=check(N,R);cases+=1
    print(f'PASS {cases} parameter cases, {points:,} construction ideals; independent antichain matching agrees throughout.')


if __name__=='__main__': main()
