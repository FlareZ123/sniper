from fractions import Fraction as F
from math import prod
from itertools import combinations
from functools import lru_cache

@lru_cache(None)
def dd(u,nodes,q):
    z=[prod(x-q**i for i in range(u)) for x in nodes]
    for k in range(1,len(nodes)):
        z=[F(z[i+1]-z[i],nodes[i+k]-nodes[i]) for i in range(len(z)-1)]
    return z[0]

def qi(a,q):return (q**a-1)//(q-1)
def qb(n,k,q):return prod(q**i-1 for i in range(n-k+1,n+1))//prod(q**i-1 for i in range(1,k+1)) if 0<=k<=n else 0

def rank(u,n,l,q):
    if u<l:return F(0)
    k=n-l; xs=tuple(q**(l+2*i) for i in range(k+1))
    return qb(u,l,q)*q**(l*k)*dd(u-l,xs,q)

def paths(n,l,q):
    k=n-l
    for ones in combinations(range(n),l):
        cur=l;lev=0;wt=l*k;S=[cur];ones=set(ones)
        for i in range(n):
            if i in ones:cur+=1;lev+=1
            else:cur+=2;wt+=lev
            S.append(cur)
        yield q**wt,tuple(S)

def main():
    pc=rc=ac=0
    for q in (2,3,5):
      for n in range(0,8):
        E=tuple(range(0,2*n+1,2));Evals=tuple(q**i for i in E)
        for l in range(n+1):
          for u in range(0,2*n+3):
            target=rank(u,n,l,q);direct=expanded=F(0)
            for wt,S in paths(n,l,q):
              direct+=wt*dd(u,tuple(q**i for i in S),q)
              removed=sorted(set(E)-set(S));added=sorted(set(S)-set(E));assert len(removed)==len(added)
              assert all(a<b for a,b in zip(removed,added))
              sub=F(0)
              for mask in range(1<<len(removed)):
                coeff=1;new=list(E)
                for j,(a,b) in enumerate(zip(removed,added)):
                  if mask>>j&1:coeff*=q**b-q**a;new.append(b)
                sub+=coeff*dd(u,tuple(sorted(q**i for i in new)),q)
              assert sub==dd(u,tuple(q**i for i in S),q);expanded+=wt*sub;rc+=1
            assert target==direct==expanded;pc+=1
        if n>=2:
          a=[]
          for s in range(1,n):
            o=q**(2*s+1)
            bary=F(q**(2*n-4)*prod(o-q**(2*i) for i in range(n+1) if i not in (s,s+1)),prod(q**(2*s)-q**(2*i) for i in range(1,n) if i!=s))
            fact=F((q-1)*q**(3*n-s-5)*prod(qi(2*i-1,q) for i in range(1,s+2))*prod(qi(2*i-1,q) for i in range(1,n-s+1)),prod(qi(2*i,q) for i in range(1,s))*prod(qi(2*i,q) for i in range(1,n-s)))
            assert fact==bary;a.append(fact)
          c=q**(2*(n-2))*qb(n,2,q)
          for u in range(2*n+3):
            assert rank(u,n,2,q)==c*dd(u,Evals,q)+sum(a[s-1]*dd(u,Evals+(q**(2*s+1),),q) for s in range(1,n));ac+=1
    print('Exact rank paths, node replacements, second-mark insertion identities:',pc,rc,ac)
if __name__=='__main__':main()
