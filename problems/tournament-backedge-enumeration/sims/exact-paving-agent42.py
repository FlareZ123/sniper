from itertools import permutations, product
from fractions import Fraction
from collections import defaultdict, Counter
from math import factorial
import sys

def patterns(n):
    if n==0:
        yield ();return
    last=[0];edges=[]
    def visit(i,prev):
        if i==n:
            yield tuple(sorted(edges));return
        for c in range(len(last)):
            if c==prev:continue
            j=last[c];last[c]=i;edges.append((j,i))
            yield from visit(i+1,c)
            edges.pop();last[c]=j
        last.append(i);yield from visit(i+1,len(last)-1);last.pop()
    yield from visit(1,0)

def permutation(m):
    return [1 if i==0 else i-2 if i%2==0 else i+2 if i+2<m else m-1 if m%2 else m-2 for i in range(m)]

def tile_types(n):
    result=[[] for _ in range(n+1)]
    for m in range(3,n+1):
        p=permutation(m);q=[p.index(i) for i in range(m)]
        for f in (p,q):
            inv=[(i,j) for i in range(m) for j in range(i+1,m) if f[i]>f[j]]
            red=tuple((i,j) for i,j in inv if f[i]==f[j]+1)
            blue=[(i,j) for i,j in inv if j==i+1]
            assert len(red)+len(blue)==len(inv)
            left=[];right=[]
            for i in range(m):
                for side,ls in ((-1,left),(1,right)):
                    if not any((a==i and side==1) or (b==i and side==-1) for a,b in red) and not any((a==i and side==-1) or (b==i and side==1) for a,b in blue):ls.append(i)
            assert len(left)==len(right)==1
            result[m].append((tuple(f),red,left[0],right[0]))
    return result

def tile_dp(n,edges,types):
    if n==0:return 1,0
    L=[-1]*n;R=[-1]*n
    for a,b in edges:L[b]=a;R[a]=b
    end=[[] for _ in range(n)]
    t=0
    for s in range(n):
        for m in range(1,n-s+1):
            if m==2:continue
            e=s+m-1
            for p,red,l,r in [((0,),(),0,0)] if m==1 else types[m]:
                internal=tuple((i-s,R[i]-s) for i in range(s,e+1) if i<R[i]<=e)
                if internal!=red:continue
                if any(L[i]!=-1 and L[i]<s and i!=s+l or R[i]>e and i!=s+r for i in range(s,e+1)):continue
                if m==3 and p[0]==1 and L[s+l]==-1 and R[s+r]==-1:t+=1
                ls=s+l;rs=s+r
                count=1 if s==0 else sum(w for oldr,newr,target,w in end[s-1] if target!=ls or s+p[l]-newr>=2)
                end[e].append((rs,s+p[r],R[rs],count))
    return sum(x[3] for x in end[-1]),t

def brute(n,edges):
    if n==0:return 1,1
    E=set(edges);d=list(range(n));A=[[False]*n for _ in range(n)]
    for i in range(n):
        for j in range(i+1,n):
            if (i,j) in E:A[j][i]=True;d[i]+=1;d[j]-=1
            else:A[i][j]=True
    opts=[[i for i in range(n) if abs(d[i]-j)<=1] for j in range(n)]
    order=[];back=[];cnt=0;aut=0;right=[0]*n
    def rec(mask):
        nonlocal cnt,aut
        k=len(order)
        if k==n:
            cnt+=1;aut+=tuple(sorted(back))==edges;return
        for v in opts[k]:
            if mask>>v&1:continue
            pred=[j for j,u in enumerate(order) if A[v][u]]
            if len(pred)>1:continue
            if pred:
                j=pred[0]
                if j==k-1 or right[j]:continue
                right[j]=1;back.append((j,k))
            order.append(v);rec(mask|1<<v);order.pop()
            if pred:right[j]=0;back.pop()
    rec(0)
    return cnt,aut

def canonical(n,edges):
    if n==0:return ()
    d=list(range(n));E=set(edges)
    for a,b in E:d[a]+=1;d[b]-=1
    buckets=defaultdict(list)
    for i,v in enumerate(d):buckets[v].append(i)
    def arc(a,b):return ((a,b) not in E) if a<b else (b,a) in E
    return min(tuple(arc(p[i],p[j]) for i in range(n) for j in range(i+1,n)) for pp in product(*(permutations(buckets[k]) for k in sorted(buckets))) for p in [sum(pp,())])

def census(maxn,bruten):
    types=tile_types(maxn)
    for n in range(maxn+1):
        dist=Counter();N=0;classes=set()
        for E in patterns(n):
            w,t=tile_dp(n,E,types);assert w>=1 and w%3**t==0,(n,E,w,t)
            if n<=bruten:
                v,a=brute(n,E);assert (w,3**t)==(v,a),(n,E,w,t,v,a)
            if n<=min(bruten,8):classes.add(canonical(n,E))
            dist[w,t]+=1;N+=1
        p=sum(Fraction(c*3**t,w) for (w,t),c in dist.items());a=sum(Fraction(c,w) for (w,t),c in dist.items() if not t);l=sum(Fraction(c*factorial(n),w) for (w,t),c in dist.items())
        assert p.denominator==a.denominator==l.denominator==1
        if n<=min(bruten,8):assert p==len(classes)
        print(n,N,p,l,a,sorted(dist.items()),flush=True)
if __name__=='__main__':census(int(sys.argv[1]),int(sys.argv[2]))
