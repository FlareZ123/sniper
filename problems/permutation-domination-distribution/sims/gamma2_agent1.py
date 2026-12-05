"""Exact polynomial-state gamma=2 enumeration via adaptive extreme insertions."""
from collections import defaultdict
from itertools import permutations, combinations
from math import factorial

# state = (mode, latest universal B, earliest universal T,
#          left/right of canonical cross cover, earliest within-T cover end)
# mode 0=BT, 1=TT, missing rank=0
INITIAL=(0,1,2,1,2,0)

def advance(state,j,k):
    mode,ub,ut,L,R,S=state
    assert 1<=k<=j+1
    if mode and k==j+1:return None
    def sh(x):return x+(x>=k) if x else 0
    if L and L<k<=R:
        l=r=0
    else:l,r=sh(L),sh(R)
    def add(left,right):
        nonlocal l,r
        if not right:return
        if l:l,r=max(l,left),min(r,right)
        else:l,r=left,right
        assert l<r
    if mode==0:
        # Insert a new smallest top label.
        ub2=sh(ub)
        if k==1:
            # Old earliest top universal becomes the earliest T-T cover end.
            return (1,ub2,0,l,r,sh(ut))
        if k==j+1:
            # New top is maximal; its best cross cover uses latest B universal.
            if ub2:add(ub2,k)
            ut2=sh(ut) or k
        else:
            # Old T universals survive only to the left of insertion.
            ut2=sh(ut) if ut and ut<k else 0
        return (0,ub2,ut2,l,r,0)
    # Insert a new largest bottom label. T sequence unchanged.
    assert ut==0
    ub2=sh(ub) if ub and ub>=k else 0
    if k<=2:
        ub2=ub2 or k
        if k==1:
            # New B before T0 kills its minimality; T has no universal.
            return (0,ub2,0,l,r,0)
        if S:add(k,sh(S))
    return (1,ub2,0,l,r,sh(S))

def groups(state,j):
    # Insertion positions partitioned by comparisons to tracked ranks,
    # plus exact singleton positions 1,2,j+1.
    breaks={1,2,3,j+1,j+2}
    for x in state[1:]:
        if x:breaks.add(x+1)
    b=sorted(x for x in breaks if 1<=x<=j+2)
    return [(x,y-x) for x,y in zip(b,b[1:])]

def tables(N,grouped=True):
    d={INITIAL:1}; result=[None,None]
    A=[1,0]; H=[1,1]
    for n in range(2,N+1):
        A.append(factorial(n)-sum(A[w-1]*factorial(n-w) for w in range(1,n+1)))
        H.append(sum(d.values()))
        P=sum(c for s,c in d.items() if not s[3] and not s[5])
        result.append((H[-1],P,A[n]-P,len(d)))
        if n==N:break
        nd=defaultdict(int)
        for s,c in d.items():
            for k,m in (groups(s,n) if grouped else [(k,1) for k in range(1,n+2)]):
                t=advance(s,n,k)
                if t is not None:nd[t]+=c*m
        d=nd
    return result

def history(pi):
    """Independent greedy history reconstruction on literal permutation."""
    n=len(pi); pos={x:i for i,x in enumerate(pi)}
    low,high=1,n; seen=[1,n] if pos[1]<pos[n] else [n,1]
    if seen[0]==n:return None
    s=INITIAL
    for j in range(2,n):
        if s[0]==0:high-=1;x=high
        else:low+=1;x=low
        k=1+sum(pos[y]<pos[x] for y in seen)
        seen.insert(k-1,x)
        s=advance(s,j,k)
        if s is None:return None
    return s,low,high

def direct_state(pi,low,high):
    n=len(pi); pos={x:i+1 for i,x in enumerate(pi)}
    B=[x for x in pi if x<=low];T=[x for x in pi if x>=high]
    assert len(B)+len(T)==n
    def univ(v,W):return all(v==x or (v<x)!=(pos[v]<pos[x]) for x in W)
    ub=max([pos[x] for x in B if univ(x,B)],default=0)
    ut=min([pos[x] for x in T if univ(x,T)],default=0)
    mode=int(pi[0] in T)
    cross=[];inside=[]
    for u,v in combinations(range(1,n+1),2):
        if pos[u]>=pos[v]:continue
        def adj(x,y):return (x<y)!=(pos[x]<pos[y])
        if all(x in (u,v) or adj(x,u) or adj(x,v) for x in pi):
            if u in B and v in T:cross.append((pos[u],pos[v]))
            elif u in T and v in T:inside.append(pos[v])
            else:raise AssertionError((pi,u,v))
    L=max((a for a,b in cross),default=0);R=min((b for a,b in cross),default=0)
    if cross:assert (L,R) in cross
    return (mode,ub,ut,L,R,min(inside,default=0))

def brute(N):
    result=[None,None]
    for n in range(2,N+1):
        cnt=defaultdict(int); H=P=G=0
        for pi in permutations(range(1,n+1)):
            pos=[0]*(n+1)
            for i,x in enumerate(pi):pos[x]=i
            masks=[1<<i for i in range(n)]
            for i,j in combinations(range(1,n+1),2):
                if pos[i]>pos[j]:masks[i-1]|=1<<(j-1);masks[j-1]|=1<<(i-1)
            full=(1<<n)-1
            edge=False; pair=False
            for i,j in combinations(range(1,n+1),2):
                if masks[i-1]|masks[j-1]==full:
                    pair=True;edge|=pos[i]>pos[j]
            H+=not edge;P+=not pair;G+=pair and full not in masks
            x=history(pi)
            assert (x is None)==edge,(pi,x,edge)
            if x:
                s,lo,hi=x
                assert s==direct_state(pi,lo,hi),(pi,s,direct_state(pi,lo,hi))
                assert bool(s[3] or s[5])==pair
                cnt[s]+=1
        result.append((H,P,G,len(cnt)))
        print('brute',n,result[-1],flush=True)
    return result

if __name__=='__main__':
    import sys
    N=int(sys.argv[1]) if len(sys.argv)>1 else 8
    M=int(sys.argv[2]) if len(sys.argv)>2 else 30
    b=brute(N);d=tables(M)
    assert b==d[:N+1]
    assert tables(min(M,20),False)==d[:min(M,20)+1]
    for n in range(2,M+1):print(n,*d[n])
    print('PASS')
