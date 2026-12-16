"""Exact bounded exterior search, with literal n=11 and n=159 certificates."""
from itertools import combinations, product

def walk(seq, A):
    for c in seq:
        if A >> c & 1:
            return None
        A = 31 ^ A ^ (1 << c)
    return A

class Exterior:
    def __init__(self, m, p):
        assert m >= 2 and m % 2 == 0 and sorted(p) == list(range(m+1))
        self.m = m
        self.p = list(p)
        self.internal = 2*m+1
        self.edges = []
        self.incid = [[] for _ in range(self.internal+9)]
        self.groups, self.layers = [], []
        def edge(u, v):
            i = len(self.edges)
            self.edges.append((u,v))
            self.incid[u].append(i)
            self.incid[v].append(i)
            return i
        def path(seq, start, end):
            layers = []
            for u,v in zip([None]+seq, seq+[None]):
                if u is None:
                    q = [edge(start+j,v) for j in range(2)]
                elif v is None:
                    q = [edge(u,end+j) for j in range(2)]
                else:
                    q = [edge(u,v) for j in range(2)]
                layers.append(q)
            self.layers.append(layers)
            self.groups.extend((layers[0], layers[-1]))
        path(list(range(m)), self.internal, self.internal+2)
        path(list(range(m,2*m+1)), self.internal+4, self.internal+6)
        pos = {a:j for j,a in enumerate(p)}
        self.spokes = [edge(a,m+pos[a]) for a in range(m)]
        self.x = edge(m+pos[m],self.internal+8)
        self.spokes.append(self.x)
        assert all(len(q)==5 for q in self.incid[:self.internal])
        assert all(len(q)==1 for q in self.incid[self.internal:])
    def initial(self, seed):
        c = [-1]*len(self.edges)
        for layers,pair in zip(self.layers,[(1,2),[(1,2),(1,3),(3,4)][seed]]):
            for j,es in enumerate(layers):
                for i,col in zip(es,pair if j%2==0 else tuple(k for k in range(1,5) if k not in pair)):
                    c[i]=col
        for e in self.spokes:
            c[e]=0
        assert self.valid(c)
        return tuple(c)
    def valid(self,c):
        return all({c[i] for i in es}==set(range(5)) for es in self.incid[:self.internal])
    def paths(self,c,a,b):
        seen=set()
        for u in range(self.internal,len(self.incid)):
            e=self.incid[u][0]
            if e in seen or c[e] not in (a,b):
                continue
            seen.add(e)
            stack=[e]
            comp=[]
            while stack:
                f=stack.pop()
                comp.append(f)
                for v in self.edges[f]:
                    for g in self.incid[v]:
                        if c[g] in (a,b) and g not in seen:
                            seen.add(g)
                            stack.append(g)
            yield comp
    def switch(self,c,a,b,q):
        d=list(c)
        for e in q:
            d[e]=a+b-c[e]
        return tuple(d)
    def moves(self,c):
        count=0
        for a,b in combinations(range(5),2):
            for q in self.paths(c,a,b):
                count+=1
                yield self.switch(c,a,b,q),(a,b,q[0])
        assert count==18
    def classes(self,c):
        A,B,C,D=[sum(1<<c[e] for e in q) for q in self.groups]
        for a,b in product(range(5),repeat=2):
            if walk([a,c[self.x],b],A)==B and walk([a,b],C)==D:
                return [c[e] for e in self.spokes]+[a,b]
        return None
    def search(self,depth):
        def dfs(c,d,w):
            cs=self.classes(c)
            if cs is not None:
                return w,cs
            if d:
                for nxt,move in self.moves(c):
                    ans=dfs(nxt,d-1,w+[move])
                    if ans is not None:
                        return ans
            return None
        for seed in range(3):
            ans=dfs(self.initial(seed),depth,[])
            if ans is not None:
                return seed,ans
        return None
    def orders(self):
        m=self.m
        return [m+1,m,m+2]+list(range(m-1,-1,-1)),[m+1,m+2]+self.p[::-1]
    def check_classes(self,cs):
        assert cs is not None
        for L in self.orders():
            for col in range(5):
                t=[j for j,x in enumerate(L) if cs[x]==col]
                assert t
                assert all(((v-u)%len(L) or len(L))%2==1 for u,v in zip(t,t[1:]+[t[0]]))

def core_edges(p,r):
    m=len(p)-1
    C=[r[j] for j in p]
    E={frozenset(e) for e in list(zip(C,C[1:]+C[:1]))+[(0,r[j]) for j in (0,m-1,m)]+[(r[j],r[j+1]) for j in range(1,m-1,2)]}
    assert len(E)==3*(m+2)//2
    assert all(sum(x in e for e in E)==3 for x in [0]+r)
    return E

def short_support(R,B):
    adj=[{a:[L[j-1],L[(j+1)%len(L)]] for j,a in enumerate(L)} for L in (R,B)]
    for a in R:
        def go(q,k):
            if len(q)==k:
                return a in adj[(k-1)%2][q[-1]]
            return any(go(q+[b],k) for b in adj[(len(q)-1)%2][q[-1]] if b not in q)
        if any(go([a],k) for k in (2,4,8)):
            return True
    return False

def interval(R,B):
    n=len(R)
    pos={a:i for i,a in enumerate(B)}
    for s in range(n):
        U=set()
        for k in range(1,n-1):
            U.add(pos[R[(s+k-1)%n]])
            if k>=2 and sum((j+1)%n not in U for j in U)==1:
                return True
    return False

P=[17,46,85,146,79,37,24,112,58,133,113,156,100,43,155,114,99,0,153,78,80,62,35,74,110,48,71,91,151,96,42,111,56,19,5,31,60,65,119,107,139,84,144,150,61,148,18,88,137,25,4,39,9,30,130,145,22,52,94,2,23,135,103,63,50,116,106,143,95,127,124,45,108,3,115,27,121,89,29,14,12,97,142,38,70,54,118,105,13,55,51,138,128,36,136,120,44,15,102,41,53,34,147,134,90,67,47,69,7,140,64,82,33,123,98,21,68,104,40,117,92,154,81,132,73,141,87,122,125,93,77,6,83,129,16,72,26,59,149,126,76,101,86,109,1,11,66,152,28,8,20,75,131,10,57,49,32]
RAW=[3,33,118,104,127,143,46,69,28,125,24,32,97,89,98,80,43,20,131,144,27,62,121,117,14,128,41,102,29,99,124,142,21,65,76,155,84,15,94,126,59,78,147,7,81,106,19,71,152,22,113,87,120,77,92,88,145,23,12,40,141,133,156,114,67,140,31,72,61,70,93,151,42,53,154,26,37,47,158,16,157,55,66,45,136,18,35,51,130,100,73,150,57,48,119,109,148,96,63,9,8,36,79,115,60,90,111,138,105,34,153,146,13,4,5,103,112,58,91,139,82,101,50,64,107,49,38,108,85,44,123,25,54,11,74,116,83,129,86,137,68,52,95,110,135,122,17,75,132,39,134,149,30,159,56,10,1]

def check(p,moves,counts,cap):
    g=Exterior(len(p)-1,p)
    c=g.initial(0)
    for a,b,e in moves:
        q=next(q for q in g.paths(c,a,b) if e in q)
        c=g.switch(c,a,b,q)
        assert g.valid(c)
        assert sum(1 for _ in g.moves(c))==18
    cs=g.classes(c)
    g.check_classes(cs)
    assert [cs.count(i) for i in range(5)]==counts and cs[-2:]==cap
    assert g.search(2) is None
    print("n",len(p)+2,"counts",counts,"cap",cap)
    return g

if __name__=="__main__":
    small=[6,8,2,3,0,5,1,7,4]
    sr=list(range(10,2,-1))+[1]
    assert sorted(RAW)==[1,3,4,5]+list(range(7,160))
    E=core_edges(small,sr)
    F=set(range(11,160))
    L=core_edges(P,RAW)
    assert len(F)==149 and sum(len(e&F)==1 for e in L)==3
    assert {frozenset(6 if x in F else x for x in e) for e in L if not e<=F}==E
    g=check(small,[(0,1,0),(0,3,14),(2,3,1)],[3,5,1,1,1],[4,1])
    g=check(P,[(0,1,0),(0,3,0),(0,2,1)],[67,11,19,61,1],[4,2])
    assert not short_support(*g.orders()) and not interval(*g.orders())
    print("PASS: literal covers, depth-two exclusion, odd three-cut, no short support or interval")
