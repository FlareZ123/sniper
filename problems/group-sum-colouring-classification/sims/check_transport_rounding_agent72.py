"""Deterministic diagnostics for arbitrary-s weighted-transport rounding."""
try:
    from check_forced_terminal_agent72 import Graph
    from check_twin_rounding_agent72 import reduced_sum
except ImportError:
    from check_forced import Graph
    from check_twin_rounding import reduced_sum
from math import gcd
import random


def power(p,s):
    q=p
    while q<s:q*=p
    return q


def newX(G,s):
    A=G.group(0,G.s);B=G.group(1,G.s);G.shifts(A,B,s)
    return A


def fill(G,A,s,D):
    q=G.s;g=gcd(s,D);b=s//g;d=D-len(G.adj[A[0]])
    assert d>=0 and d%g==0
    if not d:return
    R=D-s;k=next(k for k in range(b) if (d+k*R)%s==0)
    rows=[(A,d)]+[(newX(G,s),R) for _ in range(k)]
    todo=0;Y=None
    for a,c in rows:
        while c:
            if not todo:Y=G.group(1,q);todo=s
            w=min(c,todo);G.shifts(a,Y,w);c-=w;todo-=w
    assert todo==0


def root(G,s):
    A=newX(G,s);B=G.group(1,G.s);G.shifts(A,B,s)
    return A,(A,B)


def pure(G,s,D):
    A,port=root(G,s);fill(G,A,s,D);return port


def bridge(G,A,B,s,k):
    C=G.group(1,G.s);G.shifts(A,C,k);G.shifts(B,C,s-k)


def special(G,s,D,p,F):
    g=gcd(s,D);r=D-2*s;assert len(F)==g
    A,port=root(G,s);nodes=[A]
    def terminal(parent,f,k):
        # Choose m+1 divisible by p; ramp from k to s-1 in m steps.
        m=1+(s-1-k+r-1)//r
        m=p*((m+1+p-1)//p)-1
        prev=parent
        for i in range(m):
            child=newX(G,s);nodes.append(child)
            bridge(G,prev,child,s,min(k+i*r,s-1));prev=child
        assert min(k+(m-1)*r,s-1)==s-1
        C=G.group(1,G.s);G.shifts(prev,C,s-1)
        for v in C:G.edge(f,v)
    def tree(parent,ff):
        a=len(ff);assert a>=2
        for part in (ff[:a//2],ff[a//2:]):
            k=g-len(part)
            if len(part)==1:terminal(parent,part[0],k)
            else:
                prev=parent
                for _ in range(p):
                    child=newX(G,s);nodes.append(child);bridge(G,prev,child,s,k);prev=child
                tree(prev,part)
    if g==1:terminal(A,F[0],1)
    else:tree(A,F)
    for a in nodes:fill(G,a,s,D)
    return port


def special_size(p,s,D):
    q=power(p,s);G=Graph(q);g=gcd(s,D)
    F=[G.group(0,1)[0] for _ in range(g)]
    special(G,s,D,p,F)
    return (G.side.count(0)-g)//q


def constants(p,s,D,w):
    q=power(p,s);g=gcd(s,D);b=s//g;H=(p-1)*q*b;C=2*H+5*s
    nm=C+q-1+H;mm=(nm+s-1+g-1)//g
    return q,g,b,H,C,nm+q*mm*(w+b*(p-1))


def parameters(p,s,D,x,w):
    q,g,b,H,C,B=constants(p,s,D,w)
    N0=C+(x-C)%q;Nmax=N0+H;xf0=(x-N0)//q
    M=(Nmax+g-1)//g
    M+=next(i for i in range(b) if (w*(M+i)-xf0)%b==0)
    P0=(xf0-w*M)//b;i=(M+P0)%p
    N=N0+i*q*b;P=P0-i
    assert N<=g*M<N+H+s and 0<=g*M-N<=N-2
    assert (M+P)%p==0 and q*(w*M+b*P)+N==x
    return N,M,P


def single_parameters(p,s,D,x,w):
    q=power(p,s);g=gcd(s,D);b=s//g;step=q*b;a=q*w+g;C=s+D
    assert s%p and D>q and gcd(D-q,b)==1 and D>=2*s+g
    M=C+next(i for i in range(step) if (a*(C+i)-x)%step==0)
    P=(x-a*M)//step
    i=next(i for i in range(p) if (M+P+i*(step-a))%p==0)
    M+=i*step;P-=i*a
    return g*M,M,P


def make(p,s,D,x,delta,w,single=False):
    q,g,b,H,C,B=constants(p,s,D,w)
    N,M,P=single_parameters(p,s,D,x,w) if single else parameters(p,s,D,x,w)
    assert (D>=max(2*q,2*s+g) or single) and P>=M*(p-1)
    assert 0<=delta<D-s and (D*x-delta)%s==0
    A=g*M;e=A-N;G=Graph(q);F=[G.group(0,1)[0] for _ in range(N)]
    attachments=F+F[:e];ports=[]
    for i in range(M):
        ports.append(special(G,s,D,p,attachments[g*i:g*(i+1)]))
        for _ in range(p-1+(P-M*(p-1) if i==0 else 0)):ports.append(pure(G,s,D))
    G.ring(ports)
    deg=[D-len(G.adj[f]) for f in F];remaining=delta
    for i in range(e,N):
        z=min(remaining,deg[i]);deg[i]-=z;remaining-=z
        if not remaining:break
    assert remaining==0 and sum(deg)%s==0
    R=sum(deg)//s;assert R>=max(deg)
    Y=[G.group(1,1)[0] for _ in range(R)];j=0
    for f,d in zip(F,deg):
        for _ in range(d):G.edge(f,Y[j%R]);j+=1
    assert j==s*R
    return G,(D*x-delta)//s,(N,M,P)


def check(G,s,D,x,y,delta):
    assert G.side.count(0)==x and G.side.count(1)==y
    assert sum(D-len(G.adj[v]) for v,t in enumerate(G.side) if t==0)==delta
    assert all(s<=len(G.adj[v])<=D if t==0 else len(G.adj[v])==s for v,t in enumerate(G.side))
    for v,N in enumerate(G.adj):assert {G.rot[u] for u in N}==G.adj[G.rot[v]]
    return G.quotient()


def main():
    rng=random.Random(72);arith=0;assemblies=0;cuts=0;maxn=0
    for p,s,D in [(3,2,7),(3,2,8),(3,4,18),(3,4,20),(3,6,18),(5,3,11),(3,5,20)]:
        q,g,b,H,C,B=constants(p,s,D,special_size(p,s,D));w=special_size(p,s,D)
        assert (D*w+g)%s==0 and gcd(w,b)==1
        for _ in range(500):
            x=B+rng.randrange(100000);delta=D*x%s
            assert delta<D-s
            N,M,P=parameters(p,s,D,x,w)
            assert P>=M*(p-1)
            A=g*M;e=A-N;u=D-q
            R=(N*D-q*A-delta)//s
            assert (N*D-q*A-delta)%s==0 and R>=u and N-e>=2
            arith+=1
        print('parameters',p,s,D,'g',g,'w',w,'B',B,flush=True)
        if s>4:continue
        # Search near minimum feasible parameter count rather than the universal cutoff.
        # All actual graph requirements are checked by make.
        x=q*w*((C+H+g-1)//g)+C
        while True:
            N,M,P=parameters(p,s,D,x,w)
            if P>=M*(p-1):break
            x+=1
        if x>22000:continue
        delta=D*x%s
        G,y,info=make(p,s,D,x,delta,w);nv,E=check(G,s,D,x,y,delta)
        assert reduced_sum(nv,E,p)!=0
        for _ in range(5):
            assert G.connected_after(rng.sample(range(len(G.side)),s-1));cuts+=1
        maxn=max(maxn,len(G.side));assemblies+=1
        print('assembly',p,s,D,x,y,info,flush=True)
    for p,s,D in [(3,4,10),(3,5,11),(7,8,50)]:
        q=power(p,s);g=gcd(s,D);b=s//g;w=special_size(p,s,D);a=q*w+g
        B=(s+D+p*q*b-1)*(a+q*b*(p-1))
        for _ in range(500):
            x=B+rng.randrange(100000);delta=D*x%s;N,M,P=single_parameters(p,s,D,x,w)
            assert N==g*M and P>=M*(p-1) and (M+P)%p==0
            assert x==N+q*(w*M+b*P)
            assert (N*(D-q)-delta)%s==0 and (N*(D-q)-delta)//s>=D-q
            arith+=1
        if s!=4:continue
        x=(s+D)*(a+q*b*(p-1))
        while True:
            N,M,P=single_parameters(p,s,D,x,w)
            if P>=M*(p-1):break
            x+=1
        delta=D*x%s;G,y,info=make(p,s,D,x,delta,w,True);nv,E=check(G,s,D,x,y,delta)
        assert reduced_sum(nv,E,p)!=0
        for _ in range(5):assert G.connected_after(rng.sample(range(len(G.side)),s-1));cuts+=1
        assemblies+=1;maxn=max(maxn,len(G.side))
        print('single assembly',p,s,D,x,y,info,flush=True)
    print('PASS parameter checks',arith,'assemblies',assemblies,'cuts',cuts,'maxn',maxn)
if __name__=='__main__':main()
