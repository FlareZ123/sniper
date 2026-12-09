from itertools import combinations

def monomials(d):
    return [(a,b,d-a-b) for a in range(d+1) for b in range(d-a+1)]

def mul(A,B):
    c=set()
    for a in A:
        for b in B:
            v=tuple(x+y for x,y in zip(a,b))
            if v in c: c.remove(v)
            else: c.add(v)
    return c

def power(A,e):
    c={(0,)*len(next(iter(A)))}
    while e:
        if e&1: c=mul(c,A)
        A=mul(A,A)
        e//=2
    return c

def rank(rows):
    basis={}
    for c in rows:
        while c:
            i=c.bit_length()-1
            if i in basis: c^=basis[i]
            else: basis[i]=c; break
    return len(basis)

def main():
    e=3
    n=2*e
    ls=[{tuple(int(i==j) for i in range(3)) for j in range(3) if b>>j&1} for b in range(1,8)]
    ps=[power(l,e) for l in ls]
    pairs=list(combinations(range(7),2))
    fs=[mul(p,p) for p in ps]+[mul(ps[i],ps[j]) for i,j in pairs]
    mons=monomials(n)
    columns=[sum((mon in f)<<i for i,f in enumerate(fs)) for mon in mons]
    basis={}
    null=[]
    for j,c in enumerate(columns):
        p=1<<j
        while c:
            i=(c&-c).bit_length()-1
            if i in basis:
                c^=basis[i][0]; p^=basis[i][1]
            else:
                basis[i]=(c,p); break
        if not c: null.append(p)
    es=[(c>>7,p) for i,(c,p) in basis.items() if i>=7]
    assert (len(mons),len(basis),len(basis)-len(es),len(es),len(null))==(28,21,6,15,7)
    tr=[sum(1<<pairs.index(ij) for ij in combinations(t,2)) for t in combinations(range(7),3)]
    def isbad(mask):
        if any(mask&t==t for t in tr): return False
        adj=[[] for _ in ls]
        for k,(i,j) in enumerate(pairs):
            if mask>>k&1: adj[i].append(j); adj[j].append(i)
        color={}
        for i in range(7):
            if i in color: continue
            color[i]=0; stack=[i]
            while stack:
                j=stack.pop()
                for k in adj[j]:
                    if k not in color:
                        color[k]=1-color[j]; stack.append(k)
                    elif color[k]==color[j]: return True
        return False
    mats=[[[mons.index(tuple(x+y for x,y in zip(a,b))) for b in monomials(n-j)] for a in monomials(j)] for j in range(1,e+1)]
    def hf(p):
        return [1]+[rank([sum(((p>>k)&1)<<i for i,k in enumerate(row)) for row in mat]) for mat in mats]
    mask=p=bad=0; freq={}
    for b in range(1,1<<len(es)):
        c,q=es[(b&-b).bit_length()-1]
        mask^=c; p^=q
        if not isbad(mask): continue
        bad+=1; v=p
        for z in range(1<<len(null)):
            if z: v^=null[(z&-z).bit_length()-1]
            h=hf(v); length=2*sum(h[:-1])+h[-1]
            freq[length]=freq.get(length,0)+1
    assert bad==1032
    assert freq=={24:168,25:168,26:108,27:3636,28:22176,29:52752,30:53088}
    witness=sum(1<<mons.index((1,j,5-j)) for j in range(4))
    graph=0
    for i,c in enumerate(columns):
        if witness>>i&1: graph^=c
    assert graph&127==0
    mask=graph>>7
    edges=[tuple(i+1 for i in pair) for j,pair in enumerate(pairs) if mask>>j&1]
    assert edges==[(2,5),(2,7),(3,4),(3,7),(4,5)]
    assert hf(witness)==[1,3,5,6]
    print('PASS',bad,sum(freq.values()),sorted(freq.items()),edges)

if __name__=='__main__': main()
