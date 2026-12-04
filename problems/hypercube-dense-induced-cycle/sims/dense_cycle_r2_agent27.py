from itertools import combinations
P=(0,1,5,7,39,38,46,14,30,31,29,61,53,52,48,56,40,41,43,59,51,19)
BS=tuple(16+sum(1<<j for j in c) for c in combinations(range(4),2))
PORTS={0,15,*BS}

def check_path(p,n):
    s=set(p)
    assert len(s)==len(p)
    for i,x in enumerate(p):
        assert {x^(1<<j) for j in range(n)}&s == set(p[max(0,i-1):i]+p[i+1:i+2])
    assert all(x in s or any(x^(1<<j) in s for j in range(n)) for x in range(1<<n))

def path(a,b):
    target=(b^a)&15
    perm=[i for i in range(4) if (target>>i)&1]+[i for i in range(4) if not (target>>i)&1]
    return tuple((v&48)^a^sum(((v>>i)&1)<<perm[i] for i in range(4)) for v in P)

def colors(x,m):
    a=15*((x>>1).bit_count()%2)
    p=(x&-x).bit_length()-1
    b=2 if x==0 or p==m-1 else (3*(p%2)+(x>>(p+2)).bit_count())%6
    return a,BS[b]

def check_cycle(s,n,r):
    assert len(s)>=4
    todo={next(iter(s))};seen=set()
    while todo:
        x=todo.pop()
        if x in seen:continue
        seen.add(x)
        nbr={x^(1<<j) for j in range(n)}&s
        assert len(nbr)==2
        todo.update(nbr-seen)
    assert seen==s
    for _ in range(r):
        seen|={x^(1<<j) for x in seen for j in range(n)}
    assert len(seen)==1<<n

for a in (0,15):
    for b in BS:
        p=path(a,b)
        assert p[0]==a and p[-1]==b and set(p)&PORTS=={a,b}
        check_path(p,6)
for n in range(2,8):
    if n<=4:s={0,1,2,3}
    elif n==5:s={0,1,3,7,6,14,12,8}
    elif n==6:s={0,1,3,7,6,14,10,26,27,25,29,21,20,16}
    else:s=set(P)|{64+x for x in (0,16,18,19)}
    check_cycle(s,n,2)
for m in range(1,10):
    s=set()
    for x in range(1<<m):
        a,b=colors(x,m)
        p=path(a,b)
        tags=set(p) if x.bit_count()%2==0 else {a,b}|{64+z for z in p}
        s.update((x<<7)|z for z in tags)
    assert len(s)==23*(1<<m)
    check_cycle(s,m+7,2)
    print(m+7,len(s),flush=True)
print('PASS')
