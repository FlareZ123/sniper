"""Exact certificate for the min-degree-three clique bridge-component gap.
Run with ordinary Python 3; no dependencies.
Every finite residual port vector is sorted by symmetry. Roots with ports
are checked separately from all roots. The latter bound also controls
arbitrary stationary source mixtures by convexity.
"""
from fractions import Fraction as Q
from itertools import product

C = Q(10397,35340)
L = Q(2,3) - C
BETA = Q(1,100)

def partitions(total, length, low=0):
    """All nondecreasing lists of length `length`, min >= low, sum total."""
    if length==0:
        if total==0: yield ()
        return
    for a in range(low,total//length+1):
        for tail in partitions(total-a,length-1,a):
            yield (a,)+tail

def inverse(a):
    n=len(a)
    t=[list(row)+[Q(i==j) for j in range(n)] for i,row in enumerate(a)]
    for i in range(n):
        k=next(k for k in range(i,n) if t[k][i])
        t[i],t[k]=t[k],t[i]
        v=t[i][i]; t[i]=[x/v for x in t[i]]
        for j in range(n):
            if j!=i and t[j][i]:
                v=t[j][i]; t[j]=[x-v*y for x,y in zip(t[j],t[i])]
    return [row[n:] for row in t]

def point_cross(b):
    s=len(b); d=[s-1+x for x in b]; assert min(d)>=3
    j=[Q(0) for _ in b]
    for v in range(s):
        U=[u for u in range(s) if u!=v]
        def currents(plus):
            c=[[Q(0) if x==y else 1/(1-Q(1,d[x])-Q(1,d[y])+ (Q(1,d[v]) if plus and v in (x,y) else 0)) for y in range(s)] for x in range(s)]
            A=[[sum(c[x]) if x==y else -c[x][y] for y in U] for x in U]
            inv=inverse(A)
            return [[c[x][v]*inv[a][r] for r in range(s-1)] for a,x in enumerate(U)]
        p, pp = currents(False), currents(True)
        for r,root in enumerate(U):
            assert sum(p[a][r] for a in range(s-1))==sum(pp[a][r] for a in range(s-1))==1
            j[root]+=sum(p[a][r]*pp[a][r] for a in range(s-1))
    return j,d

def main():
    assert C== (Q(2,3)+Q(3,4)+Q(32,589))/5 # cap gamma = 3/4+32/589
    counts={}; min_margin=None; max_all_excess=Q(0); equality=[]
    for s,kmax in [(3,7),(4,9),(5,11),(6,13)]:
        counts[s]=[0,0]
        for k in range(1,kmax+1):
            for b in partitions(k,s,max(0,4-s)):
                counts[s][0]+=1
                j,d=point_cross(b)
                bound=C*s+L*(k-2)-1+sum(Q(1,x) for x in d)
                good=s==4 and k==1
                target=bound if good else bound-BETA*(s+k)
                for r in range(s):
                    if b[r]:
                        counts[s][1]+=1
                        assert j[r]<=target,(s,k,b,r,j[r],target)
                        if good:
                            assert j[r]==bound
                            equality.append((s,k,b,r,j[r]))
                        else:
                            gap=bound-j[r]
                            if min_margin is None or gap/(s+k)<min_margin[0]:
                                min_margin=(gap/(s+k),s,k,b,r,gap)
                    assert j[r]-target<=s # cheap source-mixture allowance
                    max_all_excess=max(max_all_excess,j[r]-target)
        # k >= kmax+1 covered by J<=s-1; beta remains affine
        k=kmax+1
        assert C*s+L*(k-2)-BETA*(s+k)>=s
        assert L>BETA
    # s>=7, k>=1: clique perturbation gives J<=U=1+1/7+5/16+1/12.
    U=1+Q(1,7)+Q(5,16)+Q(1,12)
    assert Q(16,168) <= Q(5,16)**2
    assert C*7-L-BETA*8>=U+Q(1,36)
    assert C>BETA and L-Q(1,36)>BETA
    # singleton k>=4: lambda(k-3)-(k-3)/(3k) >= beta(1+k)
    assert L-Q(1,12)>=5*BETA
    print('c =',C,'lambda =',L,'bad penalty =',BETA)
    print('finite residual counts (sorted allocations, port-root checks):',counts)
    print('exact good-cap equality:',equality)
    print('minimum residual gap per bad s+k:',min_margin)
    print('max all-root excess above target:',max_all_excess)
    print('PASS all residual port roots and scalar large-component bounds')

if __name__=='__main__': main()
