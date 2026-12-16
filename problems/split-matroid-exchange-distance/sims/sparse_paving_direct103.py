from itertools import permutations

def paths(d,groups,rank=None):
    if rank is None: rank=d+1
    assert rank>=d
    # actual token ids x=0..d-1, y=d..2*d-1. Anchors unique per row.
    nxt=2*d
    bases=[]
    def new(s, a):
        nonlocal nxt
        a=list(a)+list(range(nxt,nxt+s))
        nxt+=s
        return frozenset(a)
    bases.append(new(rank-d,range(d)))
    y_donors={}; curr=d
    for j,s in enumerate(groups,1):
        bases.append(new(rank-s,range(curr,curr+s)))
        for y in range(curr,curr+s): y_donors[y]=j
        curr+=s
    target=bases[0]-set(range(d))|set(range(d,2*d))
    good=set(bases)|{target}
    # full donor swap necessarily bases when only one donor and no anchor.
    out=set()
    for pp in permutations(range(d)):
        for qq in permutations(range(d,2*d)):
            a=bases.copy(); states=set()
            for x,y in zip(pp,qq):
                j=y_donors[y]
                a[0]=a[0]-{x}|{y}; a[j]=a[j]-{y}|{x}
                states.update((a[0],a[j]))
            out.add(frozenset(states-good))
    # each path contains sets which must be bases, so remove supersets
    minimal=[]
    for x in sorted(out,key=len):
        if not any(y<=x for y in minimal): minimal.append(x)
    return bases,target,minimal

def blockers(d,groups,rank=None):
    if rank is None: rank=d+1
    bases,target,paths_=paths(d,groups,rank)
    all_sets=list(set().union(*paths_)); n=len(all_sets)
    all_sets.sort(key=lambda t:sorted(t)); ind={t:i for i,t in enumerate(all_sets)}
    ps=[sum(1<<ind[t] for t in p) for p in paths_]
    # masks: conflict between any two sets sharing r-1 elements
    conflicts=[sum(1<<j for j,t in enumerate(all_sets) if len(s&t)>=rank-1) for s in all_sets]
    def bits(m):
        while m:
            a=m&-m;yield a.bit_length()-1;m^=a
    found=[];nodes=0;seen=set()
    def rec(c,a,p):
        nonlocal nodes
        if c in seen:return
        seen.add(c);nodes+=1
        if not p:
            if all(any((u&c)==1<<j for u in ps) for j in bits(c)):
                found.append([all_sets[j] for j in bits(c)])
            return
        k=min(p,key=lambda u:(u&a).bit_count())&a
        for j in bits(k):
            b=1<<j;rec(c|b,a&~conflicts[j],[u for u in p if not u&b])
    rec(0,(1<<n)-1,ps)
    return bases,target,found,nodes,len(ps)
if __name__=='__main__':
    # Rank 7 encodes row-labelled variable sets and ignores cross-row
    # conflicts. It is a relaxation for every actual rank >= 3.
    for groups in [(3,),(2,1),(1,1,1)]:
        a,t,b,n,p=blockers(3,groups,7)
        if groups==(3,):
            expected={frozenset([a[1]-{3,4,5}|{0,1,2}])}
        elif groups==(2,1):
            expected=set()
        else:
            expected={frozenset(a[j]-{j+2}|{x} for j in (1,2,3)) for x in range(3)}
        assert {frozenset(v) for v in b}==expected
        print(groups,'PASS', 'nodes',n,'paths',p,'minimal blockers',len(b),flush=True)
