"""Exact B=4 cylinder cover using stock-incidence deduplication and literal orbit certificates.
The generator may fail to find a certificate, but an uncertified seed never prunes a cylinder.
Usage: python cover_four39.py K ./orbit39 output.json [clip]
Standalone verification: python cover_four39.py K --verify output.json [clip]
"""
from itertools import permutations
from collections import Counter
from functools import lru_cache
from pathlib import Path
import hashlib,json,subprocess,sys,time
from verify_orbit39 import verify

SALL=(1,2,3,4)
UNIT=tuple((1,)+p for j in range(4) for p in permutations((2,3,4),j))
NONUNIT=((2,),(3,),(4,),(2,3),(2,4),(3,4),(2,3,4),(2,4,3))

def partitions(S):
    if not S:yield ();return
    x,*ys=S
    for p in partitions(ys):
        yield ((x,),)+p
        for i,s in enumerate(p):yield p[:i]+((x,)+s,)+p[i+1:]

def incidence(c):return tuple(int(i in c) for i in SALL)
def edges(c):return tuple(zip(c,c[1:]+c[:1]))
def add(s,t,n=1):return tuple(a+n*b for a,b in zip(s,t))
def dominates(s,t):return all(a>=b for a,b in zip(s,t))

def systems(S):
    seen=set()
    for p in partitions(S):
        for q in partitions(S):
            if len(p)!=len(q):continue
            for qq in permutations(q):
                z=tuple(sorted((tuple(sorted(a)),tuple(sorted(b))) for a,b in zip(p,qq)))
                if all(a==b for a,b in z):continue
                z=min(z,tuple(sorted((b,a) for a,b in z)))
                if z in seen:continue
                seen.add(z)
                A={(i,j) for a,b in z for i in a for j in b}
                uc=tuple(c for c in UNIT if all(e in A for e in edges(c)))
                ec=tuple(c for c in NONUNIT if all(e in A for e in edges(c)))
                if not uc or not set(S)<=set(v for c in uc+ec for v in c):continue
                yield z,sorted(set(map(incidence,uc))),sorted(set(map(incidence,ec)))

def canon(s,z):
    out=[]
    for I,J in z:
        i=j=0;a=s[I[0]-1];b=s[J[0]-1]
        while i<len(I) and j<len(J):
            d=min(a,b);assert d>0;out.append((I[i],J[j],d));a-=d;b-=d
            if a==0:
                i+=1
                if i<len(I):a=s[I[i]-1]
            if b==0:
                j+=1
                if j<len(J):b=s[J[j]-1]
        assert i==len(I) and j==len(J)
    mat=tuple(sorted(out));return min(mat,tuple(sorted((b,a,c) for a,b,c in mat)))

def matrix(mat):
    M=[0]*16
    for a,b,c in mat:M[(a-1)*4+b-1]+=c
    return M

def visible(K,s):
    p=0
    for i,c in enumerate(s):
        if c and p<(K-1)*i:return False
        p+=(i+1)*c
    return True

def excluded(K,s,free):
    m,a,b,c=s
    def eq(co,rhs=0):
        return sum(x*y for x,y in zip(co,s))==rhs and all(sum(x*y for x,y in zip(co,v))==0 for v in free)
    if eq((0,0,0,1)):return 'B<=3'
    if not c:return None
    if m<K-1:return 'invisible'
    if m+2*a<2*(K-1) and b and all(v[0]==v[1]==0 for v in free):return 'invisible'
    if m+2*a+3*b<3*(K-1) and all(v[0]==v[1]==v[2]==0 for v in free):return 'invisible'
    if eq((-1,1,0,-1)):return 'mod3'
    if eq((-1,0,1,0)):return 'mod4'
    if eq((-1,0,0,1)) and eq((0,1,-1,0)):return 'mod5'
    if eq((-1,1,0,0)) and eq((-1,0,0,1)) and eq((0,0,1,0)):return 'mod7'
    if m in (K-1,K) and eq((0,0,1,0)) and eq((0,1,0,-1)):return 'parity'
    if m==K-1 and eq((0,1,0,0),K-1) and eq((0,0,1,0)):return 'swap12residue'
    if not free and s in ((K-1,K,0,K-1),(K,K-1,0,K),(K+1,K-2,0,K+1)):return 'finite'
    return None

def feasible_support(s,free,S):return all(s[i-1] or any(v[i-1] for v in free) for i in S)

def core_sets(uc,mmax):
    current={(0,0,0,0)}
    for m in range(1,mmax+1):
        current={add(s,u) for s in current for u in uc}
        yield m,sorted(current,key=lambda s:(sum((i+1)*x for i,x in enumerate(s)),s))

def cover(K,C,prove,known_seeds=None,verbose=False):
    assert K>=5 and C>=1
    stats=Counter();seed_records=[];all_positive=set()
    for S in [(1,4),(1,2,4),(1,3,4),(1,2,3,4)]:
        for z,uc,es in systems(S):
            stats['systems']+=1
            seeds=[] if known_seeds is None else known_seeds[(S,z)]
            if known_seeds is not None:
                for s in seeds:
                    assert tuple(i for i in SALL if s[i-1])==S
                    assert visible(K,s) and not excluded(K,s,())
                    for I,J in z:assert sum(s[i-1] for i in I)==sum(s[j-1] for j in J)
                    mat=canon(s,z);assert prove(mat),('invalid seed',S,z,s);all_positive.add(mat)
            if verbose:print('SYSTEM',stats['systems'],S,z,'u',len(uc),'e',len(es),flush=True)
            def rec(i,s,clipped):
                stats['nodes']+=1
                free=clipped+tuple(es[i:])
                if not feasible_support(s,free,S):stats['support']+=1;return
                if any(dominates(s,g) for g in seeds):stats['seed']+=1;return
                why=excluded(K,s,free)
                if why:stats[why]+=1;return
                if known_seeds is None and all(s[j-1] for j in S) and visible(K,s) and not excluded(K,s,()):
                    mat=canon(s,z);stats['test']+=1
                    if prove(mat):
                        seeds[:]=[g for g in seeds if not dominates(g,s)];seeds.append(s)
                        all_positive.add(mat);stats['good']+=1;return
                if i==len(es):raise AssertionError(('uncovered cylinder',K,S,z,s,free))
                for n in range(C+1):rec(i+1,add(s,es[i],n),clipped+((es[i],) if n==C else ()))
            for m,cores in core_sets(uc,3*(K-1)-1):
                if m<K-1:continue
                for s in cores:
                    stats['cores']+=1;rec(0,s,())
            seed_records.append((S,z,sorted(seeds)))
    stats['distinct_pairs']=len(all_positive)
    return stats,seed_records

def as_tuple(x):return tuple(as_tuple(y) for y in x) if isinstance(x,list) else x

def main():
    K=int(sys.argv[1]);mode=sys.argv[2];out=Path(sys.argv[3]);C=int(sys.argv[4]) if len(sys.argv)>4 else K+2
    if mode=='--verify':
        packet=json.loads(out.read_text());assert packet['K']==K and packet['clip']==C
        cert={as_tuple(m):c for m,c in packet['certificates']}
        @lru_cache(None)
        def prove(mat):return mat in cert and verify(K,matrix(mat),cert[mat])
        seeds={(as_tuple(S),as_tuple(z)):[as_tuple(s) for s in ss] for S,z,ss in packet['seeds']}
        stats,records=cover(K,C,prove,seeds)
        assert len(records)==len(seeds)
        print('INDEPENDENT REPLAY PASS',dict(stats),'verified seeds',prove.cache_info(),flush=True)
        return
    cachefile=out.with_suffix('.partial.jsonl');cert={}
    if cachefile.exists():
        for line in cachefile.read_text().splitlines():
            m,c=json.loads(line);cert[as_tuple(m)]=c
    p=subprocess.Popen([mode,str(K)],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
    started=time.monotonic()
    try:
        with cachefile.open('a') as f:
            @lru_cache(None)
            def prove(mat):
                M=matrix(mat)
                if mat in cert:c=cert[mat]
                else:
                    print('CERT',K,mat,flush=True)
                    p.stdin.write(' '.join(map(str,M))+'\n');p.stdin.flush()
                    line=p.stdout.readline()
                    if not line:raise RuntimeError(('generator exited',p.poll(),mat))
                    c=json.loads(line);cert[mat]=c
                    f.write(json.dumps([mat,c],separators=(',',':'))+'\n');f.flush()
                if c is None:return False
                assert verify(K,M,c),('bad certificate',mat)
                return True
            stats,records=cover(K,C,prove,verbose=True)
            used={canon(s,z) for S,z,ss in records for s in ss}
            packet={'K':K,'clip':C,'stats':dict(stats),'seeds':records,'certificates':[(m,cert[m]) for m in sorted(used)]}
            out.write_text(json.dumps(packet,separators=(',',':'))+'\n')
            print('PASS',dict(stats),'final seeds',len(used),'codes',sum(len(cert[m]) for m in used),'seconds',time.monotonic()-started,'sha256',hashlib.sha256(out.read_bytes()).hexdigest(),flush=True)
    finally:
        p.terminate();p.wait()

if __name__=='__main__':main()
