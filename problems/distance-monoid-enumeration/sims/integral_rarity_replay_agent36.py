#!/usr/bin/env python3
"""Exact round-trip of all recoverable deletion cases, for all finite distance monoids.
Uses triangular positive-rank tables emitted by formal_integrality_fast_agent36.cpp.
Run: python3 integral_rarity_replay_agent36.py PATH_TO_ENUMERATOR [max_n=9]
No integrality filter is required: the structural reconstruction works for all
associative monotone inflationary tables. Integrality is used in the proof only
for the deletion target to belong to I_(n-1) and the insertion bound.
"""
from collections import Counter
from itertools import combinations_with_replacement
import subprocess, sys


def matrix(s, n):
    a = [[0] * (n + 1) for _ in range(n + 1)]
    for i in range(n + 1):
        a[i][0] = a[0][i] = i
    for (i,j), x in zip(combinations_with_replacement(range(1,n+1),2), s):
        a[i][j] = a[j][i] = int(x)
    return a


def key(a):
    n = len(a)-1
    return tuple(a[i][j] for i,j in combinations_with_replacement(range(1,n+1),2))


def empty(n):
    a = [[0]*(n+1) for _ in range(n+1)]
    for i in range(n+1):
        a[0][i] = a[i][0] = i
    return a


def delete(a, r):
    n = len(a)-1
    old = [i for i in range(n+1) if i != r]
    return [[a[i][j] - (a[i][j] >= r) for j in old] for i in old]


def restore(b, r):
    """Restore original labels on retained pairs; collapsed value = r-1."""
    n = len(b)
    old = [i for i in range(n+1) if i != r]
    a = empty(n)
    for i, x in enumerate(old):
        for j, y in enumerate(old):
            v = b[i][j]
            a[x][y] = v+(v>=r)
    return a, old


def decomposable(a, r):
    return any(a[i][j] == r for i in range(1,r) for j in range(i,r))


def fixed(a):
    return [i for i in range(1,len(a)) if a[1][i]==i]


def highest_fiber(a):
    non = [i for i in range(1,len(a)) if a[1][i]!=i]
    if not non:
        return []
    z = non[-1]
    f = a[1][z]
    return [i for i in non if a[1][i]==f]


def reconstruct_last_layer(a, r, e, old):
    n = len(a)-1
    i,j = next((i,j) for i in range(1,r) for j in range(i,r) if a[i][j]==r)
    for x in range(1,n+1):
        v = e if x<=e else a[i][a[j][x]]
        a[r][x]=a[x][r]=v
    return a


def encode_nonidem(a):
    e = fixed(a)[0]
    if a[1][1]==e:
        r=e
        b=delete(a,r)
        return 0,b,()
    h=next(i for i in range(1,e) if a[1][i]==e)
    r=next(i for i in range(h,e) if decomposable(a,i))
    b=delete(a,r)
    if r>h:
        return 1,b,()
    eidx=fixed(b).index(e-1)
    assert eidx in (0,1)
    return 2,b,(eidx,a[1][1]==r)


def decode_nonidem(kind,b,aux):
    n=len(b)
    if kind==0:
        r=b[1][1]+1;e=r
        a,old=restore(b,r)
        for i in old[1:]:
            for j in old[1:]:
                if a[i][j]==r-1:
                    a[i][j]=r
        for x in range(1,n+1):
            a[r][x]=a[x][r]=e if x<=e else a[1][a[1][x]]
        return a
    if kind==1:
        e_b=fixed(b)[0]
        h=next(i for i in range(1,e_b) if b[1][i]==e_b)
        g=next(i for i in range(h,e_b) if decomposable(b,i))
        r=g+1;e=e_b+1
        a,old=restore(b,r)
        for i in old[1:]:
            for j in old[1:]:
                if a[i][j]==g:a[i][j]=r
        return reconstruct_last_layer(a,r,e,old)
    ei,d_removed=aux
    e_b=fixed(b)[ei]
    g=max(i for i in range(1,len(b)) if b[1][i]<e_b)
    r=g+1;e=e_b+1
    a,old=restore(b,r)
    d=r if d_removed else a[1][1]
    original_e = [[v==e for v in row] for row in a]
    for x in old[1:]:
        if a[1][x]==g:
            a[1][x]=a[x][1]=r if d==r or original_e[d][x] else g
    a[1][r]=a[r][1]=e
    for i in old[1:]:
        for j in old[1:]:
            if a[i][j]==g:
                c=a[1][i]
                a[i][j]=r if c==r or original_e[c][j] else g
    return reconstruct_last_layer(a,r,e,old)


def encode_idem(a):
    cur=a
    old_labels=list(range(len(a)))
    stripped=[]
    while True:
        f=highest_fiber(cur)
        if len(f)!=1 or decomposable(cur,f[0]):
            break
        r=f[0]
        stripped.append(old_labels[r])
        cur=delete(cur,r)
        old_labels.pop(r)
    f=highest_fiber(cur)
    if not f:
        return 3,delete(cur,1),tuple(sorted(stripped))
    return 4,delete(cur,f[0]),tuple(sorted(stripped))


def insert_duplicate(b,r):
    n=len(b)
    a,old=restore(b,r)
    f=r+1
    for x in old[1:]:
        a[x][r]=a[r][x]=a[f][x]
    a[r][r]=a[f][f]
    return a


def decode_idem(kind,b,stripped):
    if kind==3:
        a,old=restore(b,1)
        for i in range(1,len(a)):
            a[i][1]=a[1][i]=i
    else:
        phi=b[1]
        violations=[(i,j,b[i][j],b[phi[i]][j]) for i in range(1,len(b)) for j in range(i,len(b)) if phi[b[i][j]]!=b[phi[i]][j]]
        if violations:
            _,_,g,f=violations[0]
            assert all((gg,ff)==(g,f) for _,_,gg,ff in violations)
            r=g+1
        else:
            fs=highest_fiber(b)
            r=fs[0];f=phi[r]
        a,old=restore(b,r)
        f+=f>=r
        for i,j,_,_ in violations:
            ii=i+(i>=r);jj=j+(j>=r)
            a[ii][jj]=a[jj][ii]=r
        for x in old[1:]:
            a[r][x]=a[x][r]=a[f][x]
        a[r][r]=a[f][f]
    for r in stripped:
        a=insert_duplicate(a,r)
    return a


def cubezero(a):
    n=len(a)-1
    return a[1][a[1][1]]==n


def check_cubezero(a):
    n=len(a)-1
    r=next(i for i in range(1,n+1) if a[1][i]==n)
    b=delete(a,r)
    if n==1:
        return key(b)
    nb=len(b)-1
    g=max([i for i in range(1,nb+1) if b[1][i]<nb],default=0)
    rr=g+1
    assert rr==r
    aa,old=restore(b,r)
    for i in old[1:]:
        for j in old[1:]:
            if aa[i][j]==g:aa[i][j]=r
    for i in range(1,n+1):aa[i][r]=aa[r][i]=n
    assert aa==a,(a,aa)
    return key(b)


def main():
    exe=sys.argv[1]
    maxn=int(sys.argv[2]) if len(sys.argv)>2 else 9
    for n in range(1,maxn+1):
        counts=Counter();seen=set();cz=set();mult=Counter()
        for line in subprocess.check_output([exe,str(n)],text=True).splitlines():
            a=matrix(line,n)
            if a[1][1]>1:
                k,b,aux=encode_nonidem(a)
                aa=decode_nonidem(k,b,aux)
                mult[(k,key(b))]+=1
            else:
                k,b,aux=encode_idem(a)
                aa=decode_idem(k,b,aux)
            assert aa==a,(n,k,a,aa,aux)
            code=k,key(b),aux
            assert code not in seen,(n,k,code)
            seen.add(code);counts[k]+=1
            if cubezero(a):
                q=check_cubezero(a)
                assert q not in cz
                cz.add(q)
        mx={k:max((v for (kk,_),v in mult.items() if kk==k),default=0) for k in (0,1,2)}
        assert mx[0]<=1 and mx[1]<=1 and mx[2]<=4
        print(n,len(seen),dict(counts),"cube-zero",len(cz),"max-fiber",mx,flush=True)
    print('PASS: all recoverable deletions and one-bit round-trips')


if __name__=='__main__':main()
