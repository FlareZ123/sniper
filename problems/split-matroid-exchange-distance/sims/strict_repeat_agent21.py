from collections import Counter
from itertools import combinations
import random
from weak_overlap_agent21 import feasible, accept, blocker, shortest

class Router:
    def __init__(self,B,Q,E=None):
        self.B=[set(x) for x in B];self.Q=Q;self.E=set.union(*self.B) if E is None else set(E)
        self.r=len(B[0]);self.swaps=[];self.stats=Counter()
        assert all(len(x)==self.r and feasible(x,Q) for x in B)
        assert all(H!=K and len(H&K)<=u+v-self.r-1 for (H,u),(K,v) in combinations(Q,2))
    def ok(self,i,a,b):return accept(self.B[i],a,b,self.Q)
    def swap(self,i,a,j,b):
        assert i!=j and self.ok(i,a,b) and self.ok(j,b,a),(i,a,j,b,self.B,self.Q)
        self.B[i].remove(a);self.B[i].add(b);self.B[j].remove(b);self.B[j].add(a);self.swaps.append((i,a,j,b))
    def rotate(self,R,A):
        s=len(A);assert s>=2 and len(set(R))==s and len(set(A))==s
        target=[x.copy() for x in self.B]; L=len(self.swaps)
        for j,(i,a) in enumerate(zip(R,A)):
            b=A[j-1];assert self.ok(i,a,b);target[i].remove(a);target[i].add(b)
        self._rotate(R,A)
        assert self.B==target
        assert len(self.swaps)-L<=3*(s-1)//2
    def _rotate(self,R,A):
        s=len(A)
        if s==2:self.swap(R[0],A[0],R[1],A[1]);return
        for p,i in enumerate(R):
            for j in range(1,s-1):
                c=A[(p+j)%s];a=A[p];z=A[p-1]
                if c not in self.B[i] and self.ok(i,a,c):
                    R=R[p:]+R[:p];A=A[p:]+A[:p]
                    self.stats['absent_chord']+=1
                    self.rotate(R[:j+1],A[:j+1]);self.rotate([R[0]]+R[j+1:],[A[j]]+A[j+1:]);return
                if c in self.B[i] and self.ok(i,c,z):
                    R=R[p:]+R[:p];A=A[p:]+A[:p]
                    self.stats['present_chord']+=1
                    self.rotate([R[0]]+R[j+1:],[A[j]]+A[j+1:]);self.rotate(R[:j+1],A[:j+1]);return
        types=[];hs=[]
        for p,i in enumerate(R):
            internal=set(A)-{A[p],A[p-1]};present=internal&self.B[i]
            assert not present or present==internal
            if present:
                types.append('P');hs.append(blocker(self.B[i],min(present),A[p-1],self.Q))
            else:
                types.append('A');hs.append(blocker(self.B[i],A[p],min(internal),self.Q))
        if 'A' not in types:
            self.stats['all_P']+=1
            E=self.E;rr=len(E)-self.r
            # Dual quotas, remove zero constraints by restricting ground to active union.
            BB=[E-x for x in self.B];EE=set.union(*BB);QQ={}
            for H,u in self.Q:
                J=(E-H)&EE;v=len(E-H)-self.r+u
                assert v>=0
                if 0<v<rr and len(J)>v:QQ[frozenset(J)]=min(v,QQ.get(frozenset(J),v))
                elif v==0:assert not J
            d=Router(BB,[(set(H),u) for H,u in QQ.items()],EE)
            # Original slot i receives a_(i-1), so dual sends that label and receives a_i.
            d.rotate(R[::-1],[A[(j-1)%s] for j in range(s-1,-1,-1)])
            for i,a,j,b in d.swaps:self.swap(i,b,j,a)
            self.stats.update(d.stats);return
        p=types.index('A');R=R[p:]+R[:p];A=A[p:]+A[:p]
        H,u=hs[p];J,v=hs[(p-1)%s];i=R[0];j=R[-1];a=A[0];z=A[-1]
        assert H!=J
        ds=(self.B[i]&H)-J-self.B[j]
        assert ds
        d=min(ds);self.stats['buffer_'+types[(p-1)%s]]+=1
        self.swap(i,d,j,z);cur=a
        for q in range(1,s-1):self.swap(i,cur,R[q],A[q]);cur=A[q]
        self.swap(i,cur,j,d)

def trial(B,Y,Q,E=None):
    r=Router(B,Q,E);W=sum(len(x-y) for x,y in zip(B,Y));D=max(map(lambda p:len(p[0]-p[1]),zip(B,Y)));M=max(Counter(a for x,y in zip(B,Y) for a in x-y).values(),default=0);C=0
    while r.B!=Y:
        cyc=shortest(r.B,Y,Q);assert cyc
        r.rotate(*cyc);C+=1
    assert C>=max(D,M) and len(r.swaps)<=3*(W-max(D,M))//2
    return r.stats

def stress(seed=2121,n=4000):
    rng=random.Random(seed);total=Counter();rep=0
    for _ in range(n):
        r=rng.randrange(2,10);k=rng.randrange(2,10);N=rng.randrange(r+1,r*k+1);E=set(range(N));B=[set(rng.sample(sorted(E),r)) for _ in range(k)]
        Q=[]
        for j in range(20):
            u=rng.randrange(max(1,r//2),r);X=rng.choice(B);H=set(rng.sample(sorted(X),u))|set(rng.sample(sorted(E-X),rng.randrange(1,min(N-r,4)+1)))
            if all(len(x&H)<=u for x in B) and all(H!=J and len(H&J)<=u+v-r-1 for J,v in Q):Q.append((H,u))
        Y=[x.copy() for x in B]
        for j in range(3*r*k):
            i,l=rng.sample(range(k),2)
            if not B[i] or not B[l]:continue
            a=rng.choice(sorted(Y[i]));b=rng.choice(sorted(Y[l]))
            if accept(Y[i],a,b,Q) and accept(Y[l],b,a,Q):Y[i].remove(a);Y[i].add(b);Y[l].remove(b);Y[l].add(a)
        total.update(trial(B,Y,Q,E));rep+=len(set.union(*B))<r*k
    print('random',n,'repeat',rep,dict(total))

def forced():
    n=0;total=Counter()
    # all A, all P, and mixed patterns with large rank and disjoint row-private filler.
    for s in range(3,10):
        for r in range(max(s+2,5),s+9):
            for mask in [0,(1<<s)-1,1, (1<<s)-2, sum(1<<j for j in range(0,s,2))]:
                A=list(range(s));B=[];Q=[];nxt=s
                for i in range(s):
                    P=(mask>>i)&1
                    core=set(A)-{A[i-1]} if P else {A[i]}
                    F=set(range(nxt,nxt+r-len(core)));nxt+=len(F);B.append(core|F)
                    # Force a tight cap r-1. P row includes s-2 internal labels outside H,
                    # hence use cap r-s+2 instead (only own moving label and all filler).
                    H=F|({A[i],A[i-1]} if P else set(A)-{A[i],A[i-1]})
                    Q.append((H,len(B[-1]&H)))
                if not all(1<=u<r for H,u in Q):continue
                if not all(len(H&J)<=u+v-r-1 for (H,u),(J,v) in combinations(Q,2)):continue
                Y=[B[i]-{A[i]}|{A[i-1]} for i in range(s)]
                if not all(feasible(x,Q) for x in B+Y):continue
                t=Router(B,Q,set(range(nxt)));t.rotate(list(range(s)),A);assert t.B==Y;total.update(t.stats);n+=1
    print('forced',n,dict(total))
if __name__=='__main__':stress();forced()
