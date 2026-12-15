#!/usr/bin/env python3
"""Independent physical incidence checks and a width-growth witness."""
from itertools import product


def residues(vertices, edges, negative, bits, pi):
    # edge = (u,v,passive-sign or None for genuine), including parallel pairs
    d = dict.fromkeys(vertices, 0)
    r = dict.fromkeys(vertices, 0)
    for (u,v,s), x in zip(edges,bits):
        d[u] += 1; d[v] += 1
        r[u] += x; r[v] += x ^ (s or 0)
    return {v:(d[v]//2+r[v]+2*negative.get(v,0))%4 for v in vertices}


def decoration(kind, w, nu):
    l = w+'l'
    if kind=='L':
        return [(w,l,None),(w,l,0)], {w:nu,l:1-nu}
    if kind=='O':
        return [(w,l,None)], {w:nu,l:1-nu}
    a,b,c = (w+x for x in 'abc')
    return [(w,a,None),(a,b,1),(b,c,None),(c,w,None)], {w:nu,a:1-nu}


def check_local():
    checks=0
    for kinds in [('L',),('C',),('O',),('L','L'),('O','O')]:
        n=len(kinds)
        for nus in product(range(2),repeat=n):
            core=['u']+[str(i) for i in range(n)]+['v']
            edges=[(a,b,None) for a,b in zip(core,core[1:])]
            neg={}
            for k,w,nu in zip(kinds,core[1:-1],nus):
                e,f=decoration(k,w,nu);edges+=e;neg.update(f)
            vertices=set(x for a,b,_ in edges for x in (a,b))
            pi=int(kinds[0]=='O')
            for z,s,t in product(range(2),range(4),range(4)):
                found=False
                for bits in product(range(2),repeat=len(edges)-n-1):
                    R=residues(vertices,edges,neg,(z,)*(n+1)+bits,pi)
                    R.update(u=s,v=t)
                    # One genuine endpoint suffices for O single: disregard v comparison.
                    proper=all(R[a]!=R[b] for a,b,sg in edges if sg is None
                               and not(kinds==('O',) and b=='v'))
                    found |= proper
                if kinds==('O','O'):
                    pair={(1+2*z+2*nus[0]+a)%4 for a in range(2)}
                    expected=nus[0]!=nus[1] or s!=t or s not in pair
                else: expected=True
                assert found==expected,(kinds,nus,z,s,t)
                checks+=1
    return checks


def width_witness():
    V=set('uvabcdpqrswl')
    genuine=[(x,y,None) for x in 'uv' for y in 'abcd']
    genuine += [(x,y,None) for x,y in [('a','p'),('p','q'),('q','u'),('b','r'),('r','s'),('s','u'),('u','w'),('w','v'),('w','l')]]
    passive=[('a','u',0),('b','v',0),('w','l',0)]
    edges=genuine+passive
    color1=set('abcdqsw')
    assert all((u in color1)!=(v in color1) for u,v,_ in genuine)
    deg={v:sum(v==a or v==b for a,b,_ in edges) for v in V}
    assert all(d%2==0 for d in deg.values())
    assert len({v for e in passive for v in e[:2]})==2*len(passive)
    assert (len(color1)+1)%2==0 and (len(edges)+len(color1))%2==1
    bags=[set('uv')]+[set('uv'+x) for x in 'abcdw']+[set(x) for x in ['uap','upq','ubr','urs','wl']]
    tree=[(0,i) for i in range(1,6)]+[(1,6),(6,7),(2,8),(8,9),(5,10)]
    assert max(map(len,bags))==3
    assert all(any({u,v}<=b for b in bags) for u,v,_ in edges)
    for v in V:
        inds={i for i,b in enumerate(bags) if v in b}
        seen={min(inds)}
        while True:
            new=seen|{b for a,b in tree if a in seen and b in inds}|{a for a,b in tree if b in seen and a in inds}
            if new==seen:break
            seen=new
        assert seen==inds
    # Suppression adds sign-0 u-v; its forced three-edge passive trail
    # a-u-v-b normalizes to sign-0 a-b (and loops at u,v).
    E={frozenset((u,v)) for u,v,_ in genuine if u not in 'wl' and v not in 'wl'}
    E.add(frozenset('ab'))
    branch=[set('a'),set('b'),set('uc'),set('v')]
    assert frozenset('uc') in E
    for i in range(4):
        for j in range(i):
            assert any(frozenset((a,b)) in E for a in branch[i] for b in branch[j])
    return len(V),len(edges),deg


if __name__=='__main__':
    print('local exact rows:',check_local())
    print('width-growth witness:',width_witness())
    print('RELAY_DESCENT_133_OK')
