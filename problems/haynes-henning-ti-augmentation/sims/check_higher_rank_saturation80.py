#!/usr/bin/env python3
"""Literal higher-rank saturation diagnostics; run from this sims directory."""
from check_rank_three_saturation80 import bits, one, maximal_independent, costs, max_indep, nxadj, quotient_expand
import random
import networkx as nx

def exact_transversal(v,es):
    es=tuple(set(es))
    if not es:return 0
    assert all(es)
    es=tuple(e for e in es if not any(f!=e and f&e==f for f in es))
    R=0;left=list(es)
    while left:
        x=max(range(v),key=lambda j:sum(bool(e>>j&1) for e in left))
        R|=1<<x;left=[e for e in left if not e>>x&1]
    best=R
    def dfs(P,es):
        nonlocal best
        if not es:
            if P.bit_count()<best.bit_count():best=P
            return
        if P.bit_count()+1>=best.bit_count():return
        e=min(es,key=int.bit_count)
        for x in sorted(bits(e),key=lambda x:-sum(bool(f>>x&1) for f in es)):
            dfs(P|(1<<x),[f for f in es if not f>>x&1])
    dfs(0,list(es));return best
def strong_parts(adj,I,min_first=False):
    n=len(adj);comp=((1<<n)-1)^I
    conflicts=[0]*n
    for y in bits(comp):
        E=adj[y]&I
        assert E
        for x in bits(E):conflicts[x]|=E^(1<<x)
    available=I;S=0
    while available:
        x=(min if min_first else max)(bits(available),key=lambda x:adj[x].bit_count())
        S|=1<<x;available&=~(conflicts[x]|(1<<x))
    return S
def check_general4plus(adj,I,d):
    n=len(adj);full=(1<<n)-1
    comp=full^I
    B=sum(1<<y for y in bits(comp) if not adj[y]&comp)
    C=comp^B
    if not B:return
    i=I.bit_count();b=B.bit_count();c=C.bit_count();h=i-b
    S=strong_parts(adj,I)
    B0=sum(1<<y for y in bits(B) if not adj[y]&S)
    C0=sum(1<<y for y in bits(C) if not adj[y]&S)
    U=0
    for y in bits(B0):U|=adj[y]&I
    W=I^(S|U)
    K=maximal_independent(adj,C0)
    Wret=sum(1<<x for x in bits(W) if not adj[x]&K)
    M=S|B0|K|Wret
    F=sum(1<<y for y in bits(B^B0) if not adj[y]&~M)
    s,u,w,b0,f=(m.bit_count() for m in [S,U,W,B0,F])
    g=b-b0-f;c0=C0.bit_count();c1=c-c0
    z0=min(c0,h);z1=min(c1,h)
    assert f+g+c1>=d*s
    assert all((adj[y]&Wret).bit_count()>=d-1 for y in bits(F))
    R=exact_transversal(n,[adj[y]&Wret for y in bits(F)])
    J=M^R
    Lmix=costs(adj,J)[0]
    assert Lmix<=2*R.bit_count()+h
    assert costs(adj,M)[0]<=f+h
    if d==4: assert 4*R.bit_count()<=w+f
    if d==5: assert 9*R.bit_count()<=2*(w+f)
    J1=S|B0|K;L1=costs(adj,J1)[0]
    assert L1<=2*w+z1
    P0=exact_transversal(n,[adj[y]&I for y in bits(B0)])
    if d==4:assert 6*P0.bit_count()<=u+2*b0
    if d==5:assert 7*P0.bit_count()<=u+2*b0
    P=S|P0
    Bsat=sum(1<<y for y in bits(B) if not adj[y]&I&~P)
    Csat=sum(1<<y for y in bits(C) if not adj[y]&I&~P)
    J2=(I^P)|Bsat|maximal_independent(adj,Csat)
    L2=costs(adj,J2)[0]
    assert L2<=2*P.bit_count()+z0
    ell=min(b,L1,Lmix,L2)
    if d==4:assert 57*ell<=22*n
    if d==5:assert 58*ell<=21*n
def check_bip_advanced(adj,A,dA,dB):
    n=len(adj);B=((1<<n)-1)^A;a=A.bit_count();b=B.bit_count()
    S=strong_parts(adj,A)
    B0=sum(1<<y for y in bits(B) if not adj[y]&S)
    U=0
    for y in bits(B0):U|=adj[y]&A
    W=A^(S|U)
    F=sum(1<<y for y in bits(B^B0) if not adj[y]&U)
    s,u,w,b0,f=(m.bit_count() for m in [S,U,W,B0,F])
    g=b-b0-f
    assert f+g>=dA*s
    R=exact_transversal(n,[adj[y]&W for y in bits(F)])
    M=(S|W|B0)^R
    assert costs(adj,M)[1:]==(R.bit_count(),0)
    P0=exact_transversal(n,[adj[y]&U for y in bits(B0)])
    P=S|P0
    J=(A^P)|sum(1<<y for y in bits(B) if not adj[y]&~P)
    t=min((costs(adj,M)[0]+1)//2,(costs(adj,J)[0]+1)//2)
    assert (7*dA-6)*t<=dA*n
    if a>=b and dA>=4 and dB>=4:assert 31*t<=5*n
    if a>=b and dA>=5 and dB>=5:assert 94*t<=13*n
    if a>=b and dA>=6 and dB>=5:assert 23*t<=3*n

def main():
    rng=random.Random(80122028)
    counts_adv=[0,0,0,0,0]
    for d in [4,5]:
        for G in nx.graph_atlas_g():
            if len(G)<d+1 or min(dict(G.degree()).values())<d:continue
            adj=nxadj(G);check_general4plus(adj,max_indep(adj),d);counts_adv[d-4]+=1
        for n in range(d+3,23):
            for k in range(60):
                G=nx.fast_gnp_random_graph(n,rng.choice([.2,.3,.4,.5,.65,.8]),seed=rng.randrange(1<<32))
                for x in range(n):
                    while G.degree(x)<d:
                        y=rng.choice([v for v in range(n) if v!=x and not G.has_edge(x,v)])
                        G.add_edge(x,y)
                adj=nxadj(G);check_general4plus(adj,max_indep(adj),d);counts_adv[d-2]+=1
    for k in range(3000):
        a=rng.randrange(3,14);b=rng.randrange(3,14);dA=rng.randrange(3,min(7,b)+1);dB=rng.randrange(3,min(6,a)+1)
        es=[sum(1<<x for x in rng.sample(range(a),rng.randrange(dB,a+1))) for y in range(b)]
        for x in range(a):
            inds=[j for j,e in enumerate(es) if not e>>x&1]
            z=b-len(inds)
            if z<dA:
                for j in rng.sample(inds,dA-z):es[j]|=1<<x
        adj,_=quotient_expand(a,es,[1]*a);A=(1<<a)-1
        check_bip_advanced(adj,A,dA,dB)
        check_bip_advanced(adj,((1<<len(adj))-1)^A,dB,dA)
        counts_adv[4]+=1
    print("PASS",counts_adv)
if __name__=="__main__":main()
