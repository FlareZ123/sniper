from itertools import combinations, permutations

# Cells are numbered n*i+j, zero-based; row masks encode base edges.
def bases(m,n):
    cm=list(combinations(range(n),2))
    pairs=[sum(1<<k for k,(a,b) in enumerate(cm) if r>>a&1 and r>>b&1) for r in range(1<<n)]
    best=-1; out=[]
    def rec(rows,used,count):
        nonlocal best,out
        if len(rows)==m:
            if count>best: best=count;out=[]
            if count==best: out.append(rows)
            return
        for r in range(rows[-1] if rows else 0,1<<n):
            if not pairs[r]&used:
                rec(rows+(r,),used|pairs[r],count+r.bit_count())
    rec((),0,0)
    return best,out

def orbit_reps(b,n):
    remaining=set(b); reps=[]
    while remaining:
        r=min(remaining);reps.append(r)
        for p in permutations(range(n)):
            rows=tuple(sorted(sum(1<<p[j] for j in range(n) if a>>j&1) for a in r))
            remaining.discard(rows)
    return reps

def forbidden(m,n,a,b):
    i,j=divmod(a,n); p,q=divmod(b,n)
    def bit(r,c):return 1<<(r*n+c)
    out=[]
    if i!=p and j!=q:out.append(bit(i,q)|bit(p,j))
    for k in range(m):
        if k in (i,p):continue
        for l in range(n):
            if l in (j,q):continue
            out.append(bit(k,l)|bit(k,j)|bit(k,q)|bit(i,l)|bit(p,l))
    return out

def verify(rows,n,edges):
    m=len(rows); base=sum(r<<(i*n) for i,r in enumerate(rows))
    flat=[a for e in edges for a in e]
    assert len(set(flat))==len(flat) and all(0<=a<m*n and not base>>a&1 for a in flat)
    assert all((a&b).bit_count()<=1 for a,b in combinations(rows,2))
    occ=base|sum(1<<a for a in flat)
    assert all(not any(occ&f==f for f in forbidden(m,n,a,b)) for a,b in edges)

def count_search(rows,n,target,nondegenerate=False):
    m=len(rows); base=sum(r<<(i*n) for i,r in enumerate(rows)); holes=[i for i in range(m*n) if not base>>i&1]
    candidates=[]
    for a,b in combinations(holes,2):
        if nondegenerate and (a//n==b//n or a%n==b%n):continue
        f=forbidden(m,n,a,b)
        if not any(base&x==x for x in f): candidates.append((a,b,(1<<a)|(1<<b),f))
    counts=[0]*(target+1); witness=[None]*(target+1)
    def dfs(start,occ,chosen):
        k=len(chosen);counts[k]+=1
        if witness[k] is None:witness[k]=tuple(candidates[c][:2] for c in chosen)
        if k==target:return
        for i in range(start,len(candidates)):
            a,b,mask,f=candidates[i]
            if occ&mask:continue
            occ2=occ|mask
            if any(occ2&x==x for x in f):continue
            if any(occ2&x==x for c in chosen for x in candidates[c][3]):continue
            dfs(i+1,occ2,chosen+(i,))
    dfs(0,base,())
    for w in witness:
        if w is not None:verify(rows,n,w)
    return counts,witness

def main():
    for m,n,t in [(5,5,4),(6,3,3),(6,5,4),(6,6,5)]:
        z,b=bases(m,n); reps=orbit_reps(b,n)
        print('size',m,n,'z',z,'sorted',len(b),'orbits',len(reps),flush=True)
        for r in reps:
            for nd in (False,True):
                counts,w=count_search(r,n,t,nd)
                k=max(i for i,x in enumerate(counts) if x)
                print(r,'nondegenerate-only',nd,'counts',counts,'maximum',z+k,'witness',w[k],flush=True)
if __name__=='__main__': main()
