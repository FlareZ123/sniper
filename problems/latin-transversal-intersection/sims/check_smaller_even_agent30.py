"""Exact certificates for orders 22,24,26. Python standard library only."""
T={
22:[[1,7,20,14,9,19,10,0,12,3,18,8,6,17,13,21,4,16,11,5,15,2],[8,17,3,20,13,11,2,6,12,5,15,7,14,21,18,16,19,0,9,10,4,1],[8,9,3,16,15,19,18,0,14,5,7,4,6,13,21,17,11,12,20,1,10,2]],
24:[[7,19,10,20,9,5,17,2,21,15,6,18,22,14,3,4,12,13,8,23,1,11,0,16],[19,2,20,0,1,11,14,10,23,15,4,5,7,22,17,6,21,9,16,3,12,18,8,13],[23,16,18,0,9,7,17,2,19,3,20,8,6,10,1,11,15,4,14,21,5,13,22,12]],
26:[[9,10,22,7,6,11,20,24,12,14,25,4,16,19,5,18,13,0,2,15,1,21,8,17,3,23],[24,0,13,11,23,4,17,15,9,14,7,10,22,25,5,21,2,16,19,20,12,3,6,8,18,1],[12,0,2,5,14,11,6,25,17,1,15,22,8,18,9,4,19,10,24,7,20,3,21,16,13,23]]}

def xblock(r,c):
    # First four-row block of Ghafari--Wanless (11), here used at order 22.
    x=c-r
    if r==0 and x in (1,5,8): return 3
    if r in (0,1) and c>10 and c%2: return 2
    if r==1 and x in (3,6,8): return 2
    if r==1 and x in (0,1,2,5): return 1
    if (r,c) in ((0,4),(2,3)): return 1
    if r==2 and x in (0,4,7): return -1
    if r==3 and x in (1,2,5,6): return -1
    if r in (2,3) and c%2 and c!=9 and (r,c) not in ((2,3),(2,7),(3,5)): return -2
    if r==2 and x in (2,6): return -2
    return 0

def construct(n):
    L=[[(r+c)%n for c in range(n)] for r in range(n)]
    def swap(r,s,c): L[r][c],L[s][c]=L[s][c],L[r][c]
    def d2(a,b):
        for x in range(1,n,2): swap(a,a+2,(b+x)%n)
        for x in (1,2): swap(a,a+1,(b+x)%n)
    if n==22:
        for r in range(4):
            for c in range(n): L[r][c]=(r+c+xblock(r,c))%n
        d2(4,18); d2(7,11)
        pins=[(2,3),(5,19),(8,12)]; bounds=(-10,12)
    elif n==24:
        for c in range(3,n,4): swap(0,4,c)
        for c in range(0,n,2): swap(2,4,c)
        for c in (0,1): swap(2,3,c)
        d2(5,16); d2(8,14)
        pins=[(3,0),(6,17),(9,15)]; bounds=(-11,13)
    elif n==26:
        for a,b in [(0,0),(4,11),(8,14)]:
            swap(a+1,a+3,b)
            for x in (1,2): swap(a,a+1,(b+x)%n)
            for x in range(3,n,3): swap(a,a+3,(b+x)%n)
        pins=[(1,0),(5,11),(9,14)]; bounds=(-12,15)
    else: raise ValueError(n)
    return L,pins,bounds

def check(n):
    L,pins,bounds=construct(n); S=set(range(n)); m=n//2
    assert all(set(row)==S for row in L)
    assert all({L[r][c] for r in S}==S for c in S)
    D=[[(L[r][c]-r-c+m)%n-m for c in S] for r in S]
    lo=sum(map(min,D)); hi=sum(map(max,D))
    assert (lo,hi)==bounds and [s for s in range(lo,hi+1) if s%n==m]==[m]
    losses=sorted(max(D[r])-max(D[r][j] for j in S-{c}) for r,c in pins)
    assert losses[0]>0 and losses[0]+losses[1]>hi-m
    sets=[]
    for i,t in enumerate(T[n]):
        assert len(t)==n and set(t)==S and {L[r][c] for r,c in enumerate(t)}==S
        assert sum(D[r][c] for r,c in enumerate(t))==m
        assert [t[r]==c for r,c in pins]==[j!=i for j in range(3)]
        sets.append(set(enumerate(t)))
    assert not set.intersection(*sets)
    print(n, 'PASS', (lo,hi), 'losses',losses, 'pins',pins)

if __name__=='__main__':
    for n in (22,24,26): check(n)
