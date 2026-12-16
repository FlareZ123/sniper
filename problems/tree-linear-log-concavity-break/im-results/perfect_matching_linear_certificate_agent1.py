"""Exact checks for perfect-matching linear-distance theorem, Agent 1.
Standard library only. Analytic convergence and inequalities are in the proof.
"""
from fractions import Fraction as F

def seed_message(lam, k):
    s = lam / (1 + lam)
    for _ in range(k):
        s = lam * (1+s)**2 / (lam + (1+s)**2)
    return s
assert seed_message(F(15000), 2) > 24
assert seed_message(F(16900), 2) < 25
assert F(37, 15000) < F(1, 3)
p0 = F(24, 25)
assert 2*p0*p0 > 1
assert p0/(1+p0) > F(48,100)
v = F(1,25)/(2*p0*p0-F(1,25)-1/(2*p0))
assert v < F(31193,1000000)
assert v/(3*p0*p0) < F(12,1000)
assert F(2,3)*v < F(22,1000)
A = F(48,100)*F(1,2)*(1-F(12,1000)/F(19,100)**2)*(1-F(22,1000)/F(19,100)**2)
B = (F(1,2)*F(12,1000)+F(52,100)*F(22,1000))/F(29,100)**2
assert A-2*F(1,1000) > (B+F(1,1000))**2
assert (28+F(100,51))/30 == 1-F(1,765)
J = 2**19-1
assert J > 30*16900
assert F(J, 2*16900+J) > F(15,16)
assert F(15000)/(1+F(16900,601**2)) > 14000
assert F(16900,14001)<2
assert F(15000,3)==5000
assert F(1,5001)<F(1,1000)
assert F(15,16*74)>F(1,80)
print('Rational mass-gap constants:', A, B, 'gap after TV =', A-2*F(1,1000)-(B+F(1,1000))**2)
print('All rational inequalities passed.')

class Tree:
    def __init__(self):
        self.edges=[]; self.match=[]; self.n=0
    def vertex(self):
        v=self.n; self.n+=1; return v
    def edge(self,u,v,match=False):
        self.edges.append((u,v))
        if match:self.match.append((u,v))
    def seed(self,k):
        a,b=self.vertex(),self.vertex(); self.edge(a,b,True)
        if k:
            for _ in range(2):self.edge(b,self.seed(k-1))
        return a
    def T(self,h):
        if h==0:return self.seed(2)
        a=self.vertex(); self.edge(a,self.T(h-1)); self.edge(a,self.S(h-1),True); return a
    def S(self,h):
        a=self.vertex()
        for _ in range(2): self.edge(a,self.T(max(0,h-1)))
        return a
    def U(self,h):
        a=self.vertex();self.edge(a,self.T(h));self.edge(a,self.T(h));self.edge(a,self.S(h),True);return a
    def label(self):
        u,v=self.vertex(),self.vertex();self.edge(u,v,True);return u,v
    def arrow(self,a,b):self.edge(a[0],b[1])
    def comb(self,c,m,rev):
        old=c
        for _ in range(m):
            x,y=self.label(),self.label()
            if rev:self.arrow(old,x);self.arrow(x,y)
            else:self.arrow(x,old);self.arrow(y,x)
            old=x
    def module(self):
        c=self.label();self.comb(c,18,False);self.comb(c,18,True);return c
    def check(self):
        deg=[0]*self.n;adj=[[] for _ in deg];covered=[]
        assert len(self.edges)==self.n-1
        for u,v in self.edges:deg[u]+=1;deg[v]+=1;adj[u].append(v);adj[v].append(u)
        assert max(deg)<=3
        seen={0};stack=[0]
        while stack:
            for w in adj[stack.pop()]:
                if w not in seen:seen.add(w);stack.append(w)
        assert len(seen)==self.n
        for u,v in self.match:covered.extend((u,v))
        assert sorted(covered)==list(range(self.n))
        return deg

for h in range(5):
    t=Tree(); t.U(h); n=t.n; deg=t.check(); assert n==60*2**h-2
    target=next(j for j,d in enumerate(deg) if d==1)
    v,l=t.vertex(),t.vertex();t.edge(v,l,True)
    before=t.n; a=t.seed(5);t.edge(v,a)
    degree=[0]*t.n
    for u,w in t.edges:degree[u]+=1;degree[w]+=1
    leaf=next(j for j in range(before+2,before+2+62) if degree[j]==1)
    t.edge(v,target)
    old=None; M=3
    for _ in range(M):
        c=t.module()
        if old is None:t.edge(leaf,c[1])
        else:t.arrow(old,c)
        old=c
    t.check();assert t.n==n+128+146*M
print('Explicit matching, degree, connectivity and order checks passed for h=0,...,4.')
