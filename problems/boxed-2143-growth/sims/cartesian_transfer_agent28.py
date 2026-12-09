"""Exact shape transfer and independent literal Box(2143) oracle."""
from collections import defaultdict
from itertools import permutations
import argparse

def literal(p):
    n = len(p)
    for i in range(n):
        for j in range(i+3,n):
            x,y = p[i],p[j]
            if x>=y: continue
            for b in range(i+1,j-1):
                if p[b]>=x: continue
                for c in range(b+1,j):
                    if p[c]<=y: continue
                    if sum(p[b]<=p[k]<=p[c] for k in range(i,j+1))==4:
                        return True
    return False

def nearest(p):
    n=len(p); L=[-1]*n; R=[n]*n; st=[]
    for i,x in enumerate(p):
        while st and p[st[-1]]<x: st.pop()
        if st: L[i]=st[-1]
        st.append(i)
    st=[]
    for i in range(n-1,-1,-1):
        while st and p[st[-1]]<p[i]: st.pop()
        if st: R[i]=st[-1]
        st.append(i)
    diff=[0]*(n+2)
    for i,(l,r) in enumerate(zip(L,R)):
        if l>=0 and r<n and p[l]<p[r]:
            diff[i+1]+=1; diff[r+1]-=1
    s=0; ans=[]
    for i in range(n+1):
        s+=diff[i]
        if s==0: ans.append(i)
    return ans

def tree(p):
    if not p: return None
    j=p.index(max(p))
    return tree(p[:j]),tree(p[j+1:])

def safe_tree(T):
    ans=[]
    def visit(t,state):
        if t is None:
            ans.append(state!=3); return
        l,r=t
        if state==3:
            visit(l,3); visit(r,3)
        else:
            visit(l,1)
            visit(r,(0,2,3)[state])
    visit(T,0)
    return [i for i,x in enumerate(ans) if x]

def splits(T,state=0):
    if T is None:
        yield None,None
        return
    l,r=T
    for a,b in splits(l,1):
        yield a,(b,r)
    if state!=2:
        for a,b in splits(r,0 if state==0 else 2):
            yield (l,a),b

def transfer(N):
    weights={None:1}; counts=[1]
    for n in range(1,N+1):
        new=defaultdict(int)
        for T,w in weights.items():
            for a,b in splits(T):
                new[(a,b)]+=w
        weights=new
        counts.append(sum(weights.values()))
        print(n,len(weights),counts[-1],flush=True)
    return counts

def check(N):
    counts=[]
    for n in range(N+1):
        count=0
        for p in permutations(range(1,n+1)):
            ss=nearest(p)
            assert ss==safe_tree(tree(p)), (p,ss)
            pairs=[(tree(p[:i]),tree(p[i:])) for i in ss]
            assert pairs==list(splits(tree(p))), (p,pairs)
            if literal(p): continue
            count+=1
            assert ss==[i for i in range(n+1) if not literal(p[:i]+(n+1,)+p[i:])],p
        counts.append(count)
    for n in range(5,100):
        p=(1,)+tuple(range(n-1,1,-1))+(n,)
        assert nearest(p)==[0,1,2,n]
    return counts

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--n",type=int,default=12)
    parser.add_argument("--literal",type=int,default=7)
    a=parser.parse_args()
    expected=[1,1,2,6,23,106,565,3395,22593,164363,1294305,10947196,98830232]
    result=transfer(a.n)
    assert result[:len(expected)]==expected[:len(result)]
    assert check(a.literal)==result[:a.literal+1]
    print("PASS")
