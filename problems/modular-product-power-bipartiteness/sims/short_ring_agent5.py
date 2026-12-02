from itertools import product

def bipartite(n, edges):
    g=[[] for _ in range(n)]
    for i,j in edges:
        if i==j:return False
        g[i].append(j);g[j].append(i)
    c=[-1]*n
    for s in range(n):
        if c[s]>=0:continue
        c[s]=0;q=[s]
        for i in q:
            for j in g[i]:
                if c[j]<0:c[j]=c[i]^1;q.append(j)
                elif c[j]==c[i]:return False
    return True

def test_forms(p,d,w):
    V=list(product(range(p),repeat=d));W=list(product(range(p),repeat=w));ij=[(i,j) for i in range(d) for j in range(i,d)]
    pairs=[(i,j,tuple((a[x]*b[y]+(a[y]*b[x] if x!=y else 0))%p for x,y in ij)) for i,a in enumerate(V) for j,b in enumerate(V) if i<=j]
    count=bad=0
    for coeff in product(W,repeat=len(ij)):
        edge={z:[] for z in W};loops=set()
        for i,j,s in pairs:
            z=tuple(sum(t*c[k] for t,c in zip(s,coeff))%p for k in range(w))
            if i==j:loops.add(z)
            else:edge[z].append((i,j))
        fails=[z for z in W if z not in loops and not bipartite(len(V),edge[z])]
        nonzero=[z for z in coeff if any(z)]
        rank1=bool(nonzero) and all(any(tuple(t*a%p for a in nonzero[0])==z for t in range(p)) for z in coeff)
        alternating=p==2 and all(not any(z) for z,(i,j) in zip(coeff,ij) if i==j)
        expected=rank1 and alternating
        assert bool(fails)==expected,(p,d,w,coeff,fails,expected)
        count+=1;bad+=bool(fails)
    print('bilinear forms',p,d,w,count,'failures',bad,flush=True)

def check_length5(p,delta):
    V=list(product(range(p),repeat=4));n=len(V);edges={z:[] for z in product(range(p),repeat=2)};loops=set()
    for i,(a,b,c,d) in enumerate(V):
        for j in range(i,n):
            x,y,z,w=V[j];val=(a*x%p,(a*z+c*x+delta*b*y)%p)
            if i==j:loops.add(val)
            else:edges[val].append((i,j))
    failures=[z for z in edges if z not in loops and not bipartite(n,edges[z])]
    expected=[(0,c) for c in range(1,p) if delta and c not in {delta*b*b%p for b in range(p)}]
    assert failures==expected,(p,delta,failures,expected)
    print('length5',p,delta,'failures',failures,flush=True)

if __name__=='__main__':
    for p,d,w in [(2,2,1),(2,2,2),(2,2,3),(2,3,1),(2,4,1),(3,2,1),(3,2,2),(3,2,3),(3,3,1)]:test_forms(p,d,w)
    for p in (3,5):
        for delta in range(p):check_length5(p,delta)
