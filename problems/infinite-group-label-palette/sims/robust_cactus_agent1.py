"""Finite lower-table certificate for robust three-class cactus partitions.
Usage: python robust_cactus_agent1.py 14
Only Python standard library. The final closure checks, not discovery, are
the proof certificate; see the companion manuscript.
"""
import collections
import itertools
import math
import sys

def bits(n):
    while n:
        l=n&-n
        yield l.bit_length()-1
        n-=l

def subset(F,G):
    return len(F)==len(G) and all(f&~g==0 for f,g in zip(F,G))

def add_min(L,F):
    if any(subset(G,F) for G in L):
        return False
    L[:]=[G for G in L if not subset(F,G)]
    L.append(F)
    return True

def contains(L,F):
    return any(subset(G,F) for G in L)

class ExactInv:
    def __init__(self,D):
        self.D=D
        self.X=(0,1,2)
        self.S=[(a,b,c) for a in range(D+1) for b in range(D-a+1) for c in range(D-a-b+1)]
        self.N=len(self.S)
        self.Si={s:i for i,s in enumerate(self.S)}
        self.vec=((1,0,0),(0,1,0),(0,0,1))
        self.R0=(self.bitv((0,0,0)),)*self.N
        self.adj=[sum(1<<j for j,(aa,bb,cc) in enumerate(self.S)
                      if math.gcd(a-aa,b-bb,c-cc)==1)
                  for a,b,c in self.S]
        self.row_masks=[sum(1<<j for j,u in enumerate(self.S)
                           if all(a<=b for a,b in zip(u,s))) for s in self.S]
        self.Xbits=[self.bitv(v) for v in self.vec]
        self.Xsum={(x,y):self.bitv(self.vadd(self.vec[x],self.vec[y]))
                   for x,y in itertools.product(self.X,repeat=2)}
        self.premasks={}
        self.addmap={}
        for e in range(3):
            for ports in itertools.combinations_with_replacement(self.X,e):
                v=(0,0,0)
                for x in ports:
                    v=self.vadd(v,self.vec[x])
                mask=[0]*self.N
                for j,u in enumerate(self.S):
                    i=self.Si.get(self.vadd(u,v))
                    if i is not None:
                        mask[i]|=1<<j
                self.premasks[ports]=tuple(mask)
                self.addmap[v]=tuple(self.bitv(self.vadd(u,v)) for u in self.S)
        self.shift_cache={}
        self.sum_cache={}
        self.bridge_cache={}
        self.trans_cache={}
        self.close_cache={}
        self.feas_cache={}
        self.product_cache={}

    @staticmethod
    def vadd(u,v):
        return tuple(a+b for a,b in zip(u,v))

    def bitv(self,v):
        i=self.Si.get(v)
        return 0 if i is None else 1<<i

    def addmask(self,m,n):
        if not m or not n:
            return 0
        key=(m,n)
        if key in self.sum_cache:
            return self.sum_cache[key]
        out=0
        for j in bits(n):
            v=self.S[j]
            k=(m,v)
            t=self.shift_cache.get(k)
            if t is None:
                t=0
                M=self.addmap[v]
                for i in bits(m):
                    t|=M[i]
                self.shift_cache[k]=t
            out|=t
        self.sum_cache[key]=out
        return out

    def add(self,F,G):
        return tuple(self.addmask(m,n)&mask for m,n,mask in zip(F,G,self.row_masks))

    def feasible(self,F,ports):
        ports=tuple(sorted(ports))
        key=(F,ports)
        if key not in self.feas_cache:
            self.feas_cache[key]=sum(1<<i for i,(m,n) in
                 enumerate(zip(F,self.premasks[ports])) if m&n)
        return self.feas_cache[key]

    def accept(self,F):
        return bool(self.feasible(F,()))

    def bridge(self,F):
        if F not in self.bridge_cache:
            L=[self.feasible(F,(x,)) for x in self.X]
            self.bridge_cache[F]=tuple(
                sum(self.Xbits[j] for j in self.X if a&L[j])&mask
                for a,mask in zip(self.adj,self.row_masks))
        return self.bridge_cache[F]

    def trans(self,F):
        if F not in self.trans_cache:
            L={(x,y):self.feasible(F,(x,y)) for x,y in itertools.product(self.X,repeat=2)}
            self.trans_cache[F]=tuple(sum((a&L[x,y])<<(y*self.N) for y in self.X)
                                       for x in self.X for a in self.adj)
        return self.trans_cache[F]

    def product(self,A,B):
        key=(A,B)
        if key not in self.product_cache:
            cache={0:0}
            out=[]
            for row in A:
                m=cache.get(row)
                if m is None:
                    m=0
                    for j in bits(row):
                        m|=B[j]
                    cache[row]=m
                out.append(m)
            self.product_cache[key]=tuple(out)
        return self.product_cache[key]

    def close(self,T):
        if T not in self.close_cache:
            out=[]
            for i,a in enumerate(self.adj):
                m=0
                for x in self.X:
                    row=T[x*self.N+i]
                    for y in self.X:
                        if row&(a<<(y*self.N)):
                            m|=self.Xsum[x,y]
                out.append(m&self.row_masks[i])
            self.close_cache[T]=tuple(out)
        return self.close_cache[T]

def roots(inv,B):
    R=collections.defaultdict(list)
    R[0,0]=[inv.R0]
    queue=collections.deque([(0,0,inv.R0)])
    while queue:
        h,s,F=queue.popleft()
        if F not in R[h,s]:
            continue
        for (e,bs),Gs in B.items():
            if h+e>inv.D:
                continue
            hp,sp=h+e,min(2,s+bs)
            for G in Gs:
                H=inv.add(F,G)
                if sp==2 and not inv.accept(H):
                    raise RuntimeError("Discovery invariant failed; not a graph counterexample")
                if add_min(R[hp,sp],H):
                    queue.append((hp,sp,H))
    return R

def derive(inv,R):
    B=collections.defaultdict(list)
    T=[]
    for (h,s),Fs in R.items():
        for F in Fs:
            if h+1<=inv.D:
                add_min(B[1,min(2,s+1)],inv.bridge(F))
            if h+2<=inv.D:
                add_min(T,inv.trans(F))
    return dict(B),T

def walks(inv,T,W):
    W=list(W)
    for A in T:
        for B in T:
            add_min(W,inv.product(A,B))
    queue=collections.deque(W)
    seen=set()
    while queue:
        A=queue.popleft()
        if A in seen:
            continue
        seen.add(A)
        if A not in W:
            continue
        for B in T:
            if add_min(W,inv.product(A,B)):
                queue.append(W[-1])
    return W

def discover(D):
    inv=ExactInv(D)
    B={(1,1):[inv.bridge(inv.R0)]}
    W=[]
    for _ in range(20):
        R=roots(inv,B)
        Bnew,T=derive(inv,R)
        W=walks(inv,T,W)
        C=[]
        for A in W:
            add_min(C,inv.close(A))
        Bnew[2,2]=C
        for k,Fs in B.items():
            Bnew.setdefault(k,[])
            for F in Fs:
                add_min(Bnew[k],F)
        print("iteration",_, "R",sum(map(len,R.values())),
              "B",[(k,len(v)) for k,v in Bnew.items()],"T",len(T),"W",len(W),flush=True)
        if all(set(Bnew.get(k,[]))==set(B.get(k,[])) for k in set(B)|set(Bnew)):
            return inv,Bnew,R,T,W
        B=Bnew
    raise RuntimeError("No fixed point discovered")

def verify(inv,B,R,T,W):
    n=[0]*7
    assert contains(R[0,0],inv.R0)
    assert set(B)=={(1,1),(1,2),(2,2)}
    for (h,s),Fs in R.items():
        for F in Fs:
            assert len(F)==inv.N
            if s==2:
                assert inv.accept(F)
                n[0]+=1
            if h+1<=inv.D:
                assert contains(B[1,min(2,s+1)],inv.bridge(F))
                n[1]+=1
            if h+2<=inv.D:
                assert contains(T,inv.trans(F))
                n[2]+=1
            for (e,bs),Gs in B.items():
                if h+e<=inv.D:
                    for G in Gs:
                        assert contains(R.get((h+e,min(2,s+bs)),[]),inv.add(F,G))
                        n[3]+=1
    for A in T:
        assert len(A)==3*inv.N
        for B0 in T:
            assert contains(W,inv.product(A,B0))
            n[4]+=1
    for A in W:
        assert len(A)==3*inv.N
        assert contains(B[2,2],inv.close(A))
        n[5]+=1
        for B0 in T:
            assert contains(W,inv.product(A,B0))
            n[6]+=1
    print("PASS",n,flush=True)

if __name__=="__main__":
    verify(*discover(int(sys.argv[1]) if len(sys.argv)>1 else 14))
