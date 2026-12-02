#!/usr/bin/env python3
"""Exact structural diagnostics for the equality-layer common-ring theorem.
Standard library only. Heavy bags are contracted ONLY for enumerating cheap
cuts of explicit witnesses; the original scramble hitting argument is analytic.
This is not a solver for the general MSO algorithm.
"""
from collections import Counter, defaultdict
from itertools import combinations
from random import Random

RNG = Random(400120226)
C = Counter()


def bits(s):
    while s:
        q = s & -s
        yield q.bit_length() - 1
        s ^= q


def mask(vs):
    return sum(1 << v for v in set(vs))


class Graph:
    def __init__(self, n):
        self.n = n
        self.full = (1 << n) - 1
        self.a = [[0] * n for _ in range(n)]

    def add_vertex(self):
        for row in self.a:
            row.append(0)
        self.a.append([0] * (self.n + 1))
        self.n += 1
        self.full = (1 << self.n) - 1
        return self.n - 1

    def add(self, u, v, w=1):
        assert u != v and w > 0
        self.a[u][v] += w
        self.a[v][u] += w

    def edges(self, a, b):
        return sum(self.a[u][v] for u in bits(a) for v in bits(b))

    def table(self):
        d = list(map(sum,self.a))
        f = [0] * (1 << self.n)
        for s in range(1,len(f)):
            q=s&-s; u=q.bit_length()-1; rem=s^q
            f[s]=f[rem]+d[u]-2*sum(self.a[u][v] for v in bits(rem))
        return f

    def connected(self,s):
        if not s:return False
        seen=s&-s
        while True:
            new=seen
            for u in bits(seen):
                for v in bits(s^seen):
                    if self.a[u][v]:new|=1<<v
            if new==seen:return seen==s
            seen=new


def subs(s):
    u=s
    while True:
        yield u
        if not u:return
        u=(u-1)&s


def lattice(g,cell,left,right,t):
    """All local mincuts; determine full masks from adjacent ideal capacity."""
    vals=[(g.edges(s,cell^s),s) for s in subs(cell) if s&left==left and not s&right]
    val=min(a for a,s in vals)
    if val!=t:return val,[cell],[],[]
    shores=[s for a,s in vals if a==val]
    low=cell; high=0
    for s in shores:low&=s;high|=s
    free=high^low
    cls=defaultdict(int)
    for v in bits(free):
        cls[tuple(bool(s>>v&1) for s in shores)]|=1<<v
    full=[]
    for sig,d in cls.items():
        assert g.connected(d)
        u=cell
        for s,yes in zip(shores,sig):
            if yes:u&=s
        l=u^d; r=cell^u
        assert l in shores and u in shores
        m=g.edges(l,d)
        assert g.edges(d,r)==m and g.edges(l,r)==t-m and 0<m<=t
        C['local free classes']+=1
        if m==t:full.append((u,d))
        else:C['light classes']+=1
    full.sort(key=lambda x:x[0].bit_count())
    minima=[low]+[u for u,d in full]
    ds=[d for u,d in full]
    assert all(a&b==a and a!=b for a,b in zip(minima,minima[1:]))
    layers=[minima[0]]+[b^a for a,b in zip(minima,minima[1:])]+[cell^minima[-1]]
    assert all(layers) and sum(layers)==cell
    assert left&layers[0]==left and right&layers[-1]==right
    for i,j in combinations(range(len(layers)),2):
        assert g.edges(layers[i],layers[j])==(t if j==i+1 else 0)
    for s in shores:
        inc=[d&s==d for d in ds]
        assert inc==sorted(inc,reverse=True)
    C['full classes']+=len(full);C['local minimum shores']+=len(shores)
    return val,layers,minima,ds


def charge_screen(t,ntries):
    # Each cell has t distinct ports to either neighbor. Every actual
    # all-forbidden witness must obey touch(F)<=d(F) for forbidden F.
    for _ in range(ntries):
        g=Graph(6*t);cells=[mask(range(i*2*t,(i+1)*2*t)) for i in range(3)]
        M=[]
        for i in range(3):
            for j in range(t):
                u=i*2*t+t+j;v=((i+1)%3)*2*t+j
                g.add(u,v);M.append((1<<u)|(1<<v))
        for cell in cells:
            for u,v in combinations(bits(cell),2):
                if RNG.random()<0.57:g.add(u,v,RNG.randint(1,2*t+1))
        if not g.connected(g.full):continue
        f=g.table();bad=False
        for s in range(1,g.full):
            if f[s]>2*t:continue
            if sum(bool(s&m) for m in M)>f[s] and sum(bool((g.full^s)&m) for m in M)>f[s]:
                bad=True;break
        C['triangular charge screens']+=1
        if bad:C['charge rejections']+=1;continue
        for i,cell in enumerate(cells):
            assert g.connected(cell)
            ids=list(bits(cell));left=mask(ids[:t]);right=mask(ids[t:])
            val,*_=lattice(g,cell,left,right,t);assert val>=t
        C['charge survivors']+=1


def classify(g,cells,ports,eggs,t):
    f=g.table();cheap=[s for s,d in enumerate(f) if d<=2*t]
    ori={}
    for s in cheap:
        a=any(e&s==e for e in eggs);b=any(e&(g.full^s)==e for e in eggs)
        assert a!=b
        ori[s]=a
    assert all(not any(e&cell==e for e in eggs) for cell in cells)
    C['witness graphs']+=1; C['cheap shores']+=len(cheap)
    # All actual intercell edges are matching occurrences on distinct
    # actual port vertices. Here port labels are their unsplittable atoms.
    wm=mask(v for ls,rs in ports for v in bits(ls|rs))
    # A hitter contains one actual endpoint of each intercell occurrence.
    # The set of its atoms suffices for the membership refinement.
    Q=mask(next(bits(rs)) for ls,rs in ports)
    groups=defaultdict(list)
    for s in cheap:groups[s&wm].append(s)
    ringtraces=set();local=[];layers=[]
    for i,cell in enumerate(cells):
        assert g.connected(cell)
        val,lay,mins,ds=lattice(g,cell,*ports[i],t)
        assert val>=t
        local.append((val,lay,mins,ds));layers+=lay
    for i in range(3):
        j=(i+1)%3
        if local[i][0]==local[j][0]==t:
            tr=ports[i][1]|ports[j][0];ringtraces.update((tr,wm^tr))
    assert sum(layers)==g.full
    for i,j in combinations(range(len(layers)),2):
        assert g.edges(layers[i],layers[j])==(t if j-i in (1,len(layers)-1) else 0)
    def principal(ss):
        pos=0;neg=0
        pp=[s for s in ss if ori[s]];nn=[s for s in ss if not ori[s]]
        if not pp or not nn:return True
        pos=g.full
        for s in pp:pos&=s
        for s in nn:neg|=s
        return bool(pos&~neg)
    def refine(ss,depth,check_ports=True):
        pp=[s for s in ss if ori[s]];nn=[s for s in ss if not ori[s]]
        if not pp or not nn:return
        a=min(f[s] for s in pp);b=min(f[s] for s in nn)
        assert depth<=4*t+1
        if a==b==2*t:
            C['minimum lattice leaves' if check_ports else 'unmarked lattice leaves']+=1
            for x,y in combinations(ss,2):assert x&y in ss and x|y in ss
            if check_ports and not principal(ss):
                C['nonprincipal residual leaves']+=1
                assert ss[0]&wm in ringtraces
            return
        if a<2*t:
            z=g.full
            for s in pp:
                if f[s]==a:z&=s
            assert z in ss and ori[z] and f[z]==a
            tests=Q&z
            for u in bits(z):
                if g.edges(1<<u,g.full^z):tests|=1<<u
        else:
            z=0
            for s in nn:
                if f[s]==b:z|=s
            assert z in ss and not ori[z] and f[z]==b
            tests=Q&(g.full^z)
            for u in bits(g.full^z):
                if g.edges(1<<u,z):tests|=1<<u
        assert tests.bit_count()<=5*t
        kids=defaultdict(list)
        for s in ss:kids[s&tests].append(s)
        for child in kids.values():
            pa=[f[s] for s in child if ori[s]];na=[f[s] for s in child if not ori[s]]
            if pa and na:assert min(pa)+min(na)>a+b
            refine(child,depth+1,check_ports)
        C['bounded refinement nodes']+=1
    refine(cheap,0,False)  # exercise hitter-block tests before port marks
    for tr,ss in groups.items():refine(ss,0)
    # Exact canonical orientation equality on nonprincipal full port traces.
    for tr in ringtraces:
        ss=groups[tr]
        if principal(ss):continue
        C['nonprincipal full traces']+=1
        for s in ss:
            can=0
            for i,cell in enumerate(cells):
                lp,rp=ports[i];val,lay,mins,ds=local[i]
                if s&lp==lp and s&rp==rp:can|=cell
                elif not(s&lp) and not(s&rp):pass
                elif s&lp==lp:
                    j=sum(d&s==d for d in ds);can|=mins[j]
                else:
                    j=sum(d&s==0 for d in ds);can|=cell^mins[j]
            assert f[can]==2*t and can&wm==tr and ori[can]==ori[s]
            C['canonical orientation comparisons']+=1
    # Check every physical interval and reconstruct the single merge.
    n=len(layers);intervals=[]
    for i,j in combinations(range(n),2):
        s=sum(layers[i+1:j+1]);assert f[s]==2*t
        intervals.extend((s,g.full^s));C['physical interval pairs']+=1
    I=min((s for s in intervals if ori[s]),key=lambda s:sum(bool(s&b) for b in layers))
    inside=[bool(I&b) for b in layers]
    p=next(i for i in range(n) if inside[i] and not inside[i-1])
    q=next(i for i in range(n) if inside[i] and not inside[(i+1)%n])
    assert p!=q
    A=[];i=p
    while i!=q:A.append(i);i=(i+1)%n
    B=[];i=p
    while i!=q:i=(i-1)%n;B.append(i)
    def pside(i,j):
        l,r=sorted((i,j));s=sum(layers[l+1:r+1])
        return s if s&layers[p] else g.full^s
    for i,j in combinations(range(n),2):
        s=pside(i,j)
        if s&layers[q]:assert ori[s]
    merge=[];done=0;revB=list(reversed(B))
    for i in A:
        row=[ori[pside(i,j)] for j in revB]
        assert row==sorted(row,reverse=True)
        need=sum(row);assert need>=done
        merge+=revB[done:need];done=need;merge.append(i)
    merge+=revB[done:];idx={v:i for i,v in enumerate(merge)}
    for i in A:
        for j in B:
            assert ori[pside(i,j)]==(idx[j]<idx[i]);C['shuffle comparisons']+=1


def witness_ring(t,m,subdiv,leaves):
    # n=2m+1 heavy port bags. Strand eggs traverse m consecutive links.
    # Each link has t distinct endpoint pairs in the actual graph. Edges
    # subdivided on individual strands; pendant leaves lie in no egg.
    # No cheap cut can split a heavy bag (r parallel copies per pair).
    n=2*m+1;g=Graph(n);owner=[0]*m+[1]*m+[2]
    bds={m-1,2*m-1,n-1};paths={}
    for i in range(n):
        for j in range(t):
            v=(i+1)%n
            if i not in bds and subdiv and RNG.random()<subdiv and g.n<17:
                u=g.add_vertex();owner.append(owner[i]);g.add(i,u);g.add(u,v);paths[i,j]=(i,u,v)
            else:g.add(i,v);paths[i,j]=(i,v)
    for _ in range(leaves):
        if g.n>=18:break
        v=RNG.randrange(g.n);u=g.add_vertex();owner.append(owner[v]);g.add(u,v,RNG.randint(1,t))
    cells=[mask(i for i,x in enumerate(owner) if x==j) for j in range(3)]
    ports=[(1,1<<(m-1)),(1<<m,1<<(2*m-1)),(1<<(2*m),1<<(2*m))]
    # Both actual port groups of the singleton heavy cell share its atom;
    # they are disjoint actual vertex sets. That cell has no split mincut.
    # The quotient local oracle must regard this as mu>t, not infeasible.
    eggs=[]
    for i in range(n):
        for j in range(t):
            eggs.append(mask(v for k in range(m) for v in paths[(i+k)%n,j]))
    return g,cells,ports,eggs


# A heavy atom may contain both distinct terminal groups. Then all cheap
# actual cuts preserve it and the local capped minimum exceeds t.
_orig_lattice=lattice
def lattice(g,cell,left,right,t):
    if left&right:return t+1,[cell],[],[]
    return _orig_lattice(g,cell,left,right,t)


def main():
    charge_screen(1,180);charge_screen(2,180)
    for t in (1,2,3):
        for m in (3,4,5):
            for _ in range(5):
                g,cells,ports,eggs=witness_ring(t,m,RNG.choice((0,.3,.7)),RNG.randrange(3))
                classify(g,cells,ports,eggs,t)
    assert C['nonprincipal full traces']>0 and C['light classes']>0 and C['charge rejections']>0
    for k in sorted(C):print(f'{k}: {C[k]}')
    print('PASS: all equality-layer structural diagnostics')


if __name__=='__main__':main()
