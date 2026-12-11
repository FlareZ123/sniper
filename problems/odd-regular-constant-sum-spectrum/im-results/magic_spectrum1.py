"""Exact standard-library verification of the graph and labeling certificates."""
from itertools import combinations


def edge(u,v):
    assert u != v
    return (min(u,v),max(u,v))


def lobe(n,d,base):
    """Complete lobe minus a subgraph of its step-two cycle."""
    v=list(range(base,base+n))
    cyc=[v[2*j%n] for j in range(n)]
    missing={edge(cyc[j],cyc[(j+1)%n]) for j in range(n)}
    missing-={edge(cyc[2*j+1],cyc[2*j+2]) for j in range((n-d)//2)}
    p=[u for u in v if degree(missing,u)==2]
    assert len(p)==d and p[0]==base
    return set(combinations(v,2))-missing,p


def degree(es,u):
    return sum(u in e for e in es)


def cycle_factor(n,base,triple=False):
    v=list(range(base,base+n));q=(n-1)//2
    h={edge(v[j],v[(j+1)%n]) for j in range(n)}
    if triple:
        assert n==7
        h|={edge(v[1],v[4]),edge(v[2],v[6])}
    else:
        h|={edge(v[j],v[j+q]) for j in range(1,q+1)}
    return h


def single_separator(r,all_group=False):
    n=r+2
    ds=(r-6,3,3) if all_group else (r-2,1,1)
    G=set();H=set()
    for i,d in enumerate(ds):
        base=1+i*n
        g,p=lobe(n,d,base)
        G|=g|{edge(0,u) for u in p}
        H|=cycle_factor(n,base)|{edge(0,p[0])}
    return 3*n+1,G,H,1,n


def small_all_group(r):
    assert r in (5,7)
    s=3 if r==5 else 2;n=r+2
    G=set();H=set()
    if r==7:G.add((0,1));H.add((0,1))
    for i in range(s+2):
        base=s+i*n;g,p=lobe(n,3,base)
        G|=g
        if r==5:
            if i<2:
                ext={edge(j,u) for j,u in enumerate(p)}
                G|=ext;H|=ext|cycle_factor(n,base,True)
            else:
                G|={edge((i-2+j)%3,u) for j,u in enumerate(p)}
                H|={edge(i-2,p[0])}|cycle_factor(n,base)
        else:
            G|={edge(i//2,p[0]),edge(0,p[1]),edge(1,p[2])}
            H|={edge(i//2,p[0])}|cycle_factor(n,base)
    return s+(s+2)*n,G,H,s,n


def connected(vs,es):
    if not vs:return True
    adj={u:[] for u in vs}
    for u,v in es:
        if u in adj and v in adj:adj[u].append(v);adj[v].append(u)
    todo=[next(iter(vs))];seen=set(todo)
    while todo:
        for v in adj[todo.pop()]:
            if v not in seen:seen.add(v);todo.append(v)
    return seen==set(vs)


def check(r,instance,require_F=False):
    N,G,H,s,n=instance
    assert N==s+(s+2)*n and n%2==1
    assert all(0<=u<v<N for u,v in G|H)
    assert H<=G and connected(range(N),G)
    assert all(degree(G,u)==r and degree(H,u)==3 for u in range(N))
    assert all(degree(G-H,u)==r-3 for u in range(N))
    # Tutte obstruction: s+2 odd lobes, no inter-lobe edges after deleting s vertices.
    assert all(u<s or v<s or (u-s)//n==(v-s)//n for u,v in G)
    for i in range(s+2):
        assert connected(range(s+i*n,s+(i+1)*n),G)
    if require_F:assert connected(range(N),G-H)
    return N,G,H


NEG22={(0,15),(1,5),(2,7),(3,7),(4,7),(6,7),(8,9),(9,10),(9,12),
       (9,13),(11,14),(15,16),(15,18),(15,19),(16,17),(16,20),(16,21)}
NEG38={(0,34),(1,24),(2,8),(3,4),(5,9),(6,7),(10,14),(11,14),(12,14),
       (13,16),(14,15),(17,18),(18,21),(18,22),(18,23),(19,20),(25,28),
       (26,29),(27,30),(31,35),(32,37),(33,36)}
COL38='11132223213321321132123333122131312113212131132321121331223331223123122133221133231332132131231'


def check_z3(N,G,neg):
    assert neg<=G
    assert all(degree(neg,u) in (1,4) and (5-2*degree(neg,u))%3==0 for u in range(N))


def check_z22(N,G,col):
    assert len(col)==len(G) and set(col)==set('123')
    colors={c:{e for e,l in zip(sorted(G),col) if l==c} for c in '123'}
    assert all(degree(colors[c],u)%2==1 for u in range(N) for c in '123')


def scalar(k,x):
    a=1 if x%2 or k%2 else 2
    q=2 if x%2 else 3
    y=x+q*k-3*a
    assert y%2==0
    y//=2
    b=1 if y<=k else k-1;c=y-b
    assert all(0<v<k for v in (a,b,c)) and (3*a+2*b+2*c)%k==x


def main():
    N,G,H=check(5,single_separator(5));check_z3(N,G,NEG22)
    N,G,H=check(5,small_all_group(5));check_z3(N,G,NEG38);check_z22(N,G,COL38)
    N,G,H=check(7,small_all_group(7),True)
    # Redundant finite diagnostics; the theorem uses the unbounded proof.
    graphs=0
    for r in range(5,60,2):
        check(r,single_separator(r));graphs+=1
        if r>=9:check(r,single_separator(r,True),True);graphs+=1
    reps=0
    for k in range(3,301):
        for x in range(k):scalar(k,x);reps+=1
    print('PASS:',graphs,'uniform graphs; three exceptional graph certificates; ',reps,'scalar representations; Z3 and Z2^2 label checks.')

if __name__=='__main__':main()
