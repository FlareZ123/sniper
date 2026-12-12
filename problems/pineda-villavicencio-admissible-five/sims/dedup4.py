# Exact incidence-isomorphism deduplication (no external packages).
import glob,collections,sys
seen=collections.defaultdict(list);counts=collections.Counter();nmax=int(sys.argv[1]) if len(sys.argv)>1 else 12

def iso(U,V,n):
    # Match the facet multiset restricted to the assigned vertices, including
    # each facet's original size. The full test is exact incidence equality.
    sig=lambda W,i:tuple(sorted(w.bit_count() for w in W if w>>i&1))
    a=[sig(U,i) for i in range(n)]; b=[sig(V,i) for i in range(n)]
    dom=[[j for j in range(n) if b[j]==x] for x in a]
    if any(not x for x in dom):return False
    order=sorted(range(n),key=lambda i:(len(dom[i]),-len(a[i]),a[i]))
    sizesU=[w.bit_count()<<n for w in U];sizesV=[w.bit_count()<<n for w in V]
    def rec(k,used,su,sv):
        if k==n:return True
        i=order[k];mu=[s|((w>>i&1)<<k) for w,s in zip(U,su)];target=sorted(mu)
        for j in dom[i]:
            if used>>j&1:continue
            mv=[s|((w>>j&1)<<k) for w,s in zip(V,sv)]
            if sorted(mv)==target and rec(k+1,used|1<<j,mu,mv):return True
        return False
    return rec(0,0,sizesU,sizesV)

for fn in sorted(glob.glob('poly4-*.dat')):
    if int(fn.split('-')[1])>nmax:continue
    with open(fn) as f:
        while s:=f.readline():
            n,k=map(int,s.split());U=[];P=[]
            for i in range(k):
                a,b,*c=map(int,f.readline().split());assert b==len(c);U.append(a);P.append(c)
            counts[n,'leaves']+=1
            F={(1<<n)-1}
            for u in U:F|={x&u for x in F}
            F.add(0);dim={0:-1}
            for u in sorted(F-{0},key=int.bit_count):dim[u]=max(dim[v]+1 for v in dim if v&u==v)
            if dim[(1<<n)-1]!=4 or any(dim[u]!=3 for u in U) or any(dim.get(p)!=2 for c in P for p in c) or any(set(P[j])!={v for v in F if dim[v]==2 and v&u==v} for j,u in enumerate(U)):
                counts[n,'invalid']+=1;continue
            key=(n,k,tuple(sorted(w.bit_count() for w in U)),tuple(sorted(sum(w>>i&1 for w in U) for i in range(n))))
            if any(iso(U,V,n) for V in seen[key]):continue
            seen[key].append(U);counts[n,'unique']+=1
with open('templates4.dat','w') as f:
    for key,vals in sorted(seen.items()):
        n=key[0]
        for U in vals:f.write(f'{n} {len(U)}\n'+ ' '.join(map(str,U))+'\n')
print(dict(counts))
