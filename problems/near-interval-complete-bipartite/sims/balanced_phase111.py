#!/usr/bin/env python3
"""Exact construction for first exceptional remainder n=(r-1)m+r.
No external dependencies. Colors and rows are zero-based.
"""
from collections import Counter, defaultdict

def construct(m, r, full=True):
    assert 2 <= r < m
    q = r - 1
    g, e = divmod(m, r)
    if g < 2:
        raise ValueError('g=1 covered by the one-extra theorem')
    L = m + 1
    n = q*m + r
    s = (m+r-1)//r - 1
    t = n+s
    P = [j*m//r for j in range(r)]
    eps = [(P[(j+1)%r] - P[j]) % m - g for j in range(r)]
    assert set(eps) <= {0, 1}
    windows = []
    def add(start, phase):
        windows.append([start, phase % m, None])
        return len(windows)-1
    def phase(i):
        return (windows[i][1] - (windows[i][2] is not None)) % m
    def hole(i,c):
        w=windows[i]
        assert w[2] is None and w[0] <= c < w[0]+L
        w[2]=c
    ordinary=[]
    startrow = [None]*m
    for i in range(s+1):
        labels = set(P) - {(p+j)%m for p in P for j in range(1,i+1)}
        ids=[add(i,p-i) for p in sorted(labels)]
        ordinary.append(ids)
        target={(p+j)%m for p in P for j in range(i+1)}
        for a in target:
            if startrow[a] is None: startrow[a]=i
    assert len(windows)==m and all(a is not None for a in startrow)
    assert len({phase(i) for i in range(m)})==m
    def run_overlap(start,T,Q,designated):
        todo=defaultdict(list)
        for i in designated:
            assert windows[i][2] is None
            todo[phase(i)].append(i)
        visits=Counter((p-j)%m for p in Q for j in range(T))
        assert visits==Counter({p:len(ids) for p,ids in todo.items()})
        for j in range(T):
            for p in Q:
                x=(p-j)%m
                i=todo[x].pop()
                hole(i,start+j)
        assert all(not x for x in todo.values())
    prev=None
    vprev=L
    for k in range(q):
        C=((k+1)*m+r)//r
        v=L-C
        T=vprev-v
        if k==0:
            Q=[(p+g)%m for p in P]
            extra=[None]*r
            designated=list(range(m))
            for j in range(r):
                jn=(j+1)%r
                extra[jn]=add(v,Q[j])
                if eps[j]==0: designated.append(extra[jn])
        else:
            ordinary=[[]]+[[add(k*L+i,phase(old)) for old in ordinary[i]] for i in range(1,s+1)]
            designated=[i for group in ordinary for i in group]
            Q=[]
            extra=[None]*r
            for j in range(r):
                old=prev[j]
                u=int(windows[old][2] is None)
                assert phase(old)==(P[j]-k)%m
                if u: designated.append(old)
                p=(phase(old)-u+T)%m
                Q.append(p)
                jn=(j+1)%r
                h=T-g+1-eps[j]-u
                assert h in (0,1)
                extra[jn]=add(k*L+v,p)
                if h: designated.append(extra[jn])
        assert len(set(Q))==r
        run_overlap(k*L+v,T,Q,designated)
        assert all(phase(extra[j])==(P[j]-k-1)%m for j in range(r))
        assert sum(windows[i][2] is None for i in extra)==((k+1)*m)%r
        prev=extra
        vprev=v
    assert vprev==s+1
    for i in prev:
        if windows[i][2] is None: hole(i,t-1)
    assert len(windows)==n and all(w[2] is not None and w[0]+L<=t for w in windows)
    if not full:
        return windows, startrow
    seen=[set() for _ in range(m)]
    for a,p,h in windows:
        rr=set()
        for c in range(a,a+L):
            if c==h: continue
            i=(c+p-int(c>h))%m
            assert i not in rr and c not in seen[i], (m,r,a,p,h,c,i)
            rr.add(i); seen[i].add(c)
        assert len(rr)==m
    assert all(colors==set(range(startrow[i],startrow[i]+n)) for i,colors in enumerate(seen)),(m,r,startrow,seen)
    assert min(startrow)==0 and max(startrow)==s
    return windows, startrow

if __name__ == '__main__':
    import argparse
    p=argparse.ArgumentParser()
    p.add_argument('--max-m',type=int,default=80)
    p.add_argument('--full-max-m',type=int,default=45)
    a=p.parse_args()
    counts=[0,0]
    for m in range(4,a.max_m+1):
        for r in range(2,m//2+1):
            full=m<=a.full_max_m
            construct(m,r,full)
            counts[0]+=1
            counts[1]+=full
    print(f'{counts[0]} phase constructions; {counts[1]} full matrix-equivalent checks passed')
