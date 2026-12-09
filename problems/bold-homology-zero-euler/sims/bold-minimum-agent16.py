from itertools import combinations
from collections import Counter

def rank(cols):
    p={}
    for x in cols:
        while x:
            j=x.bit_length()-1
            if j in p: x^=p[j]
            else: p[j]=x; break
    return len(p)

def bold(adj):
    n=len(adj); full=(1<<n)-1
    by=[[] for _ in range(n+1)]
    for s in range(1,full+1):
        reached=s&-s; frontier=reached
        while frontier:
            x=frontier&-frontier; frontier^=x
            new=adj[x.bit_length()-1]&s&~reached
            reached|=new; frontier|=new
        if reached!=s: continue
        covered=s; t=s
        while t:
            x=t&-t;t^=x;covered|=adj[x.bit_length()-1]
        if covered==full: by[s.bit_count()].append(s)
    if sum((-1)**k*len(v) for k,v in enumerate(by))!=0:return None
    ranks=[0]*(n+1)
    for k in range(n):
        idx={s:i for i,s in enumerate(by[k+1])}
        cols=[]
        for s in by[k]:
            c=0;t=full^s
            while t:
                x=t&-t;t^=x;c|=1<<idx[s|x]
            cols.append(c)
        ranks[k]=rank(cols)
    return tuple(len(by[k])-ranks[k]-(ranks[k-1] if k else 0) for k in range(n+1))

def graph(n,edges):
    adj=[0]*n
    for i,j in edges: adj[i]|=1<<j;adj[j]|=1<<i
    return adj

def census():
    for n in range(1,7):
        pairs=list(combinations(range(n),2)); counts=Counter()
        for m in range(1<<len(pairs)):
            b=bold(graph(n,(e for i,e in enumerate(pairs) if m>>i&1)))
            if b is not None: counts['zero_chi']+=1
            if b is not None and any(b):counts['nonzero_bold']+=1; print('smaller witness',n,m,b)
        assert not counts['nonzero_bold']
        print(n,1<<len(pairs),dict(counts),flush=True)
    h={tuple(sorted((i,(i+1)%5))) for i in range(5)}|{(5,6)}
    g=graph(7,(e for e in combinations(range(7),2) if e not in h))
    b=bold(g);assert b==(0,0,1,1,0,0,0,0),b
    print('seven vertex witness',b)
if __name__=='__main__':census()
