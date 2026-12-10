"""Exact safety automaton for centers of finite-prefix integer-radix digit sets."""
from fractions import Fraction
from collections import deque

class CenterAutomaton:
    def __init__(self,q,D,A=(0,)):
        self.q=q;self.D=tuple(sorted(set(D)));self.A=tuple(sorted(set(A)))
        assert q>=2 and self.D[0]==self.A[0]==0
        M=Fraction(max(self.D),q-1)
        self.P=tuple(range(-int(2*M),int(M)+1))
        self.N=tuple(range(-int(M),int(2*M)+1))
        # floor of negative lower bound is not used: ceil(-M)=-floor(M)
        self.Pset=set(self.P);self.Nset=set(self.N)
        self.transitions={}
        self.initial={e:self.init(e) for e in self.A}
        self.reach=self.bfs()
        self.live=self.prune()
    def init(self,e):
        return frozenset((frozenset(a+e-z for z in self.A if a+e-z in self.Pset),
                          frozenset(a-e-z for z in self.A if a-e-z in self.Nset))
                         for a in self.A)
    def advance(self,possible,x,e,s):
        Q=self.Pset if s==1 else self.Nset
        return frozenset(k for c in possible for z in self.D if (k:=self.q*c+x+s*e-z) in Q)
    def step(self,S,e):
        if S is None:return None
        key=(S,e)
        if key in self.transitions:return self.transitions[key]
        T=set()
        for p,n in S:
            for x in self.D:
                np=self.advance(p,x,e,1);nn=self.advance(n,x,e,-1)
                if not(np or nn):self.transitions[key]=None;return None
                T.add((np,nn))
        ans=frozenset(T);self.transitions[key]=ans;return ans
    def bfs(self):
        Q=deque();seen=set()
        for S in self.initial.values():
            if any(not (p or n) for p,n in S):continue
            if S not in seen:seen.add(S);Q.append(S)
        while Q:
            S=Q.popleft()
            for e in self.D:
                T=self.step(S,e)
                if T is not None and T not in seen:seen.add(T);Q.append(T)
        return seen
    def prune(self):
        # live vertices = those admitting arbitrary length paths, i.e. reach a cycle
        V=set(self.reach)
        while True:
            W={S for S in V if any(self.step(S,e) in V for e in self.D)}
            if V==W:return V
            V=W
    def has_small_positive_centers(self):
        """Whether every epsilon>0 admits 0<t<epsilon in S(X)."""
        S=self.initial[0]; seen={}; orbit=[]
        while S in self.live and S not in seen:
            seen[S]=len(orbit);orbit.append(S);S=self.step(S,0)
        if S not in seen:return False
        return any(self.step(T,e) in self.live
                   for T in orbit[seen[S]:] for e in self.D if e>0)
    def report(self):
        # deterministic BFS naming
        ix={};todo=deque()
        def name(S):
            if S not in self.live:return 'X'
            if S not in ix:ix[S]=len(ix);todo.append(S)
            return str(ix[S])
        print('q,D,A',self.q,self.D,self.A,'reachable/live',len(self.reach),len(self.live),'carry bounds',self.P,self.N)
        print('initial:',{a:name(S) for a,S in self.initial.items()}, 'positive centers accumulate at zero:',self.has_small_positive_centers())
        print('state\tsets\tallowed transitions')
        while todo:
            S=todo.popleft()
            def key(x):return (tuple(sorted(x[0])),tuple(sorted(x[1])))
            print(ix[S],sorted(map(key,S)),{e:name(self.step(S,e)) for e in self.D})

if __name__=='__main__':
    for D in [(0,1,3,5,6),(0,1,2),(0,1,2,3,4),(0,1,2,3,4,5,6),(0,2,4)]:
        for A in [(0,),(0,1)]:CenterAutomaton(8,D,A).report()
