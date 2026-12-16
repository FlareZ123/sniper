#!/usr/bin/env python3
"""Independent center-decomposition census and direct-gcd coverage checker.
No networkx, leaf extension, host reduction, or prime bitset formula.
Python standard library only; assertions must be enabled.
"""
from collections import deque
from math import gcd, prod, isqrt
from pathlib import Path
import sys

# Rooted unordered trees are multisets of smaller rooted trees.  The list
# is grouped by size, hence the monotone-ID enumeration terminates early.
def rooted_multisets(types, total, start=0, chosen=()):
    if total == 0:
        yield chosen
        return
    for k in range(start, len(types)):
        size, height, code = types[k]
        if size > total:
            break
        yield from rooted_multisets(types, total-size, k, chosen+(k,))

def rooted_table(maxsize):
    types=[]
    bysize=[[] for _ in range(maxsize+1)]
    for s in range(1,maxsize+1):
        rows=[]
        for ids in rooted_multisets(types,s-1):
            c='('+''.join(sorted(types[k][2] for k in ids))+')'
            h=max((types[k][1]+1 for k in ids),default=0)
            rows.append((s,h,c))
        assert len(rows)==len(set(rows))
        bysize[s]=list(range(len(types),len(types)+len(rows)))
        types.extend(rows)
    return types,bysize

# A one-center tree has at least two deepest branches of equal height
# (except the singleton); a two-center tree splits across its center edge
# into two rooted trees of equal height.  These alternatives are disjoint.
def center_census(n, types, bysize):
    if n==1:
        return {('V','()')}
    ans=set()
    count=0
    for ids in rooted_multisets(types,n-1):
        heights=[types[k][1] for k in ids]
        if heights.count(max(heights)) < 2:
            continue
        ans.add(('V','('+''.join(sorted(types[k][2] for k in ids))+')'))
        count+=1
    for s in range(1,n//2+1):
        for i in bysize[s]:
            for j in bysize[n-s]:
                if i<=j and types[i][1]==types[j][1]:
                    ans.add(('E',*sorted([types[i][2],types[j][2]])))
                    count+=1
    assert len(ans)==count
    return ans

# Parse the original certificate's root code without trusting sortedness.
def parse(s):
    adj=[]; edges=[]; stack=[]
    for c in s:
        if c=='(':
            v=len(adj);adj.append([])
            if stack:
                u=stack[-1];adj[u].append(v);adj[v].append(u);edges.append((u,v))
            else:
                assert v==0, 'multiple roots'
            stack.append(v)
        else:
            assert c==')' and stack, 'invalid parentheses'
            stack.pop()
    assert adj and not stack and len(edges)==len(adj)-1
    return adj,edges

# Compute center independently by all eccentricities, not a rooted minimum
# or a leaf-extension code.  Trees are connected by the above parser.
def center_code(adj):
    def root(u,p):
        return '('+''.join(sorted(root(v,u) for v in adj[u] if v!=p))+')'
    ecc=[]
    for u in range(len(adj)):
        d=[-1]*len(adj);d[u]=0;q=deque([u])
        while q:
            v=q.popleft()
            for w in adj[v]:
                if d[w]<0:
                    d[w]=d[v]+1;q.append(w)
        assert min(d)>=0
        ecc.append(max(d))
    c=[u for u,x in enumerate(ecc) if x==min(ecc)]
    if len(c)==1:
        return ('V',root(c[0],-1))
    assert len(c)==2 and c[1] in adj[c[0]]
    return ('E',*sorted([root(c[0],c[1]),root(c[1],c[0])]))

def direct_masks(n):
    P=prod(p for p in range(2,n) if all(p%d for d in range(2,isqrt(p)+1)))
    edge=[[0]*n for _ in range(n)]
    for i in range(n):
        for j in range(i+1,n):
            b=bytearray((P+7)//8)
            for a in range(P):
                if gcd(a+i,a+j)==1:
                    b[a//8]|=1<<(a%8)
            edge[i][j]=edge[j][i]=int.from_bytes(b,'little')
    return P,(1<<P)-1,edge

def main(path):
    maxn=16
    types,bysize=rooted_table(maxn-1)
    expected={n:center_census(n,types,bysize) for n in range(1,maxn+1)}
    data={n:direct_masks(n) for n in expected}
    seen={n:set() for n in expected};wc={n:0 for n in expected}
    for row in Path(path).read_text(encoding='ascii').splitlines():
        n,code,*words=row.split();n=int(n)
        assert n in expected and words
        adj,edges=parse(code);assert len(adj)==n
        cc=center_code(adj)
        assert cc in expected[n] and cc not in seen[n], (n,cc)
        seen[n].add(cc)
        P,full,masks=data[n];covered=0
        for w in words:
            f=[int(c,16) for c in w]
            assert len(f)==n and len(set(f))==n and min(f)==0 and max(f)==n-1
            for rev in (False,True):
                x=[n-1-k for k in f] if rev else f
                good=full
                for u,v in edges:
                    good &= masks[x[u]][x[v]]
                covered |= good
        assert covered==full,(n,code,P-covered.bit_count())
        wc[n]+=len(words)
    for n in expected:
        assert seen[n]==expected[n],(n,len(seen[n]),len(expected[n]))
        P=data[n][0]
        print(n,len(seen[n]),P,wc[n],len(seen[n])*P,'PASS')
    print('TOTAL',sum(map(len,seen.values())),sum(wc.values()),sum(len(seen[n])*data[n][0] for n in expected))

if __name__=='__main__':
    assert __debug__
    main(sys.argv[1])
