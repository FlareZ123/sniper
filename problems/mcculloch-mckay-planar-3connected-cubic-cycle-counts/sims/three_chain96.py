"""Exact literal three-chain certificate, Python standard library only."""
from itertools import combinations, product

# delta, gamma, rotation code, root, slot, small omitted neighbor, small output pair
MACROS = [
 (82,21,"BCDADEAEFAGBBHCCIGDFJEKLFMNGNOHOPHPMILNIMJJPKKOL",12,2,2,1),
 (83,21,"BCDADEAEFAGBBHCCHIDIJEKFFLGGMNHNOIPMJLPJOKKNPLOM",15,5,2,1),
 (84,21,"BCDADEAEFAGBBHCCIGDFJEKIFHLGMNHNOIOPJPNJMKKPLLOM",15,5,1,0),
 (88,21,"BCDADEAEFAGBBHCCIGDFJEKIFHLGMNHNOIOPJPNJMKKPLLOM",15,5,0,0),
 (89,19,"BCDADEAEFAGBBHCCHIDIJEKFFLGGMNHNOIPMJLPJOKKNPLOM",15,2,0,1),
 (90,19,"BCDADEAEFAGBBHCCIGDFJEJKFLMGNHHOLIKMILPJPOKNPMON",15,2,2,2),
 (99,21,"BCDADEAEFAGBBHCCHIDJKELFFMNGNOGOPHPMILNIMJJPKKOL",15,2,0,0),
]
SEEDS = [
 (4,6,"BCDADEAEFAGBBHCCHGDFHEGF",3),
 (7,12,"BCDADEAFGAHBBIFCEGCFJDJIEHJGIH",0),
 (13,26,"BCDADEAFGAHBBIFCEJCJKDKIEHLFLGGLHIKJ",0),
]

def decode(s):
    n=len(s)//3
    assert len(s)==3*n
    G=[tuple(ord(c)-65 for c in s[3*i:3*i+3]) for i in range(n)]
    assert all(len(set(row))==3 and i not in row for i,row in enumerate(G))
    assert all(0<=j<n and i in G[j] for i,row in enumerate(G) for j in row)
    for k in range(3):
        for deleted in combinations(range(n),k):
            keep=set(range(n))-set(deleted)
            seen={min(keep)}; todo=list(seen)
            while todo:
                for y in G[todo.pop()]:
                    if y in keep-seen: seen.add(y);todo.append(y)
            assert seen==keep
    arcs={(i,j) for i in range(n) for j in G[i]}
    faces=0
    while arcs:
        start=min(arcs);u,v=start;faces+=1
        while True:
            arcs.remove((u,v));u,v=v,G[v][(G[v].index(u)+1)%3]
            if (u,v)==start:break
    assert n-3*n//2+faces==2
    return G

def paths(G,root,source,target):
    def walk(P):
        if P[-1]==target:yield P;return
        for y in G[P[-1]]:
            if y!=root and y not in P:yield from walk(P+(y,))
    yield from walk((source,))

def cycles(G,root):
    for start in range(len(G)):
        if start==root:continue
        def walk(P):
            if len(P)>=3 and start in G[P[-1]] and P[1]<P[-1]:yield P
            for y in G[P[-1]]:
                if y>start and y!=root and y not in P:yield from walk(P+(y,))
        yield from walk((start,))

def counts(G,root,slot=None,small=None):
    def coeff(P,cycle):
        if slot not in P:return (0,1)
        i=P.index(slot)
        prev=P[i-1] if i or cycle else root
        nxt=P[(i+1)%len(P)] if i+1<len(P) or cycle else root
        assert prev!=nxt and prev in G[slot] and nxt in G[slot]
        return (1 if G[slot][small] not in (prev,nxt) else 2,0)
    def tally(Ps,cycle):
        a=b=0
        for P in Ps:
            x,y=coeff(P,cycle);a+=x;b+=y
        return a,b
    return [tally(paths(G,root,s,t),False) for s,t in combinations(G[root],2)]+[tally(cycles(G,root),True)]

def main():
    for t,d,s,r in SEEDS:
        G=decode(s);p=counts(G,r)
        assert sorted(b for a,b in p[:3])==[t,2*t,2*t] and p[3]==(0,d)
    for delta,gamma,s,r,v,p,z in MACROS:
        G=decode(s);a=counts(G,r,v,p)
        assert a[z]==(40,10)
        assert all(a[i]==(80,20) for i in range(3) if i!=z)
        assert a[3]==(delta,gamma)
        print('macro',delta,gamma,'PASS',a)
    D=[(d-82,g-21) for d,g,*_ in MACROS]
    pairs={}
    for ds in product(D,repeat=3):
        A=sum((39*t+10)*d for (t,*_),(d,g) in zip(SEEDS,ds))
        B=sum(39*g-10*d for d,g in ds)
        assert -510<=B<=0
        if 966<=A<=6762:pairs.setdefault(A,B)
    A=sorted(pairs)
    assert A[0]==966 and A[-1]==6762
    assert max(y-x for x,y in zip(A,A[1:]))<=49
    print('digit slopes:',len(A),'span:',A[-1]-A[0],'max gap:',max(y-x for x,y in zip(A,A[1:])))
    L=14
    for n in range(25):
        vals=[(a*40**n+pairs[a])//39 for a in A]
        assert all((a*40**n+pairs[a])%39==0 for a in A)
        assert max(abs(y-x) for x,y in zip(vals,vals[1:]))<=L+1
        L+=max(vals)-min(vals)
        assert 39*L>=5796*40**n-510
    print('PASS: literal planar cubic cores, seeds, all seven affine maps, 25 overlap stages')

if __name__=='__main__':main()
