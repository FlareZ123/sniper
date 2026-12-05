from itertools import product, permutations
from collections import defaultdict
from functools import lru_cache

class Group:
    def __init__(self, elems, op):
        self.elems=list(elems); self.n=len(self.elems); idx={x:i for i,x in enumerate(elems)}
        self.mul=[[idx[op(a,b)] for b in elems] for a in elems]
        self.inv=[next(j for j in range(self.n) if self.mul[i][j]==0 and self.mul[j][i]==0) for i in range(self.n)]
        self.heap=[[[self.mul[self.mul[i][self.inv[j]]][k] for k in range(self.n)] for j in range(self.n)] for i in range(self.n)]
        assert all(self.mul[0][i]==i==self.mul[i][0] for i in range(self.n))
    def subgroup(self,gen):
        S={0}; frontier=[0]; gen=list(gen)
        while frontier:
            a=frontier.pop()
            for b in gen:
                c=self.mul[a][b]
                if c not in S: S.add(c);frontier.append(c)
        return S
    def pow(self,a,p):
        b=0
        for _ in range(p):b=self.mul[b][a]
        return b
    def p_rank(self,J,p,inactive):
        comm=[self.mul[self.mul[self.mul[a][b]][self.inv[a]]][self.inv[b]] for a in J for b in J]
        kill=[self.mul[self.mul[a][b]][self.inv[a]] for a in J for b in inactive]
        N=self.subgroup(comm+[self.pow(a,p) for a in J]+kill)
        q=len(J)//len(N); r=0
        while q>1:
            assert q%p==0;q//=p;r+=1
        return r

def cyclic(m):return Group(list(range(m)),lambda a,b:(a+b)%m)
def klein():return Group(list(range(4)),lambda a,b:a^b)
def dihedral(m):return Group(list(product(range(2),range(m))),lambda a,b:((a[0]+b[0])%2,(a[1]+(-1)**a[0]*b[1])%m))
def sym3():return Group(list(permutations(range(3))),lambda a,b:tuple(a[b[i]] for i in range(3)))
def quaternion():
    def op(a,b):
        s,u=a;t,v=b
        neg=(u==v!=0 or u!=0 and v!=0 and (u,v) in [(2,1),(3,2),(1,3)])
        return ((s+t+neg)%2,u^v)
    return Group(list(product(range(2),range(4))),op)

def close(gens,op):
    S=set(gens); seen=set()
    while True:
        old=list(S); out=set()
        for a,b,c in product(old,repeat=3):
            if (a,b,c) in seen:continue
            seen.add((a,b,c));out.add(op(a,b,c))
        if out<=S:return S
        S.update(out)
        assert len(S)<=300

class Terms:
    def __init__(self,G,p,n):
        self.G=G;self.p=p;self.n=n
        self.tuples=list(product(range(G.n),repeat=n))
        rows=[tuple(a[i] for a in self.tuples) for i in range(n)]
        std=[tuple(int(i==j) for j in range(n)) for i in range(n)]
        P=list(zip(rows,std)); base=P[0]
        S={base};front=[base]
        while front:
            a=front.pop()
            for b in P[1:]:
                c=self.pop(a,base,b)
                if c not in S:S.add(c);front.append(c)
        self.T=sorted(S);self.ti={x:i for i,x in enumerate(self.T)}
        self.proj=[self.ti[x] for x in P]
    def add(self,a,b,c):return tuple((x-y+z)%self.p for x,y,z in zip(a,b,c))
    def hop(self,a,b,c):return tuple(self.G.heap[x][y][z] for x,y,z in zip(a,b,c))
    def pop(self,x,y,z):return (self.hop(x[0],y[0],z[0]),self.add(x[1],y[1],z[1]))
    @lru_cache(None)
    def ternary(self,x,y,z):return self.ti[self.pop(self.T[x],self.T[y],self.T[z])]
    def diagnostic(self,active,only=None):
        G,p,n=self.G,self.p,self.n
        types={}
        for i,a in enumerate(self.tuples):
            if only is not None and a not in only:continue
            mask=tuple(t[0][i] in active for t in self.T)
            types.setdefault(mask,(a,i))
        D=[0]*len(self.T); checks=0; nonabelian=0
        for mask,(a,ix) in types.items():
            I=[i for i in range(n) if a[i] in active]
            mixed=any(mask) and not all(mask)
            if mixed:
                Y={t[0][ix] for t in self.T}
                z=next(y for y in Y if y not in active)
                J={G.mul[G.inv[z]][y] for y in Y}
                inactive={G.mul[G.inv[z]][y] for y in Y if y not in active}
                assert G.subgroup(J)==J
                rank=G.p_rank(J,p,inactive);d=len(I)-rank
                nonabelian+=int(any(G.mul[u][v]!=G.mul[v][u] for u in J for v in J))
            else:d=0
            assert d>=0
            for t in range(len(self.T)):
                if mixed and mask[t]:D[t]+=d
            localstd=[tuple(int(i==j) for j in I) for i in range(n)]
            def localop(x,y,z):
                t=self.ternary(x[0],y[0],z[0])
                return (t,self.add(x[1],y[1],z[1]) if mask[t] else (0,)*len(I))
            loc=close(list(zip(self.proj,localstd)),localop)
            fiber=defaultdict(set)
            for t,b in loc:fiber[t].add(b)
            for t in range(len(self.T)):
                assert len(fiber[t])==p**(d if mixed and mask[t] else 0),(G.n,p,n,a,t,d,len(fiber[t]))
                checks+=1
        return len(self.T),len(types),checks,sum(p**d for d in D),nonabelian

if __name__=='__main__':
    cases=[('C2',cyclic(2)),('C3',cyclic(3)),('C4',cyclic(4)),('C6',cyclic(6)),('V4',klein()),('S3',sym3()),('D8',dihedral(4)),('Q8',quaternion())]
    totals=[0,0,0]
    for name,G in cases:
        for p in (2,3):
            T=Terms(G,p,2)
            for active in ({0},set(range(1,G.n)),set(range(0,G.n,2))):
                t,m,ch,sz,na=T.diagnostic(active)
                totals[0]+=m;totals[1]+=ch;totals[2]+=na
                print(name,p,2,sorted(active),t,m,ch,sz,na)
    for name,G,p in [('C2',cyclic(2),2),('V4',klein(),2),('C3',cyclic(3),3)]:
        T=Terms(G,p,3)
        for active in ({0},set(range(1,G.n)),set(range(0,G.n,2))):
            t,m,ch,sz,na=T.diagnostic(active)
            totals[0]+=m;totals[1]+=ch;totals[2]+=na
            print(name,p,3,sorted(active),t,m,ch,sz,na)
    for name,G in [('D8',dihedral(4)),('Q8',quaternion())]:
        T=Terms(G,2,3)
        full={a for a in T.tuples if len(G.subgroup(G.mul[G.inv[a[0]]][v] for v in a))==G.n and 0 not in a}
        a=min(full)
        for active in (set(range(1,G.n)),{0,1,2},set(range(0,G.n,2))):
            t,m,ch,sz,na=T.diagnostic(active,{a})
            totals[0]+=m;totals[1]+=ch;totals[2]+=na
            print(name,2,3,'selected full nonabelian',a,sorted(active),t,m,ch,na)
    for p in (2,3):
        for m in (4,6):
            T=Terms(cyclic(m),p,2);Q=Terms(cyclic(2),p,2)
            a=T.diagnostic(set(range(0,m,2)));b=Q.diagnostic({0})
            assert a[3]*b[0]==b[3]*a[0]
    print('PASS gate types, local fibers, nonabelian full cosets, quotient index',totals)
