from functools import lru_cache
from itertools import product, combinations

@lru_cache(maxsize=None)
def rank(a, p):
    if not a or not a[0]:
        return 0
    b = [list(row) for row in a]
    r = 0
    for j in range(len(b[0])):
        k = next((k for k in range(r, len(b)) if b[k][j] % p), None)
        if k is None:
            continue
        b[r], b[k] = b[k], b[r]
        v = pow(b[r][j] % p, -1, p)
        b[r] = [(x*v) % p for x in b[r]]
        for k in range(r+1,len(b)):
            v = b[k][j] % p
            if v:
                b[k] = [(x-v*y) % p for x,y in zip(b[k],b[r])]
        r += 1
        if r == len(b):
            break
    return r

def transpose(a):
    return tuple(zip(*a))

def take(a, inds):
    return tuple(a[i] for i in inds)

def reps(a, h=1):
    seen = {}
    result = []
    for i, row in enumerate(a):
        if any(row) and seen.get(row,0) < h:
            seen[row] = seen.get(row,0)+1
            result.append(i)
    return result

def subset_rows(m, a, b, p):
    # Independently find a bounded witness by adding only rank-increasing rows.
    inds = reps(m)
    target = rank(a,p),rank(b,p)
    old = rank(take(a,inds),p),rank(take(b,inds),p)
    base_count = len(inds)
    for i in range(len(m)):
        if i not in inds:
            new = rank(take(a,inds+[i]),p),rank(take(b,inds+[i]),p)
            if new != old:
                inds.append(i)
                old = new
    assert old == target
    d = min(*target, sum(target)-rank(m,p))
    assert len(inds)-base_count <= d, (m,a,b,p,inds,target,d)
    return inds

@lru_cache(maxsize=None)
def pairs(m,p):
    if not m or not m[0]:
        return frozenset({(0,0)})
    edges = [(i,j) for i,row in enumerate(m) for j,x in enumerate(row) if x]
    out = set()
    for mask in range(1<<len(edges)):
        a = [[0]*len(m[0]) for _ in m]
        for k,(i,j) in enumerate(edges):
            if mask>>k&1:
                a[i][j]=1
        a = tuple(map(tuple,a))
        b = tuple(tuple(x-y for x,y in zip(u,v)) for u,v in zip(m,a))
        out.add((rank(a,p),rank(b,p)))
    return frozenset(out)

def kernel(m,h):
    a = take(m,reps(m,h))
    if not a: return ()
    t = transpose(a)
    return transpose(take(t,reps(t,h)))

def check_small():
    # Every literal two-colouring of every 3x3 support, in three fields.
    checks = 0
    for vals in product(range(3),repeat=9):
        a = tuple(tuple(int(vals[3*i+j]==1) for j in range(3)) for i in range(3))
        b = tuple(tuple(int(vals[3*i+j]==2) for j in range(3)) for i in range(3))
        m = tuple(tuple(x+y for x,y in zip(u,v)) for u,v in zip(a,b))
        for p in (2,3,79):
            i = subset_rows(m,a,b,p)
            mt,at,bt = map(transpose,(take(m,i),take(a,i),take(b,i)))
            j = subset_rows(mt,at,bt,p)
            assert (rank(take(at,j),p),rank(take(bt,j),p))==(rank(a,p),rank(b,p))
            checks+=1
    exact=0
    for vals in product(range(2),repeat=9):
        m=tuple(tuple(vals[3*i+j] for j in range(3)) for i in range(3))
        for p in (2,3,79):
            r=rank(m,p)
            full=pairs(m,p)
            for a,b in product(range(4),repeat=2):
                if a+b<r: continue
                h=1+min(a,b,a+b-r)
                assert ((a,b) in full)==((a,b) in pairs(kernel(m,h),p)),(m,p,a,b,h)
                exact+=1
    print('Global extra-row/column witnesses:',checks,'; exact canonical rank-pair comparisons:',exact)

def check_sign_sets():
    # Up to six coordinates, fix one sign vector by coordinate sign flips.
    count=0
    for n in range(1,7):
        vectors=range(1<<n)
        adj={v:tuple(w for w in vectors if w>v and (n+1)//2 <= (v^w).bit_count() < n) for v in vectors}
        def visit(xs, candidates):
            nonlocal count
            s=tuple(tuple(1 if v>>j&1 else -1 for j in range(n)) for v in xs)
            # p=1009 > 6^(6/2), so all possible sign-minor ranks are exact.
            assert 2*len(xs) <= 3*rank(s,1009), (n,xs)
            count+=1
            for i,v in enumerate(candidates):
                allowed=set(adj[v])
                visit(xs+(v,),tuple(w for w in candidates[i+1:] if w in allowed))
        visit((0,),adj[0])
    print('Nonpositive non-antipodal sign families:',count)

def check_79():
    for k in range(1,9):
        assert (k+1)**(k+1) < 79**2*4**k
    assert all(79%p for p in range(2,9))
    print('Eight exact Hadamard margins and primality PASS')

WITNESS = tuple(tuple(map(int,row)) for row in '''01001110000011
01011010000110
01000110001110
11000110000000
00111001000001
00011011010111
00100101001001
00000111011111
00000000111111
10000111010001
10000000110001
10010011010100
11111000100001
11110000101100'''.splitlines())

def check_witness():
    assert rank(WITNESS,79)==7  # only rank through 8 is needed
    for name,m in [('rows',WITNESS),('columns',transpose(WITNESS))]:
        for i in combinations(range(14),7):
            if 0 not in i: continue
            j=tuple(x for x in range(14) if x not in i)
            a,b=rank(take(m,i),79),rank(take(m,j),79)
            if a==b==6:
                print('A71 witness explicit balanced cap:',name,i,j,'ranks',(a,b)); return
    raise AssertionError('No balanced 7+7 whole-type split found')

if __name__=='__main__':
    check_79(); check_witness(); check_sign_sets(); check_small()
    print('PASS: all exact finite checks')
