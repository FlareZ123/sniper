#!/usr/bin/env python3
"""Exact small tests of symmetric marked-block attachment and incidence separation."""
from collections import Counter
from itertools import combinations, product
from random import Random
from fractions import Fraction
from leaf_extension_agent81 import graph, emb, copies, complete_blowup


def disjoint(graphs):
    cs=[];es=[];ori=graphs[0][2]
    for G in graphs:
        k=len(cs);cs.extend(G[0]);es.extend((u+k,v+k,l) for (u,v),l in G[1].items());assert ori==G[2]
    return graph(cs,es,ori)


def template(W,n,shift):
    """Two mirrored layers in cyclic group. Small diagnostics, not the proof's free-group lift."""
    cs=[];at={}
    for c in sorted(set(W[0])):
        at[c]=len(cs);cs.extend([c]*n)
    blocks=[];edges={}
    for sign in (1,-1):
        for h in range(n):
            b=tuple(at[c]+(h+sign*s)%n for c,s in zip(W[0],shift));assert len(set(b))==len(b)
            blocks.append(b)
            for (u,v),label in W[1].items():
                k=(b[u],b[v]) if W[2] else tuple(sorted((b[u],b[v])))
                if k in edges and edges[k]!=label:return None
                if W[2] and k[::-1] in edges:return None
                edges[k]=label
    return graph(cs,[(u,v,l) for (u,v),l in edges.items()],W[2]),blocks


def config(W,block,sigs):
    return {block[x]:dict(s) for x,s in sigs.items()}


def eligible(f,C,sigs):
    return all(set(s)<=set(C.get(f[x],{}).items()) for x,s in sigs.items())


def local_columns(W,R,blocks,sigs):
    fs=list(emb(W,R));cols=[[0]*len(blocks) for _ in R[0]];E=[]
    for j,b in enumerate(blocks):
        C=config(W,b,sigs);good=[f for f in fs if eligible(f,C,sigs)];E.append(len(good))
        for f in good:
            for v in f:cols[v][j]+=1
    assert len(set(E))==1 and E[0]>0
    return E[0],cols


def choose_template(W,sigs,nmin=4):
    # Find modest symmetric examples with support-separated columns. High incidence girth
    # in the proof is a sufficient condition; these tiny cyclic examples need not have it.
    rng=Random(81+len(W[0]));k=len(W[0])
    for n in range(nmin,15):
        for _ in range(120):
            shifts=[rng.randrange(n) for _ in range(k)]
            if len(set(zip(W[0],shifts)))<k:continue
            res=template(W,n,shifts)
            if res is None:continue
            R,bs=res;E,cols=local_columns(W,R,bs,sigs)
            supports=[tuple(bool(t) for t in c) for c in cols]
            if all(any(s) for s in supports) and len(set(supports))==len(R[0]):return R,bs,E
    raise AssertionError('no diagnostic template found')


def extension_data(W,R,blocks,sigs,d,choices):
    B=disjoint([R]*d);nr=len(R[0]);C={}
    for j,b in enumerate(choices):C.update({v+j*nr:s for v,s in config(W,blocks[b],sigs).items()})
    fs=[f for f in emb(W,B) if eligible(f,C,sigs)];D=Counter(v for f in fs for v in f)
    return len(fs),D


def side_orbit(F,S,W):
    n=len(S[0]);cs,es,ori=F;intended=(0,)*n+(1,)*len(W[0]);colors=[set(S[0]),set(W[0])]
    allowed=set()
    for a in colors[0]:
        for b in colors[0]:
            for l in set(S[1].values()):allowed.add((0,a,0,b,l))
    for (u,v),l in es.items():
        i,j=intended[u],intended[v]
        if i==j==0:continue
        allowed.add((i,cs[u],j,cs[v],l))
        if not ori:allowed.add((j,cs[v],i,cs[u],l))
    valid=set()
    for t in product((0,1),repeat=len(cs)):
        if any(c not in colors[i] for c,i in zip(cs,t)):continue
        if all((t[u],cs[u],t[v],cs[v],l) in allowed for (u,v),l in es.items()):valid.add(t)
    orbit={tuple(intended[i] for i in f) for f in emb(F,F)}
    assert orbit<=valid
    return len(valid) if valid==orbit else 0


def full_test(S,W,R,blocks,sigs,d,selected_configs,cross_old=None):
    M=max(max(J) for J,_ in selected_configs)+1;nr=len(R[0]);B=disjoint([R]*M)
    Gs=[complete_blowup(S,[1+(i%2)]+[1]*(len(S[0])-1))[0] for i in range(len(selected_configs))]
    Old=disjoint(Gs);cs=list(Old[0])+list(B[0]);es=[(u,v,l) for (u,v),l in Old[1].items()]
    off=len(Old[0]);es.extend((u+off,v+off,l) for (u,v),l in B[1].items())
    Ts=[];Dold=Counter();E=None;Enew=Counter();k=0
    for G,(J,Q) in zip(Gs,selected_configs):
        X=copies(S,G);Ts.append(len(X))
        for f,_ in X:
            for v in f:Dold[k+v]+=1
        C={}
        for j,q in zip(J,Q):C.update({j*nr+v:s for v,s in config(W,blocks[q],sigs).items()})
        for v in range(k,k+len(G[0])):
            for z,s in C.items():
                if cs[v] in s:
                    l,out=s[cs[v]];es.append((v,z+off,l) if out or not S[2] else (z+off,v,l))
        fcount,weights=extension_data(W,R,blocks,sigs,d,Q)
        if E is None:E=fcount
        assert fcount==E
        for v,w in weights.items():Enew[J[v//nr]*nr+v%nr]+=w*len(X)
        k+=len(G[0])
    H=graph(cs,es,S[2]);ns=len(S[0]);fcs=S[0]+W[0]
    fes=[(u,v,l) for (u,v),l in S[1].items()]+[(u+ns,v+ns,l) for (u,v),l in W[1].items()]
    for x,s in sigs.items():
        for c,(l,out) in s:
            for v,a in enumerate(S[0]):
                if a==c and (cross_old is None or v in cross_old[x]):fes.append((v,x+ns,l) if out or not S[2] else (x+ns,v,l))
    F=graph(fcs,fes,S[2]);X=copies(F,H);DF=Counter(v for f,_ in X for v in f)
    AS=sum(1 for _ in emb(S,S));AF=sum(1 for _ in emb(F,F));O=side_orbit(F,S,W);assert O;K=Fraction(O*AS*E,AF)
    assert len(X)==K*sum(Ts)
    assert all(DF[v]==K*Dold[v] for v in range(off))
    assert all(DF[off+v]*AF==O*AS*Enew[v] for v in range(len(B[0])))
    assert sum(DF.values())==len(F[0])*len(X)
    return len(H[0]),len(X),sum(Ts),E


def check():
    cases=[]
    # Distinct actual old labels for two marked roles of the same new color.
    W=graph('bbb',[(0,1,'x'),(1,2,'x')]);sigs={0:(('a',('f',True)),),2:(('a',('g',True)),)};cases.append((W,sigs))
    # A disconnected outside pattern, with two attached components and one unmarked vertex.
    W=graph('bcc',[(0,1,'x')]);sigs={0:(('a',('f',True)),),2:(('a',('g',True)),)};cases.append((W,sigs))
    # Distinct colors, rooted directed two-edge path.
    W=graph('bcd',[(0,1,'x'),(1,2,'y')],True);sigs={0:(('a',('f',False)),)};cases.append((W,sigs))
    # Two disconnected arcs of the same actual endpoint colors and different marked labels.
    W=graph('bcbc',[(0,1,'x'),(2,3,'x')],True);sigs={0:(('a',('f',True)),),3:(('a',('g',False)),)};cases.append((W,sigs))
    total=[0]*4;local=0;configs=0;vectors=0
    for W,sigs in cases:
        R,blocks,E1=choose_template(W,sigs);nr=len(R[0]);local+=nr
        # All local configurations are in one translation/reflection orbit. Verify
        # extension totals and support distinction with two selected copies among three.
        Q=range(len(blocks));baseE=None;Drows=[]
        # Sample exhaustive first-coordinate configurations and second coordinate fixed,
        # enough to witness all columns of each of the three copies via rotated choices.
        for J in combinations(range(3),2):
            for q in Q:
                for pair in ((q,0),(0,q)):
                    E,D=extension_data(W,R,blocks,sigs,2,pair)
                    if baseE is None:baseE=E
                    assert E==baseE and all(2*x<=len(W[0])*E for x in D.values())
                    row=[0]*(3*nr)
                    for v,x in D.items():row[J[v//nr]*nr+v%nr]=x
                    Drows.append(row);configs+=1
        cols=list(zip(*Drows));support=[tuple(bool(x) for x in c) for c in cols]
        assert all(any(s) for s in support) and len(set(support))==len(cols);vectors+=len(cols)
        # Exact literal census on selected configuration rows, both d=1 and d=2.
        S=graph('aa',[(0,1,'e')],W[2])
        for d in (1,2):
            sc=[((0,),(0,)),((1,),(1,)),((0,),(2,))] if d==1 else [((0,1),(0,1)),((1,2),(2,0)),((0,2),(1,2))]
            z=full_test(S,W,R,blocks,sigs,d,sc);total=[x+y for x,y in zip(total,z)]
    # Overlapping actual palettes, forced by distinct edge-label regions; then
    # an orbit-forced cut whose two side assignments are exchanged by reflection.
    for W in (graph('aaa',[(0,1,'x'),(1,2,'x')]),graph('aa',[(0,1,'e')])):
        S=graph('aa',[(0,1,'e')]);sigs={0:(('a',('f',True)),)}
        R,blocks,E1=choose_template(W,sigs)
        z=full_test(S,W,R,blocks,sigs,2,[((0,1),(0,1)),((1,2),(2,0)),((0,2),(1,2))],{0:{1}})
        total=[x+y for x,y in zip(total,z)]
    S=graph('aa',[(0,1,'e')]);W=graph('aa',[(0,1,'e')]);F=graph('aaaa',[(0,1,'e'),(1,2,'e'),(2,3,'e')])
    assert side_orbit(F,S,W)==0
    print('PASS 10 literal host censuses;' ,total,'[vertices,F copies,S copies,extension totals];',local,'local vertices;',configs,'configuration rows;',vectors,'positive support-distinct outside columns; overlap and orbit-positive and nonforced-cut negative controls')

if __name__=='__main__':check()
