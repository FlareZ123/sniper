#!/usr/bin/env python3
"""Literal tests of the rank-accessibility criterion for C3 substitutions."""
from itertools import combinations, product
from collections import defaultdict, deque
import random, argparse

def tournament(n, bits):
    a=[[0]*n for _ in range(n)]
    for t,(i,j) in enumerate(combinations(range(n),2)):
        a[i][j]=(bits>>t)&1; a[j][i]=1-a[i][j]
    return a

def transitive(n): return [[int(i<j) for j in range(n)] for i in range(n)]
def substitute(blocks, cyclic):
    owners=[]; loc=[]
    for i,b in enumerate(blocks):
        for j in range(len(b)): owners.append(i);loc.append(j)
    q=len(blocks);r=q//2
    return [[blocks[i][loc[x]][loc[y]] if i==j else int((j-i)%q<=r if cyclic else i<j)
             for y,j in enumerate(owners)] for x,i in enumerate(owners)]

def reachable(g, starts):
    seen=set(starts); todo=list(seen)
    while todo:
        for y in g[todo.pop()]:
            if y not in seen:seen.add(y);todo.append(y)
    return seen

class Literal:
    def __init__(self,a):
        self.a=a;self.n=n=len(a)
        self.out=[sum(v<<j for j,v in enumerate(row)) for row in a]
        # Literal transitivity via unique source elimination. No quotient test.
        valid=[False]*(1<<n);valid[0]=True
        self.ranks=[[] for _ in range(n+1)];self.ranks[0]=[0]
        for s in range(1,1<<n):
            x=s
            while x:
                b=x&-x; x-=b; i=b.bit_length()-1
                if valid[s^b] and ((s^b)&~self.out[i])==0:
                    valid[s]=True;self.ranks[s.bit_count()].append(s);break
        self.valid=valid;self.cap=max(i for i,ls in enumerate(self.ranks) if ls)
        self.ranks=self.ranks[:self.cap+1]
        self.graphs={}
    def graph(self,lo,hi):
        key=(lo,hi)
        if key in self.graphs:return self.graphs[key]
        ss=[s for ls in self.ranks[lo:hi+1] for s in ls]
        g={s:[] for s in ss};h={s:[] for s in ss};allbits=(1<<self.n)-1
        for s in ss:
            vacant=allbits^s; x=s
            while x:
                u=x&-x;x-=u;i=u.bit_length()-1;y=self.out[i]&vacant
                while y:
                    v=y&-y;y-=v;t=s^u^v
                    if self.valid[t]:g[s].append(t);h[t].append(s)
                if s.bit_count()>lo:g[s].append(s^u);h[s^u].append(s)
            if s.bit_count()<hi:
                y=vacant
                while y:
                    v=y&-y;y-=v;t=s|v
                    if self.valid[t]:g[s].append(t);h[t].append(s)
        self.graphs[key]=(g,h);return g,h
    def strong(self,lo,hi=None):
        if hi is None:hi=lo
        g,h=self.graph(lo,hi)
        if not g:return False
        x=next(iter(g));return len(reachable(g,[x]))==len(g)==len(reachable(h,[x]))
    def bad(self):
        f=[];b=[]
        for t,ss in enumerate(self.ranks):
            g,h=self.graph(t,t)
            ext=[s for s in ss if any(self.valid[s|1<<j] for j in range(self.n) if not s>>j&1)]
            if len(reachable(h,ext))<len(ss):f.append(t)
            if len(reachable(g,ext))<len(ss):b.append(t)
        return set(f),set(b)

def patterns(c,k):
    return [(x,y,k-x-y) for x in range(min(c[0],k)+1) for y in range(min(c[1],k-x)+1)
            if 0<=k-x-y<=c[2] and min(x,y,k-x-y)==0]

def occupancy_strong(c,k):
    pp=patterns(c,k);ss=set(pp);g={x:[] for x in pp};h={x:[] for x in pp}
    if not pp:return False
    for p in pp:
        for i in range(3):
            j=(i+1)%3
            if p[i]:
                x=list(p);x[i]-=1;x[j]+=1;t=tuple(x)
                if t in ss:g[p].append(t);h[t].append(p)
    return len(reachable(g,[pp[0]]))==len(pp)==len(reachable(h,[pp[0]]))

def occupancy_formula(c,k):
    p=patterns(c,k)
    if len(p)<=1:return bool(p)
    if k<=2:return True
    big=sum(x>=k for x in c)
    return big==3 or (big==1 and sum(x==1 for x in c)==2)

def c3_formula(blocks,k,bads=None):
    c=[b.cap for b in blocks];p=patterns(c,k)
    if not p:return False
    if k<=2:return True
    if len(p)==1:return all(b.strong(t) for b,t in zip(blocks,p[0]))
    if all(x>=k for x in c):
        if bads is None:bads=[b.bad() for b in blocks]
        return not any(t<k for bb in bads for side in bb for t in side)
    if sum(x>=k for x in c)==1 and sum(x==1 for x in c)==2:
        i=next(i for i,x in enumerate(c) if x>=k)
        return blocks[i].strong(k-1,k)
    return False

def bad_join(c,bad):
    result={0}
    for e in bad:result={x+y for x in result for y in e}
    return result

def bad_cyclic(c,bad,rev=False):
    q=len(c);r=q//2;sgn=-1 if rev else 1
    # In the chosen orientation, a maximal window can only move backward.
    out=set()
    for i in range(q):
        start=i;seen=set();trap=False
        while start not in seen:
            seen.add(start)
            if c[(start+sgn*r)%q]>1:trap=True;break
            prev=(start-sgn)%q
            if c[prev]>1:break
            start=prev
        else:trap=True
        if trap:
            out |= bad_join(c,[bad[(i+sgn*j)%q] for j in range(r+1)])
    return out

def bad_c3(c,bad,rev=False):
    alpha=max(c[i]+c[(i+1)%3] for i in range(3));out=set()
    if alpha==2:out.add(2)
    sign=-1 if rev else 1
    for i in range(3):
        j=(i+sign)%3;z=(j+sign)%3
        for u,v in product(bad[i],bad[j]):
            if u>0 and v>0 and u+v>=3 and (v>=2 or c[z]==1):out.add(u+v)
    assert out==bad_cyclic(c,bad,rev),(c,bad,rev,out,bad_cyclic(c,bad,rev))
    return out

def random_tree(n,rng):
    if n==1:return transitive(1),{1},{1},1
    cyc=n>=3 and rng.randrange(2)==0
    q=rng.choice(list(range(3,min(n,9)+1,2))) if cyc else rng.randint(2,min(n,4))
    cuts=[0]+sorted(rng.sample(range(1,n),q-1))+[n]
    ch=[random_tree(y-x,rng) for x,y in zip(cuts,cuts[1:])]
    c=[x[3] for x in ch];f=[x[1] for x in ch];b=[x[2] for x in ch]
    return (substitute([x[0] for x in ch],cyc),bad_cyclic(c,f) if cyc else bad_join(c,f),
            bad_cyclic(c,b,True) if cyc else bad_join(c,b),max(sum(c[(i+j)%q] for j in range(q//2+1)) for i in range(q)) if cyc else sum(c))

BAD=[[0,1,0,0,0],[0,0,0,1,1],[1,1,0,0,0],[1,0,1,0,1],[1,0,1,0,0]]

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=200);ap.add_argument('--seed',type=int,default=2203);args=ap.parse_args();rng=random.Random(args.seed)
    nocc=0
    for c in product(range(1,8),repeat=3):
        for k in range(max(c[i]+c[(i+1)%3] for i in range(3))+2):
            assert occupancy_formula(c,k)==occupancy_strong(c,k),(c,k)
            nocc+=1
    print('occupancy cases',nocc,flush=True)
    b=Literal(BAD);assert b.cap==4 and 3 in b.bad()[0] and 3 in b.bad()[1]
    u5=substitute([transitive(1)]*5,True);u5[0][1]=0;u5[1][0]=1
    assert Literal(u5).cap==3  # BAD has a transitive 4-set, unlike U5
    g,h=b.graph(3,3); assert not g[26] and not h[7]
    example=Literal(substitute([transitive(4),BAD,transitive(4)],True))
    assert occupancy_strong([4,4,4],4) and not example.strong(4)
    print('extension-free counterexample: 13 vertices; k=4; occupancy and local [0,4] strong; TS not strong',flush=True)
    pool=[transitive(1),transitive(2),transitive(3),tournament(3,5),transitive(4),BAD,transitive(5)]
    ngraphs=nfixed=nband=naccess=nlow=0
    for i in range(args.trials):
        if i%2==0:
            aa=[rng.choice(pool) for _ in range(3)]
        else:
            sizes=[rng.randint(1,5) for _ in range(3)]
            aa=[tournament(n,rng.randrange(1<<(n*(n-1)//2))) for n in sizes]
        if sum(map(len,aa))>13:continue
        blocks=[Literal(a) for a in aa];bad=[b.bad() for b in blocks];c=[b.cap for b in blocks]
        lit=Literal(substitute(aa,True));ngraphs+=1
        expected=(bad_c3(c,[x[0] for x in bad]),bad_c3(c,[x[1] for x in bad],True))
        assert expected==lit.bad(),('bad recurrence',c,expected,lit.bad(),aa);naccess+=1
        for k in range(lit.cap+1):
            assert c3_formula(blocks,k,bad)==lit.strong(k),('fixed',c,k,aa);nfixed+=1
        for a in range(lit.cap):
            x=lit.strong(a,a+1)
            for hi in range(a+2,lit.cap+1):
                assert x==lit.strong(a,hi),('band reduction',a,hi,aa);nband+=1
        if i%20==0:print('trial',i,'fixed',nfixed,flush=True)
    for i in range(args.trials):
        n=rng.randint(1,12);a,f,b,c=random_tree(n,rng);l=Literal(a)
        assert l.cap==c and l.bad()==(f,b),('tree access',n,c,l.cap,f,b,l.bad(),a);naccess+=1
        # Low-k cyclic theorem and safe capacity refinement.
        q=rng.choice([3,5,7]);sizes=[rng.randint(1,3) for _ in range(q)]
        if sum(sizes)>13:continue
        aa=[tournament(n,rng.randrange(1<<(n*(n-1)//2))) for n in sizes]
        bb=[Literal(a) for a in aa];safe=[min(f|b) for f,b in (x.bad() for x in bb)]
        r=q//2;bound=max(r+1,min(sum(safe[(i+j)%q] for j in range(1,r+1)) for i in range(q)))
        l=Literal(substitute(aa,True))
        caps=[x.cap for x in bb];f,b=zip(*(x.bad() for x in bb));assert l.bad()==(bad_cyclic(caps,f),bad_cyclic(caps,b,True));naccess+=1
        for k in range(min(bound,l.cap)+1):assert l.strong(k),('low-k',q,sizes,safe,k);nlow+=1
    print('PASS',ngraphs,'C3 substitutions;',nfixed,'fixed tests;',nband,'band reduction comparisons;',naccess,'rank-access recurrences;',nlow,'cyclic low-rank tests')
if __name__=='__main__':main()
