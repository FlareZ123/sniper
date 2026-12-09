"""Exact bounded-component DP for p > 3(d+1).
Enumerates support types by restricted-growth vertex labels; stdlib only.
This is a finite algorithm for fixed d, intended as a small-parameter diagnostic.
"""
from collections import Counter
from itertools import combinations, product
from math import comb

def partitions(n, lo=1):
    if n==0:
        yield ()
    else:
        for a in range(lo,n+1):
            for rest in partitions(n-a,a):
                yield (a,)+rest

def types(d):
    """Return (vertex count, saving, min witness costs, incidence cap) signatures."""
    sigs=set(); seen=set()
    for r in range(1,d+1):
        for parts in partitions(r):
            sizes=[a+1 for a in parts]
            def visit(v, blocks, current, j):
                if j==len(sizes):
                    key=tuple(sorted(blocks))
                    if key in seen: return
                    seen.add(key)
                    cap=max(Counter(e for B in blocks for e in B).values())
                    options=[]
                    for B in blocks:
                        ch=[(0,0)]
                        for k in range(2,len(B)+1):
                            for E in combinations(B,k):
                                mask=0
                                for a,b in E: mask|=(1<<a)|(1<<b)
                                ch.append((k-1,mask))
                        options.append(ch)
                    costs=[0]+[v+1]*r
                    for choice in product(*options):
                        loss=0; mask=0
                        for a,b in choice: loss+=a; mask|=b
                        costs[loss]=min(costs[loss],mask.bit_count())
                    sigs.add((v,r,tuple(costs),cap)); return
                if len(current)==sizes[j]:
                    visit(v,blocks+(tuple(sorted(current)),),(),j+1); return
                edges=list(combinations(range(v),2)) + [(a,v) for a in range(v)] + [(v,v+1)]
                for e in edges:
                    if e in current: continue
                    visit(max(v,e[1]+1),blocks,current+(e,),j)
            visit(0,(),(),0)
    return sorted(sigs),len(seen)

def exact(n,p,d,s,ts):
    t=d+1; inf=p+1
    ts=[(v,r,c+(inf,)*(t-r)) for v,r,c,cap in ts if cap<=s]
    dp=[{} for _ in range(n+1)]
    dp[0][(0,)+(inf,)*t]=0
    best=0
    for used in range(n+1):
        for cost,val in dp[used].items():
            best=max(best,val)
            for v,r,new in ts:
                if used+v>n: continue
                nc=tuple(min(inf,min(cost[i]+new[j-i] for i in range(j+1))) for j in range(t+1))
                if nc[t]<=p: continue
                old=dp[used+v].get(nc,-1)
                if old<val+r: dp[used+v][nc]=val+r
    return best

def closed(n,t,k):
    if k<=0: return t-1
    if t>=2*k: return max(t-1,(n+k-1)//4)
    ell=2*k-t
    if k>=2*ell: return max(t-1,(2*n+ell-1)//7)
    if (t,k)==(4,3): return max(3,3*n//10)
    return None

def main():
    for d in [1,2,3]:
        ts,raw=types(d)
        print('d',d,'raw types',raw,'signatures',len(ts),flush=True)
        t=d+1
        for p in range(3*t+1,4*t):
            k=4*t-p
            for s in range(1,d+1):
                vals=[]
                for n in range(p,min(32,p+10)+1):
                    got=exact(n,p,d,s,ts); want=closed(n,t,k)
                    if want is not None: assert got==want,(n,p,d,s,got,want)
                    vals.append(got)
                print('p,d,s',p,d,s,'savings',vals,flush=True)
    print('PASS small exact closed forms')
if __name__=='__main__': main()
