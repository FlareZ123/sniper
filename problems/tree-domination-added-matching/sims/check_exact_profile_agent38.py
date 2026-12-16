"""Independent diagnostic for Agent38's exact profile, not a proof."""
import networkx as nx

def exact_profile(T):
    n=len(T)
    masks=[(1<<i)|sum(1<<j for j in T[i]) for i in range(n)]
    seen={0}
    out=[0]
    for s in range(1,n//2+1):
        seen={x|y for x in seen for y in masks}
        out.append(max(x.bit_count() for x in seen))
        if out[-1]==n:
            out.extend([n]*(n//2-s))
            break
    return out

def theorem(n,s):
    return n if s>=n//2 else min(3*s,2*s+(n+4)//5,s+n//2)

def run(max_n=13):
    cnt=0
    for n in range(3,max_n+1):
        mn=[n+1]*(n//2+1)
        for T in nx.nonisomorphic_trees(n):
            mn=[min(x,y) for x,y in zip(mn,exact_profile(T))]
            cnt+=1
        assert mn==[theorem(n,s) for s in range(n//2+1)],(n,mn)
    print("PASS",cnt,"unlabeled trees, all budgets through n=",max_n)

if __name__=="__main__":
    run()
