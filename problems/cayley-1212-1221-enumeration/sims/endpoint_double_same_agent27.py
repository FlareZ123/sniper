from math import comb, factorial
from fractions import Fraction


def count(k):
    n = k - 1
    return factorial(n) * sum(Fraction((j-2)*2**(j-3), j)*comb(3*n,n-j)
                              for j in range(3,n+1))


def count_one(k):
    n = k - 1
    return factorial(n) * sum(Fraction(2**(j-1), j)*comb(3*n,n-j)
                              for j in range(2,n+1))


def endpoints(w):
    f = {}; l = {}
    for i,b in enumerate(w):
        f.setdefault(b,i); l[b] = i
    return f,l


def constrained(w,f,l):
    return [(b,j) for b in f for j in (f[b],l[b])
            if any(a<b and f[a]<j<l[a] for a in f)]


def literal(N):
    words = {(1,1)}
    print('k zero one two-same two-diff')
    total = 0
    for k in range(1,N+1):
        if k>1:
            out = set()
            for w in words:
                L=len(w); f,l=endpoints(w)
                for i in range(1,L):
                    p=min(a for a in f if f[a]<i<=l[a])
                    S=set()
                    for lo in range(i,0,-1):
                        if lo<i:
                            c=w[lo]
                            if c==p or c in S: break
                            S.add(c)
                        T=set(S)
                        for hi in range(i,L):
                            if hi>i:
                                c=w[hi-1]
                                if c==p or c in T: break
                                T.add(c)
                            v=w[:lo]+(0,)+w[lo:i]+(p,)+w[i:hi]+(0,)+w[hi:]
                            ff,ll=endpoints(v)
                            if len(constrained(v,ff,ll))<=2:
                                out.add(tuple(a+1 for a in v))
            words=out
        hist=[0]*4
        for w in words:
            f,l=endpoints(w)
            assert all(sum(x==b for x in w[f[a]+1:l[a]])<=1
                       for a in f for b in f if a<b)
            assert all(j in (f[b],l[b]) or
                       any(a<b and f[a]<j<l[a] for a in f)
                       for j,b in enumerate(w))
            c=constrained(w,f,l)
            ix=len(c) if len(c)<2 else (2 if c[0][0]==c[1][0] else 3)
            hist[ix]+=1
        n=k-1
        assert hist[0]==factorial(n)*comb(3*n,n)//(2*n+1)
        assert hist[1]==count_one(k),(k,hist,count_one(k))
        assert hist[2]==count(k),(k,hist,count(k))
        total+=len(words)
        print(k,*hist,flush=True)
    print('PASS',total,'words')


if __name__=='__main__':
    import sys
    literal(int(sys.argv[1]) if len(sys.argv)>1 else 5)
    print('two-same coefficients:', [int(count(k)) for k in range(1,16)])
