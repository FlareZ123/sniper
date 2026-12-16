"""Exact certificate for alternating transitive five-set density <= 1/16.
No external libraries. Verify all 2^10 tournaments with all 2^5 colorings.
Certificate rows: (cycle root?, root-color bits, 16 flag values, rational weight).
Flag index: 8*color(extra) + 4*[root0->extra] + 2*[root1->extra] + [root2->extra].
"""
from fractions import Fraction
from itertools import combinations, permutations
from math import lcm

CERT = [
 (1, 1, [0, 1, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0], '1/4'),
 (0, 0, [1, 0, 0, 0, -1, 0, 1, -1, -1, 0, 0, 0, 1, 0, -1, 1], '1/8'),
 (0, 2, [1, 0, 0, 0, -1, 0, 1, -1, -1, 0, 0, 0, 1, 0, -1, 1], '1/48'),
 (0, 2, [1, 0, 0, 0, -1, 0, 1, -1, -1, 0, -1, 0, 1, 1, -1, 1], '7/24'),
 (0, 2, [1, 0, 1, 0, -1, -1, 1, -1, -1, 0, 0, 0, 1, 0, -1, 1], '5/16'),
 (0, 1, [1, -1, 0, 0, -1, 0, 1, -1, -1, 0, 1, 0, 1, 1, -1, 1], '1/12'),
 (1, 1, [-1, -1, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0, 0, 0, -1, -1], '1/8'),
 (0, 1, [-1, 1, 0, 0, 1, 0, -1, 1, 1, 0, 0, 0, -1, 0, 1, -1], '1/24'),
 (1, 0, [1, 0, 0, 0, 0, 0, 0, 1, 1, -1, -1, -1, -1, -1, -1, 1], '1/24'),
 (0, 1, [-1, 1, 0, 0, 1, 1, -1, 1, 1, 0, 0, 0, -1, 0, 1, -1], '1/8'),
]
D = lcm(*(Fraction(w).denominator for _,_,_,w in CERT))
assert all(Fraction(w)>0 for _,_,_,w in CERT)
# Precompute integer weighted products of flag values.
P = {}
for cyc,c,f,w in CERT:
    M = P.setdefault((cyc,c), [[0]*16 for _ in range(16)])
    z = int(Fraction(w)*D)
    for i in range(16):
        for j in range(16): M[i][j] += z*f[i]*f[j]

pairs = list(combinations(range(5),2))
roots = [(x,y,z, *[u for u in range(5) if u not in (x,y,z)])
         for x,y,z in permutations(range(5),3)]

def check():
    count=0; tight=0; max_rhs_deficit=0; min_slack=None
    # To check all labelled cases independently, no canonicalization.
    for mask in range(1024):
        A = [[0]*5 for _ in range(5)]
        for i,(u,v) in enumerate(pairs):
            A[u][v]=(mask>>i)&1;A[v][u]=1-A[u][v]
        order=sorted(range(5),key=lambda u:-sum(A[u]))
        trans=all(A[u][v] for u,v in combinations(order,2))
        # For both orientation choices build root flags without colors.
        configs=[]
        for rev in (0,1):
            def arc(u,v):return A[u][v]^rev
            for x,y,z,u,v in roots:
                if not (arc(x,y) and arc(y,z)):continue
                cyc=arc(z,x)
                p=4*arc(x,u)+2*arc(y,u)+arc(z,u)
                q=4*arc(x,v)+2*arc(y,v)+arc(z,v)
                configs.append((x,y,z,u,v,cyc,p,q))
        for c in range(32):
            colors=[(c>>i)&1 for i in range(5)]
            alt=int(trans and all(colors[u]!=colors[v] for u,v in zip(order,order[1:])))
            val=0
            # Sum over both color choices and both orientation choices;
            # configurations already contain both orientation choices.
            for flip in (0,1):
                cc=[q^flip for q in colors]
                for x,y,z,u,v,cyc,p,q in configs:
                    typ=(cyc,4*cc[x]+2*cc[y]+cc[z])
                    if typ in P:val+=2*P[typ][8*cc[u]+p][8*cc[v]+q]
            slack=D*(1-16*alt)-val
            assert slack>=0,(mask,c,slack)
            if slack==0:tight+=1
            min_slack=slack if min_slack is None else min(min_slack,slack)
            count+=1
    assert count==32768
    print('PASS',count,'labelled cases; tight',tight,'minimum slack',min_slack,'denominator',D)
    bound=sum(Fraction(w)*max(abs(a) for a in f)**2 for _,_,f,w in CERT)
    print('finite error coefficient on density <=',30*bound,'/(n-4)')
    return D,count,tight
if __name__=='__main__':check()
