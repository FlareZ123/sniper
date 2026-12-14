#!/usr/bin/env python3
"""Signed-transversal overlaps including common mixed-centre shifts."""
from collections import Counter
from functools import lru_cache
from itertools import product
import sys

def cd(x,y,p):return min(p,x+y-1) if x and y else 0

def close_levels(L,p):
    # L[e][t] lower bound on cardinality of projected level K_e >= t (t>0).
    # K_0(v) odd, K_1(v) even; levels symmetric, zero included only in even.
    while True:
        changed=False
        for e in range(2):
            for t in range(p,0,-1):
                k=L[e][t]
                if e==0:k=max(1,k);k+=(k%2==0)
                else:k+=(k%2==1)
                if t<p:k=max(k,L[e][t+1])
                if k>L[e][t]:L[e][t]=k;changed=True
                if k>p:return False
        for t in range(1,p+1):
            if L[0][t]+L[1][p-t+1]>p:return False
        # Closure under triangle: use only breakpoints (strongest threshold at each size)
        V=[]
        for e in range(2):
            V.append([(t,L[e][t]) for t in range(1,p+1) if L[e][t] and (t==p or L[e][t]>L[e][t+1])])
        for e,f in [(0,0),(0,1),(1,1)]:
            for t,k in V[e]:
                for u,l in V[f]:
                    if t+u<=p:continue
                    w=t+u-p;m=cd(k,l,p)
                    if m>L[e^f][w]:L[e^f][w]=m;changed=True
        if not changed:return True

@lru_cache(None)
def water(L0,L1,a,p):
    # smallest parity class size a. Pair values k(v)=a-r_X(v) with k(0)=0.
    n=(p-1)//2
    if a==0:return max(L1[1:])==0
    low=[1]*n;high=[a]*n
    for t in range(1,p+1):
        q=L0[t]//2;r=(p-t)//2
        for j in range(q):high[j]=min(high[j],r)
        q=(L1[t]+1)//2;r=(t+1)//2
        for j in range(n-q,n):low[j]=max(low[j],r)
    if any(x>y for x,y in zip(low,high)):return False
    target=a*(p-a)//2
    if sum(low)>target or sum(high)<target:return False
    k=low[:];left=target-sum(k)
    while left:
        j=min((j for j in range(n) if k[j]<high[j]),key=lambda j:k[j]);k[j]+=1;left-=1
    for t in range(1,a+1):
        if min(a,t)+2*sum(min(a-x,t) for x in k)<t*min(p,2*a-t):return False
    return True

# Type of shift center: B-only, D-only, mixed M. All represented actual points in G.
# For a center x, P-x contains B union G_x if x in D; contains D if x in B.
# For mixed x it contains A*=B union D. For each parity j, G_x lower bound per lane.
def solve_profile(r,p=53,extra=True):
    b,c,s,d,b0,b1,c0,c1,s0,s1,fb,fc,m0,m1,fu=r
    if fb or fc or fu:return 'out_of_scope'
    m=m0+m1;h=p-b-c+m;u=(p-s0,p-s1);K=s-p-b
    if 2*d<=p-b+m:return 'nontransversal'
    # forced mixed difference support injectivity
    if max(cd(b0,c0,p),cd(b1,c1,p))+max(cd(b0,c1,p),cd(b1,c0,p))>p:return 'mixed_support'
    possible=0;good=0
    for j in range(2):
        # For m>0 choose mixed B anchor with original parity j; for m=0 choose C anchor parity 1-j.
        if m and not (m0,m1)[j]:continue
        if not m and not (c0,c1)[1^j]:continue
        B=((b0,b1)[j],(b0,b1)[1^j]);D=((c0,c1)[1^j],(c0,c1)[j]);M=((m0,m1)[j],(m0,m1)[1^j]);A=tuple(B[i]+D[i]-M[i] for i in range(2))
        if m:
            # B and U project disjointly, D overlaps B only at M. A* subset P.
            minP=tuple(B[i]+max(u[i],D[i]-M[i]) for i in range(2))
        else:minP=tuple(max(B[i],u[i]) for i in range(2))
        for i in range(2):
            minP=list(minP);minP[i]=max(minP[i],max(cd(B[j],D[i^j],p) for j in range(2)));minP=tuple(minP)
        for a0 in range(minP[0],p-minP[1]+1):
            a=(a0,p-a0);possible+=1
            # base levels; origin is in M for mixed, D for disjoint.
            L=[[0]*(p+1) for _ in range(2)];L[0][p]=1
            def put(e,t,k):
                if t>0 and k>0:
                    if t>p:L[e][p]=p+1
                    else:L[e][t]=max(L[e][t],k)
            types=[]
            for i in range(2):
                if B[i]-M[i]:types.append(('B',i,B[i]-M[i],None))
                if D[i]-M[i]:
                    ups=[min(u[i^j],D[j]-(i==j)) for j in range(2)]
                    if sum(ups)<d:break
                    types.append(('D',i,D[i]-M[i],tuple(max(0,d-ups[1^j]) for j in range(2))))
                if M[i]:
                    ups=[min(u[i^j],D[j]-M[j]) for j in range(2)]
                    if sum(ups)<d:break
                    types.append(('M',i,M[i],tuple(max(0,d-ups[1^j]) for j in range(2))))
            else:
                # m>0: all mixed shifts and their differences have a shared copy of A*. If alignment holds, U pair intersections agree on remaining holes.
                aligned=(m>=2 and b-K>h and sum(u)-K>h and b+sum(u)-2*K>2*h+2)
                def inter(x,y,l):
                    tx,i,nx,gx=x;ty,k,ny,gy=y
                    if tx>ty:return inter(y,x,l)
                    if tx=='B' and ty=='B':return D[l]
                    if tx=='B' and ty=='D':return max(M[l],gy[l])
                    if tx=='B' and ty=='M':return D[l]
                    if tx=='D' and ty=='D':return B[l]+max(0,gx[l]+gy[l]-D[l]-M[l])
                    if tx=='D' and ty=='M':
                        # new: P-m contains B union D, so shares all B union G_d
                        return B[l]+max(0,gx[l]-M[l]) if extra else B[l]+max(0,gx[l]+gy[l]-D[l])
                    if tx=='M' and ty=='M':
                        if not extra:return B[l]+max(0,gx[l]+gy[l]-D[l]+M[l])
                        # if same type and same center, trivial; bound valid also for distinct centers and v=0
                        base=A[l]
                        if aligned:
                            base+=max(0,max(u[i^l],u[k^l])-K-(D[l]-M[l]))
                        return base
                    raise AssertionError((tx,ty))
                for ix,x in enumerate(types):
                    for y in types[ix:]:
                        tx,i,nx,gx=x;ty,k,ny,gy=y
                        e=i^k;num=cd(nx,ny,p)
                        I=[inter(x,y,l) for l in range(2)]
                        # For even, exact overlap by parity a_{i+l}-k(v). For odd, both lanes k(v).
                        bound=max(p-2*(a[i^l]-I[l]) if e==0 else 2*I[l] for l in range(2))
                        put(e,bound,num)
                # nonmixed: P contains B and G_0, but not D. General differences above cover all D/B; add original aggregate levels (valid for mixed and disjoint).
                for e in range(2):
                    put(e,c,max(cd(B[i],B[i^e],p) for i in range(2)))
                    put(e,b+2*d-c-m,max(cd(D[i],D[i^e],p) for i in range(2)))
                    put(e,d,max(cd(D[i],B[i^e],p) for i in range(2)))
                    if m:
                        put(e,b+d-m,D[e])
                        if extra:
                            put(e,b+c-m,M[e])
                            put(e,b+c-m,max(cd(M[i],M[i^e],p) for i in range(2)))
                            put(e,b+d-m,max(cd(D[i],M[i^e],p) for i in range(2)))
                if close_levels(L,p) and water(tuple(L[0]),tuple(L[1]),min(a),p):good+=1;return None
    return 'histogram'

def main():
    C=Counter();E=Counter();extra=not(len(sys.argv)>2 and sys.argv[2]=='baseline')
    for line in open(sys.argv[1]):
        r=tuple(map(int,line.split()));res=solve_profile(r,53,extra)
        C[res]+=1
        if res in ('mixed_support','histogram'):E[res,r[12]+r[13]]+=1
        else:print(*r)
    print(C,E,file=sys.stderr)
if __name__=='__main__':main()
