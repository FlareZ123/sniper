#!/usr/bin/env python3
"""Exact diagnostics for mixed-seam cyclic cut form and red deficit lifts."""
from itertools import product, combinations
from random import Random

def cuts(n): return range(1,1<<(n-1))
def crossing(edges,S): return sum(((S>>a)^(S>>b))&1 for a,b,*_ in edges)
def test_form(groups,seams,edges,S):
    colors=[]
    for vs in groups:
        C={S>>v&1 for v in vs};colors.append(next(iter(C)) if len(C)==1 else -1)
    sp=[i for i,c in enumerate(colors) if c==-1]
    if not sp:
        assert sum(colors[i]!=colors[(i+1)%len(colors)] for i in range(len(colors)))==2
    elif len(sp)<=2 and (len(sp)==1 or (sp[0]-sp[1])%len(colors) in (1,len(colors)-1)) and len({c for c in colors if c!=-1})==1:
        pass
    else:
        assert seams.count(1)==1 and len(sp)==1, (groups,seams,colors,S,crossing(edges,S))
        k=seams.index(1); seq=[colors[(k+1+j)%len(colors)] for j in range(len(colors))]
        i=seq.index(-1);assert 0<i<len(seq)-1 and len(set(seq[:i]))==len(set(seq[i+1:]))==1 and seq[0]!=seq[-1]

def check_local(groups,stubs,inside,edges):
    for i,vs in enumerate(groups):
        if len(vs)==1:continue
        for s in cuts(len(vs)):
            S=sum((s>>j&1)<<v for j,v in enumerate(vs)); c=crossing(inside[i],S)
            L,R=stubs[i]; t=sum(S>>v&1 for v in L+R); d=len(L)+len(R)
            if c<max(3-t,3-d+t): return False
            a={S>>v&1 for v in L};b={S>>v&1 for v in R}
            if len(a)==len(b)==1 and a!=b and c<=2:return False
    return True

def ring(r,single,rng):
    seams=[2]*r
    if single:seams[rng.randrange(r)]=1
    groups=[];n=0
    for _ in range(r):
        sz=rng.choices([1,2,3],[3,4,1])[0];groups.append(list(range(n,n+sz)));n+=sz
    stubs=[];inside=[]
    for i,vs in enumerate(groups):
        L=[rng.choice(vs) for _ in range(seams[(i-1)%r])];R=[rng.choice(vs) for _ in range(seams[i])];stubs.append((L,R))
        es=[]
        for a,b in combinations(vs,2):es.extend([(a,b)]*rng.randint(0,4))
        inside.append(es)
    edges=sum(inside,[])+[(a,b) for i in range(r) for a,b in zip(stubs[i][1],stubs[(i+1)%r][0])]
    return groups,seams,edges,stubs,inside,n

def lift_test(rng,cases=1200):
    # Directly enumerate every assignment of the two ports for every red
    # occurrence in small cuts; compare the exact minimum separating lift.
    count=0
    for _ in range(cases):
        n=rng.randrange(3,8);U=rng.randrange(1,(1<<n)-1);V=((1<<n)-1)^U
        across=[(a,b) for a in range(n) for b in range(a+1,n) if (U>>a&1)!=(U>>b&1)]
        c=rng.choice([3,4]); edges=[(*rng.choice(across),rng.randrange(2)) for _ in range(c)]
        same=[(a,b) for a in range(n) for b in range(a+1,n) if (U>>a&1)==(U>>b&1)]
        if same:edges += [(*rng.choice(same),rng.randrange(2)) for _ in range(rng.randrange(3))]
        C=U&rng.randrange(1,1<<n);D=V&rng.randrange(1,1<<n)
        if not C or not D:continue
        red=[(a,b) for a,b,r in edges if r];black=[(a,b) for a,b,r in edges if not r]
        expect=c+sum(bool((C>>a&1 and D>>b&1) or (C>>b&1 and D>>a&1)) for a,b in red)
        best=10**9
        for bits in product([0,1],repeat=2*len(red)):
            cost=crossing(black,U);valid=True
            for i,(a,b) in enumerate(red):
                x,y=bits[2*i:2*i+2];aa=U>>a&1;bb=U>>b&1
                cost+=(aa!=x)+2*(x!=y)+(y!=bb)
                if C>>a&1 and x!=1 or C>>b&1 and y!=1 or D>>a&1 and x!=0 or D>>b&1 and y!=0: valid=False
            if valid:best=min(best,cost)
            if cost<=4:
                for i,(a,b) in enumerate(red):
                    x,y=bits[2*i:2*i+2];aa=U>>a&1;bb=U>>b&1
                    if aa==bb:assert x==y==aa
                    elif x!=y:assert x==aa and y==bb and c==3
        assert best==expect,(edges,U,C,D,best,expect)
        count+=1
    return count

def main():
    rng=Random(241004);accepted=[0,0];tested=[0,0];cutcount=[0,0];nonlocal_split=0
    for single in (0,1):
        for _ in range(1200):
            r=rng.choice([5,6,7]);groups,seams,edges,stubs,inside,n=ring(r,single,rng);tested[single]+=1
            if n>15 or not check_local(groups,stubs,inside,edges):continue
            accepted[single]+=1
            for S in cuts(n):
                c=crossing(edges,S);assert c>=3
                if c<=4:
                    test_form(groups,seams,edges,S);cutcount[single]+=1
                    cols=[{S>>v&1 for v in vs} for vs in groups]
                    if any(len(x)>1 for x in cols) and {0} in cols and {1} in cols:nonlocal_split+=1
    print('random ring trials',tested,'accepted',accepted,'cheap cuts checked',cutcount,'nonlocal singleton splits',nonlocal_split)
    print('red-lift exact cases',lift_test(rng))
if __name__=='__main__':main()
