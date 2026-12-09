"""Deterministic tests of the prefix-compatibility theorem, Python 3.11+.
All row-balanced binary matrices through n=7 are tested, including invalid ones.
Rows/labels are indexed from 0; a 1 is a move down (cross a smaller wire).
The static check does not simulate the sweep; bitsets index all permutations.
"""
from itertools import permutations, combinations, product


def row_options(n, i):
    return [tuple(int(j in s) for j in range(n-1))
            for s in combinations(range(n-1), i)]


def prefix(r):
    d = [0]
    for b in r:
        d.append(d[-1]+b)
    return d


def greedy(w):
    n = len(w)
    p = list(range(n-1, -1, -1))
    k = [0]*n
    while True:
        for j, (a,b) in enumerate(zip(p,p[1:])):
            if a > b and k[a] < n-1 and k[b] < n-1 and w[a][k[a]] == 1 and w[b][k[b]] == 0:
                p[j:j+2] = b,a
                k[a] += 1
                k[b] += 1
                break
        else:
            return tuple(p) == tuple(range(n)), tuple(p)


def data(n):
    ans = []
    for p in permutations(range(n)):
        k, d = [0]*n, [0]*n
        for i,u in enumerate(p):
            for v in p[i+1:]:
                if u<v:
                    k[u]+=1; k[v]+=1; d[v]+=1
        ans.append((p,tuple(k),tuple(d),sum(k)//2))
    return ans


def reach(w, p_to_idx, states):
    n=len(w)
    start=p_to_idx[tuple(range(n-1,-1,-1))]
    seen=1<<start; stack=[start]
    while stack:
        ix=stack.pop(); p,k,_,_=states[ix]
        for j,(a,b) in enumerate(zip(p,p[1:])):
            if a>b and k[a]<n-1 and k[b]<n-1 and w[a][k[a]]==1 and w[b][k[b]]==0:
                nxt=p_to_idx[p[:j]+(b,a)+p[j+2:]]
                bit=1<<nxt
                if not seen&bit: seen|=bit; stack.append(nxt)
    return seen


def census(n, compare_reach=True):
    dat=data(n); p_to_idx={p:j for j,(p,_,_,_) in enumerate(dat)}
    opts=[row_options(n,i) for i in range(n)]
    rs=[0]*(n*(n-1)//2+1)
    adj={(a,b):0 for a in range(n) for b in range(a)}
    # Per-row masks: admissible prefix, and next down/up, respectively.
    cm,dm,um=[],[],[]
    for i,oo in enumerate(opts):
        c=[];d=[];u=[]
        for r in oo:
            pr=prefix(r);cc=dd=uu=0
            for j,(_,k,ds,_) in enumerate(dat):
                if pr[k[i]] != ds[i]: continue
                bit=1<<j; cc|=bit
                if k[i]<n-1:
                    if r[k[i]]: dd|=bit
                    else: uu|=bit
            c.append(cc);d.append(dd);u.append(uu)
        cm.append(c);dm.append(d);um.append(u)
    for j,(p,_,_,rank) in enumerate(dat):
        bit=1<<j;rs[rank]|=bit
        for a,b in zip(p,p[1:]):
            if a>b:adj[a,b]|=bit
    # Precompute each ordered row-pair's masks independently.
    pairm={(a,b):[[adj[a,b]&d&u for u in um[b]] for d in dm[a]] for a,b in adj}
    N=V=F=0;first=None;total_states=0
    for ids in product(*[range(len(o)) for o in opts]):
        N+=1; C=(1<<len(dat))-1
        for i,j in enumerate(ids): C&=cm[i][j]
        M=1 # identity is index 0, exempt from the no-trap requirement
        for (a,b),m in pairm.items():M|=m[ids[a]][ids[b]]
        static=(C&~M)==0
        w=tuple(opts[i][j] for i,j in enumerate(ids))
        valid,stop=greedy(w)
        assert static==valid,(n,w,static,valid,stop)
        if valid:
            V+=1;total_states+=C.bit_count()
            if compare_reach:
                assert reach(w,p_to_idx,dat)==C,(n,w)
        elif all(C&r for r in rs):
            F+=1
            if first is None:
                first=(w,stop,tuple(dat[(C&r&-(C&r)).bit_length()-1][0] for r in rs))
    print(f'n={n}: candidates={N}, valid={V}, compatible_states_in_valid={total_states}, rank-complete_invalid={F}',flush=True)
    if first:
        print('first rank-complete false positive:', [''.join(map(str,r)) for r in first[0]],flush=True)
        print('greedy trap:', tuple(x+1 for x in first[1]),flush=True)
        print('rank witnesses:', [tuple(x+1 for x in p) for p in first[2]],flush=True)
    return N,V,F


if __name__=='__main__':
    import sys
    for n in range(2,int(sys.argv[1]) + 1 if len(sys.argv)>1 else 8):
        census(n, compare_reach=True)
