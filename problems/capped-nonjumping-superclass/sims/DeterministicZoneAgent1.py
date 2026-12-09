#!/usr/bin/env python3
"""Exact (deliberately high-degree polynomial) deterministic nested-zone sampling.

Input model: a reduced adjacent-swap reversal word on q labelled wires and
marked points (slab, gap), i.e. positions between crossings and wires.  This
also represents a diagonal-free ordered binary matrix by stable bit sorting.
All expectations are exact integer/rational computations.  No third-party
packages. Run with --test for finite exhaustive checks of geometric predicates,
conditional-expectation descent, and the final disjoint positive partition.
"""
from dataclasses import dataclass
from fractions import Fraction
from itertools import combinations, product
from math import comb
import random
import argparse


def subsets(items, max_size=None):
    items = tuple(items)
    if max_size is None:
        max_size = len(items)
    for k in range(min(len(items), max_size) + 1):
        yield from combinations(items, k)


class Wiring:
    def __init__(self, q, swaps):
        assert q >= 1
        self.q = q
        self.W = tuple(range(q))
        self.orders = [tuple(self.W)]
        self.pairs = [None]
        self.cross = {}
        order = list(self.W)
        for k, i in enumerate(swaps, 1):
            a, b = order[i:i+2]
            assert a < b, 'swap must reverse a new pair'
            assert (a,b) not in self.cross
            self.cross[a,b] = self.cross[b,a] = k
            self.pairs.append((a,b))
            order[i], order[i+1] = b, a
            self.orders.append(tuple(order))
        assert order == list(reversed(self.W))
        self.N = len(swaps)
        assert self.N == q*(q-1)//2
        self.ranks = [{w:i for i,w in enumerate(o)} for o in self.orders]

    @classmethod
    def from_matrix(cls, M):
        """Rows are point labels, columns are initially bottom-to-top wires.
        For two wires a<b, a 1/0 row must not precede a 0/1 row.
        The mark for a row is immediately after its stable zero/one sort.
        """
        assert M and M[0] and all(len(m)==len(M[0]) for m in M)
        q = len(M[0]); order = list(range(q)); swaps=[]; marks=[]
        for row in M:
            assert all(x in (0,1) for x in row)
            # Stable zero-one sorting by adjacent inversions.
            for i in range(1,q):
                j=i
                while j and row[order[j-1]] > row[order[j]]:
                    assert order[j-1] < order[j], 'forbidden ordered diagonal'
                    order[j-1],order[j]=order[j],order[j-1]; swaps.append(j-1);j-=1
            marks.append((len(swaps), row.count(0)))
        while any(a<b for a,b in zip(order,order[1:])):
            i=next(i for i in range(q-1) if order[i]<order[i+1])
            order[i],order[i+1]=order[i+1],order[i]; swaps.append(i)
        return cls(q,swaps), marks

    def below(self, mark):
        k,g = mark
        return frozenset(self.orders[k][:g])

    def face(self, mark, S):
        return self.below(mark) & S

    def crossed_faces(self, l, S):
        if l in S:
            return set()
        return {frozenset(w for w in S if ranks[w]<ranks[l])
                for ranks in self.ranks}

    def all_faces(self,S):
        return {self.face((k,g),S) for k in range(self.N+1) for g in range(self.q+1)}

    def zone_bounds(self,v,l):
        """Lower/upper crossing-time constraints for a parent face incident
        to vertex v and crossed by l; endpoints of v unconstrained.
        Requires l not an endpoint of v.
        """
        a,b = self.pairs[v]
        assert l not in (a,b)
        ranks = self.ranks[v-1]
        lower,upper=[],[]
        for w in self.W:
            if w in (a,b,l):continue
            # On l, must be above w iff v is above w.
            target = ranks[w] < ranks[a]
            initial = w < l
            (upper if target==initial else lower).append((self.cross[l,w],w))
        return sorted(lower),sorted(upper)

    def zone_vertex(self,v,l,S):
        if l in S:return False
        a,b=self.pairs[v]
        if l in (a,b):return True
        L,U=self.zone_bounds(v,l)
        lo=max([0]+[k for k,w in L if w in S]); hi=min([self.N+1]+[k for k,w in U if w in S])
        return lo < hi

    def zone_vertex_brute(self,v,l,S):
        if l in S:return False
        a,b=self.pairs[v]; others=S-{a,b}
        want=frozenset(w for w in others if self.ranks[v-1][w]<self.ranks[v-1][a])
        return any((face&others)==want for face in self.crossed_faces(l,S))

    def trap(self,mark,S):
        k,g=mark; order=self.orders[k]
        b=next((w for w in reversed(order[:g]) if w in S),None)
        t=next((w for w in order[g:] if w in S),None)
        es={self.cross[u,w] for u in (b,t) if u is not None for w in S if w!=u}
        left=max([0]+[e for e in es if e<=k]);right=min([self.N+1]+[e for e in es if e>k])
        return (b,t,left,right)

    def definers(self,tau):
        b,t,left,right=tau
        D={w for w in (b,t) if w is not None}
        for e in (left,right):
            if 1<=e<=self.N:D.update(self.pairs[e])
        assert len(D)<=4
        return frozenset(D)

    def conflicts(self,tau):
        b,t,L,U=tau; out=set()
        for w in self.W:
            if w in (b,t):continue
            lo,hi=L,U
            # w above b and w below t; each agreement is a half-line.
            for z,above in ((b,True),(t,False)):
                if z is None:continue
                e=self.cross[w,z]
                if (w>z)==above: hi=min(hi,e)
                else: lo=max(lo,e)
            if lo<hi:out.add(w)
        return frozenset(out)

    def trap_candidates(self,mark):
        for ds in subsets(self.W,4):
            D=frozenset(ds);tau=self.trap(mark,D)
            if self.definers(tau)==D:
                K=self.conflicts(tau)
                assert not D&K
                yield D,K,tau


def schedule(r):
    """Means as exact Fractions, forward order; final mean r."""
    if r<64:return [Fraction(r)]
    # Stop at first 2^(2 a_k)>=r, avoiding any floating point.
    a=3; k=1; means=[Fraction(r)]
    while True:
        means.append(Fraction(r,2**a))
        if 2**(2*a)>=r:break
        a=2*a-k;k+=1
    assert means[-1]>=1
    return list(reversed(means))


def fixed_depth_schedule(r,d):
    """Floor exact algebraic means using integer comparison (fixed d)."""
    assert d>=1
    den=2**d-1
    out=[]
    for i in range(1,d+1):
        num=2**d-2**(d-i); target=r**num
        lo,hi=1,r+1
        while hi-lo>1:
            m=(lo+hi)//2
            if m**den<=target:lo=m
            else:hi=m
        out.append(Fraction(lo))
    return out


@dataclass(frozen=True)
class Event:
    weight:int
    masks:tuple


class Objective:
    def __init__(self,wiring,marks,r,means=None):
        self.A=wiring; self.marks=tuple(marks); self.p=len(marks); self.q=wiring.q;self.r=r
        assert self.p>0 and 1<=r<=self.q
        self.means=list(schedule(r) if means is None else means)
        assert self.means[-1]==r and all(0<a<=b for a,b in zip(self.means,self.means[1:]))
        self.h=len(self.means)
        self.all_mask=(1<<(self.h+1))-1
        self.in_masks=[0]+[(1<<(k+1))-2 for k in range(1,self.h+1)]
        pi=[(a-b)/r for a,b in zip(self.means,[Fraction(0)]+self.means[:-1])]
        from math import lcm
        self.den=lcm(*(x.denominator for x in pi))
        self.weights=[self.den]+[int(x*self.den) for x in pi]
        assert sum(self.weights[1:])==self.den
        self.events=[];self._generate_events()
        # Merge identical constraint vectors (optional, preserves exact value).
        counts={}
        for e in self.events:counts[e.masks]=counts.get(e.masks,0)+e.weight
        self.events=[Event(w,m) for m,w in counts.items() if w]
        self.mask_pos_weight=[sum(self.weights[c] for c in range(1,self.h+1) if mask>>c&1)
                              for mask in range(self.all_mask+1)] if self.h<=12 else None

    def emit(self,weight,conditions):
        if not weight:return
        masks=[self.all_mask]*self.q
        for w,mask in conditions:masks[w]&=mask
        if all(masks):self.events.append(Event(weight,tuple(masks)))

    def _generate_events(self):
        # Objective is p*W + r^2*K.  W is the nested wire-cost majorant.
        A,p,q,r=self.A,self.p,self.q,self.r
        self.emit(p*q,[])
        for w in A.W:self.emit(p*q,[(w,self.in_masks[1])])
        for a,b in combinations(A.W,2):self.emit(p*q,[(a,self.in_masks[1]),(b,self.in_masks[1])])
        for parent in range(1,self.h):
            child=parent+1; ins=self.in_masks[parent]; out=self.all_mask^ins; int_=self.in_masks[child]
            self.emit(4*p*q,[])
            for v,(a,b) in enumerate(A.pairs[1:],1):
                base=[(a,int_),(b,int_)]
                self.emit(8*p,base) # l=a or b, deliberately overcount
                for l in A.W:
                    if l in (a,b):continue
                    L,U=A.zone_bounds(v,l)
                    for e,z in [(0,None)]+L:
                        c=base+[(l,out)]
                        if z is not None:c.append((z,ins))
                        c.extend((w,out) for k,w in L if k>e)
                        c.extend((w,out) for k,w in U if k<=e)
                        self.emit(4*p,c)
        ins=self.in_masks[self.h]
        for mark in self.marks:
            for D,K,_ in A.trap_candidates(mark):
                self.emit(r*r*len(K),[(w,ins) for w in D]+[(w,1) for w in K])

    def pos_weight(self,mask):
        if self.mask_pos_weight is not None:return self.mask_pos_weight[mask]
        return sum(self.weights[c] for c in range(1,self.h+1) if mask>>c&1)

    def event_numerator(self,event,prefix,remaining):
        if any(not (event.masks[w]>>c&1) for w,c in enumerate(prefix)):return 0
        dp=[1]+[0]*remaining
        for w in range(len(prefix),self.q):
            mask=event.masks[w]; a=self.den if mask&1 else 0;b=self.pos_weight(mask)
            dp=[a*dp[i]+(b*dp[i-1] if i else 0) for i in range(remaining+1)]
        return dp[remaining]

    def expectation(self,prefix=()):
        m=self.q-len(prefix);remaining=self.r-sum(c!=0 for c in prefix)
        assert 0<=remaining<=m and all(self.weights[c]>0 for c in prefix)
        num=sum(e.weight*self.event_numerator(e,prefix,remaining) for e in self.events)
        return Fraction(num,comb(m,remaining)*self.den**m)

    def solve(self):
        prefix=(); value=self.expectation();initial=value
        while len(prefix)<self.q:
            m=self.q-len(prefix)-1;R=self.r-sum(c!=0 for c in prefix)
            opts=[]
            for c,w in enumerate(self.weights):
                if w and 0<=R-(c!=0)<=m:
                    opts.append((self.expectation(prefix+(c,)),c))
            value_next,c=min(opts)
            assert value_next<=value
            value=value_next;prefix+=(c,)
        assert value==self.literal(prefix)
        return prefix,initial,value

    def samples(self,assignment):
        return [frozenset(w for w,c in enumerate(assignment) if 1<=c<=i) for i in range(1,self.h+1)]

    def literal(self,assignment):
        A=self.A;Ss=self.samples(assignment);t=len(Ss[0]);p,q,r=self.p,self.q,self.r
        W=q*(1+t+comb(t,2))
        for S,T in zip(Ss,Ss[1:]):
            W+=4*q
            for v,(a,b) in enumerate(A.pairs[1:],1):
                if a in T and b in T:
                    W+=4*(2+sum(A.zone_vertex(v,l,S) for l in A.W if l not in (a,b)))
        K=sum(len(A.conflicts(A.trap(m,Ss[-1]))) for m in self.marks)
        return p*W+r*r*K

    def partition(self,assignment):
        """Return resolved bicliques and disjoint residual blocks (point/wire labels)."""
        A=self.A; Ss=[frozenset()]+self.samples(assignment)
        out=[]; residual=[]
        def group(key):
            groups={}
            for i,m in enumerate(self.marks):groups.setdefault(key(m),[]).append(i)
            return groups
        for S,T in zip(Ss,Ss[1:]):
            crossS=[A.crossed_faces(l,S) for l in A.W];crossT=[A.crossed_faces(l,T) for l in A.W]
            for F,P in group(lambda m:A.face(m,T)).items():
                above=set(A.W)-A.below(self.marks[P[0]])
                Q=[l for l in above if F&S in crossS[l] and F not in crossT[l]]
                if Q:out.append((tuple(P),tuple(Q)))
        R=Ss[-1];crossR=[A.crossed_faces(l,R) for l in A.W]
        a=(self.p+self.r**2-1)//self.r**2;b=(self.q+self.r-1)//self.r
        for tau,P in group(lambda m:A.trap(m,R)).items():
            K=A.conflicts(tau); F=A.face(self.marks[P[0]],R)
            above=set(A.W)-A.below(self.marks[P[0]])
            Q=[l for l in above-K if F in crossR[l]]
            if Q:out.append((tuple(P),tuple(Q)))
            K=sorted(K)
            for i in range(0,len(P),a):
                for j in range(0,len(K),b):residual.append((tuple(P[i:i+a]),tuple(K[j:j+b])))
        return out,residual


def random_wiring(q,rng):
    order=list(range(q));swaps=[]
    while True:
        possible=[i for i in range(q-1) if order[i]<order[i+1]]
        if not possible:break
        i=rng.choice(possible);order[i],order[i+1]=order[i+1],order[i];swaps.append(i)
    return Wiring(q,swaps)


def verify_geometry(A):
    """Exhaustive all subsets, marks and vertices in one small arrangement."""
    W=A.W; allsub=[frozenset(s) for s in subsets(W)];checks=0
    for k in range(A.N+1):
        for g in range(A.q+1):
            m=k,g;cands=list(A.trap_candidates(m))
            for S in allsub:
                tau=A.trap(m,S);D=A.definers(tau);K=A.conflicts(tau)
                hits=[(d,c,t) for d,c,t in cands if d<=S and not c&S]
                assert hits==[(D,K,tau)],(m,S,hits,tau)
                # Explicit interval crossing test independent of halfline routine.
                b,t,L,U=tau
                brute={w for w in W if w not in (b,t) and any(
                    (b is None or A.ranks[j][b]<A.ranks[j][w]) and
                    (t is None or A.ranks[j][w]<A.ranks[j][t]) for j in range(L,U))}
                assert K==brute
                checks+=1
    for S in allsub:
        for v in range(1,A.N+1):
            for l in W:
                assert A.zone_vertex(v,l,S)==A.zone_vertex_brute(v,l,S)
                checks+=1
        for T in allsub:
            if not S<=T:continue
            for l in W:
                crossed=A.crossed_faces(l,S)
                count=sum(F&S in crossed for F in A.all_faces(T))
                V=sum(a in T and b in T and A.zone_vertex(v,l,S) for v,(a,b) in enumerate(A.pairs[1:],1))
                assert count<=4*(1+V)
                checks+=1
    return checks


def verify_partition(O,assignment):
    out,res=O.partition(assignment); seen=set();positive=set()
    for P,Q in out:
        for i,l in product(P,Q):
            assert (i,l) not in seen and l not in O.A.below(O.marks[i]);seen.add((i,l));positive.add((i,l))
    for P,Q in res:
        assert len(P)<=(O.p+O.r**2-1)//O.r**2 and len(Q)<=(O.q+O.r-1)//O.r
        for i,l in product(P,Q):
            assert (i,l) not in seen;seen.add((i,l))
            if l not in O.A.below(O.marks[i]):positive.add((i,l))
    expected={(i,l) for i,m in enumerate(O.marks) for l in O.A.W if l not in O.A.below(m)}
    assert positive==expected
    if O.r==O.q:assert not res
    return len(out),len(res)


def test():
    rng=random.Random(1065);checks=0
    for q in range(1,7):
        for _ in range(3):checks+=verify_geometry(random_wiring(q,rng))
    obj_checks=0
    for q in range(1,7):
        for r in range(1,q+1):
            A=random_wiring(q,rng);marks=[(rng.randrange(A.N+1),rng.randrange(q+1)) for _ in range(5)]
            # Exercise multi-level cases even at small q. Repeated means allowed.
            means=[Fraction(r,4),Fraction(r,2),Fraction(r)]
            O=Objective(A,marks,r,means)
            brute_num=brute_den=0
            for ass in product(range(O.h+1),repeat=q):
                if sum(c!=0 for c in ass)!=r:continue
                w=1
                for c in ass:w*=O.weights[c]
                if not w:continue
                val=O.literal(ass)
                assert O.expectation(ass)==val
                brute_num+=w*val;brute_den+=w;obj_checks+=1
                verify_partition(O,ass)
            assert O.expectation()==Fraction(brute_num,brute_den)
            ass,before,after=O.solve();assert after<=before;verify_partition(O,ass)
    # Test the matrix bridge and fixed-depth rounding.
    M=[[0,1,1],[1,1,0],[1,0,0],[0,0,0],[1,1,1]]
    A,marks=Wiring.from_matrix(M)
    assert [[int(w not in A.below(m)) for w in A.W] for m in marks]==M
    for r in range(1,201):
        for d in range(1,5):
            t=fixed_depth_schedule(r,d);assert t[-1]==r and all(1<=a<=b for a,b in zip(t,t[1:]))
    print(f'PASS geometry checks={checks}; exact assignments/partitions={obj_checks}; matrix and schedules checked')


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--test',action='store_true');args=ap.parse_args()
    if args.test:test()
    else:
        M=[[0,1,1],[1,1,0],[1,0,0],[0,0,0],[1,1,1]]
        A,marks=Wiring.from_matrix(M);O=Objective(A,marks,2,[Fraction(1),Fraction(2)])
        ass,before,after=O.solve();print('sample assignment',ass,'expectation',before,'chosen objective',after)
        print('resolved, residual',O.partition(ass))
