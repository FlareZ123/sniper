import random
from fractions import Fraction as F
import networkx as nx
from necklace_agent2 import ds,drs,local_set,make_chain,construct

def one_internal(info,a,b,rng):
    H,G,blocks,owner,data,ear,D,L,C=info;K=F(C,2)
    t=lambda x:F(data[x][0],2)
    m=t(b)-K;assert 0<=m<=D
    i=owner.get(a);l,r=(blocks[i][3:5] if i is not None else (t(a),t(a)))
    marks={a,b};ports={data[u][0]//2:u for J,u,v,l0,r0 in blocks};ports[D]=ear[D]
    if i is not None and l<=m<=r:
        J,u,v,l0,r0=blocks[i];z=v if t(a)<m or (t(a)==m==l) else u
        assert min(t(a),t(z))<=m<=max(t(a),t(z)) and t(a)!=t(z)
        for k,(J,u,v,l0,r0) in enumerate(blocks):
            c=J.number_of_edges()-len(J)+1
            if k==i:R=local_set(J,u,v,{a,z},rng)
            else:
                R=local_set(J,u,v,{u,v},rng)-{u,v}
                if c and not R:R={rng.choice(list(set(J)-{u,v}))}
            marks.update(R)
        mode='inside'
    else:
        right=m>=r
        z=ports[min(x for x in ports if x>=m and (i is not None or x!=t(a)))] if right else ports[max(x for x in ports if x<=m and (i is not None or x!=t(a)))]
        marks.add(z)
        for k,(J,u,v,l0,r0) in enumerate(blocks):
            c=J.number_of_edges()-len(J)+1
            if k==i:
                p=v if right else u
                R=local_set(J,u,v,{a,p},rng)-{p}
            else:
                R=local_set(J,u,v,{u,v},rng)-{u,v}
                if c and not R:R={rng.choice(list(set(J)-{u,v}))}
            marks.update(R)
        mode='outside'
    assert len(marks)<=G.number_of_edges()-len(G)+3
    return marks,mode

def both_internal(info,a,b,rng):
    H,G,blocks,owner,data,ear,D,L,C=info;K=F(C,2)
    t=lambda x:F(data[x][0],2)
    m1,m2=sorted([t(a)-K,t(b)-K]);assert 0<=m1<m2<=D
    ports={data[u][0]//2:u for J,u,v,l0,r0 in blocks};ports[D]=ear[D]
    junctions=[p for p in ports if m1<=p<=m2]
    marks={a,b};skip=None
    if junctions:
        marks.add(ports[rng.choice(junctions)]);mode='junction'
    else:
        i=next(i for i,(_,u,v,l,r) in enumerate(blocks) if l<m1<m2<r)
        J,u,v,l,r=blocks[i];d=r-l;eps=C%2;L0=d+eps;k1=int(m1-l+F(eps,2));k2=int(m2-l+F(eps,2));assert 1<=k1<k2<L0
        small=J.copy();jnext=max(G)+1;P=[v]+list(range(jnext,jnext+L0-1))+[u];small.add_edges_from(zip(P,P[1:]));S=local_set(small,u,v,{P[k1],P[k2]},rng)
        old=S&set(J)
        if old:
            marks.update(old)
            for k in range(1,L0):
                if P[k] in S:
                    zz=l+K+k-F(eps,2);assert zz==int(zz) and D<zz<C;marks.add(ear[int(zz)])
            mode='stretch'
        else:
            marks.update([u,v]);mode='no-old'
        skip=i
    for k,(J,u,v,l,r) in enumerate(blocks):
        if k==skip:continue
        c=J.number_of_edges()-len(J)+1
        R=local_set(J,u,v,{u,v},rng)-{u,v}
        if c and not R:R={rng.choice(list(set(J)-{u,v}))}
        marks.update(R)
    assert len(marks)<=G.number_of_edges()-len(G)+3
    return marks,mode

def test(which,seed,trials):
    rng=random.Random(seed);atlas=[g for g in nx.graph_atlas_g() if 3<=len(g)<=7 and nx.is_biconnected(g) and g.number_of_edges()-len(g)+1<=5]
    counts={}
    for _ in range(trials):
        parts=[]
        for k in range(rng.randrange(2,5)):
            if k and rng.randrange(3)==0:parts.append((nx.path_graph(2),0,1))
            base=rng.choice(atlas);u,v=rng.sample(list(base),2);parts.append((base,u,v))
        e=0 if which=='old' else rng.randrange(2)
        info=make_chain(parts,e);H,G,blocks,owner,data,ear,D,L,C=info;dist=ds(G)
        if which=='both' and L<3:continue
        pairs=(rng.sample(list(H),2) for _ in range(12)) if which=='old' else (
            (rng.choice(list(H)),rng.choice([ear[j] for j in range(D+1,C)])) for _ in range(12)) if which=='one' else (
            rng.sample([ear[j] for j in range(D+1,C)],2) for _ in range(12))
        for a,b in pairs:
            if which=='old':
                S,meta=construct(info,a,b,rng);A,B,m,same=meta
                mode='same' if same else 'distinct'
                if not same and A[2]==B[1]:counts['adjacent']=counts.get('adjacent',0)+1
                if not same and data[a][0]==data[b][0]:counts['repeat']=counts.get('repeat',0)+1
            else:
                S,mode=(one_internal if which=='one' else both_internal)(info,a,b,rng)
            assert drs(dist,S),(which,e,mode,list(G.edges),a,b,S)
            counts[(e,mode)]=counts.get((e,mode),0)+1
    print(which,counts)
if __name__=='__main__':
    test('old',20261214,1000)
    test('one',20261215,1500)
    test('both',20261216,2500)
