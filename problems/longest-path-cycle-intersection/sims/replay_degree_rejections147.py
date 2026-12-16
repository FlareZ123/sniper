#!/usr/bin/env python3
"""Exact rejection of eight explicit candidate weight states by torso degree.
Graph-to-window lemma is proved in the companion Agent147 manuscript.
"""
import gzip,json,itertools as I,sys
from pathlib import Path
from collections import Counter
from types import SimpleNamespace
N=8
def edge(a,b):return tuple(sorted((a,b)))
def edges(word):return [edge(word[i],word[(i+1)%N]) for i in range(N)]
def paths(es,a,b):
    if a==b:return [()]
    adj={v:[] for v in range(N)}
    for u,v in es:adj[u].append(v);adj[v].append(u)
    out=[]
    def visit(v,seen,p):
        if v==b:out.append(tuple(p));return
        for w in adj[v]:
            if w not in seen:visit(w,seen|{w},p+[edge(v,w)])
    visit(a,{a},[]);return out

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
        assert type(v)==int and 0<=v<N and v not in usedsites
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
    base_const=-2+N-len(sites)
    assert tuple(descriptor['base_coef'])==we[0] and descriptor['base_const']==base_const
    return {'source':e,'coordinate':coordinate,
        'source_occupied':(tuple(-q for q in we[0]),-2),
        'site_conditions':sites,'terms':terms,'base_coef':we[0],
        'base_const':base_const}



def main():
    path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('degree_window_rejections147.json.gz')
    with gzip.open(path,'rt') as f:packet=json.load(f)
    assert packet['version']==1 and packet['k']==9
    word=tuple(packet['word']);assert word==(0,1,6,7,5,3,4,2)
    re=edges(tuple(range(N)));be=edges(word);es=tuple(sorted(set(re+be)))
    assert [list(e) for e in es]==packet['edges']
    model=SimpleNamespace(es=es,re=re,be=be);mult=Counter(re+be);seen=set();bounds=[]
    for case in packet['cases']:
        fe=tuple(case['F']);assert fe in re and fe not in seen;seen.add(fe)
        z=case['weights'];assert len(z)==len(es) and all(type(x)==int for x in z)
        w=dict(zip(es,z));c=sum(w[e] for e in re);assert c>=20 and sum(w[e] for e in be)==c
        assert all(w[e]>=1 for e in es if e!=fe or mult[e]==2)
        for e in es:
            if mult[e]==2:assert 2*w[e]<=c
            for p in paths(tuple(g for g in es if g!=e),*e):assert sum(w[g] for g in p)+w[e]<=c
        cut=validate_descriptor(model,fe,case['descriptor'])
        assert w[cut['source']]>=2
        for condition in cut['site_conditions']:
            a,b=condition['row'];assert sum(v*x for v,x in zip(a,z))<=b
        degree=sum(v*x for v,x in zip(cut['base_coef'],z))+cut['base_const']
        degree+=sum(t['mult']*max(0,sum(v*x for v,x in zip(t['coef'],z))+t['const']) for t in cut['terms'])
        assert degree==case['degree_upper_bound'] and degree<9
        bounds.append({'F':fe,'source':cut['source'],'coordinate':cut['coordinate'],'degree_upper_bound':degree})
    assert seen==set(re)
    print(json.dumps({'status':'PASS','rejected_explicit_weight_states':len(seen),'bounds':bounds,'scope':'eight explicit states rejected; final cyclic-order orbit remains unresolved'}))
if __name__=='__main__':main()
