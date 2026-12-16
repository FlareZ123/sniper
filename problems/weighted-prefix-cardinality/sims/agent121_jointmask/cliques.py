from masks import MASKS
from collections import Counter
PTS=[(l,r) for l in range(6) for r in range(6)]

def compatible(p,q,f,r):
    a,b=abs(p[0]-q[0]),abs(p[1]-q[1]);
    if a==b==0:return False
    if (a==0 or f>>a&1) and not f>>b&1:return False
    if (b==0 or r>>b&1) and not r>>a&1:return False
    return True

def max_cliques(G):
    N=(1<<len(G))-1;out=[]
    def bits(x):
        while x:
            y=x&-x;yield y.bit_length()-1;x^=y
    def bk(R,P,X):
        if not P and not X:out.append(R);return
        piv=max(bits(P|X),key=lambda i:(P&G[i]).bit_count())
        t=P&~G[piv]
        for v in bits(t):
            b=1<<v;bk(R|b,P&G[v],X&G[v]);P^=b;X|=b
    bk(0,N,0);return out

def getcl(f,r):
    G=[sum(1<<j for j,q in enumerate(PTS) if j!=i and not compatible(p,q,f,r)) for i,p in enumerate(PTS)]
    return max_cliques(G)
if __name__=='__main__':
 for k in range(7,11):
  co=Counter(len(getcl(f,r)) for f,r,kk in MASKS if kk==k)
  print(k,co)
