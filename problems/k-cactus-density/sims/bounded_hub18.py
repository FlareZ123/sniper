from itertools import combinations, permutations
from collections import defaultdict, Counter
from math import comb

def terminal_types(q,d):
    masks=tuple(range(1,1<<q))
    def go(k,left,ns):
        if k==len(masks):
            yield tuple(ns),tuple(d-x for x in left);return
        mask=masks[k]; js=[i for i in range(q) if mask>>i&1]
        for n in range(1+min(left[i] for i in js)):
            y=tuple(x-n if i in js else x for i,x in enumerate(left))
            yield from go(k+1,y,ns+[n])
    yield from go(0,(d,)*q,[])

def excursions(q,h,types):
    # peripheral 0..q-1, terminals q..
    edges=set(h); eids={}
    for t,mask in enumerate(types,q):
        edges.update((i,t) for i in range(q) if mask>>i&1)
    adj=defaultdict(list)
    for a,b in edges:
        adj[a].append(b);adj[b].append(a)
    out=[];counts=Counter()
    def walk(start,path):
        for v in adj[path[-1]]:
            if v in path:continue
            if v<q:walk(start,path+(v,))
            elif v>start and len(path)>=2:
                p=path+(v,); es=frozenset(tuple(sorted(e)) for e in zip(p,p[1:]));out.append((start,v,frozenset(p[1:-1]),es));counts.update(es)
    for u in range(q,q+len(types)):walk(u,(u,))
    return out,counts,edges

def candidates(q,J):
    B=J+comb(q+1,2);d=(B+q-1)//q;D=max(1,d-1);best=D;res=[];hc=tuple(combinations(range(q),2))
    # quotient all simultaneous hub permutations (terminal labels are sorted by masks)
    perms=[]
    for p in permutations(range(q)):
        mm=[sum(1<<p[i] for i in range(q) if m>>i&1) for m in range(1,1<<q)]
        em=[hc.index(tuple(sorted((p[i],p[j])))) for i,j in hc];perms.append((mm,em))
    for n,ds in terminal_types(q,d):
        total=sum(ds)
        if total+len(hc)<B:continue
        types=tuple(mask for mask,k in enumerate(n,1) for _ in range(k))
        for bits in range(1<<len(hc)):
            b=total+bits.bit_count()-B
            if not 0<=b<=q*d-B:continue
            key=(bits,n)
            if any((sum(1<<em[i] for i in range(len(hc)) if bits>>i&1),tuple(n[mm.index(mask)] for mask in range(1,1<<q)))<key for mm,em in perms):continue
            h=tuple(e for i,e in enumerate(hc) if bits>>i&1)
            ex,c,es=excursions(q,h,types);lead=max([1,*c.values()])
            if lead>best:continue
            if lead<best:res=[];best=lead
            res.append((h,types,b,lead))
    return best,res


def pairs(u,v):return (u,v) if u<v else (v,u)

def weight(u,v,e):
    n=(u in e)+(v in e)
    return 2-n

def optional_sets(ex,used=frozenset(),start=0):
    yield ()
    for i in range(start,len(ex)):
        u,v,w,_=ex[i]
        if used.isdisjoint(w):
            for tail in optional_sets(ex,used|w,i+1):
                yield ((u,v),)+tail

def forced_vec(u,v,V,K):
    # vector indexed Q_1..Q_K then constant
    z=[0]*(K+1)
    if len(set(V))!=len(V):return z
    adj=defaultdict(list)
    for a,b in V:adj[a].append(b);adj[b].append(a)
    if any(len(ns)>2 for ns in adj.values()) or len(adj[u])>1 or len(adj[v])>1:return z
    seen=set();c=0;full=False
    for a in list(adj):
        if a in seen or not adj[a]:continue
        comp={a};todo=[a];seen.add(a);degsum=0
        while todo:
            x=todo.pop();degsum+=len(adj[x])
            for y in adj[x]:
                if y not in comp:comp.add(y);seen.add(y);todo.append(y)
        if degsum!=2*(len(comp)-1):return z
        if u in comp and v in comp:
            if degsum!=2*len(V):return z
            full=True
        elif u not in comp and v not in comp:c+=1
    if full:z[-1]=1;return z
    for j in range(c+1):z[len(V)+j]+=(-1)**j*comb(c,j)*2**c
    return z

def add(a,b,m=1):
    for i,v in enumerate(b):a[i]+=m*v

def avoid_vec(u,v,V,F,K):
    if len(set(V))!=len(V):return [0]*(K+1)
    F=tuple(e for e in F if e not in V);z=[0]*(K+1)
    for j in range(len(F)+1):
        for ff in combinations(F,j):add(z,forced_vec(u,v,V+ff,K),(-1)**j)
    return z

def small_cycles(q,types,edges):
    # enumerate cycles in peripheral graph plus ONE terminal; each starts at minimum vertex,
    # choose orientation by first vs last. No cycles with 0 ordinary vertices repeated.
    cnt=Counter();adj=defaultdict(list)
    for a,b in edges:adj[a].append(b);adj[b].append(a)
    def walk(s,p,ordinary):
        for v in adj[p[-1]]:
            if v==s:
                if len(p)>=3 and p[1]<p[-1]:cnt.update(pairs(a,b) for a,b in zip(p,p[1:]+(s,)))
            elif v>s and v not in p and ordinary+(v>=q)<=1:walk(s,p+(v,),ordinary+(v>=q))
    for s in range(q):walk(s,(s,),0)
    return cnt

def anchors(q,types,h,b,L):
    ex,c,es=excursions(q,h,types); t=len(types)
    # peripheral edge, list of distinguished excursions through edge
    anchors={e:[(u,v,w) for u,v,w,ee in ex if e in ee] for e in es if c[e]==L}
    # ordinary anchors lead 1; endpoints among terminals, 2b placeholders and 2 generic labels
    if L==1:
        anchors.update({e:None for e in combinations(range(q,q+t+2*b+2),2)})
    return ex,es,anchors,small_cycles(q,types,es)

def second_coef(ex,anchor,routes,F):
    if routes is None:
        if anchor in F:return None
        u,v=anchor;return sum(weight(u,v,(x,y)) for x,y,_,_ in ex)-sum(weight(u,v,e) for e in F)
    return sum(sum(weight(u,v,(x,y)) for x,y,w2,_ in ex if w.isdisjoint(w2))-sum(weight(u,v,e) for e in F) for u,v,w in routes)

def full_vec(ex,anchor,routes,F,K,small):
    z=[0]*(K+1)
    if routes is None:
        if anchor in F:return None
        u,v=anchor
        for V in optional_sets(ex):add(z,avoid_vec(u,v,V,F,K))
        z[-1]-=1
    else:
        for u,v,w in routes:
            for V in optional_sets(ex,w):add(z,avoid_vec(u,v,V,F,K))
        z[-1]+=small[anchor]
    return tuple(z)

def canonical(q,h,types,F,b):
    T=len(types); best=None
    # all hub permutations, all ordinary permutations within equal NEW masks, including 2b placeholders
    for hp in permutations(range(q)):
        newtypes=tuple(sum(1<<hp[i] for i in range(q) if mask>>i&1) for mask in types)+(0,)*(2*b)
        nh=tuple(sorted(pairs(hp[i],hp[j]) for i,j in h))
        groups=defaultdict(list)
        for i,k in enumerate(newtypes):groups[k].append(q+i)
        nmask=tuple(sorted(newtypes)); target=q
        gs=[]
        for k,ls in sorted(groups.items()):gs.append((ls,tuple(range(target,target+len(ls)))));target+=len(ls)
        def go(j,mp):
            nonlocal best
            if j==len(gs):
                f=tuple(sorted(pairs(mp[u],mp[v]) for u,v in F));key=(nh,nmask,f)
                if best is None or key<best:best=key
                return
            ls,rr=gs[j]
            for order in permutations(rr):go(j+1,mp|dict(zip(ls,order)))
        go(0,{})
    return best

def solve(q,J):
    L,cs=candidates(q,J); B=J+comb(q+1,2);d=(B+q-1)//q;K=2*(q+q*d-B)+1
    second=None;pool=[];n=0
    for h,types,b,l in cs:
        ex,es,aa,small=anchors(q,types,h,b,L)
        # choose b deleted edges from terminals plus 2b possible fresh endpoints
        for F in combinations(combinations(range(q,q+len(types)+2*b),2),b):
            n+=1
            co={e:second_coef(ex,e,r,F) for e,r in aa.items()};co={e:x for e,x in co.items() if x is not None};s=max(co.values())
            if second is not None and s>second:continue
            if second is None or s<second:second=s;pool=[]
            pool.append((h,types,b,F,tuple(e for e,x in co.items() if x==s)))
    best=None;winners=[]
    for h,types,b,F,which in pool:
        ex,es,aa,small=anchors(q,types,h,b,L)
        vec=max(full_vec(ex,e,aa[e],F,K,small) for e in which)
        assert vec[:2]==(L,second),(vec,L,second,h,types,b,F)
        if best is not None and vec>best:continue
        if best is None or vec<best:best=vec;winners=[]
        winners.append((h,types,b,F))
    typeset={canonical(q,h,t,F,b) for h,t,b,F in winners}
    return dict(q=q,J=J,lead=L,second=second,templates=len(cs),deletion_templates=n,second_ties=len(pool),raw_winners=len(winners),winners=sorted(typeset),vector=best)

def Qval(m,j):
    n=m-1-j
    assert n>=0
    v=1
    for k in range(1,n+1):v=1+k*v
    return v

def val(m,vec):return vec[-1]+sum(a*Qval(m,j) for j,a in enumerate(vec[:-1],1) if a)

def literal(q,m,h,types,F,edge):
    es=set(h)|set(combinations(range(q,q+m),2));es.difference_update(F)
    for t,mask in enumerate(types,q):es.update((i,t) for i in range(q) if mask>>i&1)
    assert edge in es
    es.remove(edge);adj=[[] for _ in range(q+m)]
    for a,b in es:adj[a].append(b);adj[b].append(a)
    u,v=edge
    def rec(x,used):
        if x==v:return 1
        return sum(rec(y,used|1<<y) for y in adj[x] if not used>>y&1)
    return rec(u,1<<u)

def regress():
    # Small literal graphs with arbitrary peripheral edges, repeated route pairs,
    # and core deletions (not restricted to candidate shapes).
    import random
    rng=random.Random(18064);checks=0
    for q in (2,3):
        for trial in range(16):
            m=7; types=tuple(rng.randrange(1,1<<q) for _ in range(3))
            h=tuple(e for e in combinations(range(q),2) if rng.randrange(2))
            b=rng.randrange(2);F=tuple(rng.sample(list(combinations(range(q,q+m),2)),b))
            ex,c,es=excursions(q,h,types);small=small_cycles(q,types,es);K=2*(q+b)+1
            ordinary=[e for e in combinations(range(q,q+m),2) if e not in F]
            for e in list(es)+rng.sample(ordinary,3):
                routes=[(u,v,w) for u,v,w,ee in ex if e in ee] if e in es else None
                vec=full_vec(ex,e,routes,F,K,small)
                # Terms above m-1 vanish as formal expressions when there are not enough
                # vertices to host their compulsory labels. Here q+b<=4 and only
                # three terminal labels, so nonzero terms above m-1 cannot occur.
                assert val(m,vec)==literal(q,m,h,types,F,e),(q,types,h,F,e,vec)
                checks+=1
    return checks

if __name__ == '__main__':
    import argparse,json
    p=argparse.ArgumentParser(description="Exact eventual bounded-deficit hub classification")
    p.add_argument("q",type=int,nargs="?")
    p.add_argument("J",type=int,nargs="?")
    p.add_argument("--test",action="store_true")
    args=p.parse_args()
    if args.test: print("literal checks",regress())
    if args.q is not None:
        assert args.q>=2 and args.J is not None and args.J>=1
        print(json.dumps(solve(args.q,args.J),sort_keys=True))
    elif not args.test:
        for q,Js in ((2,range(1,6)),(3,range(1,7)),(4,range(1,3))):
            for J in Js: print(json.dumps(solve(q,J),sort_keys=True),flush=True)
