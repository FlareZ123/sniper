from itertools import accumulate
import random


def partitions(n, lo=1):
    if n == 0:
        yield ()
    for i in range(lo, n + 1):
        for p in partitions(n-i, i):
            yield (i,) + p


def construct(paths, sizes):
    # paths are lists of interior vertices, ordered from u=0 to v=1
    assert sum(map(len, paths)) + 2 == sum(sizes)
    if len(sizes) == 1:
        return [(set(range(sum(sizes))), None)]
    residual = list(map(len, paths))
    peeled = [[] for _ in paths]
    pending = sorted(sizes, reverse=True)
    while len(pending) > 2 and max(residual, default=0) >= pending[-1]:
        i = max(range(len(paths)), key=residual.__getitem__)
        q = pending.pop()
        residual[i] -= q
        peeled[i].append(q)
    caps = [q - (j < 2) for j, q in enumerate(pending)]
    groups = [set() for _ in caps]
    groups[0].add(0)
    groups[1].add(1)
    pos = 0
    cuts = list(accumulate(caps))
    done = []
    for path, left, removed in zip(paths, residual, peeled):
        portions = []
        while left:
            j = next(j for j, c in enumerate(cuts) if c > pos)
            q = min(left, cuts[j]-pos)
            portions.append((j, q))
            pos += q
            left -= q
        assert len(portions) <= 2
        assert len(portions) < 2 or portions[0][0] % 2 != portions[1][0] % 2
        a = b = 0
        for j, q in portions:
            if j % 2 == 0:
                groups[j].update(path[:q]); a = q
            else:
                groups[j].update(path[len(path)-q:]); b = q
        mid = a
        for q in removed:
            done.append((set(path[mid:mid+q]), None))
            mid += q
        assert mid+b == len(path)
    assert pos == sum(caps)
    return done + [(g, j % 2) for j, g in enumerate(groups)]


def check(lengths, sizes):
    n = sum(lengths) + 2
    adj = [set() for _ in range(n)]
    paths, offset = [], 2
    for m in lengths:
        path = list(range(offset, offset+m)); offset += m
        paths.append(path)
        chain = [0] + path + [1]
        for x,y in zip(chain, chain[1:]):
            adj[x].add(y); adj[y].add(x)
    if not lengths:
        adj[0].add(1); adj[1].add(0)
    blocks = construct(paths, sizes)
    assert sorted(map(lambda b:len(b[0]), blocks)) == sorted(sizes)
    assert sum(len(g) for g,_ in blocks) == n
    assert set.union(*(g for g,_ in blocks)) == set(range(n))
    for g,helper in blocks:
        target = g | ({helper} if helper is not None else set())
        seen = {next(iter(target))}; todo = list(seen)
        while todo:
            x = todo.pop()
            for y in (adj[x] & target) - seen:
                seen.add(y); todo.append(y)
        assert seen == target, (lengths,sizes,g,helper)


if __name__ == '__main__':
    count=0
    for n in range(2, 17):
        for lengths in partitions(n-2):
            for sizes in partitions(n):
                check(lengths,sizes); count += 1
    print('exhaustive length/size multisets:', count)
    rng=random.Random(5103)
    for _ in range(5000):
        lengths=[rng.randint(1,80) for _ in range(rng.randint(1,30))]
        n=sum(lengths)+2
        cuts=sorted(rng.sample(range(1,n),rng.randint(0,min(n-1,60))))
        sizes=[b-a for a,b in zip([0]+cuts,cuts+[n])]
        check(lengths,sizes)
    print('random instances: 5000')


def odd_factor(paths, r):
    n = sum(map(len,paths))+2
    assert r >= 3 and r % 2 == 1 and n % r == 0
    if n == r:
        return [set(range(n))]
    s=(r-1)//2
    m=list(map(len,paths)); peeled=[0]*len(m); K=n//r
    for i in range(len(m)):
        q=min(m[i]//r,K-2)
        m[i]-=r*q; peeled[i]+=q; K-=q
    M=sum(m)
    assert M+2==K*r
    lo=[max(0,z-s) for z in m]; hi=[min(s,z) for z in m]
    if K==2:
        x=[0]*len(m); left=r-1
        for i,z in enumerate(m):
            x[i]=min(left,z); left-=x[i]
        special=None
    else:
        assert max(m,default=0)<=2*s
        W=sum(hi)-sum(lo)
        A=(M+(r if K%2 else 0))//2
        if sum(hi)>=A:
            x=lo[:]; left=A-sum(lo)
            for i in range(len(x)):
                d=min(left,hi[i]-lo[i]); x[i]+=d; left-=d
            assert left==0
            special=None
        else:
            delta=A-sum(hi)
            large=[i for i,z in enumerate(m) if z>s]
            assert len(large)>=3 and 1<=delta<=s
            i=max(large,key=m.__getitem__)
            j=next(j for j in large if j!=i)
            x=hi[:]; x[i]+=delta
            assert x[i]<=m[i]
            special=(i,j,delta)
    y=[z-a for z,a in zip(m,x)]
    groups=[]; U=[]; V=[]
    for path,a,b,q in zip(paths,x,y,peeled):
        U+=path[:a]; V+=path[len(path)-b:]
        for j in range(q):
            groups.append(set(path[a+j*r:a+(j+1)*r]))
        assert a+b+q*r==len(path)
    if K==2:
        return groups+[set(U+[0]),set(V+[1])]
    if special is not None:
        i,j,d=special
        star=set(paths[i][:s+d]+paths[j][:s-d]); assert len(star)==r-1
        groups.append(star|{0}); U=[z for z in U if z not in star]
    else:
        groups.append(set(U[:r-1])|{0}); U=U[r-1:]
    groups.append(set(V[:r-1])|{1}); V=V[r-1:]
    assert len(U)%r==len(V)%r==0
    for seq in (U,V):
        for j in range(0,len(seq),r):
            groups.append(set(seq[j:j+r]))
    return groups


def check_odd(lengths,r):
    n=sum(lengths)+2
    paths=[]; data={}; off=2
    shortest=min((z+1 for z in lengths), default=1)
    for i,z in enumerate(lengths):
        path=list(range(off,off+z)); off+=z; paths.append(path)
        for j,v in enumerate(path,1): data[v]=(i,j,z+1-j)
    def dist(a,b):
        if a==b:return 0
        if a<2 and b<2:return shortest
        if b<2:a,b=b,a
        if a<2:
            _,x,y=data[b]
            return min(x,y+shortest) if a==0 else min(y,x+shortest)
        i,x,y=data[a];j,z,w=data[b]
        d=min(x+z,y+w,x+shortest+w,y+shortest+z)
        return min(d,abs(x-z)) if i==j else d
    groups=odd_factor(paths,r)
    assert len(groups)==n//r and all(len(g)==r for g in groups)
    assert set.union(*groups)==set(range(n))
    for g in groups:
        for a in g:
            for b in g:
                assert dist(a,b)<=r-1,(lengths,r,g,a,b)


if __name__=='__main__':
    count=0
    for n in range(3,25):
        for r in range(3,n+1,2):
            if n%r==0:
                for lengths in partitions(n-2):
                    check_odd(lengths,r);count+=1
    print('odd exhaustive:',count)
    rng=random.Random(5104)
    for _ in range(5000):
        r=rng.randrange(3,32,2)
        lengths=[rng.randint(1,3*r) for _ in range(rng.randint(1,30))]
        lengths[-1]+=(-(sum(lengths)+2))%r
        check_odd(lengths,r)
    print('odd random: 5000')
