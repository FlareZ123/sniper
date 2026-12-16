"""Literal odd-unit histories and projected deque matching. Python 3, exact integers."""
from collections import Counter, defaultdict, deque
from itertools import product, combinations
from math import factorial, comb, prod
import sys


def carries(c):
    q=[];h=0
    for a in c:
        h=max(0,h+a-1);q.append(h)
    return q


def occupied(c):
    out=set();h=0
    for j,a in enumerate(c):
        if h+a:out.add(j)
        h=max(0,h+a-1)
    return out|set(range(len(c),len(c)+h))


def literal(c):
    """Independent exact reverse first-zero histories; prune nonunit odd moves."""
    if not any(c):yield ();return
    n=len(c);q=carries(c);q+=list(range(q[-1]-1,-1,-1))
    h=max((i for i,a in enumerate(c) if a==1),default=-1)
    for j,a in enumerate(c):
        if not (a==2 and j>h or a==1 and j==h):continue
        b=j
        while q[b]>0:b+=1
        d=b-j
        if d%2 and d!=1:continue
        for tail in literal(c[:j]+(a-1,)+c[j+1:]):yield ((j,b),)+tail


def projected(c):
    q=carries(c)
    odd={i for i,a in enumerate(c) if a==2 or a==1 and q[i]%2==1}
    even={i for i,a in enumerate(c) if a==2 or a==1 and q[i]%2==0}
    special={i for i,a in enumerate(c) if a==1 and q[i]>0 and q[i]%2==0}
    inherited={i for i,a in enumerate(c) if a==1 and q[i]%2==0}
    O=occupied(c);oddends={i+1 for i in odd}
    if not oddends<=O:return None
    E=O-oddends
    assert len(even)==len(E)
    return even,E,special,inherited,odd


def profile(A,E):
    if not A and not E:return []
    Q=[];h=0
    for j in range(max(A|E)+1):
        h+=int(j in A)-int(j in E);Q.append(h)
    return Q


def forced_prefix(A,E,S,H,v,n):
    """Strip the unique projected special exterior prefix, using only the word."""
    A=set(A);E=set(E);S=set(S);H=set(H);out=[]
    for d in v:
        if not S or not H:break
        j=max(H)
        if j not in S:break
        Q=profile(A,E)
        b=j
        while Q[b]>0:b+=1
        if b<n or b-j!=d:break
        out.append((j,b));A.remove(j);E.remove(b);S.remove(j);H.remove(j)
    return A,E,S,H,tuple(out)


def chains(A,E,S,H):
    """Canonical deque rows. Each vertex is (coordinate, forced cut?)."""
    rows=[];active=deque();F=set()
    for x in sorted(A|E):
        if x in A and x in E:
            if not active:
                assert x not in S
                F.add(x)
            elif x in S:
                row=active.popleft();row.append((x,True));active.append(row)
            elif x in H:
                # In a valid input this is an idle inherited singleton, at Q=0.
                raise AssertionError(('idle singleton at positive height',x))
            else:
                active[0].append((x,False))
        elif x in A:
            row=[(x,True)]
            if x in S:active.append(row)
            else:active.appendleft(row)
        else:
            row=active.popleft();row.append((x,True));rows.append(row)
    assert not active
    clean=[]
    for row in rows:
        parity=row[0][0]%2
        r=[]
        for x,forced in row:
            if x%2==parity:r.append((x,forced))
            else:
                if forced:return None
                F.add(x)
        assert len(r)>=2
        clean.append(tuple(r))
    return tuple(clean),F


def ranges(A,E,S,H,n):
    Q=profile(A,E)
    r=sorted((x for x in E if x>=n),reverse=True)
    h=max(H,default=-1)
    # Any exterior normal start is above all still-pending inherited even singles.
    D=[]
    for i,b in enumerate(r,1):
        D.append({b-j for j in A-H if h<j<n and Q[j]==i and
                  min(Q[j:n])>=i and b-j>0 and (b-j)%2==0})
    assert sum(map(len,D))==len(set().union(*D)) if D else True
    return r,D


def config(rows,F,zeros):
    ans={(j,j) for j in F}
    for row in rows:
        kept=[]
        for j,forced in row:
            if j in zeros:
                assert not forced
                ans.add((j,j))
            else:kept.append(j)
        ans.update(zip(kept,kept[1:]))
    return ans


def check_fiber(c,w,histories,stats):
    A,E,S,H,L=projected(c)
    n=len(c);p=sum(c)-carries(c)[-1];k=sum(x<n for x in E)
    v=tuple(d for d in w if d%2==0)
    A,E,S,H,prefix=forced_prefix(A,E,S,H,v,n)
    v=v[len(prefix):];z=v.count(0);m=k-z
    rowdata=chains(A,E,S,H)
    assert rowdata is not None
    rows,F=rowdata
    R,D=ranges(A,E,S,H,n)
    ni=[sum(d in ds for d in v) for ds in D]
    assert all(ni) and sum(x-1 for x in ni)<=m if ni else True
    opt={j for row in rows for j,forced in row if not forced}
    assert F and z>=len(F) and len(opt)<=k-len(F)
    maps=set();skeletons=set()
    for path in histories:
        ev=tuple((j,b) for j,b in path if (b-j)%2==0)
        assert ev[:len(prefix)]==prefix
        ev=ev[len(prefix):]
        assert len(set(j for j,b in ev))==len(A) and set(j for j,b in ev)==A
        assert set(b for j,b in ev)==E
        assert not any(j in S and b>=n for j,b in ev)
        zeros={j for j,b in ev if j==b}
        assert F<=zeros and zeros-F<=opt
        assert config(rows,F,zeros-F)==set(ev),(c,w,ev,rows,F,zeros)
        maps.add(tuple(sorted(ev)))
        sk=tuple(j for j,b in ev)
        assert sk not in skeletons
        skeletons.add(sk)
        ext=[(j,b) for j,b in ev if b>=n]
        assert [b for j,b in ext]==R
        assert all(b-j in ds for (j,b),ds in zip(ext,D))
        assert all(j>max(H,default=-1) for j,b in ext)
        if ext:
            assert all(b<=min(j for j,b in ext) for j,b in ev if j in S)
        stats['special_external_events']+=len(prefix)
        stats['histories']+=1
    W=prod(factorial(f) for d,f in Counter(v).items() if d)
    C=len(maps)
    assert C<=comb(k-len(F),z-len(F))
    assert C*W<=factorial(m)*prod(ni)
    assert len(histories)<=factorial(z)*C*W<=factorial(k),(c,w,len(histories),z,C,W,k)
    assert len(histories)<=factorial((p+1)//2)
    stats['fibers']+=1
    stats['special_fibers']+=bool(projected(c)[2])
    stats['multiple_maps']+=C>1
    stats['nontrivial_deque_fibers']+=bool(S)
    stats['special_flat_fibers']+=any(forced and j in S for row in rows for j,forced in row[1:-1])


def run(n):
    stats=Counter()
    for k in range(1,n+1):
        for c in product(range(3),repeat=k):
            if not any(c):continue
            groups=defaultdict(list)
            for path in literal(c):groups[tuple(b-j for j,b in path)].append(path)
            for w,histories in groups.items():check_fiber(c,w,histories,stats)
        print(k,dict(stats),flush=True)
    print('PASS',dict(stats))


if __name__=='__main__':run(int(sys.argv[1]) if len(sys.argv)>1 else 7)
