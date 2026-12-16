"""Literal tests for the one-arm green-cover / baseline parity theorem.

Python 3 + networkx. Deterministic seed; no network or data dependency.
The matching/graph construction is checked on actual expanded edges. Small
instances also compare matching feasibility to brute parity allocation.
"""
from collections import Counter, defaultdict
from itertools import product
from math import gcd
import random
import networkx as nx


def edge(u, v):
    return frozenset((u, v))


def prepare(H, A, B, C, lengths, F, E0):
    assert set(H) == A | B | C and not (A & B or A & C or B & C)
    assert all(H.degree(v) and lengths[v] >= 1 for v in H)
    assert all(not H.has_edge(u, v) for P in (A, B, C) for u, v in product(P, repeat=2))
    X = {x for x in A if set(H[x]) & B}
    Y = A-X
    Fdeg = Counter(v for e in F for v in e)
    assert all(len(e) == 2 and H.has_edge(*e) and e & C and e & (B | Y) for e in F)
    assert all(Fdeg[b] == 1 or (Fdeg[b] == 0 and (lengths[b] >= 2 or H.degree(b) == 1)) for b in B)
    assert all(Fdeg[y] <= 1 for y in Y)
    assert all(Fdeg[c] in (1, 2) for c in C)
    assert all(len(e) == 2 and H.has_edge(*e) and e & X and e & C for e in E0)
    base = Counter(v for e in E0 for v in e)
    Yfree = {y for y in Y if Fdeg[y] == 0}
    # t feasible iff some number of X-B red edges gives a positive core red degree,
    # coprime to d for direct arms.
    quotas, choices = {}, {}
    for x in X:
        bx, cx, dx = len(set(H[x]) & B), len(set(H[x]) & C), H.degree(x)
        opts = {t: s for t in range(cx+1) for s in range(bx+1)
                if t+s >= 1 and (lengths[x] >= 2 or gcd(t+s, dx) == 1)}
        assert base[x] in opts
        choices[x] = opts
        quotas[x] = max(k for k in range(cx+1)
                        if all(t in opts for t in range(max(0,base[x]-k), min(cx,base[x]+k)+1)))
    D0 = {c for c in C if Fdeg[c] == 1 and (set(H[c]) & X)
          and ((lengths[c] == 1 and H.degree(c)%2 == 0) or base[c]%2 == 1)}
    D1 = {c for c in C if Fdeg[c] == 2 and lengths[c] == 1 and H.degree(c)%2 == 0}
    D = D0 | D1
    eps = {c: (int(c in D1)-base[c])%2 for c in D}
    return X, Y, Yfree, Fdeg, base, quotas, choices, D, eps


def resource(H, Yfree, X, quotas, D, eps):
    forced = {('y',y) for y in Yfree if set(H[y]) <= D}
    dummies = {('d',c) for c in D if eps[c]}
    need = forced | dummies
    Q = nx.Graph()
    Q.add_nodes_from(sorted(need))
    Q.add_nodes_from(('y',y) for y in sorted(Yfree))
    Q.add_nodes_from(('x',x,j) for x in sorted(X) for j in range(quotas[x]))
    def join(u,v,c):
        Q.add_edge(u,v,center=c,weight=int(u in need)+int(v in need))
    for c in sorted(D):
        ys = [('y',y) for y in sorted(set(H[c]) & Yfree)]
        xs = [('x',x,j) for x in sorted(set(H[c]) & X) for j in range(quotas[x])]
        if eps[c]:
            ys.append(('d',c))
        for i,u in enumerate(ys):
            for v in ys[i+1:]: join(u,v,c)
            for v in xs: join(u,v,c)
    matching = nx.max_weight_matching(Q, weight='weight')
    covered = {v for e in matching for v in e}
    if not need <= covered: return None
    assignment, candidates = {}, defaultdict(list)
    for u,v in sorted(tuple(sorted(e)) for e in matching):
        c = Q[u][v]['center']
        for z in (u,v):
            if z[0] == 'y': assignment[z[1]] = c
            if z[0] == 'x': candidates[c].append(z[1])
    for y in Yfree:
        if y not in assignment:
            assignment[y] = min(set(H[y])-D)
    n = Counter(assignment.values())
    repair = {c: candidates[c][0] for c in D if n[c]%2 != eps[c]}
    assert all(t <= quotas[x] for x,t in Counter(repair.values()).items())
    return assignment, repair


def brute(H, Yfree, X, quotas, D, eps):
    ys=sorted(Yfree)
    for cs in product(*(sorted(H[y]) for y in ys)):
        n=Counter(cs)
        bad=[c for c in sorted(D) if n[c]%2 != eps[c]]
        for xs in product(*(sorted(set(H[c]) & X) for c in bad)):
            if all(t <= quotas[x] for x,t in Counter(xs).items()): return True
    return False


def construct(H, A, B, C, lengths, F, E0, brute_check=False):
    X,Y,Yfree,Fdeg,base,quotas,choices,D,eps=prepare(H,A,B,C,lengths,F,E0)
    alloc=resource(H,Yfree,X,quotas,D,eps)
    if brute_check: assert (alloc is not None)==brute(H,Yfree,X,quotas,D,eps)
    if alloc is None: return None
    assignment, repair=alloc
    red=set(E0)
    red.symmetric_difference_update(edge(x,c) for c,x in repair.items())
    red.update(edge(y,c) for y,c in assignment.items())
    for x in X:
        t=sum(edge(x,c) in red for c in set(H[x]) & C)
        s=choices[x][t]
        red.update(edge(x,b) for b in sorted(set(H[x]) & B)[:s])
    green=set(F)
    r=Counter(v for e in red for v in e)
    p={x:int(r[x]%2==0) for x in X}
    p.update({b:0 if Fdeg[b] else 2 for b in B})
    p.update({y:1 if Fdeg[y] else 2 for y in Y})
    switched=0
    for c in C:
        if Fdeg[c]==2:
            p[c]=r[c]%2
        elif set(H[c]) & X and r[c]%2:
            assert c not in D
            y=min(y for y,cc in assignment.items() if cc==c)
            e=edge(y,c); red.remove(e); green.add(e)
            p[y]=1; p[c]=0; switched+=1
        else:
            p[c]=2
    assert not red & green
    color={edge(u,v):1 if edge(u,v) in red else 2 if edge(u,v) in green else 0 for u,v in H.edges}
    core_counts={v:Counter(color[edge(v,w)] for w in H[v]) for v in H}
    G=nx.Graph(); G.add_nodes_from(H); G.add_edges_from(H.edges)
    for v in H:
        z=v; prev=[]
        for j in range(lengths[v]):
            if j==0: k=p[v]
            elif j==1:
                if v in X or (v in B and not Fdeg[v]) or (v in C and core_counts[v][2]==2): k=2
                else:
                    i=next(i for i in range(3) if core_counts[v][i]==1)
                    k=(i+1)%3
            else: k=(prev[-2]+1)%3
            w=(v,j); G.add_edge(z,w); color[edge(z,w)]=k; z=w; prev.append(k)
    counts={v:Counter(color[edge(v,w)] for w in G[v]) for v in G}
    for x in X: assert counts[x][1]%2==1 and counts[x][2]==0
    for y in Y: assert counts[y][1]==counts[y][2]==1
    for b in B: assert counts[b][2]==1
    for c in C:
        assert counts[c][2]==2 and (not (set(H[c])&X) or counts[c][1]%2==0)
    for u,v in G.edges:
        delta=[counts[u][i]-counts[v][i] for i in range(3)]
        assert gcd(*delta)==1, (u,v,delta,H.edges,F,E0,lengths)
    return (len(G.edges), switched, len(repair), len({c for c in D if eps[c]}),
            len({y for y in Y if Fdeg[y]}), len({b for b in B if not Fdeg[b]}))


def random_case(rng, small=False):
    # Generate a specified green cover, not merely a matching; include reserved Y,
    # unmarked B, arbitrary extra core edges, and feasible nonzero baselines.
    nb=rng.randint(1,4 if small else 9); nc=rng.randint(1,4 if small else 8)
    nx_=rng.randint(0,3 if small else 9); ny=rng.randint(max(0,nc-nb),max(0,nc-nb)+(3 if small else 10))
    B=set(range(nb)); C=set(range(nb,nb+nc)); X=set(range(nb+nc,nb+nc+nx_)); Y=set(range(nb+nc+nx_,nb+nc+nx_+ny)); A=X|Y
    H=nx.Graph(); H.add_nodes_from(A|B|C)
    pool=sorted(B|Y); rng.shuffle(pool); cs=sorted(C); rng.shuffle(cs)
    F={edge(pool[i],c) for i,c in enumerate(cs)}
    for v,c in zip(pool[nc:],cs):
        if rng.random()<.65: F.add(edge(v,c))
    H.add_edges_from(tuple(e) for e in F)
    for U,V in ((B,C),(X,B),(X,C),(Y,C)):
        p=rng.uniform(.1,.8)
        for u,v in product(sorted(U),sorted(V)):
            if rng.random()<p: H.add_edge(u,v)
    for x in X:
        if not (set(H[x])&B): H.add_edge(x,rng.choice(sorted(B)))
    for y in Y|B:
        if H.degree(y)==0: H.add_edge(y,rng.choice(sorted(C)))
    lengths={v:1 if rng.random()<.72 else rng.randint(2,4) for v in H}
    Fdeg=Counter(v for e in F for v in e)
    for b in B:
        if not Fdeg[b] and H.degree(b)>1: lengths[b]=rng.randint(2,4)
    E0=set()
    for x in X:
        bc=sorted(set(H[x])&C); b=len(set(H[x])&B); d=H.degree(x)
        ts=[t for t in range(len(bc)+1) if any(t+s>=1 and (lengths[x]>=2 or gcd(t+s,d)==1) for s in range(b+1))]
        t=rng.choice(ts) if rng.random()<.6 else 0
        E0.update(edge(x,c) for c in rng.sample(bc,t))
    return H,A,B,C,lengths,F,E0


def witnesses():
    # All-direct 2:1 imbalance; outside both older A62 factor/star criteria.
    B=set(range(4)); C={4,5}; x=6; U=set(range(7,12)); V={12,13,14}; A={x}|U|V
    H=nx.Graph(); H.add_edges_from(product(B,C)); H.add_edges_from((x,z) for z in B|C)
    H.add_edges_from(product(U,B)); H.add_edges_from(product(V,C))
    F={edge(b,4+b//2) for b in B}
    assert construct(H,A,B,C,dict.fromkeys(H,1),F,set(),True)
    # Unique proper coloring, distinct class sizes, Hall-deficient sets in A and B.
    A={0,1,2,3}; B={4,5,6,7,8}; C={9,10,11}; a=0; b=4
    H=nx.Graph(); H.add_edge(a,b)
    H.add_edges_from((z,c) for z in (a,b) for c in C)
    H.add_edges_from((u,z) for u in A-{a} for z in (b,11))
    H.add_edges_from((v,z) for v in B-{b} for z in (a,9,10))
    F={edge(4,11),edge(5,9),edge(6,9),edge(7,10),edge(8,10)}
    assert construct(H,A,B,C,dict.fromkeys(H,1),F,set(),True)
    # Three centers, one B: reserve distinct pure Y green edges.
    B={0}; C={1,2,3}; x=4; Y={5,6,7}; A={x}|Y
    H=nx.Graph(); H.add_edges_from((0,c) for c in C); H.add_edges_from((x,z) for z in B|C)
    H.add_edges_from((y,c) for y,c in zip(sorted(Y),sorted(C)))
    F={edge(0,1),edge(6,2),edge(7,3)}
    assert construct(H,A,B,C,dict.fromkeys(H,1),F,set(),True)
    # Empty baseline fails every possible green cover in this fixed coloring.
    # Full baseline works, because all five red degrees at the centers are odd.
    B=set(range(10)); C=set(range(10,15)); x=15; A={x}
    H=nx.Graph(); F=set()
    for i,c in enumerate(sorted(C)):
        pair={2*i,2*i+1}; F.update(edge(b,c) for b in pair)
        for b in pair|{2*((i-1)%5),2*((i-1)%5)+1,2*((i+1)%5)}: H.add_edge(b,c)
        H.add_edge(x,c)
    H.add_edge(x,0)
    lengths=dict.fromkeys(H,1)
    assert all(H.degree(b)>=2 for b in B) and all(H.degree(c)==6 for c in C) and H.degree(x)==6
    assert construct(H,A,B,C,lengths,F,set(),True) is None
    assert construct(H,A,B,C,lengths,F,{edge(x,c) for c in C},True)


def main():
    rng=random.Random(62120708); total=Counter(); count=0; brute_count=0; fails=0
    for i in range(6000):
        case=random_case(rng,small=i<900)
        q=construct(*case,brute_check=i<900)
        brute_count+=i<900
        if q is None: fails+=1; continue
        count+=1
        total.update(dict(zip(('edges','switched','repairs','dummy_centers','reserved_Y','unmarked_B'),q)))
    witnesses()
    print('PASS',count,'literal constructions;',fails,'resource rejections;',brute_count,'brute comparisons;',dict(total),'; four witnesses')

if __name__=='__main__': main()
