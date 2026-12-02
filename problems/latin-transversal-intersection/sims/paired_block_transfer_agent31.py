"""Exact recurrence certificate for paired grouped fillers. Python 3.10+; no dependencies."""
from collections import defaultdict

class Model:
    def __init__(self,k):
        self.k=k; n=4*k; self.full=(1<<(2*n))-1
        self.A=[(r+2*(r%4==0),g,r) for g in range(2) for r in range(n)]
        self.C=[(4*i+y+4*(y%2),g) for g in range(2) for i in range(k) for y in range(4)]
        self.Aid={(g,r):i for i,(v,g,r) in enumerate(self.A)}
        self.Cid={(g,v):i for i,(v,g) in enumerate(self.C)}
        self.edges={s:[] for s in range(2,8*k+2)}
        for i,(a,g,r) in enumerate(self.A):
            for j,(c,h) in enumerate(self.C):
                if g==h and a+c in self.edges and not ((r%4==0 and c%2) or (r%4==2 and c%2==0)):
                    self.edges[a+c].append((1<<i,1<<j))
    def advance(self,dp,start,end,cut=None):
        if cut is None:
            na=nc=self.full; ha=hc=0
        else:
            j=cut; a=4*j+2; c=4*j+3
            assert end==8*j+5 and 0<=j<self.k
            na=sum(1<<i for i,(v,g,r) in enumerate(self.A) if v<a-4)
            ha=sum(1<<i for i,(v,g,r) in enumerate(self.A) if v>a+4)
            nc=sum(1<<i for i,(v,g) in enumerate(self.C) if v<c-4)
            hc=sum(1<<i for i,(v,g) in enumerate(self.C) if v>c+4)
        for s in range(start,end+1):
            edges=[(bi,bj) for bi,bj in self.edges[s] if not (ha&bi or hc&bj)]
            nd=defaultdict(int)
            for (am,cm),val in dp.items():
                if am&ha or cm&hc:continue
                for bi,bj in edges:
                    if am&bi or cm&bj:continue
                    aa,cc=am|bi,cm|bj
                    if (na&~aa).bit_count()>end-s or (nc&~cc).bit_count()>end-s:continue
                    nd[aa,cc]+=val
            dp=nd
        return dp
    def prefix(self,j):
        dp={(0,0):1}
        for q in range(j+1):dp=self.advance(dp,2 if q==0 else 8*q-2,8*q+5,q)
        return dp
    def encode(self,masks,j):
        am,cm=masks
        return (tuple(sorted((g,r-4*j) for i,(v,g,r) in enumerate(self.A) if bool(am&(1<<i)) != (v<=4*j+2))),
                tuple(sorted((g,v-4*j) for i,(v,g) in enumerate(self.C) if bool(cm&(1<<i)) != (v<=4*j+3))))
    def decode(self,sig,j):
        A,C=sig
        am=sum(1<<i for i,(v,g,r) in enumerate(self.A) if v<=4*j+2)
        cm=sum(1<<i for i,(v,g) in enumerate(self.C) if v<=4*j+3)
        for g,r in A:am^=1<<self.Aid[g,r+4*j]
        for g,v in C:cm^=1<<self.Cid[g,v+4*j]
        assert self.encode((am,cm),j)==sig
        return am,cm
    def count(self):
        dp=self.prefix(self.k-1)
        return self.advance(dp,8*self.k-2,8*self.k+1).get((self.full,self.full),0)

def main():
    p=Model(4); m=Model(8)
    u={p.encode(key,2):val for key,val in p.prefix(2).items()}
    assert u=={m.encode(key,2):val for key,val in m.prefix(2).items()}
    states=list(sorted(u));idx={s:i for i,s in enumerate(states)};M=[]
    for s in states:
        row={m.encode(key,3):val for key,val in m.advance({m.decode(s,2):1},22,29,3).items()}
        assert row=={m.encode(key,4):val for key,val in m.advance({m.decode(s,3):1},30,37,4).items()}
        for t in sorted(row):
            if t not in idx:idx[t]=len(states);states.append(t)
        M.append({idx[t]:v for t,v in row.items()})
    U=[u.get(s,0) for s in states]
    V=[p.advance({p.decode(s,2):1},22,33).get((p.full,p.full),0) for s in states]
    assert len(states)==40 and sum(map(len,M))==735
    assert sum(U)==9372 and sum(V)==272
    # Stable lumping: equal suffix weights and equal sums into every block.
    G={}
    for i in range(len(V)):G.setdefault(V[i],[]).append(i)
    G=list(G.values())
    while True:
        H=[]
        for b in G:
            D={}
            for i in b:
                sig=tuple(sum(M[i].get(j,0) for j in c) for c in G)
                D.setdefault(sig,[]).append(i)
            H.extend(D.values())
        if len(G)==len(H):break
        G=H
    U=[sum(U[i] for i in b) for b in G]
    V=[V[b[0]] for b in G]
    Q=[[sum(M[b[0]].get(j,0) for j in c) for c in G] for b in G]
    assert U==[2524,1050,1156,1466,742,342,742,342,342,666]
    assert V==[0,7,4,11,8,14,10,3,18,13]
    assert Q==[[0,0,0,0,0,0,0,0,0,0],[4,2,3,4,1,2,1,2,2,1],[4,2,3,3,2,0,2,0,0,1],[12,5,4,6,4,1,4,1,1,3],[10,3,6,5,3,1,3,1,1,3],[8,4,6,8,2,4,2,4,4,2],[8,4,4,6,2,2,2,2,2,2],[4,2,1,2,1,0,1,0,0,1],[22,8,8,10,6,2,6,2,2,6],[18,7,6,8,4,1,4,1,1,5]]
    def mv(v):return [sum(c*x for c,x in zip(row,v)) for row in Q]
    vv=[V]
    for i in range(5):vv.append(mv(vv[-1]))
    assert all(a-27*b+47*c+31*d-52*e+16*f==0 for a,b,c,d,e,f in zip(*vv[::-1]))
    T=[1]+[Model(k).count() for k in range(1,9)]
    assert T==[1,4,100,2476,62084,1556988,39049108,979350028,24562064804]
    for k in range(5,9):assert T[k]==27*T[k-1]-47*T[k-2]-31*T[k-3]+52*T[k-4]-16*T[k-5]
    for k in range(4,9):assert sum(x*y for x,y in zip(U,vv[k-4]))==T[k]
    print('40 states, 735 arcs, 10-block quotient; exact recurrence certificate PASS')
    print('T[0:9] =',T)
if __name__=='__main__':main()
