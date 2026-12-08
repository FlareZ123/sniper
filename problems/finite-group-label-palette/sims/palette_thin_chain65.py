#!/usr/bin/env python3
"""One double port forces arbitrarily many aligned cut pairs. Stdlib replay.
The proof is analytic; finite instances check the exact response and lift.
"""
from collections import defaultdict
from itertools import combinations,product


def components(V,E):
    a={u:[] for u in V}
    for u,v in E:
        if u in a and v in a:a[u].append(v);a[v].append(u)
    out=[]; unseen=set(V)
    while unseen:
        u=min(unseen);unseen.remove(u);q=[u]
        for x in q:
            for y in a[x]:
                if y in unseen:unseen.remove(y);q.append(y)
        out.append(set(q))
    return out


def parity(V,E,p):
    adj={u:[] for u in V}; p=dict(p); z=[0]*len(E); unseen=set(V)
    for i,(u,v) in enumerate(E):adj[u].append((v,i));adj[v].append((u,i))
    while unseen:
        u=min(unseen);unseen.remove(u);q=[u];par={}
        for x in q:
            for y,i in adj[x]:
                if y in unseen:unseen.remove(y);q.append(y);par[y]=(x,i)
        for y in reversed(q[1:]):
            x,i=par[y];z[i]=p[y];p[x]^=p[y]
        if p[u]:return None
    return z


class Model:
    def __init__(self):self.c=[];self.E=[];self.kind=[];self.reservoir={};self.names={}
    def root(self,c=0):self.c.append(c);return len(self.c)-1
    def edge(self,u,v,k='v'):self.E.append((u,v));self.kind.append(k);return len(self.E)-1
    def block(self,p):
        if p==3:
            n=4; E=list(combinations(range(4),2)); c=[0,0,0,1]
        else:
            assert p==5;n=8;E=[(4*j+i,4*j+(i+1)%4) for j in range(2) for i in range(4)]+[(i,i+4) for i in range(4)]
            c=[(i+j)%2 for j in range(2) for i in range(4)]
            for i in (0,1,2):c[i]^=1
        V=[self.root(x) for x in c];P=[]
        for u,v in E:
            if c[u]!=c[v]:self.edge(V[u],V[v],'g')
            else:
                w=self.root(1-c[u]);V.append(w);P.append(w)
                self.edge(V[u],w,'g');self.edge(V[v],w,'g')
        assert len(P)==p
        return set(V),P
    def attach(self,u,B,ports,protect=False):
        ids=[self.edge(u,v) for v in ports]
        if protect:self.reservoir[u]=(B,ids)
    def build(self,h):
        assert h>=2
        B,P=self.block(3);self.names['S:c1']=P[0]
        x=self.root();w=self.root();self.x=x
        self.names['S:a']=self.names['S:b']=x
        self.attach(x,B,P[1:],True);self.edge(x,w)
        prev=None
        for i in range(1,h):
            d=self.root();self.names[f'S:d{i}']=d
            if i==1:self.edge(w,d);self.edge(w,d)
            else:self.attach(d,*prev)
            B,P=self.block(3 if i==h-1 else 5);self.names[f'S:c{i+1}']=P[0]
            self.attach(d,B,P[1:3],True);prev=(B,P[3:])
        self.S=set(range(len(self.c)))
        stable=['a','b']+[f'd{i}' for i in range(1,h)]
        art=[f'c{i}' for i in range(2,h+1)]+['c1']
        prev=None
        for i,v in enumerate(stable):
            B,P=self.block(3 if i in (0,h) else 5);self.names['T:'+v]=P[0]
            if prev is not None:self.attach(prev,B,P[1:3],True)
            if i<h:
                prev=self.root();self.names['T:'+art[i]]=prev
                self.attach(prev,B,P[1:3] if i==0 else P[3:])
        self.T=set(range(len(self.c)))-self.S
        self.cut=[];self.labels=['a','b']+[v for i in range(1,h) for v in (f'c{i}',f'd{i}')]+[f'c{h}']
        for name in self.labels:self.cut.append(self.edge(self.names['S:'+name],self.names['T:'+name]))
        self.d=[0]*len(self.c)
        for u,v in self.E:self.d[u]+=1;self.d[v]+=1
        assert set(self.d)=={3,5} and len(self.S)%2==len(self.T)%2==1
        assert len(self.c)%4==2 and len(self.cut)==2*h+1
        assert all(self.c[u]!=self.c[v] for (u,v),k in zip(self.E,self.kind) if k=='g')
        self.p={u:((d-1)//2+(u in self.S))%2 for u,d in enumerate(self.d)}
        self.cuts=set(self.cut)
        self.rep=set(self.reservoir)
        return self
    def prepare(self):
        self.profiles={}
        for x in set(self.names.values()):
            shore=self.S if x in self.S else self.T
            internal=[e for i,e in enumerate(self.E) if i not in self.cuts and e[0] in shore]
            groups=[]
            for C in components(shore-{x},internal):
                t=sum((u==x and v in C) or (v==x and u in C) for u,v in internal)
                ec=sum(u in C and v in C for u,v in internal)
                cm=sum(1<<j for j,i in enumerate(self.cut) if any(u in C for u in self.E[i]))
                p=(t+sum(self.p[u] for u in C)+ec+(cm.bit_count() if shore==self.T else 0))%2
                groups.append((t,p,cm))
            xm=sum(1<<j for j,i in enumerate(self.cut) if x in self.E[i]);self.profiles[x]=(xm,groups)
    def highset(self,x,A):
        xm,groups=self.profiles[x];cutred=(A&xm).bit_count() if x in self.S else (xm&~A).bit_count()
        lo=hi=cutred
        for t,p,m in groups:
            p^=(A&m).bit_count()%2
            lo+=p;hi+=t-((t-p)%2)
        f=int(x in self.S);assert lo%2==self.p[x] and hi%2==self.p[x]
        return {((2*r-self.d[x]-(2*f-1))//4)%2 for r in range(lo,hi+1,2)}
    def test_subsets(self):
        q=len(self.cut);N=0
        for A in range(1,1<<q):
            if A.bit_count()%2==0:continue
            live=[self.E[i] for j,i in enumerate(self.cut) if A>>j&1]
            ok=all(1 in self.highset(u,A) or 1 in self.highset(v,A) for u,v in live)
            assert ok==(A==(1<<q)-1),(A,self.labels,live);N+=1
        return N
    def full(self):
        bits=[None]*len(self.E);need=self.p.copy()
        for i in self.cut:
            u,v=self.E[i];assert u in self.S and v in self.T;bits[i]=1;need[u]^=1
        for V in (self.S,self.T):
            ids=[i for i,(u,v) in enumerate(self.E) if u in V and v in V]
            p={u:need[u] for u in V}
            for i in ids:p[self.E[i][1]]^=1
            ans=parity(V,[self.E[i] for i in ids],p);assert ans is not None
            for i,b in zip(ids,ans):bits[i]=b
        def high(x):
            r=sum(bits[i] if u==x else 1-bits[i] for i,(u,v) in enumerate(self.E) if x in (u,v))
            f=int(x in self.S);assert r%2==self.p[x]
            return ((2*r-self.d[x]-(2*f-1))//4)%2
        for x,(B,ids) in self.reservoir.items():
            if high(x):continue
            i,j=ids;u,v=[b if a==x else a for a,b in (self.E[i],self.E[j])]
            red=lambda k:bits[k] if self.E[k][0]==x else 1-bits[k]
            assert red(i)==red(j)
            adj=defaultdict(list)
            for k,(a,b) in enumerate(self.E):
                if a in B and b in B:adj[a].append((b,k));adj[b].append((a,k))
            par={u:None};Q=[u]
            for a in Q:
                for b,k in adj[a]:
                    if b not in par:par[b]=(a,k);Q.append(b)
            assert v in par
            bits[i]^=1;bits[j]^=1
            while v!=u:v,k=par[v];bits[k]^=1
            assert high(x)==1
        assert all(high(u) or high(v) for i in self.cut for u,v in [self.E[i]])
        return bits
    def mincut_test(self):
        for k in (0,1,2):
            for gone in combinations(range(len(self.E)),k):
                E=[e for i,e in enumerate(self.E) if i not in gone]
                assert len(components(range(len(self.c)),E))==1


def branch_model(c0,c1,B0,B1,extra):
    # root vertices 0,1; branch K-originals 2=x,3=y,4=w,5=z.
    if c0==c1:
        E=[(0,2),(2,4),(4,3),(4,5),(3,1)]; pairs=[(2,5),(5,3)]
        cols=[c0,c1,1-c0,1-c1,c0,1-c0]
    else:
        E=[(0,2),(2,4),(4,5),(5,3),(3,1)]; pairs=[(2,4),(5,3)]
        cols=[c0,c1,1-c0,1-c1,c0,1-c0]
    if not B0:pairs.append((2,2))
    if not B1:pairs.append((3,3))
    if extra:pairs.append((4,4))
    for u,v in pairs:
        a=len(cols);b=a+1;cols.extend((0,1));E.extend(((u,a),(a,b),(b,v)))
    return E,cols,len(pairs)


def local_responses(c0,c1,B0,B1,extra):
    E,c,P=branch_model(c0,c1,B0,B1,extra);R={}
    # Opposite outer labels on each degree-two pair are necessary and sufficient;
    # its common middle label is free, fix it to 1 without loss for root response.
    for raw in product(range(2),repeat=5+P):
        bits=list(raw[:5])
        for z in raw[5:]:bits.extend((z,0,1-z))
        W=[0]*len(c)
        for (u,v),b in zip(E,bits):W[u]+=1+2*b;W[v]+=1+2*b
        if any(W[u]%4==W[v]%4 for u,v in E if 2<=u<6 and 2<=v<6):continue
        assert bits[0]^bits[4]==(1^c0^c1)
        R.setdefault((bits[0],bits[4]),{})[(W[2]%8,W[3]%8)]=bits
    return E,c,R


def branch_test():
    count=0
    for c0,c1,B0,B1,extra in product(range(2),repeat=5):
        E,c,R=local_responses(c0,c1,B0,B1,extra)
        for f0,f1,a0,a1 in product(range(2),repeat=4):
            for b0 in (0,1):
                b1=1-b0;z0=b0^c0;z1=b1^c1
                W0=(2+4*B0+(-1)**c0*(2*f0-1)+4*a0)%8
                W1=(2+4*B1+(-1)**c1*(2*f1-1)+4*a1)%8
                ok=any(x!=W0 and y!=W1 for x,y in R[z0,z1])
                aligned=f0!=f1 and b0==f0
                assert ok==(not aligned or (a0,a1)!=(0,0));count+=1
    return count


def literal_lift(M,bits):
    n=len(M.c);c=M.c.copy();E=[];z=[];W=[]
    for x,d in enumerate(M.d):
        r=sum(bits[i] if u==x else 1-bits[i] for i,(u,v) in enumerate(M.E) if x in (u,v))
        W.append((2*d+(-1)**c[x]*(2*r-d))%8)
    # Choose the optional center cycle to make the half-degree sum odd.
    # Every private terminal cycle toggles the branch half-degree sum;
    # external degree-two pairs contribute zero modulo two.
    Btotal=(sum(d//2 for d in M.d)+sum((1-(M.d[u]//2)%2)+(1-(M.d[v]//2)%2)
            for (u,v),k in zip(M.E,M.kind) if k=='v'))%2
    extra_id=M.kind.index('v') if Btotal==0 else -1
    for i,((u,v),k) in enumerate(zip(M.E,M.kind)):
        if k=='g':
            b=bits[i]^c[u];assert b==(1-bits[i])^c[v];E.append((u,v));z.append(b);continue
        B0=(M.d[u]//2)%2;B1=(M.d[v]//2)%2
        e,cc,R=local_responses(c[u],c[v],B0,B1,int(i==extra_id))
        a0=bits[i]^c[u];a1=(1-bits[i])^c[v]
        ans=next((b for (w0,w1),b in R[a0,a1].items() if w0!=W[u] and w1!=W[v]),None);assert ans is not None
        mp=[u,v]+list(range(len(c),len(c)+len(cc)-2));c.extend(cc[2:]);E.extend((mp[a],mp[b]) for a,b in e);z.extend(ans)
    d=[0]*len(c);Sums=[0]*len(c)
    for (u,v),b in zip(E,z):
        d[u]+=1;d[v]+=1;Sums[u]+=1+2*b;Sums[v]+=1+2*b
    assert all(Sums[u]%8!=Sums[v]%8 for u,v in E)
    assert all(Sums[x]%8==W[x] for x in range(n))
    assert len(set(tuple(sorted(e)) for e in E))==len(E)
    assert all(c[u]!=c[v] for u,v in E if d[u]%2==d[v]%2)
    assert sum(c)%2==0 and sum(x//2 for x in d)%2==1
    return len(c),len(E)


if __name__=='__main__':
    print('exact branch response profiles:',branch_test())
    for h in range(2,7):
        M=Model().build(h);M.prepare();N=M.test_subsets();bits=M.full()
        if h<=4:M.mincut_test()
        print('h, roots, cut, tested odd subsets, lifted vertices/edges:',h,len(M.c),len(M.cut),N,literal_lift(M,bits))
