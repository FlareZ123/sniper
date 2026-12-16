#!/usr/bin/env python3
"""Independent STS(15) Pasch graph certificate. Standard library only."""
import itertools as it
import hashlib, sys, collections
from pathlib import Path
N=15
P=range(N)
PAIRS=[(i,j) for j in range(1,N) for i in range(j)]
SIX=[sum(1<<i for i in x) for x in it.combinations(P,6)]

def decode(code):
    assert len(code)==105
    q=[[i if i==j else -1 for j in P] for i in P]
    for (i,j),ch in zip(PAIRS,code):q[i][j]=q[j][i]=ord(ch)-97
    assert valid(q)
    return q

def valid(q):
    return all(0<=q[i][j]<N and q[i][j]==q[j][i] and q[i][q[i][j]]==j and (i!=j or q[i][j]==i) for i in P for j in P)

def blocks(q):
    return [(1<<i)|(1<<j)|(1<<q[i][j]) for i,j in PAIRS if q[i][j]>j]

def six_supports(q):
    """Independent exhaustion by all 5005 six-subsets, not quadruples or cycles."""
    bs=blocks(q); assert len(bs)==35 and len(set(bs))==35
    out=[]
    for m in SIX:
        bb=[b for b in bs if b&m==b]
        if len(bb)==4 and all(sum(bool(b&(1<<i)) for b in bb)==2 for i in P if m&(1<<i)):
            out.append(m)
    return set(out)

def corners(q):
    """Distinct intersecting block pairs through minimum point p; second independent enumeration."""
    out=[]
    for p in P:
        for a in range(p+1,N):
            b=q[p][a]
            if b<=a:continue
            for c in range(a+1,N):
                d=q[p][c]
                if d<=c or c==b:continue
                for swap in range(2):
                    cc,dd=(c,d) if swap==0 else (d,c)
                    e=q[a][cc]
                    if e>p and e not in (a,b,cc,dd) and q[b][dd]==e:
                        out.append((p,a,b,cc,dd,e))
    return out

def support(x):return sum(1<<i for i in x)

def pasch_sigs(q):
    z=corners(q)
    supports=[support(x) for x in z]
    assert len(supports)==len(set(supports))
    counts=[[0]*N for _ in P]
    for x in z:
        for i in x:
            for j in x:counts[i][j]+=1
    sigs=[(counts[i][i],*sorted(counts[i][j] for j in P if j!=i)) for i in P]
    return tuple(sorted(sigs)),sigs,z

def sw(q,x):
    p,a,b,c,d,e=x
    t=[r[:] for r in q]
    old=[(p,a,b),(p,c,d),(e,a,c),(e,b,d)]
    new=[(p,a,c),(p,b,d),(e,a,b),(e,c,d)]
    oldpairs={tuple(sorted(ij)) for B in old for ij in it.combinations(B,2)}
    newpairs={tuple(sorted(ij)) for B in new for ij in it.combinations(B,2)}
    assert len(oldpairs)==12 and oldpairs==newpairs
    for x,y,z in old:assert q[x][y]==z
    for x,y,z in new:
        t[x][y]=t[y][x]=z;t[x][z]=t[z][x]=y;t[y][z]=t[z][y]=x
    assert valid(t)
    return t

def iso(q,t,sig,tsig):
    """Explicit point permutation via closure of compatible point images."""
    allowed=[[j for j in P if sig[i]==tsig[j]] for i in P]
    def dfs(mp,inv):
        if len(mp)==N:
            assert all(t[mp[i]][mp[j]]==mp[q[i][j]] for i in P for j in P)
            return [mp[i] for i in P]
        x=min((i for i in P if i not in mp),key=lambda i:sum(j not in inv for j in allowed[i]))
        for y in allowed[x]:
            if y in inv:continue
            m=mp.copy();v=inv.copy();todo=[(x,y)];ok=True
            while todo and ok:
                i,j=todo.pop()
                if i in m:ok=m[i]==j;continue
                if j in v or sig[i]!=tsig[j]:ok=False;continue
                for k,l in m.items():todo.append((q[i][k],t[j][l]))
                m[i]=j;v[j]=i
            if ok:
                w=dfs(m,v)
                if w is not None:return w
        return None
    ans=dfs({},{});assert ans is not None
    assert sorted(ans)==list(P)
    return ans

def read(path):
    raw=Path(path).read_bytes(); assert hashlib.sha256(raw).hexdigest()=="98b1bf0686a0df14c5ca7b481c85236ff0ce6abf77f38367e59bb18de1da0012"
    rows=[line.split() for line in raw.decode().splitlines()]
    assert [int(r[0]) for r in rows]==list(range(80))
    codes=[r[1] for r in rows];adj=[set(map(int,r[2].strip(',').split(','))) if len(r)>2 else set() for r in rows]
    return codes,adj

def letter(n):assert 0<=n<15;return chr(97+n)
def chars(xs):return ''.join(map(letter,xs))
def encode_profile(p):
    # all counts <= 105; base 15 double digits, lexicographic sorted rows
    return ''.join(chars([x//15,x%15]) for row in p for x in row)

def main():
    path=sys.argv[1] if len(sys.argv)>1 else 'quotient.txt'
    codes,expected=read(path);qs=[decode(c) for c in codes]
    info=[pasch_sigs(q) for q in qs]
    for q,(_,_,z) in zip(qs,info):assert six_supports(q)==set(map(support,z))
    lookup={p:i for i,(p,_,_) in enumerate(info)};assert len(lookup)==80
    adj=[set() for _ in qs];ws=[];loops=0;cnt=0
    for i,(q,(_,_,z)) in enumerate(zip(qs,info)):
        witnesses=[]
        for x in z:
            t=sw(q,x);prof,sig,_=pasch_sigs(t);j=lookup[prof];p=iso(t,qs[j],sig,info[j][1]);cnt+=1
            witnesses.append(chars([j//15,j%15,*p]))
            if i==j:loops+=1
            else:adj[i].add(j)
        ws.append(''.join(witnesses))
    assert adj==expected
    assert cnt==1390 and loops==83 and sum(map(len,adj))==516
    dist=[];hist=collections.Counter();pairs=[]
    for i in range(80):
        d={i:0};todo=collections.deque([i])
        while todo:
            v=todo.popleft()
            for w in adj[v]:
                if w not in d:d[w]=d[v]+1;todo.append(w)
        dist.append(d);assert len(d)==(1 if i==1 else 79)
        for j,k in d.items():
            if i<j:hist[k]+=1
            if i<j and k==11:pairs.append((i,j))
    assert max(hist)==11 and pairs==[(0,78),(0,79)]
    print('PASS 80 distinct Pasch incidence profiles; 80 x 5005 six-subsets; 1390 explicit switch isomorphisms; 83 loops; 258 edges; diameter 11; pairs',pairs)
    print('distance histogram',sorted(hist.items()))
    if len(sys.argv)>2:
        f=Path(sys.argv[2]);f.mkdir(exist_ok=True,parents=True)
        # Compact certificates are generated, not trusted as a source of graph facts.
        for i,(code,w,(pr,_,z)) in enumerate(zip(codes,ws,info)):
            nb=sorted(adj[i]); profile=encode_profile(pr)
            (f/f'{i:02}.txt').write_text(code+'\n'+w+'\n'+profile+'\n'+','.join(map(str,nb))+'\n')
        print('certificate directory',f)
if __name__=='__main__':main()
