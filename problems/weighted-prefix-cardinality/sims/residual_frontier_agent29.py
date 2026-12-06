"""Literal diagnostics for the residual-frontier charging theorem (not proof).
Python 3, deterministic. Uses ordinary Sardinas-Patterson reachability and
checks every threshold of each accepted code, including A4's dilated family.
"""
from collections import defaultdict, deque, Counter
from random import Random


def word(g):
    return 'a'.join('b'*x for x in g)


def gaps(w):
    return tuple(map(len,w.split('a')))


def sp(code):
    seen=set(); queue=deque()
    def add(r):
        if 'a' not in r: return False
        if r not in seen: seen.add(r); queue.append(r)
        return True
    for w in code:
        for v in code:
            if w!=v and v.startswith(w) and not add(v[len(w):]): return None
    while queue:
        r=queue.popleft()
        for w in code:
            if r.startswith(w) and not add(r[len(w):]): return None
            if w.startswith(r) and not add(w[len(r):]): return None
    return seen


def check(code,p,q,stats):
    t=p+q
    vv={g[1]:g for w in code if w.count('a')==2 for g in [gaps(w)]}
    tt=[gaps(w) for w in code if w.count('a')==3]
    assert len(vv)==sum(w.count('a')==2 for w in code)
    assert len({g[1:3] for g in tt})==len(tt)
    assert all(s<t for s in vv)
    assert all(min(g[1:3])<t for g in tt)
    for S in range(max([sum(g) for g in vv.values()]+[sum(g) for g in tt]+[0])+1):
        V={s:g for s,g in vv.items() if sum(g)<=S}
        T=[g for g in tt if sum(g)<=S]
        res=sp(['b',word((p,q))]+[word(g) for g in V.values()]+[word(g) for g in T])
        assert res is not None
        k=[min(sum(gaps(r))-u for r in res if r.count('a')==1 and gaps(r)[0]==u) for u in range(p)]
        assert all(gaps(r)[0]<p for r in res if r.count('a')==1)
        assert k==sorted(k) and k[-1]<=q
        groups=Counter(g[1] if g[1]<t else g[2] for g in T)
        cap={s:(V[s][0]+V[s][2] if s in V else max(0,S-s+1)) for s in range(t)}
        boundary={s:sum(j+u+k[u]<=S-s for u in range(p)) for s,(i,_,j) in V.items()}
        incoming=defaultdict(list)
        for s,(i,_,j) in V.items():
            if i<p: assert s<=k[i]+p-1
            assert groups[s]<=j+boundary[s]+max(0,i-p)
            e=max(0,groups[s]-cap[s])
            if e: stats['overfull_groups']+=1
            assert e<=max(0,p-i)
            for u in range(e):
                x=min(S-s,t-1)-u
                assert x>=0 and x<t and x+s<=S
                mark=x>=q+i
                assert (x,s) not in {g[1:3] for g in T}
                if not mark:
                    assert x==S-s-u and x>=i+j+k[i+u]
                incoming[x].append((s,u,i,mark))
                stats['marker_charges' if mark else 'residual_charges']+=1
        X={v+d for v in k for d in range(p)}
        H={v+d for v in k for d in range(2*p-1)}
        loss=0
        for x,L in incoming.items():
            assert len({s for s,*_ in L})==len(L)
            m=len(L); unpaid=max(0,m-max(0,cap[x]-groups[x]))
            loss+=unpaid
            if x not in V:
                assert unpaid==0
                stats['absent_targets']+=1
                continue
            ix,_,jx=V[x]
            if x>=q:
                marks=sum(mark for *_,mark in L)
                assert all(s<=jx+p-1 for s,u,i,mark in L if mark)
                assert m-marks<=p
                assert groups[x]+marks<=jx+p+max(0,ix-p)
                assert unpaid<=2*p
                stats['high_targets']+=1
            elif x in X or S-x in H:
                assert m<=p
                stats['frontier_targets']+=1
            else:
                assert len({u for s,u,i,mark in L})==m
                b=boundary[x]
                for s,u,i,mark in L:
                    assert not mark and i+u<ix and S-x<k[i] and b<=i
                    assert u<ix-b
                assert m<=ix-b and groups[x]+m<=cap[x]
                assert unpaid==0
                stats['good_targets']+=1
        defect=sum(groups.values())-sum(cap.values())
        assert defect<=loss<=3*p**3+p*p
        stats['thresholds']+=1
        stats['max_defect']=max(stats['max_defect'],defect)


def dilated(k):
    vs=[(0,0,0),(0,1,0),(1,2,0),(2,3,0),(0,4,3),(0,5,4),(0,6,4)]
    ts=[(0,3,3,4),(0,4,3,3),(2,5,3,0),(0,2,3,5),(2,3,1,4),(0,3,2,5),(0,1,3,6),(0,2,2,6),(2,3,0,5),(2,4,2,2),(0,0,3,7),(0,1,2,7),(0,0,2,8),(0,2,1,7),(0,1,1,8),(0,2,0,8),(0,0,1,9),(0,1,0,9),(0,0,0,10)]
    return ['b',word((4*k,4*k))]+[word((k*i,k*s+u,k*j)) for i,s,j in vs for u in range(k)]+[word((k*i,k*x+u,k*y+v,k*j)) for i,x,y,j in ts for u in range(k) for v in range(k)]


def main():
    rng=Random(2914127); stats=Counter()
    for d in range(1,5):
        C=dilated(d); assert sp(C) is not None; check(C,4*d,4*d,stats); stats['codes']+=1
    for _ in range(800):
        p=rng.randint(1,6);q=rng.randint(p,16);t=p+q
        C=['b',word((p,q))]
        for __ in range(70):
            r=rng.choice((2,2,3,3,3)); g=tuple(rng.randrange(0, min(6,t)+1) for _ in range(r+1)); w=word(g)
            if w not in C and sp(C+[w]) is not None: C.append(w)
        check(C,p,q,stats);stats['codes']+=1
    print(dict(stats))

if __name__=='__main__': main()
