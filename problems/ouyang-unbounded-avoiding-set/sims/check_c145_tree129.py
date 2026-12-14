#!/usr/bin/env python3
"""Independent exact checker for a dense-matching decision-tree certificate.

No numerical solver, external package, or executable certificate is used.
The witness question is |A|+|D|=146 with 0 in A intersection D and
|A|<=|D|.  Every occupied Cayley edge must belong to a matching.

The generator is adapted from Agent92's search.  This checker instead uses
literal forbidden-three-vertex clauses, sorted degree-cost lists, and a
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
    def __init__(self,n,labels,minrep=1):
        self.n=n; self.labels=tuple(labels); self.minrep=minrep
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
        # envelope: 73 occupied vertices on each side, all of them matched,
        # and at most three complement two-edge paths centered on either side.
        clauses=[c for c in self.clauses if not c&zeros]
        while True:
            if ones&zeros:return None
            force1=force0=0
            for clause in clauses:
                if clause&zeros:continue
                occupied=(clause&ones).bit_count()
                if occupied==3:return None
                if occupied==2:force0|=clause&~ones
            O=[ones&mask,(ones>>n)&mask]
            Z=[zeros&mask,(zeros>>n)&mask]
            F=[mask&~(O[t]|Z[t]) for t in (0,1)]
            for t in (0,1):
                available=mask&~Z[t]
                if O[t].bit_count()>73 or available.bit_count()<73:return None
                if O[t].bit_count()==73:force0|=(mask&~O[t])<<(t*n)
                if available.bit_count()==73:force1|=available<<(t*n)
                for x in bits(available):
                    choices=self.neighbors[t][x]&~Z[1-t]&mask
                    if not choices:
                        if (O[t]>>x)&1:return None
                        force0|=1<<(t*n+x)
                    elif (O[t]>>x)&1 and choices.bit_count()==1:
                        force1|=choices<<((1-t)*n)
            # Count literal pairs of zero neighbors, centered at each zero.
            degrees=[[0]*n,[0]*n];paths=[0,0]
            for t in (0,1):
                for x in range(n):
                    degree=(self.neighbors[t][x]&Z[1-t]).bit_count()
                    degrees[t][x]=degree
                    if (Z[t]>>x)&1:paths[t]+=degree*(degree-1)//2
                if paths[t]>3:return None
            # A zero assignment adds its own centered paths and one new path
            # at each opposite zero neighbor for each existing zero neighbor.
            for t in (0,1):
                for x in bits(F[t]):
                    own=degrees[t][x]*(degrees[t][x]-1)//2
                    opposite=sum(degrees[1-t][y] for y in bits(self.neighbors[t][x]&Z[1-t]))
                    if paths[t]+own>3 or paths[1-t]+opposite>3:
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
        for a in range(max(0,remaining-len(slots[1])),min(len(slots[0]),remaining,need//2-O[0].bit_count())+1):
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
                'counts':dict(self.count),'max_depth':self.max_depth,
                'certificate_sha256':hashlib.sha256(Path(path).read_bytes()).hexdigest()}

def check_affine_manifest(path):
    data=json.loads(Path(path).read_text());n=data['order']
    assert n==145 and data['reference']==[0,1,3,9,35,101]
    assert len(data['rows'])==14
    seen=set()
    for row in data['rows']:
        S=row['labels'];u=row['unit'];t=row['translation']
        assert len(S)==len(set(S))==6 and all(0<=x<n for x in S)
        assert tuple(S) not in seen;seen.add(tuple(S))
        assert (2*S[0]+2*S[1]+S[2]-2*S[3]-2*S[4]-S[5])%n==0
        assert math.gcd(u,n)==1
        assert sorted((u*x+t)%n for x in S)==data['reference']
    return {'status':'PASS','order':n,'normalized_assignments':len(seen),'target_orbits':1,
            'manifest_sha256':hashlib.sha256(Path(path).read_bytes()).hexdigest()}

def check_moment_arithmetic():
    from fractions import Fraction
    n=145;cap=Fraction(411,100)**2
    window=[]
    for a in range(1,74):
        d=146-a
        if d>145:continue
        for m in range(a+1):
            positive=6*a*d-145*m
            assert positive>0
            if 10000*positive*positive < 168921*a*d*(145-a)*(145-d):
                window.append((a,d,m))
    assert window==[(72,74,72),(73,73,72),(73,73,73)]
    report=[]
    for x,y,m in [(72,74,72),(73,73,72),(73,73,73)]:
        q,r=divmod(6*y-m,n-x)
        lower=m+(n-x-r)*q*q+r*(q+1)**2
        upper=Fraction(36*y*y,n)+cap*Fraction(y*(n-y),n)
        if m==72:assert lower>upper
        else:
            assert (x,y,m)==(73,73,73)
            assert lower==1928 and upper<1936
            # Complement has 67 edges, hence total squares=1928+2P3.
            assert m-6*(x+y-n)==67
            assert m+36*(n-x)-12*67+67==1928
        report.append({'sizes_and_edges':[x,y,m],'minimum_squares':lower,
                       'strict_upper_numerator':upper.numerator,
                       'strict_upper_denominator':upper.denominator})
    return {'status':'PASS','spectral_cap':'411/100','moment_rows':report,
            'surviving_sizes_and_edges':[73,73,73],'complement_path_cap_each_side':3}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('certificate',nargs='?',default=str(Path(__file__).with_name('c145_tree129.txt')))
    p.add_argument('--orbit',default=str(Path(__file__).with_name('c145_affine_orbit129.json')));args=p.parse_args()
    print(json.dumps(check_moment_arithmetic(),sort_keys=True),flush=True)
    print(json.dumps(Checker(145,[0,1,3,9,35,101],1).verify(args.certificate),sort_keys=True),flush=True)
    print(json.dumps(check_affine_manifest(args.orbit),sort_keys=True),flush=True)
