"""Independent finite checks for the neutral-residue term in EKS Q8.2."""
from math import comb
from itertools import product
def cat(n): return comb(2*n,n)//(n+1)
def neutral_inclusion(d):
    # For each nonempty specified set of neutral labels, the gaps are
    # independently 321-avoiding finite permutations.
    total=0
    for mask in range(1,1<<d):
        s=[i for i in range(d) if mask>>i&1]
        gaps=[b-a-1 for a,b in zip(s,s[1:]+[s[0]+d])]
        w=1
        for g in gaps: w*=cat(g)
        total+=w if len(s)%2 else -w
    return total

def layers(n,d):
    # Independent labelled inversions: a triple with short comparisons
    # requires a<=x+y<=1. No source/sink decomposition used here.
    allmask=(1<<d)-1
    def dfs(E):
        k=len(E)
        if k>n:
            incident=0
            for j in range(1,n+1):
                m=E[j]
                incident|=m|(((m<<j%d)|(m>>(d-j%d)))&allmask)
            return (1,int(incident!=allmask))
        free=allmask
        for j in range(1,k):
            m=E[k-j]; shift=j%d
            b=((m>>shift)|(m<<(d-shift)))&allmask
            a=E[j]
            if a&b: return (0,0)
            free &= a|b
        sub=free; total=neutral=0
        while True:
            x,y=dfs(E+[sub]); total+=x; neutral+=y
            if not sub: break
            sub=(sub-1)&free
        return total,neutral
    return dfs([0])

def closed_neutral(d):
    # d*[z^d] log(1+z C(z)), from formal logarithmic derivative.
    # G=(1+z C); multiply G*U=z G'.
    G=[1]+[cat(i-1) for i in range(1,d+1)]
    U=[0]*(d+1)
    for i in range(1,d+1):
        U[i]=i*G[i]-sum(G[j]*U[i-j] for j in range(1,i+1))
    return U[d]

if __name__=="__main__":
    for d in range(1,8):
        assert neutral_inclusion(d)==closed_neutral(d)
        # Exact labelled walk checks at two stable window lengths.
        for n in (d+1,d+2):
            allwalks,neutral=layers(n,d)
            assert neutral==closed_neutral(d),(n,d,neutral)
            print(f"d={d} n={n}: all={allwalks} neutral={neutral}",flush=True)
    print("Q8.2 neutral-residue formula: PASS",flush=True)
