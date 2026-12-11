#!/usr/bin/env python3
"""Exact fixed-monoid signed-box omega DP (standard library only).

Input generators are atoms of a reduced cancellative monoid in coordinates
Z^r x product Z/d, and grade is any positive integer linear form on atoms.
A generated target is specified by signed atom coefficients for the independent
oracle; the signed-box algorithm itself accepts group-coordinate targets.
The regression oracle uses bounded *unsigned* support-factorization tables.
"""
from collections import defaultdict, deque
from fractions import Fraction
from itertools import combinations, product
from math import gcd, lcm


def null_ray(columns, r):
    """Positive primitive integral vector of a one-dimensional nullspace."""
    s = len(columns)
    a = [[Fraction(col[i]) for col in columns] for i in range(r)]
    pivots = []
    row = 0
    for col in range(s):
        pivot = next((j for j in range(row, r) if a[j][col]), None)
        if pivot is None:
            continue
        a[row], a[pivot] = a[pivot], a[row]
        v = a[row][col]
        a[row] = [t / v for t in a[row]]
        for j in range(r):
            if j != row and a[j][col]:
                v = a[j][col]
                a[j] = [x - v*y for x,y in zip(a[j], a[row])]
        pivots.append(col)
        row += 1
    if len(pivots) != s - 1:
        return None
    f = next(j for j in range(s) if j not in pivots)
    x = [Fraction(0)]*s
    x[f] = Fraction(1)
    for i,j in enumerate(pivots):
        x[j] = -a[i][f]
    if not all(v > 0 for v in x):
        return None
    den = lcm(*(v.denominator for v in x))
    return tuple(int(v*den) for v in x)


class Monoid:
    def __init__(self, gens, grade, mod=()):
        self.gens = tuple(tuple(a) for a in gens)
        self.grade = tuple(grade)
        self.r = len(grade)
        self.mod = tuple(mod)
        self.k = len(gens)
        self.zero = (0,)*(self.r+len(mod))
        self.gv = [self.dot(self.grade, g) for g in self.gens]
        assert min(self.gv) > 0
        assert all(g == self.normalize(g) for g in self.gens)
        assert len(set(self.gens)) == self.k
        self.neg = [self.scale(-1,g) for g in self.gens]

    def normalize(self, x):
        return tuple(x[:self.r])+tuple(a%d for a,d in zip(x[self.r:],self.mod))

    def add(self, x, y):
        return self.normalize(tuple(a+b for a,b in zip(x,y)))

    def scale(self, c, x):
        return self.normalize(tuple(c*a for a in x))

    def sub(self, x, y):
        return self.add(x,self.scale(-1,y))

    def phi(self, u):
        x = self.zero
        for c,g in zip(u,self.gens):
            if c:
                x = self.add(x,self.scale(c,g))
        return x

    @staticmethod
    def dot(lam, x):
        return sum(a*b for a,b in zip(lam,x))

    def relation_cap(self):
        """Actual torsion-scaled extreme-ray bound, using cone dimension <=2k-r.

        The free-coordinate rank here must equal r (tested by the input design).
        For safety on an arbitrary lower-rank input use dimension bound 2k.
        """
        signed = self.gens + tuple(self.neg)
        biggest = 1
        for s in range(1, min(self.r+1, 2*self.k)+1):
            for I in combinations(range(2*self.k),s):
                v = null_ray([signed[i] for i in I], self.r)
                if v is None:
                    continue
                residue = self.zero
                for i,c in zip(I,v):
                    residue = self.add(residue,self.scale(c,signed[i]))
                assert not any(residue[:self.r])
                e = lcm(*(d//gcd(a,d) for a,d in zip(residue[self.r:],self.mod)))
                biggest = max(biggest, e*sum(c for i,c in zip(I,v) if i<self.k))
        return max(1,2*self.k*biggest)

    def table(self, steps, weights, lam, bound):
        """Reachable state->largest score; exact topological grade order."""
        if bound < 0:
            return {}
        ds = [self.dot(lam,g) for g in steps]
        assert all(d>0 for d in ds)
        buckets = [set() for _ in range(bound+1)]
        buckets[0].add(self.zero)
        values = {self.zero:0}
        for b, layer in enumerate(buckets):
            for x in layer:
                v = values[x]
                for g,s,d in zip(steps,weights,ds):
                    if b+d <= bound:
                        y = self.add(x,g)
                        if y not in values:
                            buckets[b+d].add(y)
                        values[y] = max(values.get(y,-1), v+s)
        return values

    def thresholds(self):
        """Minimal U_i vectors, finite by constructive relation cap.

        Breadth-first exploration stops at any divisible vector; minimal
        vectors are recognized independently by the single-deletion test.
        """
        cap = self.relation_cap()
        members = self.table(self.gens,[0]*self.k,self.grade,max(self.gv)*cap)
        out = []
        z = (0,)*self.k
        for i,g in enumerate(self.gens):
            queue = deque([(z,self.zero,0)])
            visited = {z}
            T = []
            while queue:
                v,x,L = queue.popleft()
                if self.sub(x,g) in members:
                    if all(not c or self.sub(self.sub(x,a),g) not in members
                           for c,a in zip(v,self.gens)):
                        T.append(v)
                    continue
                if L == cap:
                    continue
                for j,a in enumerate(self.gens):
                    w = v[:j]+(v[j]+1,)+v[j+1:]
                    if w not in visited:
                        visited.add(w)
                        queue.append((w,self.add(x,a),L+1))
            assert T and all(sum(v)<=cap for v in T)
            out.append(T)
        return out

    def separator(self, steps):
        if not steps:
            return self.grade
        R = 1
        while True:
            for lam in product(range(-R,R+1),repeat=self.r):
                if all(self.dot(lam,g)>0 for g in steps):
                    return lam
            R += 1

    def signed_box(self, targets, thresholds):
        """One fixed finite collection of DAGs covers all query targets."""
        B = [max(1,max(v[j] for T in thresholds for v in T)) for j in range(self.k)]
        # Coordinate-dependent clipping is equivalent to common larger bound.
        families = defaultdict(set)
        for t in product(*(range(b+1) for b in B)):
            K = tuple(i for i in range(self.k) if t[i]==B[i])
            J = tuple(i for i,T in enumerate(thresholds)
                      if not any(all(a<=b for a,b in zip(v,t)) for v in T))
            # J can be the entire permissible atom set: the optimum may use
            # any sub-support; no need to enumerate all its subsets.
            assert not set(J).intersection(K)
            families[J,K].add(self.phi(t))
        ans = dict.fromkeys(targets,-1)
        states = 0
        for (J,K), shifts in families.items():
            steps = tuple(self.gens[i] for i in J)+tuple(self.neg[i] for i in K)
            lam = self.separator(steps)
            bound = max((self.dot(lam,x)+self.dot(lam,s) for x in targets for s in shifts),default=-1)
            T = self.table(steps,[1]*len(J)+[0]*len(K),lam,bound)
            states += len(T)
            for s in shifts:
                for x in targets:
                    ans[x] = max(ans[x],T.get(self.add(x,s),-1))
        return ans,len(families),states

    def unsigned_oracle(self, reps, thresholds):
        """Independent bounded excess scan, as in A114; no clipping or signed DAG."""
        atom_omega = [max(map(sum,T)) for T in thresholds]
        bounds = {x:max(self.gv)*sum(max(c,0)*b for c,b in zip(p,atom_omega))
                  for x,p in reps.items()}
        U = max(bounds.values(),default=0)
        V = max([0,U]+[bounds[x]-self.dot(self.grade,x) for x in reps])
        members = self.table(self.gens,[0]*self.k,self.grade,V)
        excess = defaultdict(list)
        for y in members:
            J = tuple(i for i,g in enumerate(self.gens) if self.sub(y,g) not in members)
            excess[J].append(y)
        ans = dict.fromkeys(reps,-1)
        for J,ys in excess.items():
            T = self.table([self.gens[i] for i in J],[1]*len(J),self.grade,U)
            for x in reps:
                bound = bounds[x]
                for y in ys:
                    z = self.add(x,y)
                    if self.dot(self.grade,z)<=bound:
                        ans[x] = max(ans[x],T.get(z,-1))
        return ans

    def literal_bullets(self, x, p, thresholds):
        """Directly enumerate minimal divisor vectors for a small independent check."""
        cap = sum(max(c,0)*max(map(sum,T)) for c,T in zip(p,thresholds))
        bound = max(0,max(self.gv)*cap-self.dot(self.grade,x))
        members = self.table(self.gens,[0]*self.k,self.grade,bound)
        z = (0,)*self.k
        queue = deque([(z,self.zero,0)])
        visited = {z}
        ans = -1
        while queue:
            v,a,L = queue.popleft()
            y = self.sub(a,x)
            if y in members:
                if all(not c or self.sub(y,g) not in members for c,g in zip(v,self.gens)):
                    ans = max(ans,L)
                continue
            if L == cap:
                continue
            for i,g in enumerate(self.gens):
                w = v[:i]+(v[i]+1,)+v[i+1:]
                if w not in visited:
                    visited.add(w)
                    queue.append((w,self.add(a,g),L+1))
        return ans


def regression():
    cases = [
        ('N',[(1,)],(1,),()),
        ('<2,3>',[(2,),(3,)],(1,),()),
        ('<3,5>',[(3,),(5,)],(1,),()),
        ('<4,6,9>',[(4,),(6,),(9,)],(1,),()),
        ('<5,6,7>',[(5,),(6,),(7,)],(1,),()),
        ('free rank2',[(1,0),(2,1)],(1,0),()),
        ('parity lattice',[(2,0),(1,1),(0,2)],(1,1),()),
        ('signed rank2',[(1,0),(0,1),(-1,2)],(1,1),()),
        ('four collinear affine',[(0,1),(1,1),(2,1),(3,1)],(0,1),()),
        ('rank3 relation',[(1,0,0),(0,1,0),(0,0,1),(-1,1,1)],(1,1,1),()),
        ('rank1 torsion2',[(1,0),(1,1)],(1,),(2,)),
        ('rank1 torsion3',[(1,0),(1,1)],(1,),(3,)),
        ('rank2 torsion2',[(1,0,0),(1,0,1),(0,1,0)],(1,1),(2,)),
        ('rank1 two torsion factors',[(1,0,0),(1,1,0),(1,0,1)],(1,),(2,3)),
    ]
    count=literal=0
    for name,G,lam,mod in cases:
        M=Monoid(G,lam,mod)
        Ts=M.thresholds()
        reps={}
        radius=3 if M.k<=2 else 1
        for p in product(range(-radius,radius+1),repeat=M.k):
            x=M.phi(p)
            cost=sum(max(c,0)*max(map(sum,T)) for c,T in zip(p,Ts))
            if x not in reps or cost<sum(max(c,0)*max(map(sum,T)) for c,T in zip(reps[x],Ts)):
                reps[x]=p
        ans,families,states=M.signed_box(tuple(reps),Ts)
        oracle=M.unsigned_oracle(reps,Ts)
        assert ans==oracle, (name,[(x,ans[x],oracle[x]) for x in ans if ans[x]!=oracle[x]][:5])
        assert all(v>=0 for v in ans.values())
        # Check even the oracle's cap on small samples against literal vectors.
        for x,p in list(reps.items())[::max(1,len(reps)//12)]:
            assert ans[x]==M.literal_bullets(x,p,Ts),(name,x,ans[x])
            literal+=1
        count+=len(ans)
        print(name,'queries',len(ans),'thresholds',sum(map(len,Ts)),'families',families,'states',states,flush=True)
    print('PASS',count,'signed-box / unsigned-DP exact queries;',literal,'literal bullet checks')

if __name__=='__main__':
    regression()
