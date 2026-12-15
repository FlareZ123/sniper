#!/usr/bin/env python3
"""Necessary global signature compatibility for arbitrary-order matching 3-cuts.
Marked vertices = six boundary ends and all four low ports (some overlap).
No bounded-order assumption or existence claim for surviving signatures.
"""
from itertools import permutations, combinations, product
from functools import lru_cache
STAR=-1

def sig(ps):
    return tuple(sorted(tuple(sorted(p)) for p in ps))

def valid_sig(s,marks,omit=None):
    seen=set()
    for a,b in s:
        pts={a,b}-{STAR}
        if seen & pts or omit in pts or not pts <= marks:return False
        seen |= pts
    if all(a==b and a!=STAR for a,b in s) and (marks-{omit})-seen:return False
    return True

def relax(s):
    yield s
    if any(STAR in p for p in s):return
    for i,p in enumerate(s):
        for k in (0,1):
            yield sig(list(s[:i])+[(p[k],STAR)]+list(s[i+1:]))

class Model:
    def __init__(self,ar,bm):
        self.side=[0]*3+[1]*3
        self.roots=set()
        if ar<0:self.roots.add(len(self.side));self.side.append(0)
        else:self.roots.add(ar)
        for j in range(3):
            if bm>>j&1:self.roots.add(3+j)
        for j in range(3-bm.bit_count()):self.roots.add(len(self.side));self.side.append(1)
        self.marks=[{j for j,s in enumerate(self.side) if s==i} for i in (0,1)]
        self.cross={(i,i+3) for i in range(3)}
        self.p=next(r for r in self.roots if self.side[r]==0)
        self.perms=[p for k in (1,2,3) for p in permutations(range(3),k)]
        self.internal=[(i,j) for i,j in combinations(range(len(self.side)),2) if self.side[i]==self.side[j]]
        self.deg=[(3 if i in self.roots else 4)-(i<6) for i in range(len(self.side))]
        self.old=set()
        for r in self.roots:
            for finalside in (0,1):
                for a,b in self.templates(r,STAR,finalside,None):self.old.add((a,b))
        self.witness={}
        for x,y in permutations(range(len(self.side)),2):
            self.witness[x,y]=[(a,b) for r in self.roots-{x,y} for a,b in self.templates(r,x,self.side[x],y)]
    def templates(self,r,x,finalside,y):
        for perm in self.perms:
            if y is not None and y<6 and y%3 in perm:continue
            s=self.side[r]; at=r; paths=[[],[]]
            for k in perm:
                z=k+3*s
                paths[s].append((at,z))
                at=k+3*(1-s);s=1-s
            if s!=finalside:continue
            paths[s].append((at,x))
            a,b=map(sig,paths)
            if valid_sig(a,self.marks[0],y) and valid_sig(b,self.marks[1],y):yield a,b
    def repairs(self,s,y,edges):
        """All returned covers are forced by existence of deleted cover s."""
        out=set()
        def adjacent(z):return tuple(sorted((z,y))) in edges
        def add(ps):out.add(sig(ps))
        for i,p in enumerate(s):
            for k in (0,1):
                if adjacent(p[k]):add(list(s[:i])+[(y,p[1-k])]+list(s[i+1:]))
        if len(s)==2:
            for i,j in product((0,1),repeat=2):
                if adjacent(s[0][i]) and adjacent(s[1][j]):add([(s[0][1-i],s[1][1-j])])
        if len(s)==1:
            a,b=s[0]
            if a!=b and adjacent(a) and adjacent(b):
                for v in self.marks[self.side[y]]:add([(v,STAR)])
            if self.deg[y]>len({a,b}&{z for z in (a,b) if adjacent(z)}):
                add([(a,y),(b,STAR)])
                add([(b,y),(a,STAR)])
        return out
    def valid_profile(self,edges,q):
        A={self.p,q};B=self.roots-A
        full=edges|self.cross
        nbr=[set() for i in self.side]
        for x,y in full:nbr[x].add(y);nbr[y].add(x)
        if any(len(nbr[i])>(3 if i in self.roots else 4) for i in range(len(nbr))):return False
        if sum(y in self.roots for x in self.roots for y in nbr[x])>2:return False
        for i in range(len(nbr)):
            t=sum(y in nbr[x] for x,y in combinations(nbr[i],2))
            if t>1 or i in self.roots and t:return False
        for C in (A,B):
            x,y=C
            if y in nbr[x] or nbr[x]&nbr[y]:return False
        return True

def profiles(M,q,fixedA=None):
    n=len(M.side);A={M.p,q};B=M.roots-A
    ro=sum(1<<x for x in M.roots);pairs=[tuple(S) for S in (A,B)]
    r=[0]*n
    for a,b in M.cross:r[a]|=1<<b;r[b]|=1<<a
    if any((r[a]>>b)&1 for a,b in pairs):return
    caps=[(3 if i in M.roots else 4)-r[i].bit_count() for i in range(n)]
    startpe=sum((r[x]&ro).bit_count() for x in M.roots)//2
    idx={e:i for i,e in enumerate(M.internal)}
    pp=[]
    aextra=sorted(M.marks[0]-set(range(3)));bextra=sorted(M.marks[1]-set(range(3,6)))
    for perm in permutations(range(3)):
        for aa in permutations(aextra):
            for bb in permutations(bextra):
                f=list(perm)+[3+x for x in perm]+[0]*(n-6)
                for x,y in zip(aextra,aa):f[x]=y
                for x,y in zip(bextra,bb):f[x]=y
                if f[M.p]!=M.p or f[q]!=q or {f[x] for x in M.roots}!=M.roots:continue
                permidx=[idx[tuple(sorted((f[a],f[b])))] for a,b in M.internal]
                if fixedA is not None:
                    image=sum(1<<permidx[i] for i in range(len(M.internal)) if fixedA>>i&1)
                    if image!=fixedA:continue
                pp.append(permidx)
    tri=[0]*n
    def generate(i,m,pe):
        if i==len(M.internal):
            orb=set()
            for p in pp:
                x=0;t=m
                while t:
                    b=t&-t;t-=b;x|=1<<p[b.bit_length()-1]
                if x<m:return
                orb.add(x)
            yield m,len(orb);return
        a,b=M.internal[i]
        fa=(fixedA is not None and M.side[a]==0)
        if not fa or not fixedA>>i&1:yield from generate(i+1,m,pe)
        if fa and not fixedA>>i&1:return
        if not caps[a] or not caps[b]:return
        low=(a in M.roots and b in M.roots)
        if pe+low>1:return
        if low and ({a,b}==A or {a,b}==B):return
        common=r[a]&r[b]
        if common.bit_count()>1:return
        t=common.bit_length()-1
        if common and (a in M.roots or b in M.roots or t in M.roots or tri[a] or tri[b] or tri[t]):return
        r[a]|=1<<b;r[b]|=1<<a
        if any(r[x]&r[y] for x,y in pairs):r[a]^=1<<b;r[b]^=1<<a;return
        if common:tri[a]=tri[b]=tri[t]=1
        caps[a]-=1;caps[b]-=1
        yield from generate(i+1,m|(1<<i),pe+low)
        caps[a]+=1;caps[b]+=1
        if common:tri[a]=tri[b]=tri[t]=0
        r[a]^=1<<b;r[b]^=1<<a
    yield from generate(0,0,startpe)

class CachedSolver:
    def __init__(self,M):
        self.M=M;self.ids={};self.conflicts=[]
        for a,b in M.old:
            i,j=self.ix(0,a),self.ix(1,b);self.conflicts[i]|=1<<j;self.conflicts[j]|=1<<i
    def ix(self,side,s):
        k=(side,s)
        if k not in self.ids:self.ids[k]=len(self.ids);self.conflicts.append(0)
        return self.ids[k]
    @lru_cache(maxsize=None)
    def bits(self,side,s):
        m=0
        for t in relax(s):m|=1<<self.ix(side,t)
        return m
    @lru_cache(maxsize=None)
    def conflict_mask(self,m):
        c=0
        while m:
            bit=m&-m;m-=bit;c|=self.conflicts[bit.bit_length()-1]
        return c
    @lru_cache(maxsize=None)
    def options(self,end,deleted,adj):
        M=self.M;side=M.side[deleted];out=set()
        edges={tuple(sorted((deleted,z))) for z in range(len(M.side)) if adj>>z&1}
        for a,b in M.witness[end,deleted]:
            ss=(a,b);m=self.bits(1-side,ss[1-side])
            for s in M.repairs(ss[side],deleted,edges):m|=self.bits(side,s)
            if not m&self.conflict_mask(m):out.add(m)
        return out
    @lru_cache(maxsize=None)
    def test(self,x,y,nx,ny):
        options=self.options(x,y,ny)|self.options(y,x,nx)
        minima=[]
        for m in sorted(options,key=int.bit_count):
            if not any(t&m==t for t in minima):minima.append(m)
        return tuple((m,self.conflict_mask(m)) for m in minima)
    def solve(self,edges,limit=200000):
        M=self.M;n=len(M.side);nbr=[0]*n
        for x,y in edges:nbr[x]|=1<<y;nbr[y]|=1<<x
        tests=[]
        for x,y in combinations(range(n),2):
            if nbr[x]>>y&1 or (x,y) in M.cross:continue
            opts=self.test(x,y,nbr[x],nbr[y])
            if not opts:return False,0
            if opts[0][0]:tests.append(opts)
        calls=0
        @lru_cache(maxsize=200000)
        def dfs(mask,blocked,remaining):
            nonlocal calls
            calls+=1
            if calls>limit:raise TimeoutError
            if not remaining:return True
            best=-1;opts=None;rest=remaining
            while rest:
                b=rest&-rest;rest-=b;i=b.bit_length()-1
                cand=[(m,c) for m,c in tests[i] if not m&blocked]
                if not cand:return False
                if any(m&mask==m for m,c in cand):return dfs(mask,blocked,remaining^b)
                if opts is None or len(cand)<len(opts):best=i;opts=cand
            for m,c in sorted(opts,key=lambda mc:(mc[1]&~blocked).bit_count()):
                if dfs(mask|m,blocked|c,remaining^(1<<best)):return True
            return False
        try:return dfs(0,0,(1<<len(tests))-1),calls
        except TimeoutError:return None,calls

def check(ar,bm):
    M=Model(ar,bm); C=CachedSolver(M)
    idx={e:i for i,e in enumerate(M.internal)}
    amask=sum(1<<i for i,(a,b) in enumerate(M.internal) if M.side[a]==0)
    AT=sum(1<<idx[e] for e in [(0,1),(0,2),(1,2)])
    BT=sum(1<<idx[e] for e in [(3,4),(3,5),(4,5)])
    qlist=sorted(M.roots-{M.p})
    qweight=3 if bm==0 else 1
    if bm==0:qlist=qlist[:1]
    total=excluded=triangles=reps=0
    maxcalls=0
    for q in qlist:
        perms=[]
        for perm in permutations(range(3)):
            if ar>=0 and perm[ar]!=ar:continue
            if {perm[i] for i in range(3) if bm>>i&1}!={i for i in range(3) if bm>>i&1}:continue
            if q<6 and perm[q-3]!=q-3:continue
            f=lambda a: perm[a] if a<3 else a
            perms.append({i:idx[tuple(sorted((f(a),f(b))))] for i,(a,b) in enumerate(M.internal) if amask>>i&1})
        for fa in range(amask+1):
            if fa&~amask:continue
            images={sum(1<<p[i] for i in p if fa>>i&1) for p in perms}
            if fa!=min(images):continue
            es={e for i,e in enumerate(M.internal) if fa>>i&1}
            if not M.valid_profile(es,q):continue
            for mask,w in profiles(M,q,fixedA=fa):
                weight=w*len(images)*qweight
                es={e for i,e in enumerate(M.internal) if mask>>i&1}
                assert M.valid_profile(es,q)
                total+=weight;reps+=1
                if ar<0 and (mask&AT==AT or mask&BT==BT):
                    triangles+=weight;continue
                result,calls=C.solve(es)
                maxcalls=max(maxcalls,calls)
                if result is not False:
                    raise AssertionError(('unexcluded required profile',ar,bm,q,mask,result,calls))
                excluded+=weight
    assert total==excluded+triangles
    return total,excluded,triangles,reps,maxcalls

if __name__=='__main__':
    import time
    start=time.monotonic()
    expected={(0,0):(27636,27636,0),(0,1):(798,798,0),(0,2):(1534,1534,0),
              (0,3):(66,66,0),(0,6):(135,135,0),(0,7):(8,8,0),
              (-1,0):(273105,236283,36822),(-1,1):(16324,14805,1519),
              (-1,3):(1616,1456,160),(-1,7):(252,225,27)}
    for ar,bm in expected:
        out=check(ar,bm)
        print('ar=%2d bm=%d total=%d excluded=%d triangle=%d reps=%d maxcalls=%d' % ((ar,bm)+out),flush=True)
        assert out[:3]==expected[ar,bm]
    print('PASS: all boundary-A-port profiles and all triangle-free-boundary profiles excluded; seconds=%.2f'%(time.monotonic()-start),flush=True)
