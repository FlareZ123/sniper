#!/usr/bin/env python3
"""Generator-ready affine degree descriptors for exact branch replay.

No model mutation. Every chosen path remains a valid bound for ALL weights;
its being longest at the candidate is only a discovery heuristic. A descriptor
must be activated by its source-occupancy and site-absence conditions before
using its signed-capacity expansion. All weights are integral in the theorem.
"""
from collections import Counter
import sys
sys.path.insert(0,__file__.rsplit('/',1)[0]+'/finite')
import model8 as M

def degree_candidates(m,fe,x):
    es=tuple(m.es);fe=tuple(fe);n=len(es);ix={e:i for i,e in enumerate(es)}
    mult=Counter(m.re+m.be);rv=Counter(m.re)
    zero=(0,)*n
    def aff(coef=zero,const=0):return (tuple(coef),int(const))
    def unit(e):return aff(tuple(int(g==e) for g in es))
    def const(c):return aff(const=c)
    def add(*aa):return aff(tuple(sum(a[0][i] for a in aa) for i in range(n)),sum(a[1] for a in aa))
    def neg(a):return aff(tuple(-z for z in a[0]),-a[1])
    def sub(a,b):return add(a,neg(b))
    def value(a):return sum(u*v for u,v in zip(a[0],x))+a[1]
    circumference=aff(tuple(rv[g] for g in es))
    cache={}
    def best(deleted,a,b):
        key=(tuple(sorted(deleted)),a,b)
        if key not in cache:
            removed=Counter(deleted)
            av=tuple(g for g in es if mult[g]>removed[g])
            pp=M.paths(av,a,b)
            assert pp
            p=max(pp,key=lambda p:(sum(x[ix[g]] for g in p),p))
            cc=Counter(p)
            cache[key]=(aff(tuple(cc[g] for g in es)),p)
        return cache[key]
    out=[]
    for e in es:
        if e==fe and mult[e]==1:continue
        if x[ix[e]]<2-1e-7:continue
        a,b=e;we=unit(e)
        for coordinate in ('first','last'):
            z=const(1) if coordinate=='first' else add(we,const(-1))
            other_fragment=sub(we,z)
            conditions=[]
            for v in range(M.N):
                choices=[]
                for side,fragment,start in (('a',z,a),('b',other_fragment,b)):
                    weight,p=best((e,),start,v)
                    lhs=add(fragment,weight,neg(circumference),const(1))
                    # Adjacency requires lhs <= 0. For integral weights,
                    # lhs >= 1 proves absence and is encoded as -coef*w<=const-1.
                    if value(lhs)>1e-7:
                        absent=(tuple(-q for q in lhs[0]),lhs[1]-1)
                        choices.append((value(lhs),{'site':v,'row':absent,
                            'witness':{'kind':'site_absence','side':side,'path':p}}))
                if choices:conditions.append(max(choices,key=lambda item:item[0])[1])
            terms=[]
            for g in es:
                if g==e:continue
                u,v=g;wg=unit(g)
                paths={};pw={}
                for tag,aa,bb in (('au',a,u),('av',a,v),('bu',b,u),('bv',b,v)):
                    pw[tag],paths[tag]=best((e,g),aa,bb)
                # All source/target copy deletions have the same group mask;
                # F and ordinary target capacities are distinguished below.
                lower={
                    'av':add(z,wg,pw['av'],neg(circumference),const(1)),
                    'bv':add(other_fragment,wg,pw['bv'],neg(circumference),const(1)),
                }
                upper={
                    'au':add(circumference,neg(z),neg(pw['au']),const(-1)),
                    'bu':add(circumference,neg(other_fragment),neg(pw['bu']),const(-1)),
                }
                def term(kind,multiplicity,low,high):
                    choices=[]
                    for uk,ua in high.items():
                        for lk,la in low.items():
                            bound=add(ua,neg(la),const(1))
                            choices.append((value(bound),uk,lk,bound))
                    _,uk,lk,bound=min(choices,key=lambda z:(z[0],z[1],z[2]))
                    terms.append({'coef':bound[0],'const':bound[1],'mult':multiplicity,
                        'witness':{'kind':kind,'group':g,'upper':uk,'lower':lk,'paths':paths}})
                ordinary_mult=mult[g]-int(g==fe)
                if ordinary_mult:
                    term('ordinary',ordinary_mult,{**lower,'one':const(1)},
                         {**upper,'length':add(wg,const(-1))})
                if g==fe:
                    term('F_a',1,{**lower,'one':const(1)},upper)
                    term('F_b',1,lower,{**upper,'length':add(wg,const(-1))})
            base_coef=we[0];base_const=-2+M.N-len(conditions)
            predicted=sum(q*v for q,v in zip(base_coef,x))+base_const+sum(t['mult']*max(0,sum(q*v for q,v in zip(t['coef'],x))+t['const']) for t in terms)
            occupied=(tuple(-q for q in we[0]),-2)
            out.append({'source':e,'coordinate':coordinate,'source_occupied':occupied,
                'site_conditions':conditions,'terms':terms,'base_coef':base_coef,
                'base_const':base_const,'predicted_degree':predicted,
                'descriptor':{'source':e,'coordinate':coordinate}})
    return sorted(out,key=lambda d:(d['predicted_degree'],d['source'],d['coordinate']))

def validate_descriptor(m,fe,descriptor):
    """Regenerate a FULL cut object from literal paths, without maximization.

    Accepted fields are source,coordinate,site_conditions,terms,base_coef,
    base_const (additional fields ignored). Every stored coefficient is checked;
    all ordinary target groups and both applicable F tails must be represented.
    """
    es=tuple(m.es);fe=tuple(fe);n=len(es);mult=Counter(m.re+m.be);rv=Counter(m.re)
    def edge(raw):
        g=tuple(raw)
        assert len(g)==2 and all(type(v)==int for v in g)
        assert g[0]<g[1] and g in es
        return g
    e=edge(descriptor['source']);coordinate=descriptor['coordinate']
    assert coordinate in ('first','last') and (e!=fe or mult[e]==2)
    def aff(coef=(0,)*n,const=0):return (tuple(coef),int(const))
    def const(c):return aff(const=c)
    def unit(g):return aff(tuple(int(h==g) for h in es))
    def add(*aa):return aff(tuple(sum(a[0][i] for a in aa) for i in range(n)),sum(a[1] for a in aa))
    def neg(a):return aff(tuple(-q for q in a[0]),-a[1])
    def path(raw,start,end,deleted):
        pp=tuple(edge(g) for g in raw);removed=Counter(deleted)
        current=start;seen={start}
        for g in pp:
            assert mult[g]>removed[g] and current in g
            nxt=g[1] if g[0]==current else g[0]
            assert nxt not in seen
            seen.add(nxt);current=nxt
        assert current==end
        cc=Counter(pp)
        return aff(tuple(cc[g] for g in es)),pp
    a,b=e;we=unit(e);circumference=aff(tuple(rv[g] for g in es))
    z=const(1) if coordinate=='first' else add(we,const(-1))
    other=add(we,neg(z));sites=[];usedsites=set()
    for saved in descriptor['site_conditions']:
        v=saved['site'];witness=saved['witness'];side=witness['side']
        assert type(v)==int and 0<=v<M.N and v not in usedsites
        assert witness['kind']=='site_absence' and side in ('a','b')
        usedsites.add(v)
        start,fragment=(a,z) if side=='a' else (b,other)
        pw,p=path(witness['path'],start,v,(e,))
        lhs=add(fragment,pw,neg(circumference),const(1))
        row=(tuple(-q for q in lhs[0]),lhs[1]-1)
        assert (tuple(saved['row'][0]),saved['row'][1])==row
        sites.append({'site':v,'row':row,
            'witness':{'kind':'site_absence','side':side,'path':p}})
    expected=set()
    for g in es:
        if g==e:continue
        if mult[g]-int(g==fe):expected.add(('ordinary',g))
        if g==fe:expected.update((('F_a',g),('F_b',g)))
    terms=[];seen=set()
    for saved in descriptor['terms']:
        witness=saved['witness'];g=edge(witness['group']);kind=witness['kind'];key=(kind,g)
        assert key in expected and key not in seen
        seen.add(key);u,v=g;wg=unit(g)
        assert set(witness['paths'])=={'au','av','bu','bv'}
        pw={};pp={}
        for tag,start,end in (('au',a,u),('av',a,v),('bu',b,u),('bv',b,v)):
            pw[tag],pp[tag]=path(witness['paths'][tag],start,end,(e,g))
        low={
            'av':add(z,wg,pw['av'],neg(circumference),const(1)),
            'bv':add(other,wg,pw['bv'],neg(circumference),const(1)),
        }
        high={
            'au':add(circumference,neg(z),neg(pw['au']),const(-1)),
            'bu':add(circumference,neg(other),neg(pw['bu']),const(-1)),
        }
        if kind in ('ordinary','F_a'):low['one']=const(1)
        if kind in ('ordinary','F_b'):high['length']=add(wg,const(-1))
        uk,lk=witness['upper'],witness['lower']
        assert uk in high and lk in low
        bound=add(high[uk],neg(low[lk]),const(1))
        multiplicity=mult[g]-int(g==fe) if kind=='ordinary' else 1
        assert tuple(saved['coef'])==bound[0] and saved['const']==bound[1]
        assert saved['mult']==multiplicity
        terms.append({'coef':bound[0],'const':bound[1],'mult':multiplicity,
            'witness':{'kind':kind,'group':g,'upper':uk,'lower':lk,'paths':pp}})
    assert seen==expected
    base_const=-2+M.N-len(sites)
    assert tuple(descriptor['base_coef'])==we[0] and descriptor['base_const']==base_const
    return {'source':e,'coordinate':coordinate,
        'source_occupied':(tuple(-q for q in we[0]),-2),
        'site_conditions':sites,'terms':terms,'base_coef':we[0],
        'base_const':base_const}

if __name__=='__main__':
    import json
    from types import SimpleNamespace
    raw=json.load(open(__file__.rsplit('/',1)[0]+'/finite/final_orbit_samples147.json'))
    re=M.edges(tuple(range(8)));be=M.edges(tuple(raw['word']));es=tuple(sorted(set(re+be)))
    m=SimpleNamespace(es=es,re=re,be=be)
    for case in raw['unresolved']:
        w=case['witness'];x=[round(z) for z in w['x']] if 'x' in w else [int(z) for z in w['weights']]
        best=degree_candidates(m,case['F'],x)[0]
        regenerated=validate_descriptor(m,case['F'],json.loads(json.dumps(best)))
        for key in ('source','coordinate','source_occupied','site_conditions','terms','base_coef','base_const'):
            assert regenerated[key]==best[key],key
        print(json.dumps({'F':case['F'],'source':best['source'],'coordinate':best['coordinate'],'degree':best['predicted_degree']}))
