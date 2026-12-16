from math import comb
from itertools import combinations_with_replacement
from collections import Counter

def profiles(k,m):
    out=[]
    # all selected lines (w,q), w>=1,q>=max(3,2w), Q<=floor((C(m,2)+3k)/2)
    Qmax=min(3*k,(comb(m,2)+3*k)//2)
    def rec(remaining,n,last,arr,Q):
        if n==0:
            if remaining==0:
                S=comb(m,2)-2*Q+3*k
                if S>=0 and sum(comb(q,2) for w,q in arr)<=comb(k,2):out.append((tuple(arr),Q,S))
            return
        if Q+2*remaining>Qmax or remaining<n:return
        for w in range(last[0],remaining-n+2):
            for q in range(max(3,2*w,last[1] if w==last[0] else 0),min(k,Qmax-Q-2*(remaining-w))+1):
                rec(remaining-w,n-1,(w,q),arr+[(w,q)],Q+q)
    rec(k,m,(1,0),[],0)
    return out

def zvariants(p,k,m,zmax):
    arr,Q,S=p
    for z in range(min(S,3*k-Q,zmax)+1):
        if Q-2*k+z<0 or 3*k-Q-2*z<0:continue
        if any(q>m-1+z for w,q in arr):continue
        if sum(max(0,q-m+1) for w,q in arr)>z:continue
        yield arr,Q,S,z

def compatible(p,p2,k,m,m2):
    arr,Q,S,z=p;arr2,Q2,S2,z2=p2
    if z+z2>2*(k-m-m2):return False
    req={i for i,(w,q) in enumerate(arr) if 2*q>m2+z2};req2={i for i,(w,q) in enumerate(arr2) if 2*q>m+z}
    # two-ended matching and per-line singleton cap
    edges=[]
    for i,(w,q) in enumerate(arr):
        ei=[]
        for j,(v,r) in enumerate(arr2):
            ell=max(2*q+v,2*r+w)
            if ell>min(q+m-1+z,r+m2-1+z2):continue
            ei.append((j,ell-2*q,ell-2*r))
        edges.append(ei)
    # ignore optional-optional matches; ordered mandatory lines first
    order=sorted(range(m),key=lambda i:(i not in req,len(edges[i])))
    def dfs(pos,used,s,s2):
        if pos==m:return all(used>>j&1 for j in req2)
        i=order[pos]
        if i not in req and dfs(pos+1,used,s,s2):return True
        for j,c,d in edges[i]:
            if used>>j&1 or (i not in req and j not in req2):continue
            if s+c>S or s2+d>S2:continue
            if dfs(pos+1,used|1<<j,s+c,s2+d):return True
        return False
    return dfs(0,0,0,0)

for k in range(14,18):
    lo=next(m for m in range(1,k) if comb(m,2)>=k)
    ps={m:profiles(k,m) for m in range(lo,k-lo+1)}; print('k',k,'counts',[(m,len(p)) for m,p in ps.items()],flush=True)
    cnt=0; surviving=Counter(); samples=[]
    for m in ps:
        for m2 in ps:
            if m2<m or m+m2>k:continue
            slack=2*(k-m-m2)
            p1=[v for p in ps[m] for v in zvariants(p,k,m,slack)]
            p2=[v for p in ps[m2] for v in zvariants(p,k,m2,slack)]
            print('  pair',m,m2,'variants',len(p1),len(p2),flush=True)
            for i,p in enumerate(p1):
                for j,q in enumerate(p2):
                    if m==m2 and j<i:continue
                    if compatible(p,q,k,m,m2):
                        # previously covered if q<=5 both
                        if max(x[1] for x in p[0]+q[0])<=5:continue
                        cnt+=1;surviving[m,m2]+=1
                        if len(samples)<8:samples.append((p,q))
    print('survivors',cnt,surviving,'samples',samples,flush=True)
    assert cnt == (6 if k==17 else 0)
