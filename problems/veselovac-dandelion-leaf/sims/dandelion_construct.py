"""Explicit all-residue dandelion leaf-target certificates (Agent40).
D(m,n) has center 0, stalk 1..n, and leaves n+1..n+m.
The target is n+m. This code constructs and replays every legal move.
"""
from itertools import product
import sys
sys.setrecursionlimit(100000)

def certificate(k,a,x,bits):
    assert k>=1 and len(bits)==k and all(e in (0,1) for e in bits)
    assert a>=3 and a>=k+1 and x>=a
    if a==k+1:assert bits[-1]==0 or k==1
    r=2*x+4+bits[0]
    for e in bits[1:]:r=2*r+4+e
    n=a+r-k+1;m=n+k;t=n+m
    cups=[1]*(n+m+1);moves=[]
    def dist(u,v):
        if u>n and v>n:return 0 if u==v else 2
        if u>n:return v+1
        if v>n:return u+1
        return abs(u-v)
    def move(u,v):
        assert u!=t and cups[u]>0 and cups[v]>0 and cups[u]==dist(u,v),(k,a,x,bits,u,v,cups[u],dist(u,v))
        cups[v]+=cups[u];cups[u]=0;moves.append((u,v))
    def gather(lo,hi,root):
        # Induction on an isometric path: each side gathers to its far endpoint.
        assert lo<=root<=hi
        if lo<root:gather(lo,root-1,lo);move(lo,root)
        if root<hi:gather(root+1,hi,hi);move(hi,root)
    def feed_block(lo,hi,root,dst):
        if lo<=hi:gather(lo,hi,root);move(root,dst)
    # Center group: n-1 leaves, center, and far stalk endpoint p_n.
    leaves=list(range(n+1,t))
    for w in leaves[:n-1]:move(w,0)
    move(0,n);move(n,t)
    extra=leaves[n-1:];assert len(extra)==k
    # Initial stalk prefix [1,a-1] goes directly to target.
    gather(1,a-1,a-2);move(a-2,t)
    # First leaf is approached by a pile of size x+1, with one/two holes.
    e=bits[0]
    gather(a,x,x)
    feed_block(x+2+e,x+a+1+e,x+a,x)
    move(x,extra[0]);move(extra[0],x+1)
    if e:move(x+2,x+1)
    r=2*x+4+e;move(x+1,r)
    filled=x+a+1+e
    for j in range(1,k+1):
        B=a+r-j;holes=1+bits[j] if j<k else 0
        # All stalk labels up to `filled` have joined the pile, with no gaps.
        feed_block(filled+1,r-1,filled+1,r)
        # Right block length a-j, shifted by holes; root distance remains a-j.
        feed_block(r+1+holes,B+holes,B,r)
        assert cups[r]==r+1
        if j==k:
            assert B==n-1;move(r,t);break
        w=extra[j];move(r,w);move(w,r+1)
        e=bits[j]
        if e:move(r+2,r+1)
        filled=B+holes
        rnext=2*r+4+e;move(r+1,rnext);r=rnext
    assert cups[t]==len(cups) and len(moves)==len(cups)-1
    return n,m,len(moves)

if __name__=='__main__':
    K=int(sys.argv[1]) if len(sys.argv)>1 else 6
    count=0;totalmoves=0
    for k in range(1,K+1):
        a=k+2
        seen=[]
        for x in (a,a+1):
            for b in product((0,1),repeat=k):
                n,m,nmoves=certificate(k,a,x,b);seen.append(n);count+=1;totalmoves+=nmoves
        assert sorted(seen)==list(range((k+6)*2**k-1,(k+8)*2**k-1))
        if k>=2:
            a=k+1
            seen=[]
            for b in product((0,1),repeat=k-1):
                n,m,nmoves=certificate(k,a,a,b+(0,));seen.append(n);count+=1;totalmoves+=nmoves
            assert sorted(seen)==list(range((k+5)*2**k-2,(k+6)*2**k-2,2))
        print('k',k,'cofinite n >=',(k+6)*2**k-1,'min witness n =',(k+5)*2**k-2 if k>=2 else 13)
    print('PASS',count,'explicit certificates,',totalmoves,'legal moves')
