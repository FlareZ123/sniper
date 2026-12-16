from itertools import combinations
from collections import Counter
V=range(10)
PAIRS=list(combinations(V,2))
QUADS=list(combinations(V,4))
CAND=[b for b in QUADS if b[0]!=0]
PAIR={b:set(combinations(b,2)) for b in QUADS}
TRIPLE={b:set(combinations(b,3)) for b in QUADS}
BY={p:[b for b in CAND if p in PAIR[b]] for p in PAIRS}
def parity(q):
    return sum(a>b for a,b in combinations(q,2))%2
def partitions(B):
    idx={b:i for i,b in enumerate(B)}
    def terms(a,b,c,d):
        ans=[]
        for e,f in combinations(sorted(set(V)-{a,b,c,d}),2):
            x=(a,b,e,f);y=(c,d,e,f)
            if tuple(sorted(x)) in idx and tuple(sorted(y)) in idx:
                ans.append((idx[tuple(sorted(x))],idx[tuple(sorted(y))],parity(x)^parity(y)))
        return ans
    for a,b,c,d in QUADS:
        yield (a,b,c,d), [terms(a,b,c,d),terms(a,c,d,b),terms(a,d,b,c)]
def sign_test(B):
    equations=[]
    for q,es in partitions(B):
        if len(set(len(e)%2 for e in es))>1:return False,None
        if all(len(e)==1 for e in es):
            a,b,c=es
            for j in (1,2):
                u,v,h=a[0];x,y,k=es[j][0]
                equations.append(((1<<u)^(1<<v)^(1<<x)^(1<<y),h^k,(q,0,j)))
        if any(not e for e in es):
            for j,e in enumerate(es):
                if len(e)==2:
                    (u,v,h),(x,y,k)=e
                    equations.append(((1<<u)^(1<<v)^(1<<x)^(1<<y),1^h^k,(q,j,'cancel')))
    piv={}
    for i,(mask,rhs,_) in enumerate(equations):
        origin=1<<i
        while mask:
            j=mask.bit_length()-1
            if j not in piv:
                piv[j]=(mask,rhs,origin);break
            m,r,o=piv[j];mask^=m;rhs^=r;origin^=o
        else:
            if rhs:
                cert=[equations[k] for k in range(len(equations)) if origin>>k&1]
                return True,cert
    eqs=[es for _,es in partitions(B)]
    for mask in range(1<<(len(B)-1)):
        if all(len(set(sum((-1)**((mask>>u&1)^(mask>>v&1)^s) for u,v,s in e) for e in es))==1 for es in eqs):
            raise AssertionError(('signed solution',B,mask))
    return True,[]
def run(edges):
    B=[tuple([0]+[i+1 for i,e in enumerate(edges) if v in e]) for v in range(6)]
    need={p:2-sum(p in PAIR[b] for b in B) for p in PAIRS}
    used=set().union(*(TRIPLE[b] for b in B))
    counts=Counter()
    def allowed(b):return all(need[p]>0 for p in PAIR[b]) and not (used&TRIPLE[b])
    def add(b):
        B.append(b);used.update(TRIPLE[b])
        for p in PAIR[b]:need[p]-=1
    def rem(b):
        B.pop();used.difference_update(TRIPLE[b])
        for p in PAIR[b]:need[p]+=1
    def dfs():
        counts['nodes']+=1
        opts=None; best=10**9
        for p in PAIRS:
            k=need[p]
            if k:
                can=[b for b in BY[p] if allowed(b)]
                n=len(can)
                if n<k:return
                score=n if k==1 else n*(n-1)//2
                if score<best:
                    opts=(k,can);best=score
                    if best==1:break
        if opts is None:
            counts['completions']+=1
            good,cert=sign_test(B)
            if good:
                counts['parity_survivors']+=1
                print('survivor',B)
                print('XOR contradiction',cert)
            return
        k,can=opts
        for bs in combinations(can,k):
            if k==2 and TRIPLE[bs[0]]&TRIPLE[bs[1]]:continue
            if k==2 and any(need[p]<2 for p in PAIR[bs[0]]&PAIR[bs[1]]):continue
            for b in bs:add(b)
            dfs()
            for b in reversed(bs):rem(b)
    dfs();print(dict(counts));return counts
if __name__=='__main__':
    a=run([(i,j) for i in range(3) for j in range(3,6)])
    b=run([(0,1),(1,2),(0,2),(3,4),(4,5),(3,5),(0,3),(1,4),(2,5)])
    assert a['completions']==22 and b['completions']==4
    assert a['parity_survivors']==1 and b['parity_survivors']==0
    print('All supports and sign choices excluded.')
