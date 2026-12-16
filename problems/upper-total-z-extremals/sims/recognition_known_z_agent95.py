"""Literal finite regression for uniform-intersection blowups and the known-z reduction.
Run next to recognition_theta2_agent95.py. General results are analytic/Lean.
"""
from itertools import combinations
from functools import lru_cache
from recognition_theta2_agent95 import graph, edges, blow, grundy, bits, td


def ir(g):
    n=len(g); cl=[g[i]|1<<i for i in range(n)]
    @lru_cache(None)
    def covered(s):
        if not s:return 0
        b=s&-s
        return cl[b.bit_length()-1]|covered(s^b)
    ans=0
    for s in range(1<<n):
        if s.bit_count()<=ans:continue
        if all(cl[i]&~covered(s^(1<<i)) for i in bits(s)):
            ans=s.bit_count()
    return ans


def packing(ts):
    ans=0
    for s in range(1<<len(ts)):
        u=0
        for i in bits(s):
            if u&ts[i]:break
            u|=ts[i]
        else:ans=max(ans,s.bit_count())
    return ans


def aux(r):
    return graph(2*r, list(combinations(range(r),2))+list(combinations(range(r,2*r),2))+[(i,r+i) for i in range(r)])


def join(g,h):
    n=len(g);m=len(h)
    return graph(n+m,edges(g)+[(n+i,n+j) for i,j in edges(h)]+[(i,n+j) for i in range(n) for j in range(m)])


def twin_alpha(g):
    cl=[nb|(1<<i) for i,nb in enumerate(g)]
    reps=[]
    for i,c in enumerate(cl):
        if cl.count(c)>1 and c not in [cl[j] for j in reps]:reps.append(i)
    masks=[sum(1<<j for j,v in enumerate(reps) if g[i]>>v&1) for i in reps]
    @lru_cache(None)
    def f(s):
        if not s:return 0
        b=s&-s;i=b.bit_length()-1
        return max(f(s^b),1+f((s^b)&~masks[i]))
    return f((1<<len(reps))-1)


def main():
    counts={'families':0,'IR':0,'zjoins':0,'literal_td':0,'aux':0}
    for r in range(3,9):
        b=aux(r)
        assert grundy(b,z=True)==r and twin_alpha(b)==0
        counts['aux']+=1
    for r in range(3,7):
        all_t=[sum(1<<i for i in t) for t in combinations(range(r),3)]
        limit=4 if r<=5 else 3
        for k in range(1,min(limit,len(all_t))+1):
            for ts in combinations(all_t,k):
                H=graph(k,[(i,j) for i,j in combinations(range(k),2) if ts[i]&ts[j]])
                X=blow(H,3)
                p=packing(ts)
                assert grundy(X)<=r,(r,ts)
                assert (ir(X)==r)==(3*p==r),(r,ts,p)
                counts['families']+=1;counts['IR']+=1
                G=join(blow(X,2,clique=True),aux(r))
                assert grundy(G,z=True)==r and twin_alpha(G)==3*p
                counts['zjoins']+=1
                if len(G)<=14:
                    assert (td(G)==2*r)==(3*p==r)
                    counts['literal_td']+=1
    print('PASS',counts)

if __name__=='__main__':main()
