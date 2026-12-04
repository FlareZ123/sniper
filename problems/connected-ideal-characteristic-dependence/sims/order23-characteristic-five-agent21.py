"""Exact separator census for the order-23 characteristic-five residuals.
Python 3.10+ standard library only.  See order23-characteristic-five-agent21.md.
No external solver or floating-point arithmetic.
"""
import collections
import itertools
from functools import lru_cache

def make_adj(n,E):
    adj=[0]*n
    for u,v in E: adj[u]|=1<<v;adj[v]|=1<<u
    return adj

def fns(adj):
    n=len(adj)
    for i in range(n):
        for j in range(i):
            c=adj[i]&adj[j]
            if c.bit_count()> (3 if (adj[i]>>j)&1 else 2): return False
            if c.bit_count()>=2:
                if (adj[i]>>j)&1:
                    if any(adj[k]&c for k in range(n) if (c>>k)&1): return False
                else:
                    k=(c&-c).bit_length()-1
                    if not (adj[k]&(c^(1<<k))):return False
    return True

def tri_list(adj):
    n=len(adj)
    return [(i,j,k) for i in range(n) for j in range(i+1,n) if adj[i]>>j&1 for k in range(j+1,n) if adj[i]>>k&1 and adj[j]>>k&1]

def P(d):return (d-6)*(d-7)//2

def run_small_case(nH,E0,E,typ_mult,other_mult,forbidden_cycles,limit,fixed_tris=(),fixed_chords=()):
    ed=sorted(E); ix={e:i for i,e in enumerate(ed)}
    adj=make_adj(nH,E); tr=tri_list(adj)
    tris=[tuple(ix[e] for e in itertools.combinations(t,2)) for t in tr]
    counts=[sum(i in t for t in tris) for i in range(len(ed))]
    fixed=set(fixed_tris); active=[j for j,t in enumerate(tr) if t not in fixed]
    qcounts=[sum(i in tris[j] for j,t in enumerate(tr) if t in fixed) for i in range(len(ed))]
    m1=[typ_mult.get(e,0) for e in ed]
    m2=[other_mult.get(e,0) for e in ed]
    profiles={}
    for ts in range(1<<len(active)):
        sel=[sum(i in tris[j] for k,j in enumerate(active) if ts>>k&1) for i in range(len(ed))]
        if any(sel[i]>m1[i] or counts[i]-qcounts[i]-sel[i]>m2[i] for i,e in enumerate(ed) if e in E0):continue
        if any(0<sel[i]<counts[i]-qcounts[i] for i,e in enumerate(ed) if e not in E0 and e not in fixed_chords):continue
        base=[m1[i]-sel[i] if e in E0 else (2-sel[i] if sel[i] else 0) for i,e in enumerate(ed)]
        free=[i for i,e in enumerate(ed) if e not in E0 and e not in fixed_chords and counts[i]==0]
        for c in range(1<<len(free)):
            b=base.copy()
            for j,i in enumerate(free):
                if c>>j&1:b[i]=2
            profiles.setdefault(tuple(b),[]).append(ts)
    ma=[]
    for m in range(1<<nH):
        if m.bit_count()+limit-1<5:continue
        if any((adj[i]&m).bit_count()>2 for i in range(nH) if m>>i&1):continue
        ad=[a|((1<<nH) if m>>i&1 else 0) for i,a in enumerate(adj)]+[m]
        if not fns(ad):continue
        if any((ad[u]&ad[v]).bit_count()>2 for u,v in E-E0):continue
        if any(all(m>>v&1 for v in C) for C in forbidden_cycles):continue
        em=sum(1<<i for i,(u,v) in enumerate(ed) if m>>u&1 and m>>v&1)
        ma.append((m,em))
    stats=collections.Counter()
    @lru_cache(None)
    def pair_options(m,n):
        if (m&n).bit_count()>2:return ()
        aa=[a|((1<<nH) if m>>i&1 else 0)|((1<<(nH+1)) if n>>i&1 else 0) for i,a in enumerate(adj)]
        ans=[]
        for edge in (0,1):
            a=aa+[m|(edge<<(nH+1)),n|(edge<<nH)]
            if not fns(a):continue
            if any((a[u]&a[v]).bit_count()>2 for u,v in E-E0):continue
            ans.append(edge)
        return tuple(ans)
    def test_graph(ms):
        k=len(ms)
        if any(m.bit_count()+k-1<5 for m in ms):return False
        pairs=list(itertools.combinations(range(k),2)); opts=[]
        for i,j in pairs:
            o=pair_options(ms[i],ms[j])
            if not o:return False
            opts.append(o)
        base=[a|sum(1<<(nH+i) for i,m in enumerate(ms) if m>>v&1) for v,a in enumerate(adj)]+list(ms)
        for es in itertools.product(*opts):
            a=base.copy()
            for (i,j),e in zip(pairs,es):
                if e:a[nH+i]|=1<<(nH+j);a[nH+j]|=1<<(nH+i)
            if any(a[nH+i].bit_count()<5 or a[nH+i].bit_count()>9 for i in range(k)):continue
            if any((a[nH+i]&a[j]).bit_count()!=2 for i in range(k) for j in range(nH+k) if a[nH+i]>>j&1):continue
            if not fns(a):continue
            ok=True
            for i in range(k):
                m=a[nH+i]
                seen=0;front=m&-m
                while front:
                    seen|=front; z=0
                    for j in range(nH+k):
                        if front>>j&1:z|=a[j]&m
                    front=z&~seen
                if seen!=m:ok=False;break
            if not ok:continue
            if any((a[u]&a[v]).bit_count()>(3 if (u,v) in E0 else 2) for u,v in ed):continue
            return a
        return False
    for target,ts in profiles.items():
        stats['profiles']+=1
        epos=sum(1<<i for i,x in enumerate(target) if x)
        cand=[(m,em) for m,em in ma if em&~epos==0]
        pos=[(m,em) for m,em in cand if em]
        zer=[m for m,em in cand if not em]
        by_e=[[i for i,(m,em) in enumerate(pos) if em>>j&1] for j in range(len(ed))]
        if any(x and not by_e[j] for j,x in enumerate(target)):continue
        seen=set()
        def rec(rem,ms):
            n=len(ms)
            if n>limit:return None
            if any(x>limit-n for x in rem):return None
            key=(rem,tuple(sorted(ms)))
            if key in seen:return None
            seen.add(key)
            if not any(rem):
                for k in range(limit-n+1):
                    for zs in itertools.combinations_with_replacement(zer,k):
                        mm=ms+list(zs)
                        if any(not pair_options(m,n) for m,n in itertools.combinations(mm,2)):continue
                        stats['full_masks']+=1
                        a=test_graph(mm)
                        if a is not False:
                            stats['graphs']+=1
                            return (mm,a,target,ts)
                return None
            if n==limit:return None
            rb=sum(1<<j for j,x in enumerate(rem) if x)
            elig={}
            for j,x in enumerate(rem):
                if x:
                    elig[j]=[i for i in by_e[j] if pos[i][1]&~rb==0 and all(pair_options(pos[i][0],m) for m in ms)]
            j=min(elig,key=lambda j:len(elig[j]))
            for i in elig[j]:
                m,em=pos[i]
                rr=tuple(x-(em>>j&1) for j,x in enumerate(rem))
                ans=rec(rr,ms+[m])
                if ans is not None:return ans
            return None
        ans=rec(target,[])
        stats['states']+=len(seen)
        if ans is not None:return ans,stats
    return None,stats


def cycle_edges(C):
    return {tuple(sorted((C[i],C[(i+1)%len(C)]))) for i in range(len(C))}

def path_edges(path):
    return {tuple(sorted(e)) for e in zip(path,path[1:])}

def degrees(nH, branch_count):
    # Total degree 152. Outside vertices have degree >=5;
    # every unit of deficit below 6 requires one degree-five vertex.
    out=[]
    for high in itertools.product((8,9,10),repeat=branch_count):
        for rest in itertools.product(range(7,11),repeat=nH-branch_count):
            d=high+rest
            p=sum(map(P,d))
            if p>6:continue
            diff=152-sum(d)-(23-nH)*6
            z=max(0,-diff)
            if p+z<=6:out.append((d,p+z))
    return out

def cross_bound(nH,E0,E,A,B,ds,fixed_tris=()):
    adj=make_adj(nH,E)
    h=[a.bit_count() for a in adj]
    # Every shared pair of ordinary neighbors across two singular vertices
    # arises at a singular edge. Count only guaranteed duplicates.
    D=sum(A[e]*B[e] for e in E0
          if (adj[e[0]]&adj[e[1]]).bit_count()
             ==sum(e in itertools.combinations(t,2) for t in fixed_tris))
    return max(sum((d[i]-h[i])**2//4 for i in range(nH))-D+6-p
               for d,p in ds if all(d[i]>=h[i] for i in range(nH)))

def valid_H(nH,E0,E):
    adj=make_adj(nH,E)
    return fns(adj) and all((adj[u]&adj[v]).bit_count()<=2 for u,v in E-E0)

def main():
    c1=[0,1,2,3,4];c2=[0,5,6,7,8]
    E1,E2=cycle_edges(c1),cycle_edges(c2)
    E0=E1|E2
    A={e:1 if e in E1 else 2 for e in E0}
    B={e:3-A[e] for e in E0}
    cross=list(itertools.product(range(1,5),range(5,9)))
    ds=degrees(9,1)
    count=0; stats=collections.Counter(); bounds=collections.Counter()
    for bits in range(1<<len(cross)):
        E=E0|{e for i,e in enumerate(cross) if bits>>i&1}
        if not valid_H(9,E0,E):continue
        count+=1
        b=cross_bound(9,E0,E,A,B,ds)
        k=max(i for i in range(8) if i*(14-i)<=b)
        bounds[(b,k)]+=1
        for first,second in ((A,B),(B,A)):
            ans,s=run_small_case(9,E0,E,first,second,[c1,c2],k)
            stats.update(s)
            assert ans is None, ("figure-eight",bits,ans)
    print("figure-eight: H",count,"degree vectors",len(ds),
          "profiles",stats["profiles"],"states",stats["states"],
          "full mask multisets",stats["full_masks"])
    print("figure-eight bounds (cross-pair upper bound, small size):",
          sorted(bounds.items()))
    assert count==291 and len(ds)==497
    assert (stats["profiles"],stats["states"],stats["full_masks"])==(1986,12385,164)

    paths=[[0,2,1],[0,3,1],[0,4,5,1],[0,6,7,1]]
    PE=[path_edges(p) for p in paths]
    E0=set().union(*PE)
    A={e:m for p,m in zip(PE,[2,1,1,2]) for e in p}
    B={e:m for p,m in zip(PE,[0,1,2,1]) for e in p}
    fixed_tris=[(0,2,3),(1,2,3)]
    fixed_chords={(2,3)}
    cycles=[paths[i]+paths[j][-2:0:-1] for i in (0,1) for j in (2,3)]
    cross=list(itertools.product((4,5),(6,7)))
    ds=degrees(8,2)
    count=0;stats=collections.Counter();bounds=[]
    for bits in range(1<<len(cross)):
        E=E0|fixed_chords|{e for i,e in enumerate(cross) if bits>>i&1}
        if not valid_H(8,E0,E):continue
        count+=1
        b=cross_bound(8,E0,E,A,B,ds,fixed_tris)
        k=max(i for i in range(8) if i*(15-i)<=b)
        bounds.append((bits,b,k))
        for first,second in ((A,B),(B,A)):
            ans,s=run_small_case(8,E0,E,first,second,cycles,k,fixed_tris,fixed_chords)
            stats.update(s)
            assert ans is None, ("four paths",bits,ans)
    print("four paths: H",count,"degree vectors",len(ds),
          "profiles",stats["profiles"],"states",stats["states"],
          "full mask multisets",stats["full_masks"])
    print("four paths bounds (chord mask, cross-pair upper bound, small size):",bounds)
    assert count==5 and len(ds)==138
    assert (stats["profiles"],stats["states"],stats["full_masks"])==(18,26,0)
    print("PASS: both residuals excluded")

if __name__=="__main__":
    main()
