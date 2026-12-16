from collections import Counter
from itertools import permutations
from math import factorial

def rank_step(P,m,y,K,T):
    n=m+1; w=m+2; v=n+2
    lo=lambda x:x-(x>y)
    Q=bytearray((K+1)*v*v)
    def get(d,a,b):return 0 if a>=w or b>=w else P[d*w*w+a*w+b]
    for d in range(K+1):
      for a in range(v):
        for b in range(v):
          z=get(d,lo(max(a,y+1) if b>y else a),lo(b))
          if d:z+=get(d-1,lo(0 if a<=y else a),lo(min(b,y+1)))
          Q[d*v*v+a*v+b]=min(T,z)
    return bytes(Q)

def direct(pi,K,T):
    n=len(pi); w=n+2; A=[0]*n
    for i,x in enumerate(pi):
      A[i]=(1<<i)|sum(1<<j for j,y in enumerate(pi) if (j<i and y>x) or (i<j and x>y))
    Q=[0]*(K+1); X=[Counter() for _ in range(K+1)]
    for mask in range(1<<n):
      d=mask.bit_count()
      if d>K:continue
      covered=0; M=0
      for i,x in enumerate(pi):
        if mask>>i&1: covered|=A[i]; M=max(M,x)
      U=min((x for i,x in enumerate(pi) if not(covered>>i&1)),default=n+1)
      X[d][M,U]+=1
      if covered==(1<<n)-1:Q[d]+=1
    return tuple(min(T,c) for c in Q),X

def table(X,n,K,T):
    w=n+2;return bytes(min(T,sum(c for (m,u),c in X[d].items() if m>=a and u>=b)) for d in range(K+1) for a in range(w) for b in range(w))

def peel(X,T):
    X=X.copy();Y=Counter()
    for _ in range(T):
      front=[(a,b) for a,b in X if not any((c,d)!=(a,b) and c>=a and d>=b for c,d in X)]
      for p in front:
        Y[p]+=1;X[p]-=1
        if not X[p]:del X[p]
    return Y

def least(Q,n,d,T):
    w=n+2;z=d*w*w
    def get(a,b):return Q[z+a*w+b] if a<w and b<w else 0
    R=Counter()
    for a in range(w):
      for b in range(w):
        if get(a+1,b)>=T or get(a,b+1)>=T:continue
        c=max(0,get(a,b)-get(a+1,b)-get(a,b+1)+get(a+1,b+1))
        if c:R[a,b]=c
    return R

def read(P,n,K):
    w=n+2;return tuple(P[d*w*w+n+1] for d in range(K+1))

def run(K=4,T=3,N=7):
    P=Counter({bytes([1,1,0,0]+[0]*4*K):1})
    for n in range(1,N+1):
      Q=Counter()
      for p,w in P.items():
        for y in range(1,n+1):Q[rank_step(p,n-1,y,K,T)]+=w
      P=Q; assert sum(P.values())==factorial(n)
      got=Counter()
      for p,c in P.items():got[read(p,n,K)]+=c
      ref=Counter();example=None
      for pi in permutations(range(1,n+1)):
        q,X=direct(pi,K,T);ref[q]+=1
        if n<=5:
          full=table(X,n,K,T);R=[least(full,n,d,T) for d in range(K+1)];assert table(R,n,K,T)==full
          assert all(all(c<=X[d][p] for p,c in R[d].items()) for d in range(K+1))
          for d in range(K+1):
            if sum(R[d].values())<sum(peel(X[d],T).values()) and example is None:example=(pi,d,dict(X[d]),dict(R[d]),dict(peel(X[d],T)))
      assert got==ref,(n,got,ref)
      print('n',n,'states',len(P),'permutations',factorial(n),'histogram classes',len(got),'example',example,flush=True)
if __name__=='__main__':run()
