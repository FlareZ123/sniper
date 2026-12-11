from math import comb,isqrt

def canonical(k,r):
    T=k*(k+1)//2
    if r<=T:
        t=(isqrt(8*r+1)-1)//2
        d=r-t*(t+1)//2
        return [max(t-i,0)+int(t+1-d<=i<=t) for i in range(k+1)]
    q=(r-T+k)//(k+1)
    d=q*(k+1)-(r-T)
    return [q+k-i-int(i<d) for i in range(k+1)]

def moment(g):return sum(i*x for i,x in enumerate(g))
def insert(g):
    g=list(g);g[0]+=1
    j=0
    while j+1<len(g) and g[j]>=g[j+1]+2:
        g[j]-=1;g[j+1]+=1;j+=1
    return g,j

def stable_comps(k,r,prev=None):
    if not k:
        if prev is None or abs(prev-r)<=1:yield (r,)
        return
    vals=range(r+1) if prev is None else range(max(0,prev-1),min(r,prev+1)+1)
    for x in vals:
        for rest in stable_comps(k-1,r-x,x):yield (x,)+rest

n=0;m=0
for k in range(1,151):
    g=[0]*(k+1);L=0
    for r in range(1,501):
        g,j=insert(g);L+=j
        assert g==canonical(k,r),(k,r,g,canonical(k,r))
        assert L==moment(g)
        n+=1
for k in range(1,13):
    for r in range(51):
        g=canonical(k,r)
        opts=list(stable_comps(k,r))
        assert tuple(g) in opts
        assert min(map(moment,opts))==moment(g)
        assert sum(moment(y)==moment(g) for y in opts)==1
        m+=len(opts)
print(f'PASS {n} incremental stabilizations; {m} stable gap vectors independently enumerated')
