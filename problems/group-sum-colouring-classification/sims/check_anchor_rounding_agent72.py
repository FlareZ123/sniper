"""Anchor-route variant of the weighted transportation construction."""
try:
    import check_transport_rounding_agent72 as T
except ImportError:
    import check_transport_rounding as T
from math import gcd
import random


def newX(G,s):return G.group(0,G.s)


def fill(G,A,s,D):
    g=gcd(s,D);b=s//g;d=D-len(G.adj[A[0]])
    assert d>=0 and d%g==0
    if not d:return
    k=next(k for k in range(b) if (d+k*D)%s==0)
    rows=[(A,d)]+[(newX(G,s),D) for _ in range(k)]
    todo=0;Y=None
    for a,c in rows:
        while c:
            if not todo:Y=G.group(1,G.s);todo=s
            w=min(c,todo);G.shifts(a,Y,w);c-=w;todo-=w
    assert todo==0


def special(G,s,D,p,F):
    g=gcd(s,D);r=D-s;A,port=T.root(G,s);nodes=[A]
    def terminal(parent,f,k):
        m=1+(s-1-k+r-1)//r;m=p*((m+1+p-1)//p)-1
        prev=parent
        for i in range(m):
            child=newX(G,s);nodes.append(child)
            T.bridge(G,prev,child,s,min(k+i*r,s-1));prev=child
        assert min(k+(m-1)*r,s-1)==s-1
        C=G.group(1,G.s);G.shifts(prev,C,s-1)
        for v in C:G.edge(f,v)
    def tree(parent,ff):
        a=len(ff)
        for part in (ff[:a//2],ff[a//2:]):
            k=g-len(part)
            if len(part)==1:terminal(parent,part[0],k)
            else:
                prev=parent
                for _ in range(p):
                    child=newX(G,s);nodes.append(child);T.bridge(G,prev,child,s,k);prev=child
                tree(prev,part)
    if g==1:terminal(A,F[0],1)
    else:tree(A,F)
    for a in nodes:fill(G,a,s,D)
    return port


def single_parameters(p,s,D,x,w):
    q=T.power(p,s);g=gcd(s,D);b=s//g;step=q*b;a=q*w+g;C=s+D
    assert s%p and D>q and gcd(D-q,b)==1 and D>s
    M=C+next(i for i in range(step) if (a*(C+i)-x)%step==0)
    P=(x-a*M)//step
    i=next(i for i in range(p) if (M+P+i*(step-a))%p==0)
    M+=i*step;P-=i*a
    return g*M,M,P


def main():
    # Reuse the identical ring/core/degree checks, replacing only free-block builders.
    T.newX=newX;T.fill=fill;T.special=special;T.single_parameters=single_parameters
    rng=random.Random(72);total=0;cuts=0;maxn=0
    for p,s,D in [(3,4,10),(3,8,10),(3,5,10),(5,4,6)]:
        q=T.power(p,s);g=gcd(s,D);b=s//g;w=T.special_size(p,s,D);a=q*w+g
        assert (D*w+g)%s==0 and gcd(w,b)==1
        x=(s+D)*(a+q*b*(p-1))
        while True:
            N,M,P=single_parameters(p,s,D,x,w)
            if P>=M*(p-1) and D*x%s<D-s:break
            x+=1
        delta=D*x%s;G,y,info=T.make(p,s,D,x,delta,w,True);nv,E=T.check(G,s,D,x,y,delta)
        assert T.reduced_sum(nv,E,p)!=0
        for _ in range(10):assert G.connected_after(rng.sample(range(len(G.side)),s-1));cuts+=1
        total+=1;maxn=max(maxn,len(G.side));print('PASS',p,s,D,x,y,info,flush=True)
    print('PASS assemblies',total,'cuts',cuts,'maxn',maxn)
if __name__=='__main__':main()
