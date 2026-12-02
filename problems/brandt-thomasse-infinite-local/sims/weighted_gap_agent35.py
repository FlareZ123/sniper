from itertools import product, combinations
from random import Random
from math import inf

# state encoding None = empty, (first, length-code) otherwise.
def state(word):
    if not word: return None
    a=word[0]; h=1; last=a
    for x in word[1:]:
        if x==last: continue
        if x!=(last+1)%3: return False
        last=x; h+=1
    return a, h if h<=2 else 3+(h%3)

def seq_stats(items, pattern):
    # items (colour, positive cost, multiplicity), min cost and number of vertex choices.
    v=[(0,1)]+[(inf,0)]*len(pattern)
    for c,w,m in items:
        for j in range(len(pattern),0,-1):
            if c==pattern[j-1] and v[j-1][1]:
                b,n=v[j-1]; b+=w; n*=m
                if b<v[j][0]: v[j]=(b,n)
                elif b==v[j][0]: v[j]=(b,v[j][1]+n)
    return v[-1]

def combine(xs):
    cost=0;count=1
    for c,n in xs:cost+=c;count*=n
    return cost,count

def minsum(xs):
    best=inf;n=0
    for c,m in xs:
        if c<best:best=c;n=m
        elif c==best:n+=m
    return best,n

def formula(items, mandatory, a, code):
    if a is None:return (0,1) if not mandatory else (inf,0)
    if not mandatory:return seq_stats(items,[(a+j)%3 for j in range(code)])
    L=sorted(mandatory); colors=[items[j][0] for j in L]
    beta=(a+code-1)%3
    p=(colors[0]-a)%3;s=(beta-colors[-1])%3
    ds=[(j-i)%3 for i,j in zip(colors,colors[1:])]
    H=1+p+s+sum(ds)
    gaps=[items[:L[0]]]+[items[i+1:j] for i,j in zip(L,L[1:])]+[items[L[-1]+1:]]
    def pats(extra):
        ans=[[(a+j)%3 for j in range(p+3*(extra==0))]]
        ans += [[(c+j)%3 for j in range(1,d+3*(extra==i))] for i,(c,d) in enumerate(zip(colors,ds),1)]
        ans += [[(colors[-1]+j)%3 for j in range(1,s+3*(extra==len(gaps)-1)+1)]]
        return ans
    if code<=2 and H!=code:return inf,0
    base=[seq_stats(g,z) for g,z in zip(gaps,pats(-1))]
    if any(n==0 for c,n in base):return inf,0
    if code<=2 or H>=3:return combine(base)
    # Calculate all expanded-region costs and counts in linear arithmetic time.
    cost,count=combine(base)
    options=[]
    for i,g in enumerate(gaps):
        if i==0:pat=[(a+j)%3 for j in range(p+3)]
        elif i==len(gaps)-1:pat=[(colors[-1]+j)%3 for j in range(1,s+4)]
        else:pat=[(colors[i-1]+j)%3 for j in range(1,ds[i-1]+3)]
        c,n=seq_stats(g,pat)
        if n:options.append((cost-base[i][0]+c,(count//base[i][1])*n))
    return minsum(options)

def brute(items, mandatory):
    possible=[i for i in range(len(items)) if i not in mandatory]
    d={}
    for bits in range(1<<len(possible)):
        sel=[i for b,i in enumerate(possible) if bits>>b&1];chosen=sorted(set(sel)|mandatory)
        st=state([items[i][0] for i in chosen])
        if st is False:continue
        cost=sum(items[i][1] for i in sel);count=1
        for i in sel:count*=items[i][2]
        if st not in d or cost<d[st][0]:d[st]=cost,count
        elif cost==d[st][0]:d[st]=cost,d[st][1]+count
    return d

def test():
    rng=Random(73535); cases=0
    for n in range(13):
        for trial in range(150):
            items=[(rng.randrange(3),rng.randrange(1,7),rng.randrange(1,5)) for _ in range(n)]
            mandatory={j for j in range(n) if rng.random()<.30}; d=brute(items,mandatory)
            for st in [None]+list(product(range(3),range(1,6))):
                a,c=st if st else (None,None)
                f=formula(items,mandatory,a,c); b=d.get(st,(inf,0))
                assert f==b,(items,mandatory,st,f,b)
                cases+=1
    print('PASS',cases,'weighted state min/count comparisons, 1950 random ordered words')

def graph(word,mask):
    import networkx as nx
    n=len(word);g=nx.Graph();g.add_nodes_from(range(n))
    for i,c in enumerate(word):
        for j in range(i+1,n):
            if word[j]==(c+1)%3:g.add_edge(i,j)
    outer=[i for i in range(8) if mask>>i&1]
    for i in outer:
        g.add_node(n+i)
        if i<6:
            for j,c in enumerate(word):
                if c==i%3:g.add_edge(j,n+i)
        for j in outer:
            if i>=j:continue
            if (i<3 and 3<=j<6 and i!=j%3) or (i<3 and j==6) or (3<=i<6 and j==7) or (i==6 and j==7):g.add_edge(n+i,n+j)
    return g

def quotient(g):
    reps={}
    for v in g:reps.setdefault(frozenset(g[v]),v)
    return g.subgraph(reps.values()).copy()

def small_test(g):
    if len(g)<2 or any(not(set(g[u])&set(g[v])) for u,v in combinations(g,2) if not g.has_edge(u,v)):return False
    return not any(all(d==2 for v,d in g.subgraph(S).degree()) and __import__('networkx').is_connected(g.subgraph(S)) for S in combinations(g,6))

def mask_test(a,h,mask):
    if h<=2:return small_test(graph([(a+j)%3 for j in range(h)],mask))
    if mask&192:return mask&63==63 and h%3!=0
    if mask==63:return False
    A=lambda i:bool(mask>>(i%3)&1);B=lambda i:bool(mask>>(3+i%3)&1)
    t=(a+h-1)%3
    if a==t and not(A(a) or B(a)):return False
    for i,j in [(a-1,a),(t+1,t)]:
        if A(i) and not B(j) or B(i) and not A(j):return False
    for i,j in combinations(range(3),2):
        k=3-i-j
        if A(i) and A(j) and not B(k) or B(i) and B(j) and not A(k):return False
    return True

def graph_test():
    import networkx as nx
    refs={}
    for h in range(2,20):
        if h%3==2:
            g=quotient(graph([j%3 for j in range(h)],0));refs.setdefault(len(g),[]).append(g)
        if h>=4 and h%3:
            for m in (127,255):
                g=quotient(graph([j%3 for j in range(h)],m));refs.setdefault(len(g),[]).append(g)
    count=0
    for h in range(13):
        for a in range(3):
            for m in range(256):
                g=quotient(graph([(a+j)%3 for j in range(h)],m)); expected=any(nx.is_isomorphic(g,r) for r in refs.get(len(g),[]))
                actual=mask_test(a,h,m)
                assert actual==expected,(a,h,m,actual,expected)
                count+=1
    print('PASS',count,'induced mask/quotient checks against exact template isomorphism')

if __name__=='__main__':
    test()
    graph_test()
