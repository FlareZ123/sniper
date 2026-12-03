from math import gcd, isqrt

def components(r,s,k):
    D=r+s
    p=list(range(D))
    def root(x):
        while p[x]!=x:
            p[x]=p[p[x]]
            x=p[x]
        return x
    def union(a,b):
        p[root(a)]=root(b)
    for t in range(D): union(t,(k-t)%D)
    for d in (r,s):
        for t in range(d): union(t,d-1-t)
    return len({root(x) for x in range(D)})

def count(r,s,k,accelerate=True):
    assert r>0 and s>0 and r%2==s%2==1 and 0<=k<r+s and k%2==0
    c=k+1
    while True:
        a,b=sorted((r,s));D=a+b;k=c-1
        if a==b:
            return a+1 if k==a-1 else (a+3)//2
        d=b-a
        if c<d:
            H=a+c
            if accelerate and b>=3*H:
                q=(b-max(a,c))//H
                r,s,c=(c if q%2 else a),b-q*H,(a if q%2 else c)
            else:
                r,s,c=c,d-c,a%d
            continue
        L=min(D-1,a+k)-max(b,k+1)+1
        assert L>0 and L%2==1
        g=gcd(d,b-1-k)
        return (g+2)//2+(L+1)//2

def check_primal(n,r,s):
    # First three darts are indexed by x, -x, r+x.
    D=r+s;m=(n-1)//2; half=s*pow(2,-1,n)%n
    def face(x):
        u=(x-half)%n
        return min(u,n-u)
    adj=[[] for _ in range(n)]
    for h in (0,r,D):
        for v in range(n):
            w=(h-v)%n
            if v>=w:continue
            x,y=(v,w) if h==0 else ((-v,-w) if h==r else (v-r,w-r))
            if (face(x)-face(y))%2:
                adj[v].append(w);adj[w].append(v)
    assert all(len(e)==2 for e in adj)
    seen=set();cycles=0
    for v in range(n):
        if v in seen:continue
        cycles+=1;stack=[v];seen.add(v)
        while stack:
            for w in adj[stack.pop()]:
                if w not in seen:seen.add(w);stack.append(w)
    assert cycles==count(r,s,(n-1)%D)-1
    return cycles

if __name__=='__main__':
    tested=0
    for r in range(1,100,2):
        for s in range(r,100,2):
            for k in range(0,r+s,2):
                assert components(r,s,k)==count(r,s,k)==count(r,s,k,False),(r,s,k)
                tested+=1
    print('PASS exact component counts:',tested)
    import random
    rng=random.Random(37)
    for _ in range(1000):
        a=2*rng.randrange(1,10**18)+1
        c=2*rng.randrange(0,100)+1
        b=a+c+2*rng.randrange(1,1000)+1
        assert count(a,b,c-1)==count(a,b,c-1,False)
        a=2*rng.randrange(0,100)+1
        b=2*rng.randrange(1,10000)+1
        c=2*rng.randrange(0,(a+b)//2)+1
        assert count(a,b,c-1)==count(a,b,c-1,False)
    print('PASS 2000 accelerated-vs-ordinary large-input checks')
    for j in range(1,11):
        r=8*j+1;s=r+8;D=r+s
        for q in (3,5,11):
            assert check_primal(q*D+3,r,s)==1
    n,r,s=1693,9,17
    assert all(n%p for p in range(2,isqrt(n)+1))
    assert check_primal(n,r,s)==1
    vals={((z-x)*pow(y-x,-1,n))%n for x in (0,r,r+s) for y in (0,r,r+s) for z in (0,r,r+s) if len({x,y,z})==3}
    assert vals=={191,196,597,1097,1498,1503}
    assert all(gcd(n+1,b)>2 for b in vals if b%2==0)
    print('PASS 31 primal Hamilton cycles, including prime 1693')
