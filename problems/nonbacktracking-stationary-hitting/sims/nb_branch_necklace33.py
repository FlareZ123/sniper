"""Exact rational current checks for branching trees and shortcut necklaces.
Python 3, NetworkX and SymPy. No random seed. The new asymptotic proofs are
analytic; these finite checks independently verify the local formulas.
"""
from itertools import combinations
import networkx as nx
import sympy as sp
from nb_exact_blocks33 import arc_gap
Q=sp.Rational


def expand(d,T):
    g=nx.Graph(); ports={}; weights={}; two={}
    for v in T:
        deg=T.degree(v)
        if deg==1:
            assert d%2==1
            size=d+2
            deleted={(0,1),(0,2)} | {(u,u+1) for u in range(3,size,2)}
        else:
            assert deg in (2,4)
            size=d+1
            deleted={(u,u+1) for u in range(0,deg,2)}
        weights[v]=size
        g.add_edges_from(((v,u),(v,w)) for u,w in combinations(range(size),2) if (u,w) not in deleted)
        for i,w in enumerate(T[v]): ports[v,w]=(v,i)
        if deg==2: two[v]=list(T[v])
    for v,w in T.edges(): g.add_edge(ports[v,w],ports[w,v])
    assert nx.is_connected(g) and all(e==d for _,e in g.degree())
    return g,ports,weights,two


def branch(H,s):
    T=nx.Graph(); layer=[('r',)]
    for level in range(H):
        nex=[]
        for x in layer:
            for i in range(4 if level==0 else 3):
                y=x+(i,); nex.append(y); path=[x]+[('s',y,t) for t in range(s)]+[y]
                T.add_edges_from(zip(path,path[1:]))
        layer=nex
    assert nx.is_tree(T)
    return T


def necklace(k,l):
    T=nx.Graph()
    for i in range(k):
        a=('hub',i); b=('hub',i+1)
        T.add_edge(a,b)
        path=[a]+[('bead',i,j) for j in range(1,l+1)]+[b]
        T.add_edges_from(zip(path,path[1:]))
    return T


def flows(g,targets=None):
    nodes=list(g); n=len(nodes); pos={v:i for i,v in enumerate(nodes)}; d=g.degree(nodes[0]); t=Q(1,d-1)
    L=sp.zeros(n)
    for v,w in g.edges():
        i,j=pos[v],pos[w];L[i,i]+=1;L[j,j]+=1;L[i,j]-=1;L[j,i]-=1
    A=sp.zeros(n); A[:n-1,:n-1]=L[:n-1,:n-1].inv(method='DM')
    mean=A*sp.ones(n,1)/n; mu=Q(n-1,d*n)
    for v in (nodes if targets is None else targets):
        i=pos[v]; neigh=list(g[v]); js=[pos[u] for u in neigh]; f0=mean-A[:,i]
        B=sp.Matrix.hstack(*[A[:,j]-A[:,i] for j in js])
        M=sp.Matrix([[B[j,h]-B[i,h] for h in range(d)] for j in js]); p0=sp.Matrix([f0[j]-f0[i] for j in js])
        # The target perturbation is a rank-d Laplacian downdate. Check
        # the resulting potentials by exact Kirchhoff equations below.
        z=(sp.eye(d)-t*M).inv(method='DM')*p0; f1=f0+t*B*z; p1=(1-t)*z
        def current(x,y,sigma):
            assert g.has_edge(x,y)
            f=f1 if sigma else f0
            return (f[pos[x]]-f[pos[y]])*(1-t if sigma and v in (x,y) else 1)
        for sigma in (0,1):
            for u in nodes:
                assert sum(current(u,w,sigma) for w in g[u])==Q(1,n)-int(u==v)
            assert all(abs(current(u,w,sigma))<=1 for u,w in g.edges())
        assert min(p0)>=0 and min(p1)>=0 and sum(p0)==sum(p1)==Q(n-1,n)
        gamma=sum((a-mu)*(b-mu) for a,b in zip(p0,p1))
        # R=(d-2)/d; E difference in scaled networks times d-2.
        bvec=sp.ones(n,1)/n; bvec[i]-=1
        assert gamma==(d-2)*(bvec.T*(f1-f0))[0]-d*mu**2
        assert 0<=gamma<=Q(d-1,d)*Q(n-1,n)**2
        yield v,gamma,current


def check(d,T,kind,l=None,full=True):
    g,ports,weights,two=expand(d,T);n=len(g);b=d+1;mu=Q(n-1,d*n);s=Q(n-b,n)
    if kind=='necklace':assert not list(nx.bridges(g))
    else:assert len(list(nx.bridges(g)))==T.number_of_edges()
    sym=Q((d-2)**2,2*d*(d+1)*(d*d-2))*s*s
    if full:targets=None
    else:
        vs=list(two); chosen=[vs[0],vs[len(vs)//2],vs[-1]]
        targets=[(v,u) for v in chosen for u in range(b)]
    checked=0;gap=0;maxerr=Q(0)
    for v,gamma,current in flows(g,targets):
        gap+=gamma; x,i=v
        if x not in two:continue
        left,right=two[x]
        vals=[]
        for sigma in (0,1):
            p=current(ports[left,x],ports[x,left],sigma)
            q=current(ports[right,x],ports[x,right],sigma)
            assert p+q==s
            if kind=='tree':
                K=T.copy();K.remove_edge(x,left)
                mass=Q(sum(weights[w] for w in nx.node_connected_component(K,left)),n)
                assert p==mass
            if kind=='necklace' and x[0]=='bead':
                j=x[2]; k=(T.number_of_nodes()-1)//(l+1)
                pred=Q(l-j+1,l+1)
                if left not in [('hub',x[1]),('bead',x[1],j-1)]:pred=1-pred
                err=abs(p-pred);maxerr=max(maxerr,err)
                assert err<=Q(12,l+1)+Q(1,k)
            vals.append((p,q))
        (p0,q0),(p1,q1)=vals
        if v==ports[x,left]:pred=Q(d,d-1)*(p0-mu)*(p1-mu)
        elif v==ports[x,right]:pred=Q(d,d-1)*(q0-mu)*(q1-mu)
        else:pred=(p0-q0)*(p1-q1)/(2*d*(d-1))+sym
        assert pred==gamma
        checked+=1
    if full and n<=20:assert arc_gap(g)==gap
    print(kind,'d',d,'n',n,'target checks',checked,'all graph targets' if full else 'sampled blocks', 'max split error',maxerr,'gap/(n/d)' if full else 'partial',Q(d,n)*gap,flush=True)


def singleton_tree(d,H):
    T=nx.Graph(); layer=[('r',)]
    for level in range(H):
        nex=[]
        for x in layer:
            for i in range(d if level==0 else d-1):
                y=x+(i,);T.add_edge(x,y);nex.append(y)
        layer=nex
    assert nx.is_tree(T)
    return T


def cap_values(d,n):
    c=d+2; mu=Q(n-1,d*n); L=Q(d-1,d-2);M=Q(n-c,n);S=M+Q(1,n)
    T=Q(d,d-1)*(M-mu)**2
    A=S*S/(d*(d-1)*(d+1)*(1+d*L))
    C=Q(2,3)*M*M/(d*(d-1))+Q(d-3,3*d)*M*M/((d+2)*(1+(d+1)*L))
    return [T,A,A]+[C]*(d-1)


def singleton_gap(d,H):
    b=d-1;c=d+2
    I=1+d*(b**(H-1)-1)//(d-2);L=d*b**(H-1);n=I+c*L
    assert L==(d-2)*I+2 and n==(d*d-3)*I+2*c
    mu=Q(n-1,d*n);gap=L*sum(cap_values(d,n))
    for j in range(1,H):
        child=(b**(H-j-1)-1)//(b-1)+c*b**(H-j-1)
        a=Q(child,n);p=Q(n-1-b*child,n)
        gap+=d*b**(j-1)*((p-mu)**2+b*(a-mu)**2)
    return n,gap


def singleton_limit(d):
    cap=1-Q(1,3*d)+Q(2*(d-2),d*(d-1)*(d+1)*(d*d-2))+Q((d-1)*(d-3)*(d-2),3*d*(d+2)*(d*d+d-3))
    return Q(d,d*d-3)*(Q(d-1,d)+(d-2)*cap)


def check_singleton(d,H):
    T=singleton_tree(d,H);g=nx.Graph();weights={}
    for v in T:
        size=d+2 if T.degree(v)==1 else 1;weights[v]=size
        g.add_nodes_from((v,u) for u in range(size))
        if size>1:
            deleted={(0,1),(0,2)} | {(u,u+1) for u in range(3,size,2)}
            g.add_edges_from(((v,u),(v,w)) for u,w in combinations(range(size),2) if (u,w) not in deleted)
    g.add_edges_from(((v,0),(w,0)) for v,w in T.edges())
    assert nx.is_connected(g) and all(z==d for _,z in g.degree())
    n=len(g);mu=Q(n-1,d*n);cap=cap_values(d,n);gap=0
    for v,gamma,current in flows(g):
        x,i=v
        if weights[x]>1:pred=cap[i]
        else:
            masses=[]
            for y in T[x]:
                K=T.copy();K.remove_edge(x,y)
                p=Q(sum(weights[w] for w in nx.node_connected_component(K,y)),n)
                assert current((y,0),v,0)==current((y,0),v,1)==p
                masses.append(p)
            pred=sum((p-mu)**2 for p in masses)
        assert gamma==pred;gap+=gamma
    assert singleton_gap(d,H)==(n,gap)
    print('singleton','d',d,'H',H,'n',n,'all targets',n,'gap/(n/d)',Q(d,n)*gap,flush=True)


def main():
    for d,H,s,full in [(3,1,1,True),(3,1,2,True),(5,1,1,True),(3,2,1,False)]:
        check(d,branch(H,s),'tree',full=full)
    for d,k,l,full in [(3,1,2,True),(4,1,2,True),(4,2,3,True),(5,2,3,True),(6,2,4,True),(4,4,12,False)]:
        check(d,necklace(k,l),'necklace',l,full)
    for d,H in [(3,1),(3,2),(3,3),(5,1)]:check_singleton(d,H)
    for d in (3,5,7,9):
        n,gap=singleton_gap(d,20);lim=singleton_limit(d)
        assert abs(Q(d,n)*gap-lim)<Q(1,1000)
        print('singleton limit','d',d,'H20 order',n,'limit',lim,'error < 1/1000',flush=True)
    print('All graph construction, exact voltage, target formula and split checks PASS.',flush=True)

if __name__=='__main__':main()
