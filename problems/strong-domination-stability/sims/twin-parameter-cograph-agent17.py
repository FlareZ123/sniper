#!/usr/bin/env python3
"""Reconstructed exact checker and explicit ILP generator for Agent 17.
No external packages. Count enumeration is verification, not an FPT solver.
"""
import argparse
import itertools as it
import json
import random
from dataclasses import dataclass

def submasks(mask):
    s=mask
    while True:
        yield s
        if not s: return
        s=(s-1)&mask

@dataclass(frozen=True)
class TwinModel:
    sizes: tuple
    cliques: tuple
    adjacency: tuple

    def degrees(self,x):
        return tuple(self.cliques[i]*(x[i]-1)+sum(x[j] for j in range(len(x))
                     if self.adjacency[i]>>j&1) for i in range(len(x)))

    def forms(self,active,cover):
        out=[]
        for support in submasks(active):
            if any(not(cover[i]&support) for i in range(len(self.sizes))
                   if (active&~support)>>i&1): continue
            forced=[i for i in range(len(self.sizes)) if support>>i&1
                    and not self.cliques[i] and not(cover[i]&support)]
            out.append((support.bit_count()-len(forced),
                        tuple(int(i in forced) for i in range(len(self.sizes)))))
        return out

    def gamma(self,x=None):
        x=self.sizes if x is None else tuple(x)
        active=sum(1<<i for i,n in enumerate(x) if n)
        d=self.degrees(x)
        cover=[sum(1<<j for j in range(len(x)) if active>>j&1
                   and self.adjacency[i]>>j&1 and d[j]>=d[i]) for i in range(len(x))]
        return min(c+sum(a*v for a,v in zip(row,x))
                   for c,row in self.forms(active,cover))

    def cell(self,active,signs):
        k=len(self.sizes)
        pairs=[(i,j) for i in range(k) for j in range(i+1,k)
               if active>>i&1 and active>>j&1 and self.adjacency[i]>>j&1]
        assert len(signs)==len(pairs)
        degree_rows=[[self.cliques[i] if i==j else int(self.adjacency[i]>>j&1)
                      for j in range(k)] for i in range(k)]
        rows=[];cover=[0]*k
        for (i,j),sign in zip(pairs,signs):
            a=[u-v for u,v in zip(degree_rows[i],degree_rows[j])]
            shift=self.cliques[i]-self.cliques[j]
            if sign==-1:
                lo,hi=None,shift-1;cover[i]|=1<<j
            elif sign==1:
                lo,hi=shift+1,None;cover[j]|=1<<i
            else:
                assert sign==0
                lo=hi=shift;cover[i]|=1<<j;cover[j]|=1<<i
            rows.append({'coefficients':a,'lower':lo,'upper':hi})
        return {'active':active,'pairs':pairs,'signs':list(signs),
                'variables':[{'name':f'x{i}','integer':True,
                 'lower':int(bool(active>>i&1)),
                 'upper':self.sizes[i] if active>>i&1 else 0} for i in range(k)],
                'constraints':rows,'forms':self.forms(active,cover)}

    def cell_at(self,x):
        k=len(x);active=sum(1<<i for i,n in enumerate(x) if n);d=self.degrees(x)
        signs=[(d[i]>d[j])-(d[i]<d[j]) for i in range(k) for j in range(i+1,k)
               if active>>i&1 and active>>j&1 and self.adjacency[i]>>j&1]
        return self.cell(active,signs)

    def branches(self,cell,branch,target=None,costs=None):
        assert branch in ('decrease','increase','target')
        k=len(self.sizes);g=self.gamma()
        variables=[dict(v) for v in cell['variables']]
        rows=[dict(coefficients=list(r['coefficients']),lower=r['lower'],upper=r['upper'])
              for r in cell['constraints']]
        objective=[1]*k
        if costs is not None:
            assert len(costs)==k
            for row in rows: row['coefficients'] += [0]*k
            for i,cs in enumerate(costs):
                assert len(cs)==self.sizes[i] and all(isinstance(c,int) and c>=0 for c in cs)
                ordered=sorted(cs,reverse=True);prefix=0
                variables.append({'name':f'z{i}','integer':True,'lower':0,'upper':sum(ordered)})
                for t,slope in enumerate(ordered):
                    row=[0]*(2*k);row[i]=-slope;row[k+i]=1
                    rows.append({'coefficients':row,'lower':None,'upper':prefix-slope*t})
                    prefix+=slope
            objective=[0]*k+[1]*k
        dim=len(variables)
        def inequality(form,lo=None,hi=None):
            c,row=form
            return {'coefficients':list(row)+[0]*(dim-k),
                    'lower':None if lo is None else lo-c,
                    'upper':None if hi is None else hi-c}
        if branch=='decrease':
            additions=[[inequality(f,hi=g-1)] for f in cell['forms']]
        elif branch=='increase':
            additions=[[inequality(f,lo=g+1) for f in cell['forms']]]
        else:
            assert target is not None and target>=0
            base=[inequality(f,lo=target) for f in cell['forms']]
            additions=[base+[inequality(f,hi=target)] for f in cell['forms']]
        for extra in additions:
            yield {'branch':branch,'baseline_gamma':g,'target':target,
                   'active_types':cell['active'],'degree_pairs':cell['pairs'],
                   'degree_signs':cell['signs'],'variables':variables,
                   'constraints':rows+extra,
                   'objective':{'sense':'maximize','coefficients':objective}}

    def integer_programs(self,branch,target=None,costs=None):
        k=len(self.sizes)
        for active in range(1<<k):
            count=sum(1 for i in range(k) for j in range(i+1,k)
                      if active>>i&1 and active>>j&1 and self.adjacency[i]>>j&1)
            for signs in it.product((-1,0,1),repeat=count):
                yield from self.branches(self.cell(active,signs),branch,target,costs)

def satisfies(system,x):
    if len(x)!=len(system['variables']):return False
    if any(v<a['lower'] or v>a['upper'] for a,v in zip(system['variables'],x)):return False
    for row in system['constraints']:
        v=sum(a*b for a,b in zip(row['coefficients'],x))
        if row['lower'] is not None and v<row['lower']:return False
        if row['upper'] is not None and v>row['upper']:return False
    return True

def labeled_graph(n,bits):
    a=[0]*n
    for k,(i,j) in enumerate(it.combinations(range(n),2)):
        if bits>>k&1:a[i]|=1<<j;a[j]|=1<<i
    return tuple(a)

def twin_partition(a):
    groups=[]
    for v in range(len(a)):
        for group in groups:
            u=group[0]
            if a[u]&~(1<<v)==a[v]&~(1<<u):group.append(v);break
        else:groups.append([v])
    flags=tuple(int(len(g)>1 and a[g[0]]>>g[1]&1) for g in groups)
    adj=tuple(sum(1<<j for j,h in enumerate(groups)
              if i!=j and a[g[0]]>>h[0]&1) for i,g in enumerate(groups))
    return TwinModel(tuple(map(len,groups)),flags,adj),groups

def brute_gamma(a,retained=None):
    """Independent exact set-cover search from recomputed vertex degrees."""
    n=len(a);retained=(1<<n)-1 if retained is None else retained
    if not retained:return 0
    vs=[i for i in range(n) if retained>>i&1]
    deg={i:(a[i]&retained).bit_count() for i in vs}
    covers=set((1<<i)|sum(1<<j for j in vs if a[i]>>j&1 and deg[i]>=deg[j]) for i in vs)
    # Equal-cost covering columns contained in others can be removed exactly.
    covers=tuple(c for c in covers if not any(c!=d and c&d==c for d in covers))
    for size in range(1,len(covers)+1):
        for chosen in it.combinations(covers,size):
            union=0
            for c in chosen:union|=c
            if union==retained:return size
    raise AssertionError('The full vertex set is always feasible')

def deletion_vectors(bounds,budget):
    def go(i,left,values):
        if i==len(bounds):yield tuple(values);return
        for d in range(min(bounds[i],left)+1):
            yield from go(i+1,left-d,values+[d])
    yield from go(0,budget,[])

def family_model(a,b):
    r=len(a)
    return TwinModel(tuple(a)+(b,),(1,)*r+(0,),(1<<r,)*r+((1<<r)-1,))

def family_formula(a,b):
    a=sorted(a,reverse=True);r=len(a);A=sum(a)
    if not a:return b,1 if b else None
    if b==0:return r,min(a)
    if r==1:return 1,a[0]+1 if b==1 else a[0]
    delta=A-a[0]
    if b<=delta:return b,1
    if b==delta+1:return 2,2 if delta==2 else 1
    T=A-b+1;g=min(r,1+sum(x>T for x in a))
    if g==2:
        terms=[delta]
        if delta>=3:terms.append(b-delta)
        if r>=3:terms.append(T-a[1]+1)
    else:
        terms=[a[g-2]-T,sum(a[g-1:])]
        if g<r:terms.append(T-a[g-1]+1)
    return g,min(terms)

def complement(a):
    full=(1<<len(a))-1
    return tuple(full^(1<<i)^a[i] for i in range(len(a)))

def core_mask(a,u):
    keep=(1<<len(a))-1
    while True:
        remove=sum(1<<i for i in range(len(a)) if keep>>i&1 and (a[i]&keep).bit_count()<u)
        if not remove:return keep
        keep &= ~remove

def core_join_formula(sizes,H):
    a=sorted(sizes,reverse=True);A=sum(a);r=len(a);m=len(H)
    assert m
    R=complement(H);t=min(v.bit_count() for v in R)
    delta=[A-x for x in a];k=sum(d<t for d in delta);assert k>=2
    g=min(r,k+1);q=g-1;D=t-delta[q-1];L=sum(a[q:])
    if g==r:return g,min(D,L),{'D':D,'L':L}
    h=delta[q]+1;U=h-t
    costs=[s+m-core_mask(R,h-s).bit_count() for s in range(U+1)]
    C=min(costs)
    return g,min(D,L,C),{'D':D,'L':L,'h':h,'U':U,'C':C,'core_costs':costs}

def join_cliques(sizes,H):
    A=sum(sizes);m=len(H);F=[0]*A;start=0
    for size in sizes:
        mask=((1<<size)-1)<<start
        for i in range(start,start+size):F[i]=mask^(1<<i)
        start+=size
    Hmask=((1<<m)-1)<<A;Fmask=(1<<A)-1
    return tuple(x|Hmask for x in F)+tuple((x<<A)|Fmask for x in H)

def selftest():
    report={'labeled_graphs':0,'induced_checks':0,'weighted_spectra':0,
            'full_family_profiles':0,'full_family_deletion_vectors':0,
            'ilp_assignment_checks':0,'core_join_graph_checks':0}
    for n in range(6):
        for bits in range(1<<(n*(n-1)//2)):
            a=labeled_graph(n,bits);model,groups=twin_partition(a)
            weights=[((v+1)*(v+3)+bits)%11 for v in range(n)]
            exact={};weighted={}
            for keep in range(1<<n):
                x=tuple(sum(keep>>v&1 for v in group) for group in groups)
                g=brute_gamma(a,keep);assert model.gamma(x)==g
                exact[g]=max(exact.get(g,0),keep.bit_count())
                value=sum(weights[v] for v in range(n) if keep>>v&1)
                weighted[g]=max(weighted.get(g,0),value)
                report['induced_checks']+=1
            compressed={};cw={}
            prefixes=[]
            for group in groups:
                ordered=sorted((weights[v] for v in group),reverse=True);p=[0]
                for c in ordered:p.append(p[-1]+c)
                for x in range(len(group)+1):
                    assert min(p[t]+ordered[t]*(x-t) for t in range(len(group)))==p[x]
                prefixes.append(p)
            for x in it.product(*(range(s+1) for s in model.sizes)):
                g=model.gamma(x);compressed[g]=max(compressed.get(g,0),sum(x))
                value=sum(p[v] for p,v in zip(prefixes,x));cw[g]=max(cw.get(g,0),value)
            assert exact==compressed and weighted==cw
            report['labeled_graphs']+=1;report['weighted_spectra']+=1
    rng=random.Random(1720261130)
    for _ in range(80):
        k=rng.randrange(1,5);sizes=tuple(rng.randrange(1,4) for _ in range(k))
        flags=tuple(rng.randrange(2) for _ in range(k))
        model=TwinModel(sizes,flags,labeled_graph(k,rng.randrange(1<<(k*(k-1)//2))))
        costs=tuple(tuple(rng.randrange(8) for _ in range(n)) for n in sizes)
        baseline=model.gamma()
        for x in it.product(*(range(s+1) for s in sizes)):
            cell=model.cell_at(x);g=model.gamma(x)
            benefit=tuple(sum(sorted(cs,reverse=True)[:v]) for cs,v in zip(costs,x))
            for branch,target,expected in [('decrease',None,g<baseline),('increase',None,g>baseline),
                                           ('target',g,True),('target',g+1,False)]:
                assert any(satisfies(z,x) for z in model.branches(cell,branch,target))==expected
                assert any(satisfies(z,x+benefit) for z in model.branches(cell,branch,target,costs))==expected
                report['ilp_assignment_checks']+=2
    for r in range(1,6):
        for a in it.combinations_with_replacement(range(1,6),r):
            for b in range(sum(a)+5):
                model=family_model(a,b);g,st=family_formula(a,b)
                assert model.gamma()==g;found=False
                for d in deletion_vectors(model.sizes,st):
                    x=tuple(v-w for v,w in zip(model.sizes,d));actual=model.gamma(x)
                    if sum(d)<st:assert actual==g,(a,b,d,g,actual)
                    elif actual!=g:found=True
                    report['full_family_deletion_vectors']+=1
                assert found,(a,b,g,st)
                report['full_family_profiles']+=1
    examples=[]
    for M in (6,7):
        # H=K_(1,M-3) plus M+6 isolated vertices.
        H=[0]*(2*M+4)
        for v in range(1,M-2):H[0]|=1<<v;H[v]|=1
        sizes=(M,M,1,1,1);A=sum(sizes);G=join_cliques(sizes,H)
        g,st,data=core_join_formula(sizes,H);assert(g,st)==(3,2)
        full=(1<<len(G))-1
        assert brute_gamma(G)==3;report['core_join_graph_checks']+=1
        for v in range(len(G)):
            assert brute_gamma(G,full^(1<<v))==3
            report['core_join_graph_checks']+=1
        assert brute_gamma(G,full^(1<<0)^(1<<A))==5
        report['core_join_graph_checks']+=1
        if M==6:
            for side in (range(A),range(A,len(G))):
                for u,v in it.combinations(side,2):
                    assert brute_gamma(G,full^(1<<u)^(1<<v))==3
                    report['core_join_graph_checks']+=1
        examples.append({'M':M,'order':len(G),'gamma':g,'stability':st,**data})
    report['mixed_deletion_examples']=examples
    report['status']='all fresh exact checks passed'
    report['scope']='Reconstructed source; exact finite checks, not a proof or FPT solver implementation.'
    return report

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--emit-ilps',choices=('decrease','increase','target'))
    parser.add_argument('--model-json')
    parser.add_argument('--target',type=int)
    args=parser.parse_args()
    if args.emit_ilps:
        if args.model_json:
            with open(args.model_json) as stream:data=json.load(stream)
        else:data={'sizes':[2,2],'cliques':[0,0],'adjacency':[2,1]}
        model=TwinModel(tuple(data['sizes']),tuple(data['cliques']),tuple(data['adjacency']))
        for system in model.integer_programs(args.emit_ilps,args.target,data.get('costs_by_type')):
            print(json.dumps(system,sort_keys=True))
    else:
        print(json.dumps(selftest(),indent=2,sort_keys=True))

