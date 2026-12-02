"""Exact interval proof of commuting-path Frobenius upper. Python 3, no dependencies."""
from math import isqrt
from fractions import Fraction
import sys,time

def verify(lam,N=65536,K=6,D=10**14,verbose=True):
    p,q=lam.numerator,lam.denominator
    assert p>q and (N+1)*q<N*p
    H=N*(1<<K)
    xs=[(N+j)<<i for i in range(2*K) for j in range(N)]+[N<<(2*K)]
    n=len(xs)-1
    assert xs[0]*xs[-1]==H*H and H in xs
    def qlo(h):
        return D*(p*(h**4+H**4)-2*q*h*h*H*H)//(2*q*h*h*H*H)
    Q=qlo(xs[-1]); assert Q>=D
    def ceildiv(a,b): return (a+b-1)//b
    def A(G):
        # a/D >= 1/(2 sqrt(G/D))
        num=D**3;den=4*G
        z=isqrt(num//den)
        return z+(z*z*den<num)
    tree=[None]*(4*n)
    def val(line,x): return line[0]*H-line[1]*x
    def insert(line,node=1,l=0,r=n-1):
        if tree[node] is None: tree[node]=line;return
        m=(l+r)//2;cur=tree[node]
        left=val(line,xs[l])>val(cur,xs[l]);mid=val(line,xs[m])>val(cur,xs[m])
        if mid: tree[node],line=line,cur
        if l==r: return
        if left!=mid: insert(line,2*node,l,m)
        else: insert(line,2*node+1,m+1,r)
    def query(i):
        node=1;l=0;r=n-1;ans=0;x=xs[i]
        while True:
            if tree[node] is not None: ans=max(ans,val(tree[node],x))
            if l==r: return ans
            m=(l+r)//2
            if i<=m: node*=2;r=m
            else: node=node*2+1;l=m+1
    # Upper tail: pivot g >= floor(Q/2)/D.
    tail=Q//2;insert((A(tail),0))
    ming=tail;minidx=n;ts=time.monotonic()
    for i in range(n-1,-1,-1):
        h=xs[i] if xs[i]>=H else xs[i+1] if xs[i+1]<=H else H
        M=query(i)
        G=qlo(h)-ceildiv(M*M,D*H*H)
        if G<=0:
            if verbose: print("FAIL",lam,N,K,"at",xs[i]/H,"g",G/D,"min",ming/D,flush=True)
            return False
        if G<ming: ming=G;minidx=i
        a=A(G);b=(a*p*H)//(q*xs[i+1]);insert((a,b))
    # Lower tail induction: Q/D - 1/(4 ming/D) >= ming/D.
    ok=4*ming*(Q-ming)>=D*D
    if verbose: print("PASS" if ok else "FAIL TAIL",lam,N,K,"min",ming,"at",xs[minidx]/H,"tail",Q,"seconds",time.monotonic()-ts,flush=True)
    return ok

if __name__=="__main__":
    lam=Fraction(sys.argv[1]) if len(sys.argv)>1 else Fraction(217407,200000)
    N=int(sys.argv[2]) if len(sys.argv)>2 else 65536
    K=int(sys.argv[3]) if len(sys.argv)>3 else 6
    assert verify(lam,N,K)
