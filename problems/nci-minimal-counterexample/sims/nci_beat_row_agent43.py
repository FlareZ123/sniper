"""Exact rank-four top-only construction and upper-beat row lift.
All proper nonzero labels are allowed in the reduced game, even if their
reduced lower Mobius coefficient is zero. Python 3 standard library.
"""
from itertools import combinations
from random import Random

def subsets(x):
    z=x
    while True:
        yield z
        if not z:return
        z=(z-1)&x

def complex_rows(facets):
    U=1<<max(x.bit_length() for x in facets)
    R={z for f in facets for z in subsets(f)}|{U}
    return R,U

def leq(x,y,U):
    return y==U or (x!=U and x&y==x)

def maximal(R,U):
    return sorted(x for x in R-{0,U} if not any(x!=y and leq(x,y,U) for y in R-{U}))

def closure(R,U):
    B=maximal(R,U)
    Q={0,U}
    for x in R-{0,U}:
        c=None
        for b in B:
            if leq(x,b,U):c=b if c is None else c&b
        assert c is not None
        Q.add(c)
    return Q

def mu_top(R,U):
    mu={0:1}
    for x in sorted(R-{0},key=lambda x:(x==U,x.bit_count(),x)):
        mu[x]=-sum(v for y,v in mu.items() if leq(y,x,U))
    return mu[U]

class Game:
    def __init__(self,R,U):
        self.R=set(R)-{0};self.U=U;self.s=set();self.word=[]
        self.up={x:{y for y in self.R if leq(x,y,U)} for x in self.R-{U}}
    def move(self,x,sign=None):
        c=self.up[x]
        if sign is None:sign=1 if not c&self.s else -1
        assert sign in (-1,1)
        if sign==1:assert not c&self.s,(x,sign,self.s&c);self.s|=c
        else:assert c<=self.s,(x,sign,c-self.s);self.s-=c
        self.word.append((x,sign))
    def replay(self,w):
        for x,s in w:self.move(x,s)
        assert self.s==self.R

def rank4(R,U):
    assert mu_top(R,U)==0
    B=maximal(R,U);m=len(B);assert m>=1
    P=R-{0,U,*B}
    A=sorted(x for x in P if not any(x!=y and leq(y,x,U) for y in P))
    E=sorted(P-set(A))
    assert all(not leq(e,f,U) for e in E for f in E if e!=f)
    d={x:sum(leq(x,b,U) for b in B) for x in P}
    k={e:d[e]-1 for e in E};K=sum(k.values())
    inc={a:{e for e in E if leq(a,e,U)} for a in A}
    w={a:1-d[a]+sum(k[e] for e in inc[a]) for a in A}
    assert K-sum(w.values())==m-1
    for a,p in combinations(A,2):
        for x,y in [(a,p),(p,a)]:
            assert w[x]<=K-sum(k[e] for e in inc[y])
            assert -w[x]<=m-d[y]
    g=Game(R,U)
    def t():return sum(k[e] for e in E if e in g.s)-sum(w[a] for a in A if a in g.s)
    def prep(x,sign):
        bit=int(sign==-1);z=t();assert 0<=z<=m-1
        if (U in g.s)!=bool(bit):
            b=next(b for b in B if (b in g.s)!=bool(bit));g.move(b,-1 if bit==0 else 1)
        now={b for b in B if b in g.s};incident={b for b in B if leq(x,b,U)}
        if bit:
            want=incident|set(sorted(set(B)-incident)[:z+1-len(incident)])
        else:want=set(sorted(set(B)-incident)[:z])
        assert len(want)==z+bit
        for p,q in zip(sorted(now-want),sorted(want-now)):
            if bit:g.move(p,-1);g.move(q,1)
            else:g.move(q,1);g.move(p,-1)
        assert {b for b in B if b in g.s}==want
    def exchange(want):
        while True:
            cur=set(E)&g.s
            if cur==want:return
            z=t();assert 0<=z<=m-1
            candidates=[(e,-1) for e in cur-want if k[e]<=z]+[(e,1) for e in want-cur if k[e]<=m-1-z]
            assert candidates,(z,cur,want)
            e,s=min(candidates);prep(e,s);g.move(e,s)
    left=set(A);balance=0
    while left:
        zero=sorted(a for a in left if w[a]==0)
        pos=sorted(a for a in left if w[a]>0);neg=sorted(a for a in left if w[a]<0)
        a=(zero or (pos if balance<=0 else neg) or pos or neg)[0]
        M=m-d[a];other=sorted(set(E)-inc[a]);z=0;want=set()
        assert -M<=balance<=sum(k[e] for e in other)
        for e in other:
            if z>=balance:break
            want.add(e);z+=k[e]
        assert balance<=z<=balance+M
        exchange(want);prep(a,1);g.move(a,1);left.remove(a);balance+=w[a]
    exchange(set(E));assert t()==m-1
    if U not in g.s:g.move(next(b for b in B if b not in g.s),1)
    assert g.s==g.R
    return g.word

def lift_one(R,U,word,x,c):
    assert x!=0 and c!=U and c!=x and leq(x,c,U)
    assert all(leq(c,z,U) for z in R if z!=x and leq(x,z,U))
    g=Game(R,U)
    def set_x(bit):
        if (x in g.s)==bool(bit):return
        g.move(c,-1 if bit else 1)
        g.move(x,1 if bit else -1)
    for y,sgn in word:
        if leq(y,x,U):set_x(sgn==-1)
        g.move(y,sgn)
    set_x(1)
    assert g.s==g.R
    return g.word

def compress_and_win(R,U):
    Q=closure(R,U);assert mu_top(Q,U)==mu_top(R,U)==0
    word=rank4(Q,U)
    orig=len(word);cur=set(Q)
    for x in sorted(R-Q,key=lambda x:(x.bit_count(),x)):
        c=next(c for c in Q if c not in (0,U) and leq(x,c,U) and all(leq(c,z,U) for z in Q if leq(x,z,U)))
        cur.add(x);word=lift_one(cur,U,word,x,c)
    Game(R,U).replay(word)
    return len(Q),orig,len(word)

def dual_rp2():
    tris=[(0,1,2),(0,1,3),(0,2,4),(0,3,5),(0,4,5),(1,2,5),(1,3,4),(1,4,5),(2,3,4),(2,3,5)]
    assert all(sum(set(e)<=set(t) for t in tris)==2 for e in combinations(range(6),2))
    fs=[sum(1<<j for j,t in enumerate(tris) if v in t) for v in range(6)]
    assert all((a&b).bit_count()==2 for a,b in combinations(fs,2))
    return complex_rows(fs)

if __name__=='__main__':
    rng=Random(431205);ncase=0;tot=0;maxlen=0;maxorder=0;nontriv=0;maxfacets=0
    for n in range(2,8):
        for _ in range(250):
            fs={1<<i for i in range(n)}
            for _ in range(rng.randrange(1,12)):
                x=sum(1<<i for i in rng.sample(range(n),rng.randrange(2,min(n,5)+1)))
                fs.add(x)
            R,U=complex_rows(fs)
            if mu_top(R,U):continue
            Q=closure(R,U);B=maximal(Q,U);P=Q-{0,U,*B};A={x for x in P if not any(x!=y and leq(y,x,U) for y in P)};E=P-A
            if any(leq(e,f,U) for e in E for f in E if e!=f):continue
            q,l,L=compress_and_win(R,U);ncase+=1;tot+=L;maxlen=max(maxlen,L);maxorder=max(maxorder,len(R));nontriv+=q<len(R);maxfacets=max(maxfacets,len(B))
    print('random',ncase,'nontrivial',nontriv,'moves',tot,'max order',maxorder,'max word',maxlen,'max facets',maxfacets)
    R,U=dual_rp2();print('dual RP2',len(R),compress_and_win(R,U))
