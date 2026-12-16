#!/usr/bin/env python3
"""Independent exact checker for a dense-matching decision-tree certificate.

No numerical solver, external package, or executable certificate is used.
The witness question is |A|+|D|=n+1 with 0 in A intersection D and
|A|<=|D|.  Every occupied Cayley edge must belong to a matching.

The generator is adapted from Agent92's search.  This checker instead uses
literal adjacency incidence counts, sorted degree-cost lists, and a
maximum matching of conflicting slots. All arithmetic is Python integers.
"""
from __future__ import annotations
import argparse, collections, hashlib, json, math
from pathlib import Path

def bits(mask):
    while mask:
        bit=mask & -mask
        yield bit.bit_length()-1
        mask-=bit

class Checker:
    def __init__(self,n,labels,minrep=1,side_sizes=None,edges=None,path_caps=None):
        self.n=n; self.labels=tuple(labels); self.minrep=minrep
        self.sizes=tuple(side_sizes or [(n+1)//2,(n+1)//2]);self.edges=self.sizes[0] if edges is None else edges
        self.path_caps=tuple(path_caps or [3,3]);assert sum(self.sizes)==n+1 and self.edges<=min(self.sizes)
        assert 0 in labels and len(set(labels))==len(labels)
        assert all(0<=s<n for s in labels)
        self.all=(1<<(2*n))-1; self.side=(1<<n)-1; self.need=n+1
        self.neighbors=[[sum(1<<((x-s)%n) for s in labels) for x in range(n)],
                        [sum(1<<((x+s)%n) for s in labels) for x in range(n)]]
        self.clauses=[]
        for side in (0,1):
            for x in range(n):
                ys=list(bits(self.neighbors[side][x]))
                for i,y in enumerate(ys):
                    for z in ys[i+1:]:
                        self.clauses.append((1<<(side*n+x)) | (1<<((1-side)*n+y)) | (1<<((1-side)*n+z)))
        self.edge_lists=[[(1<<x)|(1<<(n+(x-s)%n)) for x in range(n)] for s in labels]
        self.count=collections.Counter();self.max_depth=0

    def propagate(self,ones,zeros):
        n=self.n;need=self.need;allvars=self.all;mask=self.side
        # All states are conditional on the independently certified spectral
        # envelope: specified side sizes and edge count, and specified complementary
        # two-edge-path caps on each side.
        while True:
            if ones&zeros:return None
            force1=force0=0
            # An occupied vertex may have at most one occupied neighbor.
            # Two occupied neighbors force their center unoccupied; an occupied
            # center with one mate forces every other neighbor unoccupied.
            occupied_sides=[ones&mask,(ones>>n)&mask]
            for t in (0,1):
                for x in range(n):
                    incident=self.neighbors[t][x]&occupied_sides[1-t]
                    count=incident.bit_count()
                    if count>=2:
                        force0|=1<<(t*n+x)
                    elif count==1 and ((occupied_sides[t]>>x)&1):
                        force0|=(self.neighbors[t][x]&~incident)<<((1-t)*n)
            O=[ones&mask,(ones>>n)&mask]
            Z=[zeros&mask,(zeros>>n)&mask]
            F=[mask&~(O[t]|Z[t]) for t in (0,1)]
            for t in (0,1):
                available=mask&~Z[t]
                if O[t].bit_count()>self.sizes[t] or available.bit_count()<self.sizes[t]:return None
                if O[t].bit_count()==self.sizes[t]:force0|=(mask&~O[t])<<(t*n)
                if available.bit_count()==self.sizes[t]:force1|=available<<(t*n)
            actual_edges=sum((self.neighbors[0][x]&O[1]).bit_count() for x in bits(O[0]))
            if actual_edges>self.edges:return None
            if actual_edges==self.edges:
                for t in (0,1):
                    for x in bits(O[t]):
                        force0|=(self.neighbors[t][x]&~O[1-t])<<((1-t)*n)
            for t in (0,1):
                available=mask&~Z[t]
                isolated=sum(not(self.neighbors[t][x]&~Z[1-t]&mask) for x in bits(O[t]))
                budget=self.sizes[t]-self.edges
                if isolated>budget:return None
                if isolated==budget:
                    for x in bits(available):
                        choices=self.neighbors[t][x]&~Z[1-t]&mask
                        if not choices and not((O[t]>>x)&1):
                            force0|=1<<(t*n+x)
                        elif choices and (O[t]>>x)&1 and choices.bit_count()==1:
                            force1|=choices<<((1-t)*n)
            # Count literal pairs of zero neighbors, centered at each zero.
            degrees=[[0]*n,[0]*n];paths=[0,0]
            for t in (0,1):
                for x in range(n):
                    degree=(self.neighbors[t][x]&Z[1-t]).bit_count()
                    degrees[t][x]=degree
                    if (Z[t]>>x)&1:paths[t]+=degree*(degree-1)//2
                if paths[t]>self.path_caps[t]:return None
            # A zero assignment adds its own centered paths and one new path
            # at each opposite zero neighbor for each existing zero neighbor.
            for t in (0,1):
                for x in bits(F[t]):
                    own=degrees[t][x]*(degrees[t][x]-1)//2
                    opposite=sum(degrees[1-t][y] for y in bits(self.neighbors[t][x]&Z[1-t]))
                    if paths[t]+own>self.path_caps[t] or paths[1-t]+opposite>self.path_caps[1-t]:
                        force1|=1<<(t*n+x)
            for edges in self.edge_lists:
                possible=[e for e in edges if not e&zeros]
                if len(possible)<self.minrep:return None
                if len(possible)==self.minrep:
                    for e in possible:force1|=e
            new1=ones|force1;new0=zeros|force0
            if new1&new0:return None
            if (new1,new0)==(ones,zeros):return ones,zeros
            ones,zeros=new1,new0

    def upper_bound(self,ones,zeros):
        n=self.n;need=self.need;mask=self.side
        O=[ones&mask,(ones>>n)&mask];Z=[zeros&mask,(zeros>>n)&mask]
        F=[mask&~(O[t]|Z[t]) for t in (0,1)]
        slots=[[],[]]
        for side in (0,1):
            used=0
            for y in bits(O[1-side]):
                group=self.neighbors[1-side][y]&F[side]
                if group:
                    # Two occupied opposite neighbors would already force zero.
                    assert not group&used
                    slots[side].append((group,True));used|=group
            slots[side].extend((1<<x,False) for x in bits(F[side]&~used))
        fixed=ones.bit_count();total=fixed+len(slots[0])+len(slots[1])
        if total<need:return total,'slots'
        # If a slot is chosen, one candidate is occupied. Active slots allow
        # zero occupied free neighbors; inactive slots allow at most one.
        costs=[[[],[]],[[],[]]]
        for side in (0,1):
            for group,active in slots[side]:
                degree=min((self.neighbors[side][x]&F[1-side]).bit_count() for x in bits(group))
                costs[side][0].append(degree)
                costs[side][1].append(max(0,degree-(not active)))
            for j in (0,1):
                v=sorted(costs[side][j]);p=[0]
                for x in v:p.append(p[-1]+x)
                costs[side][j]=p
        edgecount=sum((self.neighbors[0][x]&F[1]).bit_count() for x in bits(F[0]))
        remaining=need-fixed
        allocations=[]
        for a in range(max(0,remaining-len(slots[1])),min(len(slots[0]),remaining,self.sizes[0]-O[0].bit_count())+1):
            b=remaining-a
            if (costs[0][1][a]+costs[1][0][b]<=edgecount and
                costs[0][0][a]+costs[1][1][b]<=edgecount):
                allocations.append((a,b))
        if not allocations:return need-1,'degree'
        # Independent implementation: use maximum bipartite matching rather
        # than the generator's greedy slot pairing. Each matched pair of
        # completely conflicting slots loses at least one potential choice.
        adjacency=[]
        for left,la in slots[0]:
            common=mask
            for x in bits(left):common&=self.neighbors[0][x]
            adjacency.append([j for j,(right,ra) in enumerate(slots[1]) if (la or ra) and not(right&~common)])
        matching={}
        def augment(i,seen):
            for j in adjacency[i]:
                if j in seen:continue
                seen.add(j)
                if j not in matching or augment(matching[j],seen):
                    matching[j]=i;return True
            return False
        for i in range(len(slots[0])):augment(i,set())
        assert len(set(matching.values()))==len(matching)
        assert all(j in adjacency[i] for j,i in matching.items())
        return total-len(matching),'conflicts'

    def verify(self,path):
        lines=iter(Path(path).read_text().splitlines())
        def visit(ones,zeros,depth):
            self.max_depth=max(self.max_depth,depth)
            line=next(lines,None)
            if line is None:raise AssertionError('Incomplete tree')
            state=self.propagate(ones,zeros)
            if line=='P':
                assert state is None,('Unjustified propagation leaf',depth)
                self.count['propagation_leaves']+=1;return
            assert state is not None,('Redundant nonleaf',line,depth)
            ones,zeros=state
            if line=='B':
                ub,kind=self.upper_bound(ones,zeros)
                assert ub<self.need,('Unjustified bound leaf',ub,depth)
                self.count[kind+'_leaves']+=1;return
            typ,t,x=line.split();assert typ=='V';t=int(t);x=int(x)
            assert t in (0,1) and 0<=x<self.n
            bit=1<<(t*self.n+x)
            assert not bit&(ones|zeros),('Branch variable is not free',line)
            self.count['branches']+=1
            visit(ones|bit,zeros,depth+1)
            visit(ones,zeros|bit,depth+1)
        visit(1|(1<<self.n),0,0)
        assert next(lines,None) is None,'Trailing certificate data'
        self.count['nodes']=sum(self.count.values())
        assert self.count['nodes']==2*self.count['branches']+1
        return {'status':'PASS','n':self.n,'labels':list(self.labels),'need':self.need,'minrep':self.minrep,
                'side_sizes':list(self.sizes),'edges':self.edges,'path_caps':list(self.path_caps),
                'counts':dict(self.count),'max_depth':self.max_depth,
                'certificate_sha256':hashlib.sha256(Path(path).read_bytes()).hexdigest()}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('certificate');p.add_argument('--n',type=int,required=True)
    p.add_argument('--labels',type=int,nargs='+',required=True);p.add_argument('--x',type=int,required=True)
    p.add_argument('--m',type=int,required=True);p.add_argument('--paths',type=int,nargs=2,required=True);args=p.parse_args()
    c=Checker(args.n,args.labels,1,(args.x,args.n+1-args.x),args.m,args.paths)
    print(json.dumps(c.verify(args.certificate),sort_keys=True),flush=True)
