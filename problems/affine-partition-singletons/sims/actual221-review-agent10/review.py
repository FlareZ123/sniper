"""Independent actual221 catalogue review: finite-field geometry, negative arrays,
projective normalization, exact tensor screens, and new hypergraph matcher input."""
from collections import Counter,defaultdict
from itertools import combinations,product
from pathlib import Path
import sys,subprocess
p=17; ALL=(1<<p)-1

def affreps(k):
    seen=set(); reps=[]
    for A in combinations(range(p),k):
        if A not in seen:
            reps.append(A)
            seen.update(tuple(sorted((a*s+t)%p for a in A)) for s in range(1,p) for t in range(p))
    return reps

def negative_check():
    R=affreps(4);assert len(R)==11
    for e,H in ((4,8),(4,9),(5,9)):
        best=68;allowed=0
        for A,K in product(R,repeat=2):
            lines=[];triple=0;bad=False
            for u in range(1,p):
                forced=0;mx=0
                for z in range(p):
                    row=[(i,(z-u*a)%p) for i,a in enumerate(A)]
                    count=sum(k in K for i,k in row);mx=max(mx,count)
                    if count==2:
                        for i,k in row:
                            if k not in K:forced|=1<<(i*p+k)
                triple+=mx==3;bad|=mx==4
                if mx<=2:lines.append(forced)
            if bad or triple>H-e-4:continue
            allowed+=1
            for S in combinations(lines,H-1):
                mask=0
                for m in S:mask|=m
                best=min(best,mask.bit_count())
        print('negative',e,H,'eligible pairs',allowed,'minimum forced',best,flush=True)
        assert allowed==2 and best>e+16

def pgl():
    # normalized GL2 maps acting on spatial column vectors directly
    for a,b,c,d in product(range(p),repeat=4):
        if (a*d-b*c)%p==0 or next(x for x in (a,b,c,d) if x)!=1:continue
        g=[]
        for t in range(p+1):
            x,y=(1,t) if t<p else (0,1)
            u,v=(a*x+b*y)%p,(c*x+d*y)%p
            g.append(v*pow(u,-1,p)%p if u else p)
        yield (tuple(g),(a,b,c,d))
G=list(pgl());assert len(G)==4896

def scalars(B):return {tuple(sorted(((x*s)%p,(y*s)%p) for x,y in B)) for s in range(1,p)}
def canon(B):return min(scalars(B))

def catalogue(e,path):
    D=defaultdict(lambda:defaultdict(set));N=0
    for line in Path(path).read_text().splitlines():
        a=list(map(int,line.split()[1:]));assert a[0]==e
        B=tuple(divmod(b,p) for b in a[2:]);assert len(B)==len(set(B))==p+e
        M=tuple([i for i in range(p) if a[1]>>i&1]+[p]);assert len(M)==14-e
        assert all(len({(y-u*x)%p for x,y in B})==p for u in range(p) if u not in M)
        # All centroid translations removed.
        cx=sum(x for x,y in B)*pow(e,-1,p)%p;cy=sum(y for x,y in B)*pow(e,-1,p)%p
        B=[((x-cx)%p,(y-cy)%p) for x,y in B]
        ims=[tuple(sorted(g[x] for x in M)) for g,mat in G];m=min(ims)
        for im,(g,(a,b,c,d)) in zip(ims,G):
            if im==m:D[m][g[p]].add(canon(tuple(((a*x+b*y)%p,(c*x+d*y)%p) for x,y in B)))
        N+=1
    assert N=={4:130,5:0,8:168,10:120}[e]
    print('catalogue',e,'raw shapes',N,'types',[(m,sorted(w)) for m,w in sorted(D.items())],flush=True)
    return D

def hist(B,v,e):
    C=Counter((y-v*x if v<p else x)%p for x,y in B)
    a=tuple(C[i]-1 for i in range(p));assert min(a)>=0 and sum(a)==e
    return a

def mom(B,k):
    # homogeneous tensor coefficients without binomial factors
    return tuple(sum(pow(x,k-j,p)*pow(y,j,p) for x,y in B)%p for j in range(k+1))
def quad(a,b,c,t):return tuple(((1-t)*x+(t*t-t)*y+t*z)%p for x,y,z in zip(a,b,c))

def tensor_screen(S):
    # Fourth and fifth low times must have a common quadratic moment tensor.
    if len(S)!=5:return
    Q=[list(map(lambda B:mom(B,2),ss)) for ss in S]
    D=[defaultdict(list) for _ in range(2)]
    for k in range(2):
        for i,z in enumerate(Q[k+3]):D[k][z].append(i)
    counts=[0,0,0];res=[]
    for a,b,c in product(*(range(len(q)) for q in Q[:3])):
        counts[0]+=1
        times=[set(),set()]
        for t in range(2,p):
            q=quad(Q[0][a],Q[1][b],Q[2][c],t)
            for k in range(2):
                if q in D[k]:times[k].add(t)
        if times[0] and times[1]:
            counts[1]+=1
            if len(times[0]|times[1])>=2:counts[2]+=1;res.append((a,b,c))
    print('tensor screen',counts,flush=True)
    return res

def prepare(e,M,D,exe=None):
    # canonical omitted direction, fixed via transitive stabilizer
    assert set(D)==set(M)
    omit=0 if e==8 else 7
    stab=[g for g,mat in G if {g[x] for x in M}==set(M)]
    assert {g[omit] for g in stab}==set(M)
    W=sorted(set(M)-{omit});V=sorted(set(range(p+1))-set(M))
    S=[sorted(D[W[0]])]+[sorted(set().union(*(scalars(B) for B in D[w]))) for w in W[1:]]
    sizes=list(map(len,S));print('type',M,'lows',W,'sizes',sizes,flush=True)
    assert sizes=={(0,1,2,3,6,14):[10,88,88,88,88],(0,1,2,3,10,17):[2,16,16,16,16],(0,1,2,7):[14,160,160]}[M]
    tensor_screen(S)
    if not exe:return
    # First four low shapes (only three when e=10), all high histograms.
    lines=[f'{e} {len(V)} {min(4,len(S))}', ' '.join(map(str,sizes[:4]))]
    for v in V:
        for ss in S[:4]:
            lines.extend(' '.join(map(str,hist(B,v,e))) for B in ss)
    out=subprocess.run([exe],input='\n'.join(lines)+'\n',text=True,stdout=subprocess.PIPE,check=True).stdout
    print(out,end='',flush=True)
    assert 'PASS fourth residual zero' in out if e==8 and M==(0,1,2,3,6,14) else 'PASS zero triples' in out

if __name__=='__main__':
    base=Path(sys.argv[1]) if len(sys.argv)>1 else Path('.')
    negative_check()
    for e in (4,5,8,10):
        D=catalogue(e,base/f'cat{e}.txt')
        if e==4:assert sorted(map(len,D.values()))==[1,2,2,2,2,2]
        if e==5:assert not D
        if e in (8,10):
            D={M:W for M,W in D.items() if len(W)>=13-e}
            assert sorted(D)==({8:[(0,1,2,3,6,14),(0,1,2,3,10,17)],10:[(0,1,2,7)]}[e])
            for M,W in sorted(D.items()):prepare(e,M,W,sys.argv[2] if len(sys.argv)>2 else None)
