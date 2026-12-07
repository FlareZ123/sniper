from itertools import permutations, product
P3=list(permutations(range(3)))
def std(xs):return tuple(sorted(range(len(xs)),key=lambda i:xs[i]).index(i) for i in range(len(xs)))
modes=list(product(permutations(range(3)),product(range(2),repeat=3)))
# a=first pivot,c=last pivot,x=new endpoint, y=free letter. use ranks 0..3.
def coeff(mode,a,c,x,y):
    p,rev=mode; j=sum(z<x for z in (a,c)); h=sum(z<y for z in (a,c));
    return int(p.index(h)<p.index(j) or (h==j and ((y>x) if rev[j] else (y<x))))
def base(mode,a,c,x):
    p,rev=mode; j=sum(z<x for z in (a,c)); return p.index(j)
# additivity on nonpivot coefficients
edges=[(std((a,y,x)),std((y,c,x)),a<c,a,c,x,y) for a,c,x,y in permutations(range(4))]
assert len(set((a,b) for a,b,*_ in edges))==18
components=[]
for sy in (False,True):
    ea=[i for i in P3 if (i[1]<i[2])==sy]; eb=[i for i in P3 if (i[0]<i[2])==sy];components.append((ea,eb))
def solve(l,r):
    W={}
    for i,j,asc,a,c,x,y in edges:
        w=coeff(l if asc else r,a,c,x,y)
        if (i,j) in W and W[i,j]!=w:return None
        W[i,j]=w
    A={}; B={}
    for ea,eb in components:
        for i in ea:A[i]=W[i,eb[0]]-min(W[k,eb[0]] for k in ea)
        for j in eb:B[j]=min(W[k,j] for k in ea)
        if any(A[i]+B[j]!=W[i,j] for i in ea for j in eb):return None
    K={}
    for a,c,x in P3:
        K[(a,c,x)]=base(l if a<c else r,a,c,x)-A[std((a,c,x))]-B[std((a,c,x))]
    return A,B,K

def digit(mode,a,c,x,ys):return base(mode,a,c,x)+sum(coeff(mode,a,c,x,y) for y in ys)
if __name__=='__main__':
    passed=[]; pos=[]; neg=[]
    for l,r in product(modes,repeat=2):
        sol=solve(l,r)
        if sol is None:continue
        passed.append((l,r)); A,B,K=sol
        # possible shift per y<x component, A+=d and B-=d
        good=[]
        ranges=[range(-min(A[i] for i in ea),min(B[j] for j in eb)+1) for ea,eb in components]
        for d0,d1 in product(*ranges):
            ds=(d0,d1)
            if all(K[a,c,x]-ds[c<x]+ds[a<x]>=0 for a,c,x in P3):good.append(ds)
        (pos if good else neg).append((l,r))
    print('mode pairs',len(modes)**2,'additive',len(passed),'positive 3 in same vocab',len(pos),'negative',len(neg))
    for l,r in neg[:5]:print(l,r,solve(l,r))
    # verify digit literal and reconstruction at all words up to n=7 for all accepted modes
    sigs=set()
    for l,r in passed:
        A,B,K=solve(l,r)
        sig=tuple(digit(l if a<c else r,a,c,x,ys) for w in permutations(range(4)) for a,*ys,c,x in [w]);sigs.add(sig)
        for n in range(3,8):
            for w in permutations(range(n)):
                a,*ys,c,x=w
                d=digit(l if a<c else r,a,c,x,ys)
                e=K[std((a,c,x))]+sum(A[std((a,y,x))] for y in (*ys,c))+sum(B[std((y,c,x))] for y in (a,*ys))
                assert d==e
    print('S4 signatures',len(sigs))

def one_digit(s,l,h,m,k,t):
    if t<k:return s*(m+1-k)+(k-1-t if l else t)
    return (1-s)*k+(m-t if h else t-k)

def ins(w,p,s,l,h):
    v=w[:-1]; x=w[-1]
    if not v:return 0
    a=v[p]; k=1+sum(y<a for y in v); t=sum(y<x for y in v)
    return one_digit(s,l,h,len(v),k,t)

G_TABLE=[
((0,-1,0,1,0,0),(0,0,0,0,-1,-1)),
((0,-1,0,1,0,0),(0,0,0,0,0,0)),
((0,-1,1,0,0,0),(0,0,0,0,0,0)),
((0,-1,1,1,-1,0),(0,0,1,0,-2,-1)),
((0,-1,1,1,-1,0),(0,0,1,0,-1,-1)),
((0,0,0,0,0,0),(0,0,0,0,-1,-1)),
((0,0,0,0,0,0),(0,0,0,0,0,0)),
((0,0,0,0,0,0),(0,1,0,0,0,0)),
((0,0,0,1,-1,0),(0,0,0,0,0,0)),
((0,0,0,2,-1,-1),(0,0,0,0,-1,-1)),
((0,0,1,0,-1,0),(0,0,0,0,0,0)),
((0,0,1,0,-1,0),(0,1,1,0,-1,0)),
((1,-1,1,-1,0,0),(0,0,0,0,1,1))]
def mak(w):
    return sum(1+sum(y<w[i] for y in w[i+2:])+sum(y<w[i+1] for y in w[:i]) for i in range(len(w)-1) if w[i]>w[i+1])
def gs(w):
    q=mak(w)
    if len(w)<=2:return [q]*13
    ix=[P3.index(std((w[0],w[1],y))) for y in w[2:]]
    jx=[P3.index(std((w[0],w[i-1],w[i]))) for i in range(2,len(w))]
    return [q+sum(A[i] for i in ix)+sum(S[j]-A[j] for j in jx) for S,A in G_TABLE]
if __name__=='__main__':
    w4=list(permutations(range(4)))
    singles={}
    for p,s,l,h in product((0,-1),range(2),range(2),range(2)):
        sig=tuple(ins(w,p,s,l,h) for w in w4)
        singles[sig]=(p,s,l,h)
    assert set(singles)==sigs
    print('exact one-pivot collapse',len(singles))
    modes14=list(singles.values())
    from collections import Counter
    all_sigs=[[] for _ in range(13*14)]
    total=0
    for n in range(1,8):
        expected=Counter(); counts=[Counter() for _ in all_sigs]
        for w in permutations(range(n)):
            expected[sum(w[i]>w[j] for i in range(n) for j in range(i+1,n))]+=1
            vals=[g+ins(w,*mo) for g in gs(w[:-1]) for mo in modes14]
            for i,v in enumerate(vals):
                counts[i][v]+=1
                if n<=5:all_sigs[i].append(v)
            total+=len(vals)
        assert all(c==expected for c in counts),n
    assert len(set(map(tuple,all_sigs)))==182
    print('composition histograms PASS', total,'word/function evaluations; distinct by S1..S5:',len(set(map(tuple,all_sigs))))
