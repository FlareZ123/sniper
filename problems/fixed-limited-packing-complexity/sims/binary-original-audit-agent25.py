"""Independent exact regression of Agent51's original complement pairs and clique DP.
No optimizer, floating point, or external graph library is used in this audit.
"""
from itertools import product
import random


def original(weights,T):
    L=max(weights); A=sum(weights); M=[]; edges=set(); caps=[]; labels=[]
    pairs=[]; centers=[]
    def vertex(c,u):
        i=len(caps);caps.append(c);labels.append(u);return i
    def constraint(neighbors,cap):
        v=vertex(cap,0);centers.append(v)
        for w in neighbors:edges.add(tuple(sorted((v,w))))
    def var(m):
        p,q=vertex(m,L),vertex(m,L);M.append(m);pairs.append((p,q));constraint([p,q],m);return len(M)-1
    def equation(X,Y):
        assert len(set(X+Y))==len(X+Y)
        constraint([pairs[x][0] for x in X]+[pairs[y][1] for y in Y],sum(M[y] for y in Y))
        constraint([pairs[x][1] for x in X]+[pairs[y][0] for y in Y],sum(M[x] for x in X))
    yy=[];xx=[]
    for a in weights:
        x=var(1);xx.append(x);p=var(0);P=0
        for d in map(int,bin(a)[2:]):
            c=var(P);P=2*P+d;t=var(P);equation([c],[p]);equation([t],[p,c]+([x] if d else []));p=t
        yy.append(p)
    constraint([pairs[y][0] for y in yy],T);constraint([pairs[y][1] for y in yy],A-T)
    Q=sum(M);N=len(caps);neighbors=[{v} for v in range(N)]
    for v,w in edges:neighbors[v].add(w);neighbors[w].add(v)
    found=[]
    for z in product(*(range(m+1) for m in M)):
        f=[0]*N
        for k,(p,q) in enumerate(pairs):f[p]=z[k];f[q]=M[k]-z[k]
        if all(sum(f[w] for w in neighbors[v])<=caps[v] for v in centers):
            assert all(f[v]<=labels[v] and sum(f[w] for w in neighbors[v])<=caps[v] for v in range(N))
            assert sum(f)==Q;found.append(tuple(z[x] for x in xx))
            # Free transformation: new pendant (value zero, cap zero) at each zero vertex.
            cf=caps+[0]*len(centers);ff=f+[0]*len(centers)
            nn=[set(q) for q in neighbors]+[{N+j,c} for j,c in enumerate(centers)]
            for j,c in enumerate(centers):nn[c].add(N+j)
            assert all(0<=x<=L for x in ff) and all(sum(ff[w] for w in nn[v])<=cf[v] for v in range(len(ff)))
    expected=[bits for bits in product((0,1),repeat=len(weights)) if sum(a*x for a,x in zip(weights,bits))==T]
    assert sorted(found)==sorted(expected),(weights,T,found,expected)


def evaluate(expr,k,u,b):
    labels={};edges=set()
    for op,*arg in expr:
        if op=='v':v,l=arg;labels[v]=l
        elif op=='r':i,j=arg;labels={v:(j if l==i else l) for v,l in labels.items()}
        else:
            i,j=arg
            edges|={tuple(sorted((v,w))) for v,l in labels.items() for w,m in labels.items() if l==i and m==j}
    return labels,edges


def irredundant(expr):
    keep=[]
    for t,(op,*arg) in enumerate(expr):
        if op!='j':keep.append(expr[t]);continue
        i,j=arg;redundant=False
        for op2,*a in expr[t+1:]:
            if op2=='r':
                x,y=a;i=y if i==x else i;j=y if j==x else j
            elif op2=='j' and i!=j and set(a)=={i,j}:redundant=True;break
        if not redundant:keep.append(expr[t])
    return keep


def dp(expr,k,u,b):
    U=sum(min(x,y) for x,y in zip(u,b));u=[min(x,y) for x,y in zip(u,b)];b=[min(x,U) for x in b]
    inf=U+1;states={((0,)*k,(inf,)*k)};labels={};edges=set()
    for op,*a in irredundant(expr):
        ns=set()
        if op=='v':
            v,i=a;labels[v]=i
            for s,r in states:
                for x in range(u[v]+1):
                    ss=list(s);rr=list(r);ss[i]+=x;rr[i]=min(rr[i],b[v]-x);ns.add((tuple(ss),tuple(rr)))
        elif op=='r':
            i,j=a;labels={v:(j if l==i else l) for v,l in labels.items()}
            for s,r in states:
                ss=list(s);rr=list(r);ss[j]+=ss[i];rr[j]=min(rr[j],rr[i]);ss[i]=0;rr[i]=inf;ns.add((tuple(ss),tuple(rr)))
        else:
            i,j=a;new={tuple(sorted((v,w))) for v,l in labels.items() for w,m in labels.items() if l==i and m==j}
            assert not new&edges;edges|=new
            for s,r in states:
                rr=list(r)
                if rr[i]!=inf:rr[i]-=s[j]
                if rr[j]!=inf:rr[j]-=s[i]
                if min(rr)>=0:ns.add((s,tuple(rr)))
        states=ns
    return max(sum(s) for s,r in states),labels,edges


def tests():
    cases=0
    for w in ([1],[2],[3],[1,2],[2,2],[2,3],[3,3],[1,1,2]):
        for T in range(sum(w)+1):original(w,T);cases+=1
    print('original construction exact saturation enumeration',cases,flush=True)
    r=random.Random(51060025)
    for i in range(500):
        k=r.randrange(2,5);n=r.randrange(1,8);expr=[]
        for v in range(n):
            expr.append(('v',v,r.randrange(k)))
            for j in range(r.randrange(6)):
                a,b=r.sample(range(k),2);expr.append((r.choice(('r','j','j')),a,b))
                if r.random()<0.2 and expr[-1][0]=='j':expr.append(expr[-1])
        u=[r.randrange(4) for _ in range(n)];b=[r.randrange(7) for _ in range(n)]
        lab,E=evaluate(expr,k,u,b);got,ll,ee=dp(expr,k,u,b);assert (lab,E)==(ll,ee)
        N=[{v} for v in range(n)]
        for v,w in E:N[v].add(w);N[w].add(v)
        opt=max(sum(f) for f in product(*(range(x+1) for x in u)) if all(sum(f[w] for w in N[v])<=b[v] for v in range(n)))
        assert got==opt,(expr,u,b,got,opt)
    print('irredundant joins and residual state DP',500,'exact comparisons',flush=True)
if __name__=='__main__':tests()
