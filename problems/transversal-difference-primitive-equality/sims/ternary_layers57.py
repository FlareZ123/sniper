from itertools import product
from collections import Counter, defaultdict

P=list(product(range(9),range(9),range(3)))
def norm(x,y,z): return x%9,y%9,z%3
def diff(g,h):
    return {norm(i-k,j-l,g[3*i+j]-h[3*k+l])
            for i,j,k,l in product(range(3),repeat=4)}
def mask(D,s=(0,0,0)):
    a,b,c=s
    return sum(1<<(((x+a)%9)*27+((y+b)%9)*3+(z+c)%3) for x,y,z in D)
def cyclic_union(D0,D1,D2):
    # Translate one cyclic edge to zero. Relative horizontal shifts sum to 0
    # modulo 3 and relative high third shifts sum to 2 modulo 3.
    m0=mask(D0);m1={s:mask(D1,s) for s in P};m2={s:mask(D2,s) for s in P}
    best=243;count=0
    for x,y,z in P:
        for u in range((-x)%3,9,3):
            for v in range((-y)%3,9,3):
                w=(2-z)%3
                best=min(best,(m0|m1[x,y,z]|m2[u,v,w]).bit_count());count+=1
    assert count==2187
    return best

def three_four():
    g=[tuple((1 if j<2 else 2) if i==1 else 0 for i,j in product(range(3),repeat=2)),
       tuple((1 if j==0 else 2) if i==1 else 0 for i,j in product(range(3),repeat=2))]
    D={(a,b):diff(g[a],g[b]) for a,b in product(range(2),repeat=2)}
    assert len(D[0,0])==len(D[1,1])==35 and D[0,0]==D[1,1]
    assert len(D[0,1])==len(D[1,0])==33
    for a,b,c in [(0,0,0),(1,1,1),(0,0,1),(1,1,0)]:
        n=cyclic_union(D[b,a],D[c,b],D[a,c]);assert n==(60 if a==c else 56)
        print('3+4 shapes',a,b,c,'min union',n,'total',35+2*n)

def bit(x,y,z): return 1<<(9*x+3*y+z)
def profile(G):
    g=lambda i,j:G[(i%3)*3+j%3]
    u=v=p=m=0
    for i,j in product(range(3),repeat=2):
        x=2 if i==2 else 0;y=2 if j==2 else 0
        u|=bit(x,0,(g(i+1,j)-g(i,j))%3)
        v|=bit(0,y,(g(i,j+1)-g(i,j))%3)
        p|=bit(x,y,(g(i+1,j+1)-g(i,j))%3)
        m|=bit(x,1 if j==0 else 0,(g(i+1,j-1)-g(i,j))%3)
    return u,v,p,m

def size(p):return tuple(x.bit_count() for x in p)
def good(p):return all(x<=y for x,y in zip(size(p),(4,4,5,5)))
def four_four():
    profiles=defaultdict(list)
    for z in product(range(3),repeat=8):
        G=(0,)+z;p=profile(G)
        if good(p):profiles[p].append(G)
    assert sum(map(len,profiles.values()))==153 and len(profiles)==117
    keys=list(profiles);np=0
    for i,a in enumerate(keys):
        for j in range(i,len(keys)):
            b=keys[j];p=tuple(x|y for x,y in zip(a,b))
            if good(p):assert i==j;np+=1
    assert np==117
    eligible=[k for k in keys if size(k)[:2]==(4,4)]
    assert len(eligible)==72 and all(len(profiles[k])==1 for k in eligible)
    ds={frozenset(diff(profiles[k][0],profiles[k][0])) for k in eligible}
    assert len(ds)==72 and Counter(map(len,ds))=={35:36,37:36}
    counts=Counter()
    for D in ds:
        n=cyclic_union(D,D,D);counts[len(D),n,len(D)+2*n]+=1
        assert min((mask(D)|mask(D,(x,y,z))).bit_count() for x,y,z in P if z)>=48
    assert counts=={(35,60,155):36,(37,60,157):36}
    print('4+4 profiles 153 / 117; compatible pairs 117; 72 eligible unique templates')
    print('4+4 sharp totals',counts)
if __name__=='__main__':
    three_four();four_four()
