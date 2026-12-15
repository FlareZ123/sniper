#!/usr/bin/env python3
"""Exact compact and bipartite witnesses, plus cycle/broom coefficient checks.
Finite checks support, but do not replace, the universal proofs in the manuscript.
"""
from itertools import combinations, permutations, product
from math import comb, prod

P = 1000003

def parity(p):
    return sum(a>b for i,a in enumerate(p) for b in p[i+1:])%2

def det(A):
    return sum((-1)**parity(p)*prod(A[i][p[i]] for i in range(len(A))) for p in permutations(range(len(A))))%P

def path(m):
    return m+1, [(i,i+1) for i in range(m)]

def cycle(m):
    return m, [(i,(i+1)%m) for i in range(m)]

def broom(m):
    t=m-3
    return m+1, [(i,i+1) for i in range(t)]+[(t,t+j) for j in (1,2,3)]

def decoration_sets(m,forward):
    if forward:
        return [path(i) for i in range(m)]+[cycle(m)]
    return [path(i) for i in range(m-2)]+[path(m-1),cycle(m),broom(m)]

def rooted(g,w,b):
    n,E=g;q=len(w)
    return [sum(prod(w[j] for j in C)*prod(b[a[u]] if a[u]==a[v] else 1 for u,v in E)
                for C in product(range(q),repeat=n-1) for a in [(i,)+C])%P for i in range(q)]

def cycle_classes5():
    C=[[],[]]
    for p in permutations(range(1,5)):
        p=(0,)+p
        if p[1]>p[-1]:continue
        C[parity(p)].append(tuple(sorted(tuple(sorted((p[i],p[(i+1)%5]))) for i in range(5))))
    assert len(C[0])==len(C[1])==6
    return C

def small4(s):
    I=set(range(4));D=list(combinations(range(4),2));E=[]
    Pid={d:4+i for i,d in enumerate(D)};Tid={d:10+i for i,d in enumerate(D)}
    for d in D:
        E.extend((i,Pid[d]) for i in d);E.extend((i,Tid[d]) for i in d)
        e=tuple(sorted(I-set(d)))
        if d<e:E.append((Pid[d],Pid[e]))
        for e in D:
            a,b=set(d),set(e)
            if len(a&b)!=1:continue
            p=tuple(next(iter(t)) for t in (a&b,a-b,b-a,I-(a|b)))
            if parity(p)==s:E.append((Pid[d],Tid[e]))
    def act(pi):
        md=lambda d:tuple(sorted(pi[i] for i in d))
        return dict(list(enumerate(pi))+[(Pid[d],Pid[md(d)]) for d in D]+[(Tid[d],Tid[md(d)]) for d in D])
    return 16,E,act

def shared5(s):
    D=list(combinations(range(5),2));C=cycle_classes5();E=[];Pid={d:5+i for i,d in enumerate(D)}
    for d in D:
        E.extend((i,Pid[d]) for i in d)
        E.extend((Pid[d],15+j) for j,cy in enumerate(C[s]) if d in cy)
    def act(pi):
        md=lambda d:tuple(sorted(pi[i] for i in d))
        mc=lambda cy:tuple(sorted(md(d) for d in cy))
        t=s^parity(pi)
        return dict(list(enumerate(pi))+[(Pid[d],Pid[md(d)]) for d in D]+[(15+j,15+C[t].index(mc(cy))) for j,cy in enumerate(C[s])])
    return 21,E,act

def graph_attach(base,decs):
    n,E,_=base;E=list(E)
    for i,(k,F) in enumerate(decs):
        a=(i,)+tuple(range(n,n+k-1));n+=k-1
        E.extend((a[u],a[v]) for u,v in F)
    return n,E

def components(n,E,roots):
    free=set(range(n))-set(roots)
    while free:
        C={min(free)}
        while True:
            new=C|{v for u,v in E if u in C and v in free}|{u for u,v in E if v in C and u in free}
            if C==new:break
            C=new
        free-=C;yield C

def check_graph(n,E,bip):
    es={tuple(sorted(e)) for e in E}
    assert len(E)==len(es) and all(u!=v and 0<=u<n and 0<=v<n for u,v in E)
    assert len(list(components(n,E,())))==1
    if bip:
        col={0:0};stack=[0]
        while stack:
            u=stack.pop()
            for a,b in E:
                if a==u or b==u:
                    v=b if a==u else a
                    if v in col:assert col[v]!=col[u]
                    else:col[v]=1-col[u];stack.append(v)
        assert len(col)==n

def check_parity(base,k):
    for s in (0,1):
        n,E,act=base(s)
        for pi in permutations(range(k)):
            a=act(pi);F=base(s^parity(pi))[1]
            assert {tuple(sorted((a[u],a[v]))) for u,v in E}=={tuple(sorted(e)) for e in F}

def hub4(s,w,b):
    n,E,_=small4(s);q=len(w);out=1
    for C in components(n,E,range(4)):
        C=tuple(sorted(C));F=[e for e in E if any(v in C for v in e)]
        total=0
        for a in product(range(q),repeat=len(C)):
            c=dict(enumerate(range(4)));c.update(zip(C,a))
            total+=prod(w[i] for i in a)*prod(b[c[u]] if c[u]==c[v] else 1 for u,v in F)
        out=out*(total%P)%P
    return out

def hub5(s,w,b):
    n,E,_=shared5(s);q=len(w);tabs=[];inc=[]
    for u in range(5,15):
        adj=[y if x==u else x for x,y in E if x==u or y==u]
        roots=tuple(v for v in adj if v<5);loc=tuple(v-15 for v in adj if v>=15)
        assert len(roots)==2 and len(loc)==3
        inc.append(loc);tab={}
        for a in product(range(q),repeat=3):
            c=roots+a;tab[a]=sum(w[i]*pow(b[i],c.count(i),P) for i in range(q))%P
        tabs.append(tab)
    ans=0
    for a in product(range(q),repeat=6):
        v=prod(w[i] for i in a)%P
        for loc,tab in zip(inc,tabs):v=v*tab[tuple(a[i] for i in loc)]%P
        ans=(ans+v)%P
    return ans

def small_witness(m,forward):
    k=m+1;base=small4 if m==3 else shared5;hub=hub4 if m==3 else hub5
    dec=decoration_sets(m,forward)
    counts=[]
    for s in (0,1):
        n,E=graph_attach(base(s),dec);check_graph(n,E,m==4);counts.append((n,len(E)))
    assert counts[0]==counts[1]
    if forward:
        b=tuple(range(2,k+2));w=tuple(x*pow(x-1,-1,P)%P for x in b)
    else:
        w=tuple(range(1,k+1));b=(2,)*k
    F=list(zip(*(rooted(g,w,b) for g in dec)));D=det(F)
    H=[hub(s,w,b) for s in (0,1)]
    diff=prod(w)*D*(H[0]-H[1])%P
    expected={(3,True):((21,45),12,[763870,328912],97402),
              (3,False):((23,47),240,[559737,583471],292571),
              (4,True):((30,60),288,[853071,162813],762248),
              (4,False):((32,62),8640,[401848,779476],464172)}
    assert (counts[0],D,H,diff)==expected[m,forward] and diff
    if forward:
        wb=tuple(range(1,k+1));bb=(2,)*k
    else:
        bb=tuple(range(2,k+2));wb=tuple(x*pow(x-1,-1,P)%P for x in bb)
    assert det(list(zip(*(rooted(g,wb,bb) for g in dec))))==0
    print('m',m,'forward' if forward else 'reverse','n,m',counts[0],'det',D,'H',H,'diff',diff)

def coefficients(g,x,b,loopy):
    # FK expansion, global component moment x_j; root component gives c^(v-1)*(b-1)^r.
    n,E=g;out=[0]*(len(E)+1)
    for mask in range(1<<len(E)):
        par=list(range(n));used=[]
        def find(v):
            while par[v]!=v:v=par[v]
            return v
        for j,(u,v) in enumerate(E):
            if mask>>j&1:
                par[find(u)]=find(v);used.append(u)
        groups={}
        for v in range(n):groups.setdefault(find(v),[0,0])[0]+=1
        for u in used:groups[find(u)][1]+=1
        root=find(0);factor=1
        for r,(v,e) in groups.items():
            if r==root:continue
            t=e-v+1
            if loopy:factor=factor*sum((-1)**(t-j)*comb(t,j)*x[v-1+j] for j in range(t+1))%P
            else:factor=factor*pow(b-1,t,P)*x[v-1]%P
        v,e=groups[root];t=e-v+1
        if loopy:
            for j in range(t+1):out[v-1+j]=(out[v-1+j]+factor*(-1)**(t-j)*comb(t,j))%P
        else:out[v-1]=(out[v-1]+factor*pow(b-1,t,P))%P
    return out

def test_general_coeffs():
    for m in range(3,11):
        x=tuple((j*j*17+2*j+11)%P for j in range(m+1));S=x[0];b=7
        for l in range(m):
            F=coefficients(path(l),x,b,True);assert F[l]==1
            if l:assert F[l-1]==S
        C=coefficients(cycle(m),x,b,True);T=coefficients(broom(m),x,b,True);Q=coefficients(path(m-1),x,b,True)
        assert C[m-2:]==[(m-1)*S%P,m-1,1]
        assert T[m-2:]==[3*S*S%P,3*S%P,1]
        assert (C[m-2]-T[m-2]-(m-1-3*S)*Q[m-2])%P==0
        assert (C[m-1]-T[m-1]-(m-1-3*S)*Q[m-1])%P==0
        U=coefficients(cycle(m),x,b,False);R=coefficients(path(m-1),x,b,False)
        assert U[m-2:]==[(m-1)*S%P,(m+b-1)%P,0]
        assert (U[m-2]-(m+b-1)*R[m-2])%P==(-b*S)%P
    print('PASS: cycle/broom/path coefficient certificates m=3..10')

def main():
    check_parity(small4,4);check_parity(shared5,5)
    for m in (3,4):
        for forward in (True,False):small_witness(m,forward)
    test_general_coeffs()
    print('PASS: four compact graph witnesses and general rooted identities')

if __name__=='__main__':main()
