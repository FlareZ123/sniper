"""Exact central-intersection counts and independent literal group subgroup census."""
from itertools import product
from functools import lru_cache


def lattice(add):
    # Abelian groups only. H+<x> is the union of successive H-cosets.
    n=len(add); allbits=(1<<n)-1
    seen={1}; queue=[(1,(0,))]
    for bits,H in queue:
        remain=allbits^bits
        while remain:
            x=(remain&-remain).bit_length()-1
            cur=0; new=bits; extra=[]
            while True:
                cur=add[cur][x]
                if new>>cur&1: break
                cos=[add[cur][h] for h in H]
                mask=sum(1<<v for v in cos)
                if not extra: remain&=~mask
                new|=mask; extra+=cos
            if new not in seen:
                seen.add(new); queue.append((new,H+tuple(extra)))
    return queue


def model(exps,zcoord,a,b):
    sizes=tuple(1<<i for i in exps)
    Z=list(product(*(range(n) for n in sizes)))
    index={v:i for i,v in enumerate(Z)}
    def plus(u,v):return tuple((x+y)%s for x,y,s in zip(u,v,sizes))
    z=tuple(s//2 if i==zcoord else 0 for i,s in enumerate(sizes))
    zz=index[z]; a=tuple(a);b=tuple(b)
    ab=[[index[plus(u,v)] for v in Z] for u in Z]
    shifts=[index[plus(plus(a if i else Z[0],b if j else Z[0]),z if k else Z[0])] for i,j,k in product(range(2),repeat=3)]
    n=len(Z)
    def mul(g,h):
        u,c=divmod(g,n);v,d=divmod(h,n)
        i,j=u>>1,u&1;k,l=v>>1,v&1
        return (u^v)*n+ab[ab[c][d]][shifts[4*(i&k)+2*(j&l)+(j&k)]]
    return ab,zz,index[a],index[b],mul


@lru_cache(None)
def central_data(exps,zcoord):
    zero=(0,)*len(exps)
    add,z,_,_,_=model(exps,zcoord,zero,zero)
    Z=lattice(add); n=len(add); squares=[add[x][x] for x in range(n)]
    data=[]
    for bits,H in Z:
        t=sum(bool(bits>>y&1) for y in squares)//len(H)
        membership=0
        for x in H:
            for y in set(squares):membership|=1<<add[x][y]
        data.append((bool(bits>>z&1),t,membership))
    index={v:i for i,v in enumerate(product(*(range(1<<e) for e in exps)))}
    return add,z,index,data


def formula(exps,zcoord,a,b):
    add,z,index,data=central_data(exps,zcoord)
    a,b=index[a],index[b];cs=(a,b,add[add[a][b]][z]); N=C=B=0
    for contains,t,mask in data:
        sol=sum(bool(mask>>c&1) for c in cs)
        if contains:
            N+=1+sol*t+(t*t if sol==3 else 0)
        else:
            C+=1
            assert (sol*t)%2==0
            B+=sol*t//2
    return N+C+B,N+C+2*B,(N,C,B)


def literal(exps,zcoord,a,b):
    add,z,_,_,mul=model(exps,zcoord,a,b); n=len(add); size=4*n
    G=[[mul(x,y) for y in range(size)] for x in range(size)]
    allbits=(1<<size)-1; seen={1}; queue=[(1,(0,),())]
    for bits,H,gens in queue:
        remain=allbits^bits
        while remain:
            x=(remain&-remain).bit_length()-1
            remain&=~sum(1<<G[x][h] for h in H)
            gs=gens+(x,); new=1; els=[0]
            for v in els:
                for g in gs:
                    w=G[v][g]
                    if not new>>w&1:
                        new|=1<<w;els.append(w)
            if new not in seen:
                seen.add(new);queue.append((new,tuple(els),gs))
    todo=set(seen); K=0
    # Conjugation by representatives of G/Z, obtained from actual multiplication.
    perms=[]
    for g in (n,2*n,3*n):
        inv=G[g].index(0);perms.append([G[G[g][u]][inv] for u in range(size)])
    while todo:
        bits=todo.pop(); K+=1
        xs=[i for i in range(size) if bits>>i&1]
        for perm in perms:
            todo.discard(sum(1<<perm[u] for u in xs))
    return K,len(seen)


def table_for_examples():
    # Aggregate J by rank, image dimension, and selected direction membership.
    ex=(1,1,2); elems=list(product(*(range(1<<e) for e in ex)))
    index={v:i for i,v in enumerate(elems)}
    add=[[index[tuple((x+y)%(1<<e) for x,y,e in zip(u,v,ex))] for v in elems] for u in elems]
    from collections import Counter
    for w in (1,4):
        stats=Counter()
        for bits,H in lattice(add):
            m=sum(add[x][x]==0 for x in H)
            W={sum((v&1)<<j for j,v in enumerate(elems[x])) for x in H}
            stats[(m.bit_length()-1,len(W).bit_length()-1,int(w in W))]+=1
        print('abelian table',w,sorted(stats.items()))


def main():
    for a,b,expected in [((0,0,0,0),(0,1,0,0),(680,1020)),((0,0,0,0),(0,0,0,1),(536,812))]:
        ex=(1,1,1,2); f=formula(ex,0,a,b); l=literal(ex,0,a,b)
        assert f[:2]==l==expected,(f,l)
        print('forbidden',a,b,f,l)
    checked=0; replay=0; minimum=None
    for ex in [(1,),(2,),(3,),(1,1),(1,2),(2,2),(1,1,1),(1,1,2),(1,2,2),(2,2,2),(1,2,3),(3,3,3)]:
        r=len(ex)
        for zc in range(r):
            for a,b in product(product(range(2),repeat=r),repeat=2):
                k,l,_=formula(ex,zc,a,b)
                assert 3*k>2*l,(ex,zc,a,b,k,l)
                checked+=1
                if minimum is None or k*minimum[1]<l*minimum[0]:minimum=(k,l,ex,zc,a,b)
                if a==tuple(0 for _ in ex) and sum(b)<=1 and sum(ex)<=5:
                    replay+=1
                    assert (k,l)==literal(ex,zc,a,b),(ex,zc,a,b,k,l)
    print('rank <=3 all square-pair cases',checked,'literal checks',replay,'minimum',minimum)
    table_for_examples()


if __name__=='__main__':main()
