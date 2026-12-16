#!/usr/bin/env python3
"""Critical parity criterion, reservoir composition, literal graph witnesses.
Agent85. Standard library only, independent integer counts.
"""
from collections import Counter, defaultdict
from itertools import product
import random


def xor(xs):
    z = 0
    for x in xs:
        z ^= x
    return z


def colmask(cols, mask):
    return xor(1 << c for i, c in enumerate(cols) if mask >> i & 1)


def options(cols, residue, modulus=4):
    return [(m, colmask(cols, m)) for m in range(1 << len(cols))
            if m.bit_count() % modulus == residue]


def distribution(rows, residues, modulus=4):
    """Integer count and one witness per column vector, literal row subsets."""
    dp = {0: (1, ())}
    for row, residue in zip(rows, residues):
        nd = {}
        for a, (count, witness) in dp.items():
            for m, z in options(row, residue, modulus):
                b = a ^ z
                if b in nd:
                    old, w = nd[b]
                    nd[b] = (old + count, w)
                else:
                    nd[b] = (count, witness + (m,))
        dp = nd
    return dp


def validate(rows, residues, q, masks, modulus=4):
    assert len(rows) == len(residues) == len(masks)
    assert all(0 <= m < 1 << len(row) for row,m in zip(rows,masks))
    assert [m.bit_count() % modulus for m in masks] == list(residues)
    assert xor(colmask(row,m) for row,m in zip(rows,masks)) == q


def components(rows, b):
    parent = list(range(b))
    def root(a):
        while parent[a] != a:
            a = parent[a]
        return a
    for row in rows:
        for c in row[1:]:
            parent[root(c)] = root(row[0])
    out = defaultdict(list)
    for c in range(b):
        out[root(c)].append(c)
    return list(out.values())


def rooted_count(rows, b, modulus=4, roots=None):
    """Coefficient as integer number of rooted column-to-edge assignments."""
    comps = components(rows,b)
    if roots is None:
        roots = {min(c) for c in comps}
    else:
        roots = set(roots)
        assert all(len(roots.intersection(c)) == 1 for c in comps)
    caps = tuple(len(row)-(modulus-1) for row in rows)
    assert min(caps,default=0)>=0 and sum(caps)==b-len(comps)
    mult = [Counter(row) for row in rows]
    dp = {tuple(0 for _ in rows): 1}
    for c in range(b):
        if c in roots:
            continue
        nd = defaultdict(int)
        for a,n in dp.items():
            for u, m in enumerate(mult):
                if m[c] and a[u]<caps[u]:
                    z = list(a); z[u] += 1
                    nd[tuple(z)] += n*m[c]
        dp = nd
    return dp.get(caps,0)


def compatible(rows, residues, q, comps):
    return all((sum(r for row,r in zip(rows,residues) if row[0] in comp)
                - sum(q >> c & 1 for c in comp)) % 2 == 0 for comp in comps)


def critical_check(rows, b, residues, modulus=4, rng=None):
    comps = components(rows,b)
    c = rooted_count(rows,b,modulus)
    if rng is not None:
        roots = [rng.choice(comp) for comp in comps]
        assert rooted_count(rows,b,modulus,roots) % 2 == c % 2
    dist = distribution(rows,residues,modulus)
    for q in range(1 << b):
        n, w = dist.get(q,(0,None))
        ok = compatible(rows,residues,q,comps)
        assert ok or n==0
        assert n % 2 == (c % 2 if ok else 0)
        if n:
            validate(rows,residues,q,w,modulus)
    return c % 2, 1 << b


SEED = [[0,1,2,3,4], [0,1,2,3,5], [0,1,2,4,6]]


def random_critical(rng, modulus):
    rows = []; b = 0
    for _ in range(rng.randrange(1,3)):
        n = rng.randrange(1,4); k = rng.randrange(1,6)
        degrees = [modulus-1]*n
        for _ in range(k-1): degrees[rng.randrange(n)] += 1
        rr = [[b] + [None]*(d-1) for d in degrees]
        slots = [(u,i) for u,row in enumerate(rr) for i in range(1,len(row))]
        rng.shuffle(slots)
        for c,(u,i) in enumerate(slots[:k-1],b+1): rr[u][i]=c
        for u,i in slots[k-1:]: rr[u][i]=rng.randrange(b,b+k)
        for row in rr: rng.shuffle(row)
        rows += rr; b += k
    return rows,b


def pair_rows(d, r, s, q):
    """Two rows on the same d distinct columns; exact relation for d>=5."""
    assert d>=5 and 0<=r<4 and 0<=s<4 and 0<=q<1<<d
    t=q.bit_count()
    if (r+s-t)%2: return None
    if t==0:
        if r!=s: return None
        x=(1<<r)-1
        return x,x
    if t==d:
        if (r+s-d)%4: return None
        x=(1<<r)-1
        return x,x^q
    a_parity=((t+r-s)//2)%2
    if d-t>=3:
        a=a_parity; b=(r-a)%4
    else:
        b=(r-a_parity)%2; a=(r-b)%4
    assert 0<=a<=t and 0<=b<=d-t
    x=0
    for j in range(d):
        if q>>j&1:
            if a: x|=1<<j; a-=1
        else:
            if b: x|=1<<j; b-=1
    assert a==b==0
    y=x^q
    assert x.bit_count()%4==r and y.bit_count()%4==s
    return x,y


def pair_plus_four(d, r, s, t, q, third=(0,1,2,3)):
    """Two equal-support rows and a third on four distinct columns."""
    assert d>=5 and len(third)==4 and len(set(third))==4
    assert all(0<=c<d for c in third)
    assert (r+s+t-q.bit_count())%2==0
    for m,z in options(third,t):
        v=q^z
        if 0<v<(1<<d)-1:
            x,y=pair_rows(d,r,s,v)
            return x,y,m
    raise AssertionError('four-slot third row did not avoid both endpoints')


def parity_tree(vertices, edges, p):
    """Return set of red edge indices on a possibly disconnected multigraph."""
    adj={v:[] for v in vertices}
    for i,(u,v) in enumerate(edges):
        adj[u].append((v,i)); adj[v].append((u,i))
    p=dict(p); parent={}; red=set()
    for root in vertices:
        if root in parent: continue
        parent[root]=None; order=[root]
        for u in order:
            for v,i in adj[u]:
                if v not in parent:
                    parent[v]=(u,i); order.append(v)
        for v in reversed(order[1:]):
            u,i=parent[v]
            if p[v]: red.add(i); p[u]^=1
        assert p[root]==0
    return red


def compose(modules, residues, q, b):
    """Modules each contain rows (global row ID, list of global column IDs).
    Distinct edge slots, arbitrary shared rows and columns. Local witness DP.
    """
    vertices = [('r',u) for u in range(len(residues))]+[('c',c) for c in range(b)]+[('m',i) for i in range(len(modules))]
    p={v:(residues[v[1]]%2 if v[0]=='r' else (q>>v[1]&1) if v[0]=='c' else 0) for v in vertices}
    es=[]; appearance=defaultdict(list); row_ids=[]; col_ids=[]
    for i,mod in enumerate(modules):
        ri=[]; ci={}
        assert len({u for u,row in mod})==len(mod)
        for u,row in mod:
            appearance[u].append(len(es)); ri.append(len(es)); es.append((('r',u),('m',i)))
            for c in row:
                if c not in ci:
                    ci[c]=len(es); es.append((('c',c),('m',i)))
        row_ids.append(ri);col_ids.append(ci)
    red=parity_tree(vertices,es,p)
    r_appearance={i:int(i in red) for rr in row_ids for i in rr}
    for u,ids in appearance.items():
        deficit=(residues[u]-sum(r_appearance[i] for i in ids))%4
        assert deficit in (0,2)
        r_appearance[ids[0]]+=deficit
    result=[]
    for i,mod in enumerate(modules):
        rows=[row for u,row in mod]; r=[r_appearance[j] for j in row_ids[i]]
        qc=xor(1<<c for c,j in col_ids[i].items() if j in red)
        # Remap sparse global column IDs to local ones; literal DP independent.
        keys=sorted(col_ids[i]); remap={c:j for j,c in enumerate(keys)}
        rr=[[remap[c] for c in row] for row in rows]
        qq=xor(1<<remap[c] for c in keys if qc>>c&1)
        n,masks=distribution(rr,r)[qq]
        assert n>0
        validate(rows,r,qc,masks)
        result.append(masks)
    totals=[0]*len(residues); qt=0
    for mod,masks in zip(modules,result):
        for (u,row),m in zip(mod,masks):
            totals[u]+=m.bit_count(); qt^=colmask(row,m)
    assert [n%4 for n in totals]==list(residues) and qt==q
    return result


def family(k):
    """k=9 mod12, k>=21: simple all-odd G; active degree-five rows."""
    assert k>=21 and k%12==9
    active=[]; rows=[]
    for i in range(k//3):
        mp=[0]+list(range(1+6*i,7+6*i))
        for local in SEED:
            ar=[mp[c] for c in local]
            active.append(ar)
            extra=next(c for c in mp if c not in ar)
            rows.append(ar+[extra])
    b=2*k+1; sides=[0]+[1]*k
    edges=[(0,u+1) for u in range(k)]
    comps=[]; port_edges=[{} for _ in rows]
    ports=[[u for u,row in enumerate(rows) if c in row] for c in range(b)]
    for c,us in enumerate(ports):
        r=len(us); assert r>0
        a=list(range(len(sides),len(sides)+r+4)); sides += [0]*(r+4)
        z=list(range(len(sides),len(sides)+4)); sides += [1]*4
        deleted={(a[r+j],z[j if r%2==0 else j//2]) for j in range(4)}
        internal=[(x,y) for x in a for y in z if (x,y) not in deleted]
        vertices=a+z
        if c==0:
            x,y=internal.pop(0)
            aa=list(range(len(sides),len(sides)+3));sides += [0]*3
            zz=list(range(len(sides),len(sides)+3));sides += [1]*3
            internal += [(v,w) for v in aa for w in zz if (v,w)!=(aa[0],zz[0])]
            internal += [(x,zz[0]),(aa[0],y)]; vertices += aa+zz
        ids=list(range(len(edges),len(edges)+len(internal)));edges+=internal
        comps.append((vertices,ids))
        for j,u in enumerate(us):
            port_edges[u][c]=len(edges);edges.append((u+1,a[j]))
    ids=[[port_edges[u][c] for c in row] for u,row in enumerate(rows)]
    return sides,edges,comps,rows,active,ids


def graph_case(k):
    sides,edges,comps,rows,active,ids=family(k)
    n=len(sides); m=len(edges); degrees=[0]*n
    assert len(set(tuple(sorted(e)) for e in edges))==m
    for u,v in edges:
        assert sides[u]!=sides[v];degrees[u]+=1;degrees[v]+=1
    assert n==23*k+15 and m==55*k+21
    assert min(degrees)>=3 and all(d%2 for d in degrees)
    assert sum(sides)%2==0 and (m-n//2)%2==1
    assert len(comps)==2*k+1 and all(len(set(row))==6 for row in rows)
    assert k < 2*k and k*(k-1)//2>64
    p=[c^(d//2%2) for c,d in zip(sides,degrees)]
    p[0]^=1;assert sum(p)%2==0
    red=parity_tree(list(range(n)),edges,dict(enumerate(p)))
    center=(degrees[0]+2*sum(i in red for i in range(k)))%8
    desired=center^4
    r=[((desired-degrees[u+1])//2-(u in red)-(ids[u][-1] in red))%4 for u in range(k)]
    q=xor(1<<c for u,row in enumerate(active) for j,c in enumerate(row) if ids[u][j] in red)
    # Each seed module is solved locally; root parity chosen by compatibility.
    q0=0
    for i in range(k//3):
        mp=[0]+list(range(1+6*i,7+6*i))
        qq=sum((q>>c&1)<<j for j,c in enumerate(mp) if j)
        rr=r[3*i:3*i+3]
        root=(sum(rr)-qq.bit_count())%2;qq|=root;q0^=root
        count,masks=distribution(SEED,rr)[qq];assert count%2==1
        validate(SEED,rr,qq,masks)
        for j,mask in enumerate(masks):
            for t,e in enumerate(ids[3*i+j][:5]):
                red.discard(e)
                if mask>>t&1:red.add(e)
    assert q0==q&1
    frozen=set(red)
    for vs,es in comps: frozen.difference_update(es)
    red=set(frozen); demands=p.copy()
    for e in frozen:
        u,v=edges[e];demands[u]^=1;demands[v]^=1
    for vs,es in comps:
        local=parity_tree(vs,[edges[e] for e in es],{v:demands[v] for v in vs})
        red.update(es[i] for i in local)
    counts=[0]*n
    for i in red:
        u,v=edges[i];counts[u]+=1;counts[v]+=1
    assert [x%2 for x in counts]==p
    weights=[(d+2*r)%8 for d,r in zip(degrees,counts)]
    assert all(weights[u]!=weights[v] for u,v in edges)
    return n,m,len(red)


def main():
    rng=random.Random(851207)
    assert rooted_count(SEED,7)==7
    seed=0
    for rr in product(range(4),repeat=3):
        odd,n=critical_check(SEED,7,rr,rng=rng);assert odd;seed+=n//2
    totals=[]
    for modulus in (2,4,8):
        odd=even=checks=0
        for _ in range(300):
            rows,b=random_critical(rng,modulus)
            rr=[rng.randrange(modulus) for row in rows]
            o,n=critical_check(rows,b,rr,modulus,rng)
            odd+=o;even+=1-o;checks+=n
        totals.append((modulus,odd,even,checks))
    pair=0
    for d in range(5,45):
        for r,s in product(range(4),repeat=2):
            for t in range(d+1):
                q=(1<<t)-1
                w=pair_rows(d,r,s,q)
                ok=(r+s-t)%2==0 and (t!=0 or r==s) and (t!=d or (r+s-d)%4==0)
                assert bool(w is not None)==ok
                if w is not None: validate([list(range(d))]*2,[r,s],q,w)
                pair+=1
    pods=0
    for d in range(5,11):
        rows=[list(range(d))]*2+[list(range(4))]
        for rr in product(range(4),repeat=3):
            for q in range(1<<d):
                if (q.bit_count()-sum(rr))%2:continue
                w=pair_plus_four(d,*rr,q)
                validate(rows,rr,q,w);pods+=1
    mixed=0
    for _ in range(300):
        nr=rng.randrange(3,10); nc=rng.randrange(7,18); mods=[]
        for j in range(rng.randrange(1,7)):
            us=rng.sample(range(nr),3)
            if rng.randrange(2):
                cs=rng.sample(range(nc),7); rr=[[cs[c] for c in row] for row in SEED]
            else:
                d=rng.randrange(5,min(nc,9)+1);cs=rng.sample(range(nc),d);rr=[cs,cs,rng.sample(cs,4)]
            mods.append(list(zip(us,rr)))
        # Choose arbitrary compatible parity targets and independently raise each
        # active row's residue by two with probability 1/2.
        q=0;r=[0]*nr;used=set()
        for mod in mods:
            for u,row in mod:
                used.add(u);m=rng.randrange(1<<len(row));r[u]+=m.bit_count();q^=colmask(row,m)
        r=[(v+2*rng.randrange(2))%4 if u in used else 0 for u,v in enumerate(r)]
        compose(mods,r,q,nc);mixed+=1
    # Parity criterion is not necessary for positive uniformity: 3 identical
    # five-slot rows have D=6>rank=4, all counts even, yet all demands feasible.
    for rr in product(range(4),repeat=3):
        dd=distribution([list(range(5))]*3,rr)
        assert all(n%2==0 for n,_ in dd.values())
        assert len(dd)==16
    graphs=[graph_case(k) for k in (21,33,45,57,81,105)]
    print('PASS seed=%d critical=%s pair=%d pods=%d mixed=%d graphs=%s edges=%d'%(seed,totals,pair,pods,mixed,graphs,sum(m for _,m,_ in graphs)))

if __name__=='__main__':main()
