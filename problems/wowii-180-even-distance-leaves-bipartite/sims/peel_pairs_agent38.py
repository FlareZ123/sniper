"""Exact diagnostics for the two-element-fiber matching-peel equivalence."""
from itertools import combinations, product

def alpha(adj):
    n=len(adj)
    return max(s.bit_count() for s in range(1<<n) if all(not (s>>i&1 and adj[i]&s) for i in range(n)))

def peel(adj, fibers):
    for r in product(*[[-1]+list(f) for f in fibers]):
        if all(x==-1 for x in r):continue
        selected=sum(1<<x for x in r if x>=0)
        covered=selected
        for x in r:
            if x>=0:covered|=adj[x]
        if all(x==-1 or all(covered>>y&1 for y in f) for x,f in zip(r,fibers)):
            return True
    return False

def countpm(adj, mask):
    if not mask:return 1
    p=mask&-mask;i=p.bit_length()-1
    rest=mask^p; choices=rest&adj[i]; out=0
    while choices:
        q=choices&-choices;choices^=q
        out+=countpm(adj,rest^q)
    return out

def comps(adj):
    unseen=(1<<len(adj))-1;c=0
    while unseen:
        c+=1; front=unseen&-unseen;unseen^=front
        while front:
            p=front&-front;front^=p
            reached=adj[p.bit_length()-1]&unseen;front|=reached;unseen^=reached
    return c

def graph(n, edges):
    a=[0]*n
    for i,j in edges:a[i]|=1<<j;a[j]|=1<<i
    return a

def augmented(a,fibers):
    h=a[:]
    for i,j in fibers:h[i]|=1<<j;h[j]|=1<<i
    return h

def main():
    total=unique=0
    for m in range(1,4):
        f=[(2*i,2*i+1) for i in range(m)]
        e=[(i,j) for i,j in combinations(range(2*m),2) if i//2!=j//2]
        for mask in range(1<<len(e)):
            a=graph(2*m,[edge for k,edge in enumerate(e) if mask>>k&1])
            h=augmented(a,f)
            u=countpm(h,(1<<(2*m))-1)==1
            assert peel(a,f)!=u
            if u:
                unique+=1;assert alpha(a)>=m+comps(h)
            total+=1
    f=[(0,6),(1,5),(2,4),(3,7)]
    a=graph(8,[(0,1),(0,2),(3,6),(4,5),(6,7)])
    assert alpha(a)==5 and not peel(a,f)
    assert not any(all(not(a[i]>>j&1) for i,j in combinations(r,2)) for r in product(*f))
    print('PASS',total,'pair instances;',unique,'unique perfect matchings; independent-transversal obstruction checked')
if __name__=='__main__':main()
