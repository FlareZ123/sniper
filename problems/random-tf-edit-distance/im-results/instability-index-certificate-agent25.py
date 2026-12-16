from itertools import combinations, product, permutations
from functools import lru_cache
from collections import Counter
from fractions import Fraction
from math import comb

@lru_cache(None)
def regular_graphs(n):
    result=[]
    for d in range(n):
        if n*d%2: continue
        def rec(i,degrees,masks):
            if i==n:
                assert all(x==0 for x in degrees)
                result.append(tuple(masks)); return
            need=degrees[i]
            candidates=[j for j in range(i+1,n) if degrees[j]>0]
            if need<0 or need>len(candidates): return
            for js in combinations(candidates,need):
                dd=degrees[:]; mm=masks[:]; dd[i]=0
                for j in js:
                    dd[j]-=1; mm[i]|=1<<j; mm[j]|=1<<i
                if any(dd[j]>n-i-2 for j in range(i+1,n)): continue
                rec(i+1,dd,mm)
        rec(0,[d]*n,[0]*n)
    return tuple(result)

@lru_cache(None)
def biregular(a,b):
    result=[]
    for r in range(b+1):
        if a*r%b: continue
        c=a*r//b
        choices=[sum(1<<j for j in js) for js in combinations(range(b),r)]
        def rec(rows,rem):
            if len(rows)==a:
                if not any(rem): result.append(tuple(rows))
                return
            left=a-len(rows)-1
            for mask in choices:
                rr=[rem[j]-((mask>>j)&1) for j in range(b)]
                if all(0<=x<=left for x in rr): rec(rows+[mask],rr)
        rec([],[c]*b)
    return tuple(result)

def templates(parts):
    n=sum(parts); start=[sum(parts[:i]) for i in range(len(parts))]
    domains=[]; keys=[]
    for i,a in enumerate(parts):
        domains.append(regular_graphs(a)); keys.append((i,i))
        for j in range(i+1,len(parts)):
            domains.append(biregular(a,parts[j])); keys.append((i,j))
    for vals in product(*domains):
        rows=[0]*n
        for (i,j),M in zip(keys,vals):
            si,sj=start[i],start[j]
            for k,mask in enumerate(M):
                rows[si+k]|=mask<<sj
                if i!=j:
                    for l in range(parts[j]):
                        if mask>>l&1: rows[sj+l]|=1<<(si+k)
        yield tuple(rows)

@lru_cache(None)
def perm_tables(parts):
    n=sum(parts); blocks=[tuple(range(sum(parts[:i]),sum(parts[:i+1]))) for i in range(len(parts))]
    P=[]
    for pp in product(*(permutations(b) for b in blocks)):
        a=tuple(x for b in pp for x in b)
        tab=[0]*(1<<n)
        for m in range(1,1<<n):
            low=m&-m; tab[m]=tab[m-low]|(1<<a[low.bit_length()-1])
        P.append((a,bytes(tab) if n<=8 else tuple(tab)))
    return blocks,P

def group_index(rows,parts):
    blocks,pt=perm_tables(parts)
    maps=[{rows[i]:i for i in b} for b in blocks]
    if any(len(m)!=len(b) for m,b in zip(maps,blocks)): return None
    colmap=[m for m,b in zip(maps,blocks) for i in b]
    cnt=diag=0; orbits=[0]*len(rows)
    for a,tab in pt:
        beta=[]
        for i,m in enumerate(colmap):
            v=m.get(tab[rows[i]])
            if v is None: break
            beta.append(v)
        else:
            cnt+=1; diag+=(tuple(beta)==a)
            for i,j in enumerate(a): orbits[i]|=1<<j
    for b in blocks:
        bm=sum(1<<j for j in b)
        if any(orbits[i]!=bm for i in b): return None
    assert cnt%diag==0
    return cnt//diag,cnt,diag

def iso_regular_8():
    remaining=set(regular_graphs(8)); classes=0; adm=0; best=0; best_count=0
    alln=len(remaining)
    _,pt=perm_tables((8,))
    while remaining:
        rows=min(remaining); images=set()
        for a,tab in pt:
            v=[0]*8
            for i,j in enumerate(a):v[j]=tab[rows[i]]
            images.add(tuple(v))
        assert images<=remaining
        remaining.difference_update(images); classes+=1
        val=group_index(rows,(8,))
        if val is not None:
            adm+=len(images)
            if val[0]>best:best=val[0];best_count=len(images)
            elif val[0]==best:best_count+=len(images)
    assert (alln,classes,adm,best,best_count)==(45936,22,14736,105,105)
    print('single 8-block: 45936 labelled regular graphs, 22 isomorphism classes, 14736 admissible, max index 105, 105 labelled maximizers',flush=True)

def canonical_3_6():
    cnt=Counter(); adm=0; tot=0
    for u,v,c in product(regular_graphs(3),regular_graphs(6),range(2)):
        rows=list(u)+[m<<3 for m in v]
        for i in range(3):
            for j in range(6):
                if (i==j//2)^bool(c):
                    rows[i]|=1<<(3+j);rows[3+j]|=1<<i
        r=group_index(tuple(rows),(3,6));tot+=1
        if r is not None:adm+=1;cnt[r[0]]+=1
    assert (tot,adm,max(cnt))==(688,236,6)
    print('3+6 nonconstant cross, canonical: 688 checked, 236 admissible, max 6',flush=True)

def certificate():
    expected={
        (2,):(2,1,1),(3,):(2,1,1),(4,):(8,4,3),(2,2):(16,10,2),
        (5,):(14,13,1),(2,3):(8,2,1),(6,):(172,146,15),
        (2,4):(128,80,3),(3,3):(56,50,6),(2,2,2):(512,360,2),
        (7,):(932,721,1),(2,6):(7568,1332,15),(2,2,4):(8192,4672,6),
        (2,2,2,2):(65536,51776,4),(2,3,3):(448,200,6),(3,3,3):(21952,15272,6),
        (4,4):(8960,5768,24),(3,4):(32,8,3),(2,5):(56,26,1),
        (3,5):(56,26,1),(2,3,4):(1024,320,3),
    }
    for parts,want in expected.items():
        tot=adm=best=0
        for rows in templates(parts):
            tot+=1;val=group_index(rows,parts)
            if val is not None:adm+=1;best=max(best,val[0])
        assert (tot,adm,best)==want,(parts,(tot,adm,best),want)
        print(parts,tot,adm,best,flush=True)
    canonical_3_6();iso_regular_8()

def partitions(n,minimum=2):
    if n==0:yield ()
    else:
        for a in range(minimum,n+1):
            for p in partitions(n-a,a):yield (a,)+p

def cost(parts):
    return tuple(sum(b*(comb(2*j,j)//(j+1)) for b in parts if b//2>j) for j in range(5))

def dominates(a,b):
    c=[Fraction(x-y,4**i) for i,(x,y) in enumerate(zip(cost(a),cost(b)))]
    d=len(c)-1
    return all(sum(c[j]*Fraction(comb(i,j),comb(d,j)) for j in range(i+1))>=0 for i in range(d+1))

BOUNDS={ (2,):1,(3,):1,(4,):3,(5,):1,(6,):15,(7,):1,(8,):105,
    (2,2):2,(2,3):1,(2,4):3,(3,3):6,(2,2,2):2,
    (2,5):1,(3,4):3,(2,6):15,(2,2,4):6,(2,2,2,2):4,(2,3,3):6,
    (3,3,3):6,(4,4):24,(3,5):1,(2,3,4):3,(3,6):15,
    (2,2,5):2,(2,7):1,(4,5):3,(2,2,2,4):16,(3,3,4):18,
    (2,3,5):1,(3,7):1,
}
def idx_bound(p):
    if set(p)<={2,3}:return 2**(p.count(2)//2)*6**(p.count(3)//2)
    return BOUNDS.get(p,10**9)
def polynomial_certificate():
    for m,witness in [(2,(2,2)),(3,(4,)),(4,(3,3)),(7,(6,)),(16,(4,4)),(25,(8,))]:
        assert idx_bound(witness)>=m
        for s in range(2,12):
            for p in partitions(s):
                assert dominates(p,witness) or idx_bound(p)<m,(m,p,cost(p),idx_bound(p))
    print('all 6 symbolic threshold comparisons passed')

if __name__=='__main__':
    certificate();polynomial_certificate()
