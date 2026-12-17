#!/usr/bin/env python3
"""Independent literal tournament oracle and linear-gateway criterion.
No imports from A107 implementation. All compositions, not only rotations.
"""
from itertools import combinations
from collections import deque,Counter
import argparse

def comps(n,q):
    for cuts in combinations(range(1,n),q-1):
        p=(0,)+cuts+(n,)
        yield tuple(b-a for a,b in zip(p,p[1:]))

class Core:
    def __init__(self,c):
        self.c=c; self.n=sum(c); self.q=len(c); self.r=(self.q-1)//2
        p=[0]
        for w in c:p.append(p[-1]+w)
        self.p=p
        self.blocks=[j for j,w in enumerate(c) for _ in range(w)]
        self.right=[self.start(self.blocks[x]+self.r+1)-1 for x in range(self.n)]
    def start(self,j):
        t,j=divmod(j,self.q);return t*self.n+self.p[j]
    def block(self,x):
        t,x=divmod(x,self.n);return t*self.q+self.blocks[x]
    def R(self,x):
        t,x=divmod(x,self.n);return t*self.n+self.right[x]
    def arc(self,x,y):
        # Literal tournament definition, independent of R/lifts.
        a,b=self.blocks[x],self.blocks[y]
        return x<y if a==b else 1<=(b-a)%self.q<=self.r
    def graph(self,k):
        n=self.n;out=[sum(1<<j for j in range(n) if i!=j and self.arc(i,j)) for i in range(n)]
        states=[]
        for S in combinations(range(n),k):
            # A tournament is transitive iff it has no directed 3-cycle.
            if any((self.arc(a,b) and self.arc(b,c) and self.arc(c,a)) or (self.arc(a,c) and self.arc(c,b) and self.arc(b,a)) for a,b,c in combinations(S,3)):continue
            states.append(sum(1<<i for i in S))
        idx={s:i for i,s in enumerate(states)};adj=[[] for _ in states];rev=[[] for _ in states]
        for i,s in enumerate(states):
            for u in range(n):
                if not s>>u&1:continue
                for v in range(n):
                    if s>>v&1 or not out[u]>>v&1:continue
                    t=(s^(1<<u))|(1<<v)
                    j=idx.get(t)
                    if j is not None:adj[i].append(j);rev[j].append(i)
        return states,idx,adj,rev
    @staticmethod
    def bfs(adj,i):
        seen={i};q=deque([i]);
        while q:
            for j in adj[q.popleft()]:
                if j not in seen:seen.add(j);q.append(j)
        return seen
    def strong_oracle(self,k):
        states,idx,adj,rev=self.graph(k)
        return bool(states) and len(self.bfs(adj,0))==len(states)==len(self.bfs(rev,0)),len(states),sum(map(len,adj))
    def bounds(self,k):
        return [s for s in range(self.n) if self.R(s)-s+1==k]
    def local(self,k,A,B,l,s):
        def le(X,Y):return all(x<=y for x,y in zip(X,Y))
        if le(A,B):return True
        # Independently derive least attainable prefix for each possible donor.
        old=A
        while True:
            nextA=None
            for d in range(self.block(old[-1]),self.block(self.R(s))+1):
                pre=[]
                for i,x in enumerate(old[:-1]):
                    pre.append(max(x,self.start(d-self.r) if i==0 else pre[-1]+1))
                if pre[0]>s or pre[-1]>=self.start(d):continue
                y=max(l,self.start(self.block(pre[-1])-self.r))
                if y>=self.start(d-self.r):continue
                nextA=(y,*pre);break
            # New direct donor formula: capacity automatic within a barrier region.
            d=max(self.block(old[-1]),self.block(old[-2])+1,self.block(l)+self.r+1)
            direct=None
            if d<=self.block(s)+self.r:
                h=self.start(d-self.r)
                assert l<h<=s
                assert self.start(d)-h>=k
                pre=tuple(max(x,h+i) for i,x in enumerate(old[:-1]))
                assert pre[-1]<self.start(d)
                y=max(l,self.start(self.block(pre[-1])-self.r))
                assert y<h
                direct=(y,*pre)
            assert direct==nextA,(self.c,k,old,d,direct,nextA,l,s)
            if nextA is None:return False
            if le(nextA,B):return True
            if nextA==old:return False
            if old!=A:assert le(nextA,old),(self.c,k,old,nextA)
            old=nextA
    def regional_data(self,k):
        S=self.bounds(k);m=len(S);data=[]
        for i,s in enumerate(S):
            p=S[i-1] if i else S[-1]-self.n
            l=next(x for x in range(p+1,s+1) if self.R(x)-x+1>=k)
            H=tuple(range(s,s+k));L=tuple(range(l,l+k))
            # E is arrival from next region across s, X is exit across p.
            E=(self.start(self.block(s)),*range(s+1,s+k)) if self.block(s)!=self.block(s+1) else None
            X=(*range(p+1,p+k),self.R(p+1)) if self.block(p)!=self.block(p+1) else None
            data.append((l,s,H,L,E,X))
        return data
    def linear_criterion(self,k):
        if k<=1:return True
        if k>max(self.R(x)-x+1 for x in range(self.n)):return False
        data=self.regional_data(k)
        if not data:return True
        for l,s,H,L,E,X in data:
            # A sole region can be strong without any boundary crossing.
            if len(data)==1 and self.local(k,H,L,l,s):return True
            if E is None or X is None:return False
            if not self.local(k,H,X,l,s):return False
            if not self.local(k,E,L,l,s):return False
        return True
    def lift(self,M):
        vs=[v for v in range(self.n) if M>>v&1]
        src=next(u for u in vs if all(v==u or self.arc(u,v) for v in vs))
        return tuple(sorted(src+(v-src)%self.n for v in vs))
    def reaches(self,k,A,B):
        data=self.regional_data(k)
        if not data:return True
        n=self.n
        def normalize(A):
            for i,(l,s,H,L,E,X) in enumerate(data):
                shift=((A[0]-l)//n)*n
                U=tuple(x-shift for x in A)
                if l<=U[0]<=s:return i,U
            raise AssertionError((self.c,k,A,data))
        i,A=normalize(A);j,B=normalize(B);entries=set()
        while True:
            l,s,H,L,E,X=data[i]
            if i==j and self.local(k,A,B,l,s):return True
            if X is None or not self.local(k,A,X,l,s):return False
            i=(i-1)%len(data)
            if i in entries:return False
            entries.add(i);A=data[i][4]
            assert A is not None
    def allpairs_check(self,k):
        states,idx,adj,rev=self.graph(k)
        lifts=[self.lift(M) for M in states]
        for i,A in enumerate(lifts):
            seen=self.bfs(adj,i)
            for j,B in enumerate(lifts):
                assert self.reaches(k,A,B)==(j in seen),(self.c,k,A,B,seen)
        return len(states)**2
    def literal_local_and_gateway_check(self,k):
        # Reconstruct local graph by literal slide and lifted tuple test, without F.
        states,idx,adj,rev=self.graph(k)
        S=self.bounds(k);data=self.regional_data(k)
        if not S:return
        for l,s,H,L,E,X in data:
            lifts=[]
            for i,M in enumerate(states):
                vs=[v for v in range(self.n) if M>>v&1]
                src=next(u for u in vs if all(v==u or self.arc(u,v) for v in vs))
                for x in range(l,s+1):
                    if x%self.n==src:
                        lift=tuple(sorted(x+(v-src)%self.n for v in vs));lifts.append((i,lift))
            mp=dict(lifts)
            # Retain exactly those literal moves that lift locally. If a single region,
            # a wrap crossing its boundary can land in the same region modulo period;
            # exclude by reconstructing the recipient lift from the donor arc.
            ladj={i:[] for i in mp}
            for i,A in lifts:
                for j in adj[i]:
                    if j not in mp:continue
                    B=mp[j];M=states[i];P=states[j]
                    u=(M&~P).bit_length()-1;v=(P&~M).bit_length()-1
                    donor=next(x for x in A if x%self.n==u)
                    rec=donor+(v-u)%self.n
                    retained=tuple(x for x in A if x!=donor)
                    z=rec if rec<=self.R(A[0]) else rec-self.n
                    if tuple(sorted((*retained,z)))==B:ladj[i].append(j)
            # all local pairs verify exact minimal-scan recurrence
            for i,A in lifts:
                seen=self.bfs(ladj,i)
                for j,B in lifts:
                    assert self.local(k,A,B,l,s)==(j in seen),(self.c,k,A,B,seen)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--maxn',type=int,default=10);ap.add_argument('--local-maxn',type=int,default=8);ap.add_argument('--allpairs-maxn',type=int,default=8);a=ap.parse_args()
    count=states=edges=local=pairs=0;special=Counter();examples={}
    for n in range(3,a.maxn+1):
        for q in range(3,n+1,2):
            for c in comps(n,q):
                C=Core(c)
                for k in range(2,max(C.right[x]-x+1 for x in range(n))+2):
                    actual,ns,ne=C.strong_oracle(k);pred=C.linear_criterion(k)
                    assert actual==pred,(c,k,actual,pred)
                    count+=1;states+=ns;edges+=ne
                    if n<=a.local_maxn and ns:C.literal_local_and_gateway_check(k);local+=1
                    if n<=a.allpairs_maxn and ns:pairs+=C.allpairs_check(k)
                    if actual and C.bounds(k):
                        dat=C.regional_data(k);typ=(len(dat),all(E is not None for l,s,H,L,E,X in dat))
                        special[typ]+=1;examples.setdefault(typ,(c,k,C.bounds(k)))
        print(n,count,states,edges,local,flush=True)
    print('PASS instances',count,'literal states',states,'literal edges',edges,'all local-pair instances',local,'global ordered pairs',pairs)
    print('strong with barriers',sorted(special.items()),examples)
if __name__=='__main__':main()
