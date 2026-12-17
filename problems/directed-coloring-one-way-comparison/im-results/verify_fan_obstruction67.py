"""Independent exact coverage and orientation/fan verifier (Python 3 stdlib).
Usage: python verify_fan_obstruction67.py [FanObstruction67.lean]
No search or random generator is trusted: the explicit Lean certificate table
is parsed and every automorphism transport and path is checked.
"""
from ast import literal_eval
from itertools import combinations, permutations, product
from pathlib import Path
import re
import sys


def require(condition, message):
    if not condition:
        raise ValueError(message)


def edge(a, b):
    return (min(a, b), max(a, b))


def base(kind):
    if kind == 0:
        n = 5
        E = set(combinations(range(n), 2))
    elif kind == 1:
        n = 6
        E = {(a,b) for a,b in combinations(range(n),2) if a//2 != b//2}
    elif kind == 2:
        n = 8
        E = {edge(i,(i+1)%8) for i in range(8)} | {(i,i+4) for i in range(4)}
    elif kind == 3:
        n = 10
        E = ({edge(i,(i+1)%5) for i in range(5)} |
             {edge(i+5,(i+1)%5+5) for i in range(5)} |
             {(i,i+5) for i in range(5)})
    else:
        raise ValueError(kind)
    return n,E


def decode(n, code):
    require(0 <= code < 4**n, 'out-of-range split code')
    return tuple((code//4**(n-1-i))%4 for i in range(n))


def encode(cs):
    return sum(k*4**(len(cs)-1-i) for i,k in enumerate(cs))


def split_expansion(n, E, cs):
    # Represent each incidence by the endpoint assigned to its side. An
    # unsplit vertex has one side; a split vertex has the canonical pair
    # containing its least neighbour and the complementary pair.
    neigh = [sorted(b if a==i else a for a,b in E if i in (a,b)) for i in range(n)]
    incid = {}
    partners = {}
    vertex_count = n
    internal = set()
    for i,adj in enumerate(neigh):
        k = cs[i]
        if k:
            require(len(adj)==4 and 1<=k<=3, 'illegal split')
            j = vertex_count
            vertex_count += 1
            partners[i] = j
            internal.add((i,j))
            kept = {adj[0],adj[k]}
            for b in adj:
                incid[i,b] = i if b in kept else j
        else:
            for b in adj:
                incid[i,b] = i
    ext = {edge(incid[a,b],incid[b,a]) for a,b in E}
    expanded = ext | internal
    require(len(expanded)==len(E)+len(partners), 'duplicate expansion edge')
    require(all(a<b for a,b in expanded), 'loop in expansion')
    return vertex_count,expanded,incid,partners,neigh


def transport(n,E,cs,p,orig):
    # The split choice after a base automorphism is uniquely determined by
    # the transported unordered 2+2 partition. The side containing the new
    # least neighbour is canonical. Verify the resulting full vertex map,
    # including swaps of split halves, against all edges.
    n0,e0,inc0,par0,adj = orig
    ds = [0]*n
    for i,k in enumerate(cs):
        if k:
            a = p[i]
            pair = {p[adj[i][0]],p[adj[i][k]]}
            if adj[a][0] not in pair:
                pair = set(adj[a])-pair
            require(len(pair)==2 and adj[a][0] in pair, 'transported partition')
            ds[a] = adj[a].index(next(iter(pair-{adj[a][0]})))
    ds=tuple(ds)
    n1,e1,inc1,par1,_ = split_expansion(n,E,ds)
    mapping = {}
    for i,neighbors in enumerate(adj):
        for b in neighbors:
            x,y = inc0[i,b],inc1[p[i],p[b]]
            require(x not in mapping or mapping[x]==y, 'inconsistent incidence map')
            mapping[x]=y
    require(n0==n1 and set(mapping)==set(range(n0)) and set(mapping.values())==set(range(n1)), 'not a vertex bijection')
    require({edge(mapping[a],mapping[b]) for a,b in e0}==e1, 'not a graph isomorphism')
    require(len(par0)==len(par1), 'split count mismatch')
    return encode(ds)


def read_table(path,kind):
    text=path.read_text(encoding='utf-8')
    matches=re.findall(rf'def certs{kind}(?:_\d+)? : List Certificate := (\[.*?\n\])',text,re.S)
    require(bool(matches),f'missing certificate table {kind}')
    return [row for m in matches for row in literal_eval(m)]


def verify(path):
    total=0
    for kind in range(4):
        n,E=base(kind)
        auts=([p for p in permutations(range(n)) if {edge(p[a],p[b]) for a,b in E}==E]
              if kind<2 else [tuple(range(n))])
        require(len(auts)==(120,48,1,1)[kind], 'unexpected automorphism count')
        rows=read_table(path,kind)
        require(len(rows)==(23,154,1,1)[kind], 'unexpected table count')
        covered=set(); seen=set(); longest=0
        for code,mask,fans in rows:
            require(code not in seen,'duplicate representative');seen.add(code)
            cs=decode(n,code)
            require(kind<2 or code==0, 'cubic base must remain unsplit')
            orig=split_expansion(n,E,cs)
            nv,und,*_=orig
            ed=sorted(und)
            require(0<=mask<1<<len(ed), 'invalid orientation mask')
            arcs={(b,a) if (mask>>i)&1 else (a,b) for i,(a,b) in enumerate(ed)}
            U={v for v,_,_ in fans}
            require(len(U)==len(fans)>0 and U<=set(range(nv)), 'invalid fan roots')
            for v,p,q in fans:
                for tail in (p,q):
                    require(1<=len(tail)<=5 and tail[-1] in U and v not in tail, 'invalid fan endpoint/length')
                    require(len(tail)==len(set(tail)), 'non-simple fan path')
                    require(all((a,b) in arcs for a,b in zip([v]+tail,tail)), 'not a directed path')
                    require(all(w not in U for w in tail[:-1]), 'nonterminal core vertex in fan')
                    longest=max(longest,len(tail))
                require(set(p).isdisjoint(q), 'fan paths intersect')
            for perm in auts:
                covered.add(transport(n,E,cs,perm,orig))
        expected=set(range(4**n)) if kind<2 else {0}
        require(covered==expected, f'coverage missing or extra: {sorted(expected-covered)}')
        total+=len(covered)
        print(f'kind={kind}: {len(rows)} representatives, {len(covered)} labeled expansions, maximum fan length {longest}')
    require(total==5122, 'total coverage')
    print('PASS: all 5122 labeled expansions have a radius-5 two-fan orientation certificate')

if __name__=='__main__':
    default=Path(__file__).with_name('FanObstruction67.lean')
    verify(Path(sys.argv[1]) if len(sys.argv)>1 else default)
