"""Exact diagnostics for near-serial capacity and lane-polynomial upper bound.
Run with --atlas (NetworkX); default checks the scalar interval lemma and families.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations
from math import comb,isqrt
import argparse,random
from psd_fixed_time_capacity_agent8 import family,components,prodcap

def history(adj,S):
    W=set(range(len(adj)))-S;out=[]
    while W:
        F={}
        for C in components(adj,W):
            nbr=set().union(*(adj[v] for v in C))-W
            for u in sorted(nbr):
                nn=adj[u]&C
                if len(nn)==1:F[next(iter(nn))]=u
        if not F:return None
        out.append(F);W-=F.keys()
    return out

def replay(adj,T,H):
    n=len(adj);extra=set().union(*(set(F) for F in H if len(F)>1)) if H else set()
    O=T|extra;B=set(O);steps=[];events=[]
    for F in H:
        if len(F)>1:events.append(None);continue
        v,u=next(iter(F.items()));assert u in B and adj[u]-B=={v}
        steps.append((u,v));events.append((len(steps),u,v));B.add(v)
    assert len(B)==n
    birth={v:0 for v in O};end={v:len(steps)+1 for v in range(n)};lane={v:i for i,v in enumerate(sorted(O))}
    for i,(u,v) in enumerate(steps,1):birth[v]=i;end[u]=i;lane[v]=lane[u]
    for u in range(n):
        assert birth[u]<end[u]
        for v in adj[u]:assert max(birth[u],birth[v])<=min(end[u],end[v])
    return O,extra,steps,events,birth,end,lane

def run_bound(t,m,l):
    M=m+2*l;err=0 if t==1 else 4*(t-1)*l*(M+l)*(M+1)**(t-2)
    return prodcap(M,t)-1+(l-1)*(prodcap(M,t-1)-1 if t>1 else 0)+l+err

def near_check(adj,S,T,F,H,R):
    n=len(adj);k=len(S);t=len(F);O,extra,steps,events,birth,end,lane=R
    h=len(extra);b=sum(len(x)>1 for x in H);e=n-k-len(H)
    assert b<=e and h==b+e<=2*e and len(O)==k+h
    Cid={v:ci for ci,C in enumerate(components(adj,set(range(n))-S)) for v in C}
    pred={v:u for u,v in steps};ls=defaultdict(int)
    for v in Cid:
        if v not in pred or pred[v] in S:ls[Cid[v]]+=1
    assert sum(ls.values())<=2*k+h
    B=set(O);U=set();run=[];states=[];local=0;special=0;sumrun=0
    def flush():
        nonlocal run,local,sumrun
        m=len((B&S)-U);states.append(m)
        if not run:return
        i0,u0,v0=run[0];i1,_,_=run[-1];C=Cid[v0];l=ls[C]
        assert all(Cid[u]==Cid[v]==C for _,u,v in run)
        W={v for v in Cid if Cid[v]==C and birth[v]>=i0 and end[v]<=i1}
        boundary={v for v in Cid if Cid[v]==C and v not in W and birth[v]<=i1 and end[v]>=i0}
        assert len(boundary)<=2*l and len(run)-len(W)<=l
        assert all((adj[v]-W)<=((B&S)-U)|boundary for v in W)
        assert len(run)<=run_bound(t,m,l)
        local+=1;sumrun+=len(run);run=[]
    for E in events:
        if E is None:flush();continue
        i,u,v=E
        if u in S or v in S:flush();special+=1
        else:run.append(E)
        B.add(v);U.add(u)
    flush()
    assert special<=2*k and len(states)<=2*k+b+1
    assert sum(x**t for x in states)<=2*sum(x**t for x in range(k+1))+b*k**t
    assert k+h+special+sumrun==n
    D=isqrt(2*k+h)+1
    Csize=defaultdict(int)
    for v,C in Cid.items():Csize[C]+=1
    for C,l in ls.items():assert Csize[C]<=(k+l)*(k+1)**(t-1)
    high=sum((k+l)*(k+1)**(t-1) for l in ls.values() if l>D)
    if t==1:err=3*D
    else:err=Q(t*(2*D+t),t**t)*(k+2*D+t)**(t-1)+D*(k+2*D+1)**(t-1)+D+4*(t-1)*D*(k+3*D)*(k+2*D+1)**(t-2)
    bound=k+h+2*k+high+Q(2*sum(x**t for x in range(k+1))+b*k**t,t**t)+(2*k+b+1)*err
    assert n<=bound
    return local

def coeff(r,w):
    if w==0:return 1
    if r==0:return 0
    return sum(comb(r,j)*2**j*comb(w-1,j-1) for j in range(1,min(r,w)+1))

def lane_check(adj,S,F,R):
    O,extra,steps,events,birth,end,lane=R;p=len(O);n=len(adj);t=len(F)
    endpoints={0,len(steps)+1}|{a for v in S for a in (birth[v],end[v])}
    cells=list(zip(sorted(endpoints),sorted(endpoints)[1:]));count=0
    def meet(v,J):return max(birth[v],J[0])<min(end[v],J[1])
    def cover(v,J):return birth[v]<=J[0] and end[v]>=J[1]
    def rec(C,A,used,J,i):
        nonlocal count
        active=[v for v in C if cover(v,J) or meet(v,J)]
        white_lanes={lane[v] for v in active}
        w=len(white_lanes)
        if not w:return
        q=sum(cover(v,J) for v in A-used);r=t-i
        assert r>=1 and q+w<=p
        assert white_lanes=={lane[v] for v in C if birth[v]<=J[0] and end[v]>J[0]}
        targets=C&F[i].keys();src={F[i][v] for v in targets};assert len(src)==len(targets) and src<=A-used
        m=sum(J[0]<birth[v] and end[v]<J[1] for v in targets)
        assert m<=q
        newA=A|targets;newused=used|src
        endpoints={J[0],J[1]}|{x for v in targets for x in (birth[v],end[v]) if J[0]<x<J[1]}
        sub=list(zip(sorted(endpoints),sorted(endpoints)[1:]));children=list(components(adj,C-targets))
        for L in white_lanes:
            actual=sum(lane[v]==L and meet(v,J) for v in C)
            born=sum(lane[v]==L and meet(v,J) for v in targets)
            assert born<=m+2
            pot=2**(q+w-1)*coeff(r,w)
            assert actual<=pot,(actual,pot,q,w,r)
            childsum=0
            for J1 in sub:
                d=sum(cover(v,J1) for v in targets)
                hits=[D for D in children if any(lane[v]==L and meet(v,J1) for v in D)]
                assert len(hits)<=1
                if hits:
                    D=hits[0];w1=len({lane[v] for v in D if meet(v,J1)});q1=sum(cover(v,J1) for v in newA-newused)
                    assert q1<=q-m+d and w1<=w-d
                    childsum+=2**(q1+w1-1)*coeff(r-1,w1)
            assert born+childsum<=pot
            count+=1
        if i+1<t:
            for D in children:
                for J1 in sub:
                    if any(meet(v,J1) for v in D):rec(D,newA,newused,J1,i+1)
        else:assert not children
    for C in components(adj,set(range(n))-S):
        for J in cells:
            if any(meet(v,J) for v in C):rec(C,set(S),set(),J,0)
    assert n<=len(S)+p*(2*len(S)+1)*2**(p-1)*coeff(t,p)
    return count

def interval_lemma_checks():
    random.seed(9318);checks=0
    for _ in range(8000):
        J=(0,12);I=[]
        for j in range(random.randint(0,20)):
            a,b=sorted(random.sample(range(-4,17),2))
            if max(a,0)<min(b,12):I.append((a,b))
        w=random.randint(1,20);r=random.randint(0,9)
        def f(d):return coeff(r,w-d) if d<w else 0
        ends={0,12}|{x for a,b in I for x in (a,b) if 0<x<12};ends=sorted(ends)
        m=sum(0<a<b<12 for a,b in I)
        total=sum(f(sum(a<=x and b>=y for a,b in I)) for x,y in zip(ends,ends[1:]))
        assert total<=f(0)+2*sum(f(d) for d in range(1,w))+m*(f(0)+f(1))
        checks+=1
    print('weighted interval lemma random exact cases:',checks,'PASS')

def checks(atlas):
    interval_lemma_checks();families=local=cells=0
    for t in range(1,4):
        for k in range(5,9):
            adj,S,T,*_=family(k,t);F=history(adj,S);H=history(adj,T);R=replay(adj,T,H)
            local+=near_check(adj,S,T,F,H,R);cells+=lane_check(adj,S,F,R);families+=1
    print('family graphs:',families,'near-serial runs:',local,'lane cells:',cells,'PASS')
    if atlas:
        import networkx as nx
        graphs=pairs=near=local=cells=0
        for G in nx.graph_atlas_g():
            n=len(G)
            if n==0:continue
            adj=[set(G[u]) for u in range(n)]
            for k in range(1,n):
                seeds=[]
                for X in combinations(range(n),k):
                    X=set(X);H=history(adj,X)
                    if H is not None:seeds.append((X,H))
                if seeds:break
            else:continue
            graphs+=1
            T,H=max(seeds,key=lambda z:len(z[1]));R=replay(adj,T,H)
            for S,F in seeds:
                local+=near_check(adj,S,T,F,H,R);cells+=lane_check(adj,S,F,R);pairs+=1
                if len(H)<n-k:near+=1
        print('atlas graphs:',graphs,'pairs:',pairs,'nonserial pairs:',near,'internal runs:',local,'lane cells:',cells,'PASS')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--atlas',action='store_true');checks(p.parse_args().atlas)
