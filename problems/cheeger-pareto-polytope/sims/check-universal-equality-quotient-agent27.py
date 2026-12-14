#!/usr/bin/env python3
"""Universal equality quotient at every order; exact arithmetic only.

Replays the pinned Director and Agent57 certificates, then uses integer
fraction-free row reduction to verify new equality-face consequences.
All row spans consist solely of equalities justified by positive-slack
vanishing. The graph-to-row argument is in the accompanying manuscript.
"""
import argparse
import hashlib
import itertools
import json
import math
import re
from pathlib import Path

SOURCE_BLOB = 'd8262a3e4f0303c0fe4d90a3f17ef4f6ebbcac42'
DUALS_BLOB = '3da789427826b7a31d63d3bda24fbfc5c7dc1a2f'
ABC = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
FULL = 32767
MS = tuple(range(1,16))
V = [(0,a) for a in MS] + [(1,a) for a in MS] + [(2,a,b) for a,b in itertools.combinations(MS,2)]
VI = {v:i for i,v in enumerate(V)}
NV = len(V)
HIGH = (7,11,13,14,15)

def req(test,message):
    if not test: raise ValueError(message)

def blob(raw):
    return hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()

def mask(pred): return sum(1<<(a-1) for a in MS if pred(a))
def has(s,a): return (s>>(a-1))&1
S = [mask(lambda a:a&(1<<i)) for i in range(4)]
KNOWN = S+[FULL-(S[i]|S[j]) for i,j in itertools.combinations(range(4),2)]+[S[i]|(S[j]&S[k]) for i in range(4) for j,k in itertools.combinations([a for a in range(4) if a!=i],2)]+[mask(lambda a:a.bit_count()>=3)]
def N(v): return int(v[0]==0)
def M(v): return int(v[0]==1)
def nc(s,v): return has(s,v[1]) if v[0]==0 else 0
def mc(s,v): return has(s,v[1]) if v[0]==1 else 0
def cc(s,v): return has(s,v[1])^has(s,v[2]) if v[0]==2 else 0
def row(t,s,v):
    if t==0:return 2*(cc(s,v)-nc(s,v))
    if t==1:return 2*(cc(s,v)-mc(s,v))
    req(t==2,'row kind')
    return N(v)-2*nc(s,v)
def tight(i,v):return cc(S[i],v)-mc(S[i],v)
def mass_eq(v):return 5*M(v)-2*N(v)

def primitive(r):
    g=math.gcd(*r)
    if not g:return list(r)
    q=[x//g for x in r]
    if next(x for x in q if x)!=abs(next(x for x in q if x)):
        q=[-x for x in q]
    return q

class IntegerSpan:
    """Integer vectors spanning a rational row space, with exact elimination."""
    def __init__(self, rows=()):
        self.basis={}
        for r in rows:self.add(r)
    def reduce(self,r):
        q=list(r)
        for p,b in sorted(self.basis.items()):
            if q[p]:
                z=q[p];d=b[p]
                q=primitive([d*x-z*y for x,y in zip(q,b)])
        return q
    def add(self,r):
        q=self.reduce(r)
        if any(q):
            p=next(j for j,x in enumerate(q) if x)
            req(p not in self.basis,'duplicate pivot')
            self.basis[p]=primitive(q)
    def contains(self,r):return not any(self.reduce(r))

def unit(j,length=NV):return [int(k==j) for k in range(length)]

def parse_source(src):
    cuts=json.loads(re.search(r'def cutDict : Array Nat := #(\[[^\n]+\])',src)[1])
    tree=json.loads(re.search(r'def preorder : List Int := (\[[^\n]+\])',src)[1])
    packed=re.findall(r'"([A-Za-z0-9+/]+)"',src.split('def packedRows : List String := [')[1].split('\n]')[0])
    return cuts,tree,packed

def equality_faces(src,additional):
    cuts,tree,packed=parse_source(src)
    entries={a[0]:a for a in additional}
    req(len(packed)==49 and len(additional)==len(entries)==13,'certificate counts')
    pos=0;seen=set();strict=0;oldchecks=0;newchecks=0;dualcount=0
    faces={};empty=[]
    def visit(path):
        nonlocal pos,strict,oldchecks,newchecks,dualcount
        req(pos<len(tree),'truncated tree')
        q=tree[pos];pos+=1
        if q>=0:
            req(0<q<FULL,'split range')
            visit(path+[q]);visit(path+[FULL-q]);return
        i=-q-1
        req(0<=i<49 and i not in seen,'leaf uniqueness')
        seen.add(i);code=packed[i]
        req(len(code)>=12 and len(code)%4==0,'packed length')
        vals=[64*ABC.index(a)+ABC.index(b) for a,b in zip(code[::2],code[1::2])]
        d,B,*rest=vals;z=rest[:4]
        req(d>0 and 5*B>=4*d,'original bound')
        terms=[(t%3,cuts[t//3],w) for t,w in zip(rest[4::2],rest[5::2])]
        adm=lambda s:0<s<FULL and any(s&k==s for k in KNOWN+path)
        req(all(w>0 and adm(s) for t,s,w in terms),'original row admissibility')
        sigma=[2*d*M(v)-B*N(v)-sum(w*row(t,s,v) for t,s,w in terms)+2*sum(w*tight(j,v) for j,w in enumerate(z)) for v in V]
        req(min(sigma)>=0,'original coefficient inequality')
        oldchecks+=NV
        if 5*B>4*d:
            strict+=1;req(i not in entries,'strict leaf in additional data');return
        req(i in entries,'missing equality leaf')
        _,kind,*duals=entries[i]
        req((kind=='empty' and len(duals)==1) or (kind=='divisible' and len(duals)==2),'additional target count')
        equations=[[tight(j,v) for v in V] for j in range(4)]+[[row(t,s,v) for v in V] for t,s,w in terms]+[[mass_eq(v) for v in V]]
        original_count=len(equations)
        zero={j for j,s in enumerate(sigma) if s}
        added=[]
        for j,(den,A,E) in enumerate(duals):
            req(type(den)==int and den>0,'positive denominator')
            req(all(type(w)==int and w>0 and 0<=t<3 and adm(s) for t,s,w in A),'additional row admissibility')
            req(all(type(w)==int and w and 0<=l<original_count for l,w in E),'equality index')
            target=[-N(v) if kind=='empty' else (1 if j==0 else -1)*(15*int(v==(0,1))-2*N(v)) for v in V]
            residual=[den*target[a]-sum(w*row(t,s,v) for t,s,w in A)-sum(w*equations[l][a] for l,w in E) for a,v in enumerate(V)]
            req(all(r>=0 for r,sig in zip(residual,sigma) if sig==0),'additional coefficient inequality')
            newchecks+=sum(sig==0 for sig in sigma);dualcount+=1
            if kind=='divisible':
                # Both opposite targets are zero, so all these rows vanish.
                zero.update(a for a,r in enumerate(residual) if sigma[a]==0 and r>0)
                added.extend([[row(t,s,v) for v in V] for t,s,w in A])
        if kind=='empty':empty.append(i);return
        equations+=added+[unit(j) for j in sorted(zero)]
        faces[i]={'path':path,'equations':equations,'span':IntegerSpan(equations)}
    visit([])
    req(pos==len(tree) and seen==set(range(49)),'tree exhaustiveness')
    req(strict==36 and sorted(empty)==[32,33,34,35,36,37,38,39,42] and sorted(faces)==[41,44,46,48],'equality partition')
    return faces,{'original_leaves':49,'strict_leaves':strict,'original_coefficient_checks':oldchecks,'additional_certificates':dualcount,'additional_coefficient_checks':newchecks}

def allowed_edge(a,b):
    # Singleton--containing double; double--containing triple/full;
    # triple--full. No other intercell edge is possible.
    a,b=sorted((a,b),key=lambda q:q.bit_count())
    sa,sb=a.bit_count(),b.bit_count()
    return ((sa,sb) in ((1,2),(2,3),(2,4),(3,4))) and (a&b)==a

def cell_cut(cells):return sum(1<<(a-1) for a in cells)
def cutrow(cells):return [sum(cc(cell_cut(c),v) for c in cells) for v in V]
def perm_mask(a,p):return sum(1<<p[j] for j in range(4) if a&(1<<j))

def structure_checks(faces):
    """All-order equality quotient: exact identities, no size enumeration."""
    common=[]
    for a in MS:
        if a.bit_count()==1:common.append([15*int(v==(0,a))-2*N(v) for v in V])
        if a.bit_count()==2:common.append([15*int(v==(0,a))-N(v) for v in V])
        if a.bit_count()<=2:common.append(unit(VI[1,a]))
    common.append([15*int(v[0]==0 and v[1] in HIGH)-N(v) for v in V])
    for j,v in enumerate(V):
        if v[0]==2 and not allowed_edge(v[1],v[2]):common.append(unit(j))
    for i,f in faces.items():
        req(all(f['span'].contains(r) for r in common),f'common structural row, leaf {i}')

    checks={'common_row_consequences':len(common)*len(faces),
            'universal_triple_identities':0,'universal_triple_size_identities':0,
            'universal_link_bound_identities':0,'universal_link_consequences':0,
            'universal_mass_consequences':0}

    checks['transparent_structural_rows']=0
    checks['transparent_metric_columns']=0
    for missing in range(4):
        singleton=1<<missing
        triple=15-singleton
        pcut=cell_cut([singleton])
        paircut=cell_cut([triple,15])
        p=[j for j in range(4) if j!=missing]+[missing]
        cuts=[[perm_mask(c,p) for c in cs] for cs in
              ([1,2,3,5,6,7],[1,3,4,5,6,7],[1,8,9,10,12])]
        p_row=[5*cc(pcut,v)-N(v) for v in V]
        pair_row=[cc(paircut,v)-mc(paircut,v) for v in V]
        for i,f in faces.items():
            req(f['span'].contains(p_row),'transparent singleton cut row')
            req(f['span'].contains(pair_row),'transparent triple/full tight row')
            checks['transparent_structural_rows']+=2
        for v in V:
            if v[0]!=2 or not allowed_edge(v[1],v[2]):continue
            left=sum(cc(cell_cut(cs),v) for cs in cuts)
            right=sum((2 if j==missing else 1)*cc(S[j],v) for j in range(4))-cc(pcut,v)-cc(paircut,v)
            req(left==right,'transparent finite cut-metric column')
            checks['transparent_metric_columns']+=1
    req(checks['transparent_structural_rows']==32 and checks['transparent_metric_columns']==136,'transparent identity coverage')

    # ALL four triple identities hold on the entire inherited face, before
    # fixing any high-cell sizes or assuming any triple cell is empty.
    # For T of size t, the first two cuts have size 7n/15+t and the third
    # has size 7n/15. Expansion on the smaller side of each cut gives
    # sum(cuts)+2m_T >= 7N/5+2h min(t,n/15-t)+2m_T.
    # The checked identity says this equals 7N/5. Thus t=0 or n/15 and
    # m_T=0. At t=n/15 ALL mass would be in T, contradicting M=2N/5>0.
    for triple in (7,11,13,14):
        missing=next(j for j in range(4) if not triple&(1<<j))
        p=[j for j in range(4) if j!=missing]+[missing]
        cuts=[[perm_mask(c,p) for c in cs] for cs in
              ([1,2,3,5,6,7],[1,3,4,5,6,7],[1,8,9,10,12])]
        identity=[5*x-7*N(v) for x,v in zip(cutrow(cuts),V)]
        identity[VI[1,triple]]+=10
        for i,f in faces.items():
            req(f['span'].contains(identity),f'universal triple identity {triple}, leaf {i}')
            checks['universal_triple_identities']+=1
            for j,cs in enumerate(cuts):
                cut=cell_cut(cs)
                size_row=[15*nc(cut,v)-7*N(v)-15*int(j<2 and v==(0,triple)) for v in V]
                req(f['span'].contains(size_row),'triple-cut size identity')
                checks['universal_triple_size_identities']+=1

    pairs={
        9:(([1,3,4,5,9],[2,8,9,10,12]),([2,3,6,8,10],[1,4,5,6,12])),
        10:(([1,2,3,6,10],[4,8,9,10,12]),([1,2,3,5,9],[4,5,6,8,12])),
        12:(([2,4,5,6,12],[1,8,9,10,12]),([1,3,5,8,9],[2,3,4,6,10]))}
    triples=(7,11,13,14)
    for i,f in faces.items():
        equations=list(f['equations'])
        # The analytic preceding min-cut argument makes all triple cells
        # empty. Their size, mass and incident edge weights therefore vanish.
        for j,v in enumerate(V):
            if any(c in triples for c in v[1:]):equations.append(unit(j))
        span=IntegerSpan(equations)
        for c,(lo,hi) in pairs.items():
            for cs in lo+hi:
                size_row=[15*nc(cell_cut(cs),v)-7*N(v) for v in V]
                req(span.contains(size_row),'link-bound cut size')
            # sum low cuts = 2N/3 + 4w; sum high cuts = 6N/5 - 4w.
            # Each individual cut has expansion bound 7N/15.
            # The two identities force respectively w>=N/15 and w<=N/15.
            low=[3*x-2*N(v) for x,v in zip(cutrow(lo),V)];low[VI[2,c,15]]-=12
            high=[5*x-6*N(v) for x,v in zip(cutrow(hi),V)];high[VI[2,c,15]]+=20
            req(span.contains(low) and span.contains(high),f'global link bound, leaf {i}')
            checks['universal_link_bound_identities']+=2
        for c in pairs:
            r=[15*int(v==(2,c,15))-N(v) for v in V];span.add(r)
        links=[]
        for c in MS:
            if c.bit_count()==2:
                links.extend([(p,c) for p in (1,2,4,8) if p&c])
                links.append((c,15))
        req(len(links)==18,'incidence links')
        for c,d in links:
            r=[15*int(v==(2,c,d))-N(v) for v in V]
            req(span.contains(r),f'universal link weight, leaf {i}')
            checks['universal_link_consequences']+=1
        req(span.contains([5*int(v==(1,15))-2*N(v) for v in V]),'universal full-cell mass')
        req(span.contains([15*int(v==(0,15))-N(v) for v in V]),'universal full-cell size')
        checks['universal_mass_consequences']+=1
    req(checks['universal_triple_identities']==16 and checks['universal_link_bound_identities']==24 and checks['universal_link_consequences']==72,'complete equality-face coverage')
    return checks


def main():
    here=Path(__file__).resolve().parent
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--source',type=Path,default=here.parent/'formal'/'CheegerFourSharpDirector.lean')
    ap.add_argument('--duals',type=Path,default=here/'cheeger-equality-duals-agent57.json')
    args=ap.parse_args()
    src=args.source.read_bytes();data=args.duals.read_bytes()
    req(blob(src)==SOURCE_BLOB,'Director source pin')
    req(blob(data)==DUALS_BLOB,'Agent57 dual pin')
    faces,counts=equality_faces(src.decode(),json.loads(data))
    counts.update(structure_checks(faces))
    print('PASS',json.dumps(counts,sort_keys=True))

if __name__=='__main__':main()
