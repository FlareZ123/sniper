"""Exact rational certificates for the mixed-link cycle pole family.
Run: python MixedCycle8.py. No external dependencies.
"""
from fractions import Fraction as F
from math import gcd, lcm


def affine_fix(maps):
    a,b=F(1),F(0)
    for c,d in maps:
        a,b=c*a,c*b+d
    assert abs(a)<1
    return b/(1-a)


def cycle(s):
    assert s>=6 and s%6==0
    links='LDL'+'D'*(s-1)
    maps={'D':(F(-1,2),F(1)), 'L':(F(-1),F(3,2))}
    x=[affine_fix([maps[c] for c in links[::-1]])]
    for c in links[:-1]:
        a,b=maps[c];x.append((x[-1]-b)/a)
    assert all(F(1,2)<=z<=1 for z in x)
    assert all(x[i]==maps[c][0]*x[(i+1)%len(x)]+maps[c][1] for i,c in enumerate(links))
    cs={'D':1,'L':2}
    ps=[affine_fix([(F(-cs[c],2),F(1,2)) for c in links])]
    for c in links[:-1]: ps.append((1-cs[c]*ps[-1])/2)
    assert all(0<=p<=F(1,2) for p in ps)
    assert all(2*ps[i]+cs[links[i-1]]*ps[i-1]==1 for i in range(len(x)))
    t=len(x); Q=2**s-1
    val=F(2*t,3)+F(2**(s-2),Q)
    assert sum(x)==val and val.denominator==Q
    return x,ps,links,val


def gadget(i):
    o=7*i; h=[o+j for j in range(3)];u=[o+3+j for j in range(3)];a=o+6
    match=list(zip(h,u))
    extras=[(u[0],u[1]),(u[0],u[2]),(u[1],u[2]),(a,h[0]),(a,h[1])]
    return h,u,a,match,extras


def build(x,links,cyclic,ys=None):
    edges=[]; weights=[]
    if ys is None:ys=x
    assert len(ys)==len(x)
    for i,z in enumerate(x):
        h,u,a,match,extra=gadget(i)
        edges.extend(match+extra);weights.extend([F(1)]*3+[z,z,ys[i]]+[2*z-1])
    for i,c in enumerate(links):
        j=(i+1)%len(x)
        assert cyclic or j!=0
        edges.append((7*i+6,7*j+(3 if c=='D' else 6)))
        assert weights[edges[-1][0]]+weights[edges[-1][1]]==1
    return edges,weights


def kruskal(n,edges,weights):
    par=list(range(n)); count=0; total=F(0)
    def root(i):
        while par[i]!=i:
            par[i]=par[par[i]];i=par[i]
        return i
    for u,v in sorted(edges,key=lambda e:weights[e[0]]+weights[e[1]],reverse=True):
        a,b=root(u),root(v)
        if a!=b: par[a]=b;total+=weights[u]+weights[v];count+=1
    return count,total


def check_graph(x,edges,b):
    n=len(b)
    assert len({tuple(sorted(e)) for e in edges})==len(edges)
    assert all(0<=u<n and 0<=v<n and u!=v for u,v in edges)
    assert kruskal(n,edges,b)[0]==n-1
    count,M=kruskal(n+1,edges+[(i,n) for i in range(n)],b+[F(0)])
    assert count==n
    assert M==sum(4+7*z+2*b[7*i+5] for i,z in enumerate(x))
    assert 2*sum(b)-M==sum(x)


def check_certificate(x,ps,links,cyclic=True):
    t=len(x)
    if cyclic: assert ps[0]+ps[1]<=1 # disjoint selection prevents whole cycle
    for i in range(t):
        prev=links[i-1] if i or cyclic else ''
        U=ps[i-1] if prev=='D' else F(0)
        V=(ps[i] if i<t-1 or cyclic else 0)+(ps[i-1] if prev=='L' else 0)
        if i<t-1 or cyclic: assert U+2*V==1
        else: assert U+2*V<1 and x[i]==1
        h,u,a,match,extra=gadget(0)
        A,B,C,D=([(a,h[0]),(a,h[1]),(u[1],u[2])],
                 [(a,h[0]),(a,h[1]),(u[0],u[2])],
                 [(a,h[0]),(u[0],u[1]),(u[0],u[2])],
                 [(a,h[1]),(u[0],u[1]),(u[1],u[2])])
        probs=[U+(1-U)/4]+[(1-U)/4]*3
        assert sum(probs)==1 and min(probs)>=0
        degrees=[F(0)]*7
        for p,T in zip(probs,[A,B,C,D]):
            T=match+T
            assert len(T)==6 and set(T)<=set(match+extra)
            assert kruskal(7,T,[F(0)]*7)[0]==6
            for u,v in T: degrees[u]+=p;degrees[v]+=p
        degrees[3]+=U; degrees[6]+=V
        assert all(degrees[j]==2 for j in [3,4,5])
        if i<t-1 or cyclic: assert degrees[6]==2
        else: assert degrees[6]<2
        assert degrees[0]<=2 and degrees[1]<=2 and degrees[2]==1


def chain(a):
    # a+1 gadgets; the A20 D-path witness, with terminal x=1.
    x=[F(1)]
    for _ in range(a):x.append(1-x[-1]/2)
    x.reverse(); val=sum(x)
    assert val.denominator==2**a
    return x,val


def score(edges,b):
    n=len(b)
    count,M=kruskal(n+1,edges+[(i,n) for i in range(n)],b+[F(0)])
    assert count==n
    return 2*sum(b)-M


def pinned(x,links,cyclic,r):
    # Pin free u2 weights to 1-x by cyclic inter-copy edges (r>=2).
    assert r>=2
    e,b=build(x,links,cyclic,[1-z for z in x]);n=len(b)
    E=[(u+j*n,v+j*n) for j in range(r) for u,v in e]
    for j in range(r):
        for i in range(len(x)):
            E.append((j*n+7*i+5,((j+1)%r)*n+7*i+3))
    B=b*r
    check_graph(x*r,E,B)
    assert score(E,B)==r*sum(x)
    for i,z in enumerate(x):
        if z>F(1,2):
            c=B.copy();c[7*i+5]=z
            assert score(E,c)<r*sum(x)
    return E,B


def attach_paths(E,b,r):
    # Attach r paths P3 to a fixed low vertex a of the paired graph.
    anchor=next(i for i in range(6,len(b),7) if b[i]<=F(1,2))
    base=score(E,b);n=len(b);E=E.copy();B=b.copy()
    for i in range(r):
        o=n+3*i
        E.extend([(o,o+1),(o+1,o+2),(anchor,o+1)])
        B.extend([F(1),(1-b[anchor])/2,F(1)])
    assert score(E,B)==base+r
    if r and b[anchor]>0:
        C=B.copy();C[n+1]=1
        assert score(E,C)<base+r
    return E,B


def bridge(E,b,Fedges,c):
    n=len(b)
    a=next(i for i in range(6,n,7) if b[i]<=F(1,2))
    j=next(i for i in range(6,len(c),7) if c[i]<=F(1,2))
    return E+[(u+n,v+n) for u,v in Fedges]+[(a,n+j)],b+c


def odd_cycle_s(d):
    assert d>1 and d%2==1
    # Find a multiple of 6 with 2^s=1 mod d.
    s=6
    while pow(2,s,d)!=1:s+=6
    return s


def realization(p,d,paired_blocks=False):
    # Returns cycle and chain copy counts, not a huge graph.
    a=0;do=d
    while do%2==0: do//=2;a+=1
    two=2**a; val=F(0)
    rc=rs=0;s=0
    if do>1:
        s=odd_cycle_s(do);Q=2**s-1;t=s+2
        beta=F(2*t,3)+F(2**(s-2),Q)
        if paired_blocks: beta*=2
        assert beta.denominator==Q and Q%do==0
        po=p*pow(two,-1,do)%do
        rc=po*(Q//do)*pow(beta.numerator,-1,Q)%Q
        val+=rc*beta
    if two>1:
        _,beta=chain(a+1 if paired_blocks else a)
        if paired_blocks: beta*=2
        assert beta.denominator==two
        p2=p*pow(do,-1,two)%two
        rs=p2*pow(beta.numerator,-1,two)%two
        val+=rs*beta
    assert (val-F(p,d)).denominator==1
    return s,rc,a,rs


def prescribed_base(d):
    # Unique-maximizer base, beta=A/Q in lowest terms, witness denom Q.
    a=0;do=d
    while do%2==0:do//=2;a+=1
    a=max(a,1)
    x,bb=chain(a);beta=3*bb;Q=2**a
    assert beta.denominator==Q
    if do>1:
        s=odd_cycle_s(do);q=2**s-1
        beta+=2*(F(2*(s+2),3)+F(2**(s-2),q));Q*=q
    assert beta.denominator==Q and Q%d==0
    return beta,Q


def check_prescription(p,d):
    beta,Q=prescribed_base(d);A=beta.numerator
    target=p*(Q//d)
    il=pow(A,-1,Q)
    rloc=Q+target*il%Q
    rglob=Q+(target-1)*il%Q
    assert (rloc*beta-F(p,d)).denominator==1
    assert (rglob*beta+F(1,Q)-F(p,d)).denominator==1


def main():
    cases=0;paired_cases=0
    for s in range(6,121,6):
        x,ps,links,val=cycle(s)
        e,b=build(x,links,True);check_graph(x,e,b);check_certificate(x,ps,links)
        assert lcm(*(v.denominator for v in b))==2*val.denominator
        for ys in ([1-z for z in x],[F(1,2)]*len(x)):
            E,B=build(x,links,True,ys);check_graph(x,E,B)
        E,B=pinned(x,links,True,2);attach_paths(E,B,3);paired_cases+=1
        for a in range(1,8):
            y,w=chain(a);f,c=build(y,'D'*a,False)
            check_graph(y,f,c);ef,bc=bridge(e,b,f,c);check_graph(x+y,ef,bc)
            assert sum(x+y).denominator==val.denominator*2**a
            cases+=1
    for a in range(1,15):
        y,w=chain(a)
        ps=[];p=F(0)
        for i in range(a):p=(1-p)/2;ps.append(p)
        ps.append(F(0))
        check_certificate(y,ps,'D'*a,False)
        E,B=pinned(y,'D'*a,False,3);attach_paths(E,B,4);paired_cases+=1
    count=0
    for d in range(1,101):
        for p in range(d):
            realization(p,d);realization(p,d,True);check_prescription(p,d);count+=3
    print(f'PASS: 20 mixed cycles, {cases} actual connected bridge constructions, {count} rational fractional-part arithmetic checks, {paired_cases} pinned/path tests')
    x,ps,links,v=cycle(6)
    print('first cycle:',links,'beta',v,'pole',9*len(x)+v)

if __name__=='__main__':main()
