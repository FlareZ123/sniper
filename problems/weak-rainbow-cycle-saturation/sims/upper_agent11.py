"""Independent exact upper-seed checker: direct simple-path enumeration and
rectangle bitset elimination (no CEGIS or external graph package)."""
from itertools import combinations, permutations
from functools import lru_cache

C4={5:'34 04 14 03 24 12',6:'05 34 23 12 14 45 04 24',7:'13 23 45 24 02 06 16 34 56',8:'05 15 12 27 47 34 36 06 13 25',9:'27 23 38 06 04 36 58 15 03 16 47'}
SMALL={6:'02 23 04 24 01 14 45 34 12 25 03',7:'23 12 45 06 46 25 01 34 56 16',8:'27 24 37 46 04 45 03 36 15 13'}
EAR={10:(0,1),11:(0,0),12:(0,0),13:(0,0),14:(0,0),15:(0,1),16:(0,2),17:(0,1)}
def pair(a,b):return tuple(sorted((a,b)))
def parse(s):return [pair(*map(int,e)) for e in s.split()]
def cycle(vertices):return [pair(x,y) for x,y in zip(vertices,vertices[1:]+vertices[:1])]
def seed6(b):
    E=cycle([0,1,2,3,4])+cycle([0,5,6,7,8])
    if b>9:
        u,v=EAR[b];p=[u]+list(range(9,b))+[v];E += [pair(x,y) for x,y in zip(p,p[1:])]
    return E

def hit(fam,s,nj):
    cols=[sum(1<<(s*a+c) for a in range(nj)) for c in range(s)]
    rows=[((1<<s)-1)<<(s*j) for j in range(nj)]
    @lru_cache(None)
    def go(cs):
        if not cs:return True
        C=min(cs,key=int.bit_count)
        while C:
            b=C&-C;C-=b;j,c=divmod(b.bit_length()-1,s)
            strip=rows[j]|cols[c]
            if go(tuple(sorted(set(x&~strip for x in cs if not x&b)))):return True
        return False
    return go(tuple(sorted(set(fam))))

def valid(n,I,A,e,k):
    x,y=e
    added=[[] for _ in range(n)]
    for a,b in A:added[a].append(b);added[b].append(a)
    def pure(v,left,used):
        if left==1:return y in added[v]
        return any(pure(w,left-1,used|1<<w) for w in added[v] if w!=y and not used>>w&1)
    if pure(x,k,1<<x):return True
    s=max(I.values())+1;J={f:j for j,f in enumerate(sorted(A|{e}))};adj=[[] for _ in range(n)]
    for f in I.keys()|A:
        a,b=f;c=(1<<I[f]) if f in I else 0;j=(1<<(s*J[f])) if f in A else 0
        adj[a].append((b,c,j));adj[b].append((a,c,j))
    fam=set()
    def dfs(v,left,used,C,Jm):
        for w,c,j in adj[v]:
            if c&C:continue
            if left==1:
                if w==y:fam.add((C|c)*(Jm|j))
            elif w!=y and not used>>w&1:
                dfs(w,left-1,used|1<<w,C|c,Jm|j)
    dfs(x,k,1<<x,0,1<<(s*J[e]))
    # Empty family means no viable witness; a zero constraint means all-added.
    return not hit(fam,s,len(J))

def close(n,E,C,k):
    labs={c:i for i,c in enumerate(sorted(set(C)))};I={f:labs[c] for f,c in zip(E,C)}
    assert len(I)==len(E);A=set();missing=set(combinations(range(n),2))-set(I)
    while missing:
        good=[e for e in sorted(missing) if valid(n,I,A,e,k)]
        assert good,(n,k,E,A)
        A.update(good);missing.difference_update(good)
    return len(A)

def run(n,E,C,k,hub=None):
    print('base',n,k,len(E),close(n,E,C,k),flush=True)
    if hub is not None:
        ex=cycle([hub]+list(range(n,n+2*k-1)));extra=list(range(max(C)+1,max(C)+1+len(ex)))
        print('extension',n+2*k-1,k,len(E)+len(ex),close(n+2*k-1,E+ex,C+extra,k),flush=True)

def main():
    for n,s in C4.items():
        E=parse(s);C=list(range(len(E))) if n!=9 else [7,2,3,4,1,6,7,2,9,10,11]
        assert len(E)==(6*n+4)//5
        assert any(e not in E for e in combinations(range(1,n),2))
        run(n,E,C,3,0)
    for n,s in SMALL.items():
        E=parse(s);run(n,E,list(range(len(E))),5)
    for n in range(9,18):
        E=seed6(n);assert len(E)==(10*n+8)//9
        assert any(all(pair(x,y) not in E for x,y in zip(p,p[1:])) for p in permutations([v for v in range(n) if v!=1],4))
        run(n,E,list(range(len(E))),5,1)

if __name__=='__main__':main()
