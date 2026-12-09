"""Exact sufficient static comparisons for mixed pair/triple clique products.
Only Python standard library. Every obstruction is sufficient, not assumed necessary.
"""
from bisect import bisect_left
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from math import comb, factorial, isqrt, prod

P = 20
OLD = {11:109,12:130,13:154,14:180,15:206,16:234,17:265,18:296,19:331,20:366}
EXPECTED = {11:46,12:55,13:60,14:69,15:83,16:94,17:100,18:113,19:127,20:134}
Q = max(OLD.values())
N = Q + 1
L10 = [65,69,72,76,80,83,87,91,95,99,103,107,111,114,117,120,
       122,126,128,131,134,137,139,142,145,148,151,153,156,159,162,164,
       167,170,173,176,178,181,183,186,189,191,194,196,199,201,204,206,
       209,212,214,217,219,222,224,227,230,232,235,237,240,242,245,247,
       250,252,255,257,260,262,264,267,269,272,274,276,279,281,284]
assert len(L10) == 79

@lru_cache(None)
def J(a,t,r):
    return sum((Fraction((-1)**(j+1)*comb(a,j)*factorial(r-1),
                         prod(j*(t-1)+i for i in range(1,r+1)))
                for j in range(1,a+1)),Fraction(0))

@lru_cache(None)
def R(p,t,r):
    return max((p-s+1)*((r-s%r)*J(s//r,t,r)+(s%r)*J(s//r+1,t,r))
               for s in range(r,p+1))

def group_profiles():
    groups=[]
    for r in (2,3):
        for h in range(r,P+1):
            rows=comb(h,r-1)
            if rows>P: continue
            for x in range(1,Q+1):
                cost=comb(h,r)*x**r
                if cost>Q: break
                groups.append((rows,cost if r==2 else 0,cost,(h-r+1)*x))
    groups.sort()
    by_rows=defaultdict(list)
    def visit(i,rows,b,s,a):
        by_rows[rows].append((b,s,a))
        for j in range(i,len(groups)):
            h,bb,ss,aa=groups[j]
            if rows*h>P: break
            if s+ss<=Q: visit(j,rows*h,b+bb,s+ss,a+aa)
    visit(0,1,0,0,0)
    assert len(groups)==89 and sum(map(len,by_rows.values()))==8554
    return by_rows

def first_three_bounds():
    # The equal triple (K,K,K) passes both relaxed inequalities for every
    # 0<=b<=s<=Q. Hence larger sums cannot minimize the relaxed problem.
    K=isqrt(4*Q//3)+2
    assert K*K-(K*K)//4>Q and K**3-Q*(K-1)-1>=Q
    Smax=3*K
    triples=[]
    for u in range(2,Smax):
        for v in range(u,Smax):
            for w in range(v,Smax-u-v+1):
                h=max(u+v-w,0)
                triples.append((u+v+w,u*v-h*h//4,u*v*w,w))
    S=[]
    for b in range(N):
        best=[-1]*(Smax+1)
        for total,cut,volume,w in triples:
            if b<cut:
                best[total]=max(best[total],volume-b*(w-1)-1)
        for k in range(1,len(best)):
            best[k]=max(best[k],best[k-1])
        assert best[-1]>=Q
        S.append([bisect_left(best,s) for s in range(N)])
    return S

def main():
    by_rows=group_profiles()
    S=first_three_bounds()
    A=[row[:] for row in S]
    mean=[[(x+2)//3 for x in row] for row in S]
    # profile[b][s] is maintained by exact 2D prefix maxima; all products
    # with at most p A rows, <=b pairs and <=s total blockers are allowed.
    profile=[[0]*N for _ in range(N)]
    L={10:{q:(L10[q-10] if q<=88 else 284+2*(q-88)) for q in range(10,N)}}
    total_wins=0
    for p in range(1,P+1):
        for b,s,a in by_rows[p]:
            profile[b][s]=max(profile[b][s],a)
        for b,row in enumerate(profile):
            prev=profile[b-1] if b else None
            for s in range(N):
                if prev is not None and prev[s]>row[s]:row[s]=prev[s]
                if s and row[s-1]>row[s]:row[s]=row[s-1]
        if p<4:continue
        for b in range(N):
            for s in range(b,N):
                A[b][s]+=max(2,profile[b][s]+1,mean[b][s])
        if p<11:continue
        prefix=[]; best=10**9
        for s in range(N):
            best=min(best,min(A[b][s]-b-s for b in range(s+1)))
            prefix.append(best)
        L[p]={}; failures=[]; witnesses={}
        opts=[(r,t,R(p,t,r)) for r in range(1,5)
              for t in range(1,2*OLD[p]//p+2)]
        for q in range(p,N):
            base=L[p-1][q]
            no_singletons=4*q+prefix[q]
            singleton=min(q+1+base,p+1+(L[p][q-1] if q>p else base))
            lower=max(min(no_singletons,singleton),base+2)
            L[p][q]=lower
            if q>=OLD[p]:continue
            upper,r,t=min((r*q+p*t+int(q*rr),r,t) for r,t,rr in opts)
            if upper<lower:witnesses[q]=(lower,upper,r,t)
            else:failures.append(q)
        cut=1+max(failures,default=p-1)
        assert cut==EXPECTED[p]
        assert all(q in witnesses for q in range(cut,OLD[p]))
        total_wins+=OLD[p]-cut
        print(p,cut,OLD[p]-1,witnesses[cut],flush=True)
    assert total_wins==1390, total_wins
    print('PASS',total_wins,'new strict complete-bipartite pairs')

if __name__=='__main__':main()
