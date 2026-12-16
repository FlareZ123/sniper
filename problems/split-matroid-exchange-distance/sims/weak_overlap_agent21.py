from collections import defaultdict, deque, Counter
from itertools import combinations
import random


def feasible(B, Q):
    return all(len(B & H) <= u for H,u in Q)


def accept(B,a,b,Q):
    return a in B and b not in B and feasible(B-{a}|{b},Q)


def blocker(B,a,b,Q):
    assert a in B and b not in B and not accept(B,a,b,Q)
    hs=[(H,u) for H,u in Q if a not in H and b in H and len(B&H)==u]
    assert len(hs)==1
    return hs[0]


def shortest(B,Y,Q):
    edges=defaultdict(list)
    for i,(X,Z) in enumerate(zip(B,Y)):
        for a in X-Z:
            for b in Z-X:
                if accept(X,a,b,Q): edges[a].append((b,i))
    best=None
    for a in edges:
        D={a:None}; q=deque([a]); found=False
        while q and not found:
            b=q.popleft()
            for c,i in edges[b]:
                if c==a:
                    seq=[(b,i)]
                    while D[b] is not None:
                        b,i=D[b]; seq.append((b,i))
                    if best is None or len(seq)<len(best): best=seq
                    found=True;break
                if c not in D: D[c]=(b,i);q.append(c)
    if best is None: return None
    # Reverse orientation already obtained from backtracking: a_j -> a_(j-1).
    return [i for a,i in best],[a for a,i in best]


class Router:
    def __init__(self,B,Q):
        self.B=[set(x) for x in B]; self.Q=Q; self.swaps=[];self.stats=Counter()
        assert len(set.union(*self.B))==sum(map(len,self.B))
        assert all(feasible(x,Q) for x in B)
    def ok(self,i,a,b):return accept(self.B[i],a,b,self.Q)
    def swap(self,i,a,j,b):
        assert i!=j and self.ok(i,a,b) and self.ok(j,b,a),(i,a,j,b,self.B,self.Q)
        self.B[i].remove(a);self.B[i].add(b);self.B[j].remove(b);self.B[j].add(a);self.swaps.append((i,a,j,b))
    def rotate(self,R,A):
        s=len(A);assert s>=2 and len(R)==s and len(set(A))==s
        B0=[x.copy() for x in self.B]; L=len(self.swaps)
        target=[x.copy() for x in self.B]; slots=defaultdict(list)
        for j,(i,a) in enumerate(zip(R,A)):
            b=A[j-1]; assert self.ok(i,a,b);slots[i].append((a,b));target[i].remove(a);target[i].add(b)
        assert all(len(v)<=2 for v in slots.values())
        assert all(feasible(x,self.Q) for x in target)
        self._rotate(R,A)
        assert self.B==target,(R,A,B0,self.B,target,self.Q)
        assert len(self.swaps)-L <= 3*(s-1)//2
    def split(self,R,A,p,j):
        # chord a_j accepted at pivot p; indices after pivot rotation.
        R=R[p:]+R[:p];A=A[p:]+A[:p];j=(j-p)%len(A)
        assert 1<=j<=len(A)-2 and self.ok(R[0],A[0],A[j])
        self.stats['chord']+=1
        self.rotate(R[:j+1],A[:j+1]);self.rotate([R[0]]+R[j+1:],[A[j]]+A[j+1:])
    def split_cross(self,R,A,p,q):
        R=R[p:]+R[:p];A=A[p:]+A[:p];q=(q-p)%len(A)
        assert 2<=q<=len(A)-2 and R[0]==R[q]
        if self.ok(R[0],A[0],A[q-1]):
            self.rotate(R[:q],A[:q]);self.rotate(R[q:],A[q:])
        else:
            assert self.ok(R[q],A[q],A[-1]);self.rotate(R[q:],A[q:]);self.rotate(R[:q],A[:q])
        self.stats['cross']+=1
    def _rotate(self,R,A):
        s=len(A)
        if s==2:self.swap(R[0],A[0],R[1],A[1]);return
        counts=Counter(R)
        if max(counts.values())==2:
            self.stats['double']+=1
            p=next(j for j,i in enumerate(R) if counts[i]==2)
            q=R.index(R[p],p+1);R=R[p:]+R[:p];A=A[p:]+A[:p];q-=p
            i=R[0]; a=A[0];b=A[q];x=A[-1];y=A[q-1]
            if self.ok(i,a,y) or self.ok(i,b,x): self.split_cross(R,A,0,q);return
            H,u=blocker(self.B[i],a,y,self.Q);K,v=blocker(self.B[i],b,x,self.Q)
            if s>4:
                j=next(j for j,c in enumerate(A) if c not in {a,b,x,y})
                p=0 if self.ok(i,a,A[j]) else q
                assert self.ok(i,A[p],A[j]);self.stats['double_chord']+=1;self.split(R,A,p,j);return
            assert s==4 and q==2
            j,l=R[1],R[3]
            if j==l:
                if self.ok(j,y,b) or self.ok(j,x,a):self.split_cross(R,A,1,3);return
            else:
                if self.ok(j,y,b):self.split(R,A,1,2);return
                if self.ok(j,y,x):self.split(R,A,1,3);return
            L,w=blocker(self.B[j],y,b,self.Q)
            assert x in L
            I=H&K;assert I<=self.B[i]
            ds=I-L
            if ds:
                d=min(ds);self.stats['double_buffer_intersection']+=1
                self.swap(i,d,j,y);self.swap(i,b,l,x);self.swap(i,a,j,d);return
            ds=(self.B[j]&L)-(H|K);assert ds
            d=min(ds);self.stats['double_buffer_outside']+=1
            self.swap(i,b,j,d);self.swap(i,a,j,y)
            if j==l:self.swap(i,d,j,x)
            else:self.swap(j,b,l,x);self.swap(j,x,i,d)
            return
        # All rows distinct. Split on any legal absent chord.
        for p,i in enumerate(R):
            for j,c in enumerate(A):
                if j not in (p,(p-1)%s) and self.ok(i,A[p],c):self.split(R,A,p,j);return
        hs=[blocker(self.B[i],A[p],A[(p+1)%s],self.Q) for p,i in enumerate(R)]
        p=max(range(s),key=lambda p:hs[p][1]);R=R[p:]+R[:p];A=A[p:]+A[:p]
        H,u=hs[p];J,v=hs[(p-1)%s];i=R[0];a=A[0];z=A[-1]
        ks=[K for K,w in self.Q if z in K and len(self.B[i]&K)==w]
        assert len(ks)<=1
        ds=(self.B[i]&H)-J
        if ks: ds &=ks[0];self.stats['simple_multi_tight']+=1
        assert ds
        d=min(ds);self.stats['simple_buffer']+=1
        self.swap(i,d,R[-1],z)
        cur=a
        for j in range(1,s-1):self.swap(i,cur,R[j],A[j]);cur=A[j]
        self.swap(i,cur,R[-1],d)


def trial(B,Y,Q):
    R=Router(B,Q);W=sum(len(x-y) for x,y in zip(B,Y));C=0
    while R.B!=Y:
        cyc=shortest(R.B,Y,Q);assert cyc is not None
        R.rotate(*cyc);C+=1
    assert len(R.swaps)<=3*(W-C)//2
    return R.stats


def stress(seed=2106,n=3000):
    rng=random.Random(seed);total=Counter();cases=0;eq=0
    for t in range(n):
        r=rng.randrange(3,10);k=rng.randrange(2,12);E=list(range(r*k));rng.shuffle(E);B=[set(E[i*r:(i+1)*r]) for i in range(k)]
        Q=[]
        # Generate hyperedges frequently tight on one or two initial rows; preserve weak bound.
        for _ in range(rng.randrange(5,30)):
            u=rng.randrange(max(1,r//2),r);i=rng.randrange(k)
            H=set(rng.sample(sorted(B[i]),u))
            rest=list(set(E)-B[i]);H.update(rng.sample(rest,rng.randrange(1,min(len(rest),u+2)+1)))
            if len(H)<=u or not all(len(X&H)<=u for X in B):continue
            if all(H!=K and len(H&K)<=u+v-r for K,v in Q):Q.append((H,u))
        if any(len(H&K)==u+v-r for (H,u),(K,v) in combinations(Q,2)):eq+=1
        Y=[x.copy() for x in B]
        for _ in range(rng.randrange(1,4*r*k)):
            i,j=rng.sample(range(k),2);a=rng.choice(sorted(Y[i]));b=rng.choice(sorted(Y[j]))
            if accept(Y[i],a,b,Q) and accept(Y[j],b,a,Q):Y[i].remove(a);Y[i].add(b);Y[j].remove(b);Y[j].add(a)
        total.update(trial(B,Y,Q));cases+=1
    print('random',cases,'weak equality',eq,dict(total))

def check_instance(B,Y,Q):
    r=len(B[0]);assert all(len(x)==r for x in B+Y)
    assert len(set.union(*B))==len(B)*r==len(set.union(*Y));assert set.union(*B)==set.union(*Y)
    assert all(1<=u<r and len(H)>u for H,u in Q)
    assert all(H!=K and len(H&K)<=u+v-r for (H,u),(K,v) in combinations(Q,2))
    assert all(feasible(x,Q) for x in B+Y)
    return trial(B,Y,Q)


def forced():
    total=Counter();n=0
    for r in range(3,13):
        for multi in (False,True):
            # Three-slot chordless cycle, with an additional tight constraint at every row.
            k=3;B=[{i}|set(range(k+i*(r-1),k+(i+1)*(r-1))) for i in range(k)]
            Y=[(B[i]-{i})|{(i-1)%k} for i in range(k)];Q=[]
            for i in range(k):
                F=B[i]-{i};Q.append((F|{(i+1)%k},r-1))
                if multi:Q.append(((F-{max(F)})|{i,(i-1)%k},r-1))
            total.update(check_instance(B,Y,Q));n+=1
        for m in range(2,15):
            # All slots repeated, distinct labels, forced shortest cycle of length 2m.
            A=list(range(2*m));R=list(range(m))*2
            F=[set(range(2*m+i*(r-2),2*m+(i+1)*(r-2))) for i in range(m)]
            B=[F[i]|{i,m+i} for i in range(m)]
            Y=[F[i]|{(i-1)%(2*m),(m+i-1)%(2*m)} for i in range(m)]
            Q=[(F[R[j]]|{A[j],A[j-1]},r-1) for j in range(2*m)]
            total.update(check_instance(B,Y,Q));n+=1
    # Nonempty or empty common intersection I; I included in S's blocking L.
    for r in range(4,17):
        for both in (False,True):
            for common in (False,True):
                # uH+uK=r+|I|, and max(uH,uK)<=r-2 for L=r-1 to contain I,b,x.
                u=r//2;v=r-u+(1 if common else 0)
                if v>r-2:continue
                a,b,x,y=range(4);nextid=4
                def fresh(n):
                    nonlocal nextid
                    s=set(range(nextid,nextid+n));nextid+=n;return s
                I=fresh(u+v-r);Fh=fresh(r-v-1);Fk=fresh(r-u-1)
                H=I|Fh|{b,y};K=I|Fk|{a,x};R=I|Fh|Fk|{a,b}
                if both:
                    D=fresh(r-2);S=D|{x,y};L=I|D|{b,x};M=I|D|{a,y};Q=[(H,u),(K,v),(L,r-1),(M,r-1)]
                    # If I nonempty, L∩M contains I and D and exceeds weak cap bound. Skip.
                    if I:continue
                    B=[R,S];Y=[R-{a,b}|{x,y},S-{x,y}|{a,b}]
                else:
                    D=fresh(r-1);S=D|{y};T=fresh(r-1)|{x};L=I|D|{b,x};Q=[(H,u),(K,v),(L,r-1)]
                    # Add a different tight constraint at S containing its designated incoming a.
                    N=(D-{max(D)})|{a,y};Q.append((N,r-1))
                    B=[R,S,T];Y=[R-{a,b}|{x,y},S-{y}|{a},T-{x}|{b}]
                total.update(check_instance(B,Y,Q));n+=1
                # Force the orientation with R as the pivot, rather than the
                # globally chosen shortest-cycle starting label.
                U=Router(B,Q);U.rotate([0,1,0,1 if both else 2],[a,y,b,x]);assert U.B==Y
                assert U.stats['double_buffer_outside']==1;total.update(U.stats);n+=1
    print('forced',n,dict(total))

if __name__=='__main__':
    stress();forced()
