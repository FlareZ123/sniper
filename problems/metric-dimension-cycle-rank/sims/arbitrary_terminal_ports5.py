#!/usr/bin/env python3
"""Exact graph diagnostic for arbitrary-terminal branching port proof.
Independent BFS distances. Structured disjoint-parent generator targets shared
cotree groups and equal-level pairs, not just ordinary random graph peeling.
Finite evidence only. No external packages.
"""
from collections import Counter, defaultdict
from itertools import product
import random
from general_terminal5 import (distances, biconnected, gen, anc, lca_depth,
                               candidate_lists, cotree_components)


def structured(rng):
    # Allocate all terminal incidences before building the pure tree. Each
    # parent is a distinct leaf; every sink crosses root branches. Cotree
    # sets are concentrated in a branch so e<=d; private clusters can branch.
    k=rng.randrange(2,5)
    branches=rng.randrange(2,5)
    m=rng.randrange(branches,branches+7)
    labels=[]; specs=[]
    for i in range(m):
        a=i%branches
        b=(a+1)%branches if i<branches else rng.choice([j for j in range(branches) if j!=a])
        deg=rng.randrange(3,8)
        idx=len(labels); labels.extend([(b,i,0)]+[(a,i,j) for j in range(1,deg)])
        specs.append(list(range(idx,idx+deg)))
    adj=[set()]; h=[0]; par=[-1]
    def pure(parent):
        v=len(adj); adj.append({parent}); adj[parent].add(v)
        par.append(parent); h.append(h[parent]+1);return v
    groups=[(pure(0),[i for i,l in enumerate(labels) if l[0]==b]) for b in range(branches)]
    for level in range(2,k):
        new=[]
        for parent,ls in groups:
            # Partitions vary from long common stems to broad mixed groups.
            # Bias some clusters to a single sink, others to multiple sinks.
            ngrp=rng.randrange(1,min(5,len(ls))+1)
            if rng.randrange(3)==0:
                order=sorted(ls,key=lambda i:(labels[i][1],labels[i][2]))
            else:
                order=ls[:];rng.shuffle(order)
            cuts=sorted(rng.sample(range(1,len(ls)),ngrp-1))
            ends=[0]+cuts+[len(ls)]
            for i,j in zip(ends,ends[1:]):new.append((pure(parent),order[i:j]))
        groups=new
    leaves={}
    for parent,ls in groups:
        for i in ls:leaves[i]=pure(parent)
    np=len(adj);sinks={}
    for spec in specs:
        pp=[leaves[i] for i in spec];z=len(adj)
        adj.append(set(pp));h.append(k+1)
        for p in pp:adj[p].add(z)
        sinks[z]=(pp[0],tuple(pp[1:]))
    return adj,np,par,h,sinks


class Model:
    def __init__(self,adj,np,par,h,sinks):
        self.adj,self.np,self.par,self.h,self.sinks=adj,np,par,h,sinks
        self.n=len(adj)
        self.dist=[distances(adj,s) for s in range(self.n)]
        self.code=[[self.dist[s][v]-h[v] for s in range(self.n)] for v in range(self.n)]
        self.lists=candidate_lists(np,par,h,sinks)
        self.F,self.comps=cotree_components(self.n,sinks)
        self.iso={}
        for C,cyc in self.comps:
            zs=C&set(self.lists)
            if not cyc and len(zs)==1 and len(C&set(sinks))==1:
                z=next(iter(zs));self.iso[z]=C
        self.parentsets={z:(p,)+qs for z,(p,qs) in sinks.items()}
        self.A=[[anc(par,h,v,j) for j in range(h[v]+1)] for v in range(np)]
        self.d={};self.e={};self.Dq={}
        for z,(p,qs) in sinks.items():
            if len(qs)<2:continue
            self.d[z]=min(lca_depth(par,h,a,b) for i,a in enumerate(qs) for b in qs[i+1:])
            self.e[z]=max(lca_depth(par,h,p,q) for q in qs)
            self.Dq[z]={q:max(lca_depth(par,h,a,b) for a in (p,q) for b in (p,)+qs if a!=b) for q in qs}
    def below(self,v,u):
        return v<self.np and self.h[v]>=self.h[u] and self.A[v][self.h[u]]==u
    def touches(self,t,u):return any(self.below(a,u) for a in self.parentsets[t])
    def sep(self,pair,M):
        a,b=pair;return any(self.code[a][s]!=self.code[b][s] for s in M)
    def family(self,z,t,M):return all(self.sep(pair,M) for pair in self.lists[z][t])
    def allsep(self,z,M):return all(self.family(z,t,M) for t in self.lists[z])
    def state(self,z,hole):return self.iso[z]-{hole}
    def choose(self,z,M,ordinary=False):
        p,qs=self.sinks[z]
        opts=qs if ordinary else (z,)+qs
        return next((self.state(z,q) for q in opts if self.allsep(z,M|self.state(z,q))),None)
    def ports(self,z,M):
        d=self.d[z];p,qs=self.sinks[z];k=self.h[p]
        ell={}
        for a in (p,)+qs:
            ell[a]=d
            for j in range(d+1,k+1):
                u=self.A[a][j]
                if any(self.below(s,u) for s in M if s<self.np) or any(t!=z and self.touches(t,u) for t in self.sinks):
                    ell[a]=j
        B={a:self.A[a][l] for a,l in ell.items()};L=max(ell.values())
        return ell,B,L
    def roots(self,z,L):return {a:self.A[a][L] for a in self.parentsets[z]}
    def postp(self,z,a):return self.below(a,self.A[self.sinks[z][0]][self.d[z]+1])
    def check_pair(self,z,t,sz,st,M,kind):
        assert len(sz)==len(self.iso[z])-1 and len(st)==len(self.iso[t])-1
        marks=M|sz|st
        assert self.allsep(z,marks) and self.allsep(t,marks),('pair failure',kind,z,t,sz,st,self.parentsets,self.par,M)
    def pair_nonprivate(self,z,t,U,L,M):
        pz,Qz=self.sinks[z];pt,Qt=self.sinks[t]
        Rz=self.roots(z,L);Rt=self.roots(t,L)
        zb=Rz[pz]==U;tb=Rt[pt]==U
        if zb and tb:
            J=max(self.d[z],self.d[t])+1
            qz,qt=next((q,w) for q in Qz for w in Qt if self.A[q][J]!=self.A[w][J])
            sz,st=self.state(z,qz),self.state(t,qt);kind='bb'
        elif not zb and not tb:
            qz=next(q for q in Qz if Rz[q]==U);qt=next(q for q in Qt if Rt[q]==U)
            if self.postp(z,pt):sz,st=self.state(z,z),self.state(t,qt);kind='cc_drop'
            elif self.postp(t,pz):sz,st=self.state(z,qz),self.state(t,t);kind='cc_drop'
            else:sz,st=self.state(z,qz),self.state(t,qt);kind='cc_ordinary'
        elif zb:return self.pair_nonprivate(t,z,U,L,M)
        else:
            qz=next(q for q in Qz if Rz[q]==U)
            v=next((q for q in Qt if self.postp(z,q)),None)
            if v is not None:
                sz=self.state(z,z);st=self.state(t,next(q for q in Qt if q!=v));kind='cb_drop'
            else:
                sz=self.state(z,qz);st=self.choose(t,sz,ordinary=True);kind='cb_ordinary'
                assert st is not None,('BFS support missing',z,t,U,L,self.parentsets,self.par)
        self.check_pair(z,t,sz,st,set(),kind)
        return kind
    def pair_mixed(self,z,t,U,L,A,B,M):
        pz,Qz=self.sinks[z];pt,Qt=self.sinks[t]
        Rz=self.roots(z,L);V=B if U==A else A
        st=self.state(t,Qt[0])
        if Rz[pz]==U:
            v=next((q for q in Qz if Rz[q]==V),None)
            hole=next(q for q in Qz if q!=v)
            sz=self.state(z,hole);kind='mixed_b'
        elif Rz[pz]!=V:
            sz=self.state(z,next(q for q in Qz if Rz[q]==U));kind='mixed_c_ordinary'
        else:
            sz=self.state(z,z);kind='mixed_c_drop'
        # t's state supports z without fixed marks. For private t at baseline
        # d=L its distinguishing mark propagates via (1) with no ascent.
        self.check_pair(z,t,sz,st,set(),kind)
        return kind


def audit(g,counts,rng):
    adj,np,par,h,sinks=g
    if not biconnected(adj):return
    m=Model(*g);counts['valid']+=1
    if any(len(qs)>=3 for p,qs in sinks.values()):counts['high_degree']+=1
    b=rng.randrange(1,np)
    M={0,b}|{z for z,(p,qs) in sinks.items() if len(qs)==1}
    # Restrict to nongate isolated stars; formula tests also work for others.
    free={z for z,C in m.iso.items() if not (C&M) and m.e[z]<=m.d[z]}
    ports={z:m.ports(z,M) for z in free}
    for z in free:
        p,qs=sinks[z];d=m.d[z];k=h[p];H=k+1
        ell,B,L=ports[z];counts['stars']+=1
        for a in (p,)+qs:
            if ell[a]<k and sum(m.below(v,m.A[a][ell[a]+1]) for v in (p,)+qs)>1:
                counts['branching_private_subtrees']+=1
        # Every mark other than local types is not necessarily exterior;
        # use fixed marks and all vertices belonging to another sink's types.
        ext=M|{t for t in sinks if t!=z}|{q for t,(_,qq) in sinks.items() if t!=z for q in qq}
        ext.discard(z)
        for s in ext:
            # If s is itself a local q shared with another component it is a
            # contact by definition; isolated z excludes such cotree overlap.
            gg={a:m.code[B[a]][s] for a in (p,)+qs};mn=min(gg.values())
            assert m.dist[s][z]==H+mn,('sink formula',z,s,ell,B,gg)
            counts['sink_formula']+=1
            for a in (p,)+qs:
                for j in range(ell[a]+1,k+1):
                    x=m.A[a][j]
                    assert m.code[x][s]==min(gg[a],2*(H-j)+mn),('branch formula',z,s,a,j,ell,B,gg)
                    counts['branch_formula']+=1
        if L<=d:continue
        counts['nonprivate']+=1
        R=m.roots(z,L)
        assert len({R[q] for q in qs})>=2 and R[p] not in {R[q] for q in qs}
        if len({R[q] for q in qs})<len(qs):counts['grouped_nonprivate']+=1
        for U in set(B[a] for a in B if ell[a]==L):
            us=[a for a in (p,)+qs if R[a]==U]
            for s in ext:
                if s<np and m.below(s,U):
                    for q in qs:
                        if p in us or q in us:
                            assert m.family(z,q,{s}),('pure support',z,q,U,s,L,ell,B)
                            counts['pure_support']+=1
                            if m.Dq[z][q]>=L:counts['grouped_deep_family_support']+=1
            for t,(pt,Qt) in sinks.items():
                if t==z or not m.touches(t,U):continue
                # Binary marked sink or any ordinary nonbinary state, no
                # need for t to be a free star for the single support lemma.
                for hole in Qt:
                    S={t}|(set(Qt)-{hole})
                    win=m.choose(z,S,ordinary=(p in us))
                    assert win is not None,('marked support',z,t,hole,U,L,ell,B,m.parentsets,m.par)
                    counts['marked_sink_support']+=1
                    if len(us)>1:counts['marked_grouped_support']+=1
    # Test the constructive pair rules, without M0 assistance for nonprivate.
    zs=sorted(free)
    for i,z in enumerate(zs):
        ez,Bz,Lz=ports[z];pz,Qz=sinks[z]
        for t in zs[i+1:]:
            et,Bt,Lt=ports[t];pt,Qt=sinks[t]
            if Lz!=Lt:continue
            L=Lz;zn=L>m.d[z];tn=L>m.d[t]
            if zn and tn:
                Rz=m.roots(z,L);Rt=m.roots(t,L)
                for U in set(Rz.values())&set(Rt.values()):
                    assert U in set(Bz.values()) and U in set(Bt.values())
                    kind=m.pair_nonprivate(z,t,U,L,M)
                    counts['pair_'+kind]+=1
                    if len(set(Rz.values()))<len(Rz) or len(set(Rt.values()))<len(Rt):counts['grouped_pair']+=1
            elif zn!=tn:
                zz,tt=(z,t) if zn else (t,z)
                pp,qq=sinks[tt];A=m.A[qq[0]][L];B=m.A[pp][L]
                if A==B:continue # impossible if pure private and 2-connected
                R=m.roots(zz,L)
                for U in set(R.values())&{A,B}:
                    kind=m.pair_mixed(zz,tt,U,L,A,B,M);counts['pair_'+kind]+=1
            else:
                A=m.A[Qz[0]][L];B=m.A[pz][L];C=m.A[Qt[0]][L];D=m.A[pt][L]
                if A==B or C==D:continue
                if not ({A,B}&{C,D}):continue
                sz=m.state(z,Qz[0]);st=m.state(t,Qt[0])
                m.check_pair(z,t,sz,st,set(),'private_private');counts['pair_private_private']+=1
    # Also run literal local greedy elimination with the exact component setup.
    fixed=set(M);rem={}
    for C,cyc in m.comps:
        zs=C&set(m.lists)
        if cyc or b in C:fixed|=C
        elif len(zs)==1 and len(C&set(sinks))==1:rem[next(iter(zs))]=C
        elif zs:
            w=next(w for w in C if w<np and len(m.F[w])>=2 and any(z in zs for z in m.F[w]))
            S=C-{w};bad=[z for z in zs if not m.allsep(z,S)]
            if bad:S=C-{bad[0]}
            assert all(m.allsep(z,S) for z in zs);fixed|=S
        else:fixed|=C-{next(v for v in C if v<np)}
    while rem:
        found=None
        for z in rem:
            S=m.choose(z,fixed)
            if S is not None:found=(z,S);break
        if found is None:
            counts['irreducible_residuals']+=1
            # Build effective levels and validate actual highest pair.
            P={z:m.ports(z,fixed) for z in rem};eff={};roots={}
            for z,(ell,B,L) in P.items():
                p,qs=sinks[z];d=m.d[z]
                if L>d:
                    eff[z]=L;roots[z]=set(m.roots(z,L).values())
                    assert any(m.touches(t,U) for t in rem if t!=z for U in set(B[a] for a in B if ell[a]==L))
                else:
                    for l in range(d,0,-1):
                        A=m.A[qs[0]][l];B0=m.A[p][l]
                        assert A!=B0 and not m.sep((A,B0),fixed)
                        if any(m.touches(t,U) for t in rem if t!=z for U in (A,B0)):
                            eff[z]=l;roots[z]={A,B0};break
                    else:raise AssertionError(('no effective contact',z))
            z=max(eff,key=eff.get);L=eff[z]
            t,U=next((t,U) for t in rem if t!=z for U in roots[z] if m.touches(t,U))
            assert eff[t]==L and U in roots[t]
            # Test all literal state pairs as an independent existence oracle.
            win=next(((sz,st) for a in rem[z] for b0 in rem[t]
                      for sz,st in [(rem[z]-{a},rem[t]-{b0})]
                      if m.allsep(z,fixed|sz|st) and m.allsep(t,fixed|sz|st)),None)
            assert win is not None,('irreducible pair',z,t,adj,sinks,fixed)
            fixed|=win[0]|win[1];del rem[z];del rem[t];counts['actual_pair_steps']+=1
        else:
            z,S=found;fixed|=S;del rem[z];counts['local_steps']+=1
    assert len({tuple(m.code[v][s] for s in fixed) for v in range(m.n)})==m.n


def main(structured_attempts=2500,random_attempts=3000):
    rng=random.Random(51261215);counts=Counter()
    for _ in range(structured_attempts):audit(structured(rng),counts,rng)
    for _ in range(random_attempts):audit(gen(rng),counts,rng)
    for required in ('branching_private_subtrees','grouped_nonprivate','grouped_deep_family_support','marked_grouped_support','grouped_pair','pair_bb','pair_cc_ordinary','pair_cc_drop','pair_cb_ordinary','pair_cb_drop','pair_private_private','pair_mixed_b','pair_mixed_c_ordinary','pair_mixed_c_drop'):
        assert counts[required]>0,('missing coverage',required,counts)
    print('ARBITRARY_TERMINAL_PORTS_5_PASS',dict(sorted(counts.items())))

if __name__=='__main__':
    import sys
    main(*(map(int,sys.argv[1:])))
