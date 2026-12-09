from itertools import product
import random

def build(d, clauses, ks):
    L=2*d+1
    n=1+max(i for c in clauses for i,s in c)
    clauses=list(clauses)+[[(i,0),(i,1)] for i in range(n)]
    G=[]
    def vertex():
        G.append(set());return len(G)-1
    def edge(a,b):G[a].add(b);G[b].add(a)
    ports={}; cycles=[]
    for i in range(n):
        occ=[(j,k,s) for j,c in enumerate(clauses) for k,(v,s) in enumerate(c) if v==i]
        positions=[];x=-L
        for j,k,s in occ:
            x+=L;x+=(s-x)%L;positions.append(x)
        N=((x+L+2*L-1)//(2*L))*2*L
        cyc=[vertex() for _ in range(N)];cycles.append(cyc)
        for a,b in zip(cyc,cyc[1:]+cyc[:1]):edge(a,b)
        for (j,k,s),x in zip(occ,positions):ports[j,k]=(cyc[x],x)
    wires=[]
    for j,c in enumerate(clauses):
        end=vertex()
        for k,(i,s) in enumerate(c):
            m=ks(j,k);start,x=ports[j,k]
            wire=[start]+[vertex() for _ in range(d+m*L-1)]+[end]
            for a,b in zip(wire,wire[1:]):edge(a,b)
            wires.append((i,s,x,m,wire))
    expected=set()
    for phases in product((0,1),repeat=n):
        if any(sum(phases[i]==s for i,s in c)!=1 for c in clauses):continue
        D={v for i,cyc in enumerate(cycles) for x,v in enumerate(cyc) if x%L==phases[i]}
        for i,s,x,m,wire in wires:
            r=int(phases[i]!=s)
            D.update(wire[j*L-r] for j in range(1,m+1))
        expected.add(frozenset(D))
    return G,expected

def exact(G,d):
    n=len(G);balls=[];through=[[] for _ in G]
    for v in range(n):
        B={v};F={v}
        for _ in range(d):
            F=set().union(*(G[w] for w in F))-B;B|=F
        mask=sum(1<<w for w in B);balls.append(mask)
        for w in B:through[w].append(v)
    out=set()
    def visit(U,D):
        if not U:out.add(frozenset(D));return
        best=None;V=U
        while V:
            b=V&-V;V^=b;i=b.bit_length()-1
            candidates=[v for v in through[i] if balls[v]&U==balls[v]]
            if not candidates:return
            if best is None or len(candidates)<len(best):best=candidates
            if len(best)==1:break
        for v in best:visit(U^balls[v],D+[v])
    visit((1<<n)-1,[]);return out

if __name__=='__main__':
    rng=random.Random(381062)
    cases=[ [[(0,0),(1,0),(2,0)]], [[(0,0),(1,1)],[(0,1),(1,0)]], [[(0,0),(0,1),(1,0)],[(1,0),(1,0)]], [[(0,0),(1,0)],[(0,0),(1,1)]] ]
    count=0
    for d in (1,2,3,4):
        for F in cases:
            for _ in range(3):
                k={(j,t):rng.randint(1,3) for j,c in enumerate(F+ [[(i,0),(i,1)] for i in range(1+max(i for c in F for i,s in c))]) for t in range(len(c))}
                G,expected=build(d,F,lambda j,t:k[j,t]);actual=exact(G,d)
                assert actual==expected,(d,F,len(G),len(actual),len(expected))
                count+=1
    print(f'{count} complete exact-cover family comparisons passed')
