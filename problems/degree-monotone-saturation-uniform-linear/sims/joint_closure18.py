#!/usr/bin/env python3
"""Coupled exact path-forest necessary conditions for the exceptional cubic cut.
The same terminal deletion path supplies forests on BOTH the old four-cut
and the shifted five-cut. No graph order bound. An unnamed token stands for
one nonempty path of actual unnamed vertices, never an invented edge.
"""
from functools import lru_cache
from itertools import permutations, product, combinations
from pathlib import Path
import argparse, subprocess, hashlib
P=tuple(range(4)); T=(0,1,4)
# Old A named triple a0,a1,x and its exterior neighbors y0,y1,z.
BASE_A=((0,4),(1,4),(0,5),(1,6),(4,7))
NEW_A=(5,6,7,2,3)  # y0,y1,z,a2,a3
NEW_B=(100,101,104,2,3)  # a0,a1,x,b2,b3; 100+ moved labels

def matchings(p):
    if not p:
        yield ();return
    a,*q=p
    yield from matchings(q)
    for i,b in enumerate(q):
        for r in matchings(q[:i]+q[i+1:]):yield ((a,b),)+r

class Engine:
    """Path-forest signature algorithm, following Agent141's boundary engine."""
    def __init__(self,m):
        self.m=m
        self.sigs=tuple((s,r) for s in range(1,1<<m) for r in matchings([i for i in range(m) if s>>i&1]) if s.bit_count()-2*len(r)<=2)
        self.si={v:i for i,v in enumerate(self.sigs)};self.n=len(self.sigs)
        self.through=sum(1<<i for i,(s,r) in enumerate(self.sigs) if s.bit_count()==2*len(r))
        self.compat=[]
        for s,r in self.sigs:
            mask=0
            for j,(t,q) in enumerate(self.sigs):
                if s!=t:continue
                reach=s&-s
                while True:
                    nr=reach
                    for a,b in r+q:
                        x=(1<<a)|(1<<b)
                        if reach&x:nr|=x
                    if nr==reach:break
                    reach=nr
                if reach==s:mask|=1<<j
            self.compat.append(mask)
    @lru_cache(maxsize=50000)
    def cm(self,mask):
        out=0
        while mask:
            b=mask&-mask;mask-=b;out|=self.compat[b.bit_length()-1]
        return out
    @lru_cache(maxsize=50000)
    def wordsigs(self,w):
        if not w:return ((0,()),)
        out=set()
        for k in range(1,len(w)+1):
            end=tuple(sorted({x for x in (w[0],w[k-1]) if x<self.m}))
            opts=[(1<<x,()) for x in end]
            if len(end)==2:opts.append((sum(1<<x for x in end),(end,)))
            for (u,p),(v,q) in product(opts,self.wordsigs(w[k:])):
                assert not u&v;out.add((u|v,tuple(sorted(p+q))))
        return tuple(sorted(out))
    @lru_cache(maxsize=300000)
    def graphsig(self,labels,edges):
        a=[[] for _ in labels]
        for x,y in edges:a[x].append(y);a[y].append(x)
        if any(len(a[i])>(2 if x<self.m else 3) for i,x in enumerate(labels)):return -1
        for i,adj in enumerate(a):
            if len(adj)==3:
                out=0
                for j,e in enumerate(edges):
                    if i in e:
                        r=self.graphsig(labels,edges[:j]+edges[j+1:]);assert r>=0;out|=r
                return out
        seen=set();rows=[]
        for i in range(len(labels)):
            if i in seen:continue
            todo=[i];comp={i}
            while todo:
                x=todo.pop()
                for y in a[x]:
                    if y not in comp:comp.add(y);todo.append(y)
            seen|=comp
            tips=[x for x in comp if len(a[x])<2]
            start=min(tips) if tips else min(comp);x=start;prev=-1;w=[]
            while True:
                w.append(labels[x]);nxt=[y for y in a[x] if y!=prev]
                if not nxt or nxt[0]==start:break
                prev,x=x,nxt[0]
            assert len(w)==len(comp)
            if tips:rows.append(self.wordsigs(tuple(w)))
            else:rows.append(tuple(sorted({s for j in range(len(w)) for s in self.wordsigs(tuple(w[j:]+w[:j]))})))
        out=0
        for rr in product(*rows):
            mask=0;ps=[]
            for u,p in rr:assert not mask&u;mask|=u;ps+=p
            if mask and mask.bit_count()-2*len(ps)<=2:out|=1<<self.si[(mask,tuple(sorted(ps)))]
        return out
    def graph(self,vs,es,ports):
        assert len(set(vs))==len(vs) and set(ports)<=set(vs)
        loc={x:i for i,x in enumerate(vs)};lab={v:i for i,v in enumerate(ports)}
        labels=tuple(lab.get(v,self.m) for v in vs)
        edges=tuple(sorted({tuple(sorted((loc[x],loc[y]))) for x,y in es}))
        return self.graphsig(labels,edges)
    def bit(self,ports,pairs=()):
        return 1<<self.si[(sum(1<<i for i in ports),tuple(sorted(tuple(sorted(e)) for e in pairs)))]
E4=Engine(4);E5=Engine(5)
ENG=(E4,E4,E5,E5)
# Actual root and cover facts, proved in wedge-shifted-cut-agent18.md.
MUST=(E4.bit((2,)),E4.bit((3,)),E5.bit((2,4),((2,4),)),0)
# A and B opaque, A free port 3 and B free port 2 nonrootable,
# B cannot have any pair+root signature on old triple {0,1,3}.
# F cannot have a spanning port-pair path involving y0 or y1.
NO=(E4.through|E4.bit((3,)),
    E4.through|E4.bit((2,))|sum(E4.bit((0,1,3),(p,)) for p in combinations((0,1,3),2)),
    sum(E5.bit(p,(p,)) for p in combinations(range(5),2) if 0 in p or 1 in p),
    0)
# A through path from z to a3 is both z-rooted and a3-rooted.
MUST=(MUST[0],MUST[1],MUST[2]|E5.bit((2,))|E5.bit((4,)),0)

def feasible_pair(s,a,b):
    return not(a&NO[s] or b&NO[s+1] or ENG[s].cm(a|MUST[s])&(b|MUST[s+1]))

def minimal(opts):
    keep=[]
    for v in sorted(set(opts),key=lambda p:(sum(x.bit_count() for x in p),p)):
        if not any(all(x&y==x for x,y in zip(u,v)) for u in keep):keep.append(v)
    return tuple(keep)

def comps(n,k):
    if k==0:
        if n==0:yield ()
    elif k==1:yield(n,)
    else:
        for i in range(n+1):
            for v in comps(n-i,k-1):yield(i,)+v

def canon(words):return tuple(sorted(min(w,w[::-1]) for w in words))

class Projection:
    def __init__(self,an=(),bn=(),ae=(),be=()):
        self.names=(tuple(sorted(set(P)|{4,5,6,7}|set(an))),tuple(sorted(set(P)|set(bn))))
        self.edges=(frozenset(tuple(sorted(e)) for e in BASE_A+tuple(ae)),frozenset(tuple(sorted(e)) for e in be))
        assert all(set(e)<=set(self.names[s]) for s in (0,1) for e in self.edges[s])
        self.verts=tuple((s,x) for s in (0,1) for x in self.names[s]);self.adj={v:set() for v in self.verts}
        for s in (0,1):
            for a,b in self.edges[s]:self.adj[s,a].add((s,b));self.adj[s,b].add((s,a))
        for i in P:self.adj[0,i].add((1,i));self.adj[1,i].add((0,i))
        assert all(len(q)<=3 for q in self.adj.values())
        # A known full cubic neighborhood cannot use an unnamed edge.
        self.spare={v:3-len(q) for v,q in self.adj.items()}
    @staticmethod
    def wordgraph(words):
        vs=[];es=[];token=-1
        for w in words:
            row=[]
            for x in w:
                if x<0:row.append(token);token-=1
                else:row.append(x)
            vs.extend(row);es.extend(zip(row,row[1:]))
        return vs,es
    @lru_cache(maxsize=100000)
    def sig(self,s,words):
        vs,es=self.wordgraph(words);es+=list(self.edges[s])
        assert sorted(x for x in vs if x>=0)==list(self.names[s])
        return self.coupled_graph(s,vs,es)
    @staticmethod
    def coupled_graph(s,vs,es):
        # Original shore graph.
        old=E4.graph(vs,es,P)
        if old<0 or old&NO[s]:return None
        if s==0:
            # Moving T to B removes exactly those three named vertices.
            vnew=[x for x in vs if x not in T];enew=[(x,y) for x,y in es if x not in T and y not in T]
            new=E5.graph(vnew,enew,NEW_A)
        else:
            # B'=B union T; two old crossing edges become internal.
            vnew=vs+[100,101,104];enew=es+[(100,104),(101,104),(100,0),(101,1)]
            new=E5.graph(vnew,enew,NEW_B)
        if new<0 or new&NO[s+2]:return None
        return old,new
    @lru_cache(maxsize=10000)
    def side(self,s,root,omit,X,forced):
        rs,ri=root;os,oi=omit
        prefix_runs=[]
        for side,vertex in forced:
            if prefix_runs and prefix_runs[-1][0]==side:prefix_runs[-1][1].append(vertex)
            else:prefix_runs.append((side,[vertex]))
        req={j:tuple(row) for j,(side,row) in enumerate(prefix_runs) if side==s}
        runs=[(j,ri if j==0 else X[j-1],X[j] if j<len(X) else -2) for j in range(len(X)+1) if rs^(j&1)==s]
        ends={x for _,a,b in runs for x in (a,b) if x>=0}
        unused={x for x in self.names[s] if x not in ends and (s,x)!=omit}
        # Fix the prefix positions BEFORE permuting all remaining named vertices.
        templates=[];fixed=set();free=[]
        for j,a,b in runs:
            pr=req.get(j,())
            if pr and pr[0]!=a:return ()
            if a==b:
                if len(pr)>1:return ()
                templates.append((j,a,b,(),True));continue
            complete=j<len(prefix_runs)-1
            if b in pr:
                if pr[-1]!=b:return ()
                mid=pr[1:-1];complete=True
            else:
                if complete:return ()
                mid=pr[1:]
            if not set(mid)<=unused or fixed&set(mid):return ()
            fixed.update(mid);templates.append((j,a,b,mid,complete))
            if not complete:free.append(j)
        remain=sorted(unused-fixed);out=set();K=self.edges[s]
        def adjacent(a,b):return tuple(sorted((a,b))) in K
        for pp in permutations(remain):
            for lens in comps(len(pp),len(free)):
                extras={};z=0
                for j,l in zip(free,lens):extras[j]=pp[z:z+l];z+=l
                choices=[]
                for j,a,b,mid,complete in templates:
                    row=(a,)+mid+extras.get(j,())+(() if b<0 or a==b else (b,))
                    pr=req.get(j,())
                    if row[:len(pr)]!=pr:break
                    if j<len(prefix_runs)-1 and row!=pr:break
                    gaps=[]
                    for i,(x,y) in enumerate(zip(row,row[1:])):
                        opt=[]
                        if adjacent(x,y):opt.append(())
                        if i+1>=len(pr) and self.spare[s,x]>0 and self.spare[s,y]>0:opt.append((-1,))
                        if not opt:break
                        gaps.append(opt)
                    else:
                        opts=[]
                        for gg in product(*gaps):
                            w=(row[0],)
                            for g,x in zip(gg,row[1:]):w+=g+(x,)
                            if w[:len(pr)]!=pr:continue
                            if j<len(prefix_runs)-1 and w!=pr:continue
                            if b<0:
                                if omit not in self.adj[s,w[-1]]:opts.append(w)
                                if self.spare[s,w[-1]]>0:opts.append(w+(-1,))
                            else:opts.append(w)
                        if not opts:break
                        choices.append(opts);continue
                    break
                else:
                    for words in product(*choices):
                        # Each old shore has >=7 vertices; F has >=15 by
                        # independence and disjoint two-neighbor sets at five ports.
                        if (s==0 and len(self.names[s])<18 or s==1 and len(self.names[s])<7) and not any(-1 in w for w in words):continue
                        if s==os:words=words+((oi,),)
                        p=self.sig(s,canon(words))
                        if p is not None:out.add(p)
        return tuple(sorted(out))
    @lru_cache(maxsize=5000)
    def oriented(self,root,omit,prefix=(),crossings=(),orders=()):
        assert root!=omit and root in self.adj and omit in self.adj and omit not in self.adj[root]
        prefix=prefix or (root,);assert prefix[0]==root and omit not in prefix
        assert all(b in self.adj[a] for a,b in zip(prefix,prefix[1:]))
        forcedX=tuple(a[1] for a,b in zip(prefix,prefix[1:]) if a[0]!=b[0])
        portomit=omit[1] if omit[1]<4 else -1
        avail=[i for i in P if i!=portomit]
        out=set()
        for k in range(1,len(avail)+1):
            if crossings and k not in crossings:continue
            for X in permutations(avail,k):
                if orders and X not in orders:continue
                if root[1] in X and X[0]!=root[1]:continue
                if X[:len(forcedX)]!=forcedX:continue
                for (a,c),(b,d) in product(self.side(0,root,omit,X,prefix),self.side(1,root,omit,X,prefix)):
                    if feasible_pair(0,a,b) and feasible_pair(2,c,d):out.add((a,b,c,d))
        return minimal(out)
    def demand(self,a,b):
        assert b not in self.adj[a]
        common=self.adj[a]&self.adj[b]
        if common:
            w=min(common);third=self.adj[w]-{a,b}
            p=next(iter(third)) if len(third)==1 else None
            for u,v in [(a,b),(b,a)]:
                yield f'{u}->{v}',self.oriented(u,v,(u,w,p) if p else ())
        else:yield f'{a}|{b}',minimal(self.oriented(a,b)+self.oriented(b,a))
    def clear(self):self.side.cache_clear();self.sig.cache_clear();self.oriented.cache_clear()

def forest_options(shore,signature):
    """Necessary realization options for a signature itself, not just witnesses.
    Enumerate its marked spanning forest, augment known edges, and compute
    the two coupled signature masks. Every actual forest maps to an option.
    """
    s=shore%2;new=shore>=2;eng=ENG[shore]
    if not new:
        names=tuple(range(8)) if s==0 else P
        ports=P;edges=BASE_A if s==0 else ();minimum=18 if s==0 else 8
    elif s==0:
        names=ports=NEW_A;edges=();minimum=15
    else:
        names=P+(100,101,104);ports=NEW_B;edges=((100,104),(101,104),(100,0),(101,1));minimum=11
    edges={tuple(sorted(e)) for e in edges};portset=set(ports)
    spare={v:(2 if v in portset else 3)-sum(v in e for e in edges) for v in names}
    mask,pairs=signature;paired={x for pair in pairs for x in pair}
    runs=[(ports[a],ports[b]) for a,b in pairs]+[(ports[a],None) for a in range(eng.m) if mask>>a&1 and a not in paired]
    selected={ports[a] for a in range(eng.m) if mask>>a&1};unused=sorted(set(names)-selected)
    out=set()
    for pp in permutations(unused):
        for lens in comps(len(pp),len(runs)):
            choices=[];i=0
            for (a,b),l in zip(runs,lens):
                row=(a,)+pp[i:i+l]+(() if b is None else (b,));i+=l;gaps=[]
                for x,y in zip(row,row[1:]):
                    opts=[]
                    if tuple(sorted((x,y))) in edges:opts.append(())
                    if spare[x]>0 and spare[y]>0:opts.append((-1,))
                    if not opts:break
                    gaps.append(opts)
                else:
                    opts=[]
                    for gg in product(*gaps):
                        w=(row[0],)
                        for g,x in zip(gg,row[1:]):w+=g+(x,)
                        opts.append(w)
                        if b is None and spare[w[-1]]>0:opts.append(w+(-1,))
                    choices.append(opts);continue
                break
            else:
                for words in product(*choices):
                    if len(names)<minimum and not any(-1 in w for w in words):continue
                    vs,es=Projection.wordgraph(canon(words));es+=list(edges)
                    if new and s==0:
                        vs+=list(T);es+=list(BASE_A)
                    elif new and s==1:
                        # All edges incident to the moved triple are known, so
                        # this deletion loses no unknown path interval.
                        move={100,101,104};vs=[v for v in vs if v not in move];es=[e for e in es if not(set(e)&move)]
                    p=Projection.coupled_graph(s,vs,es)
                    if p is None:continue
                    masks=[0,0,0,0];masks[s],masks[s+2]=p
                    assert masks[shore]>>eng.si[signature]&1
                    # Known facts on the opposite shore reject incompatible masks.
                    if any(ENG[j].cm(masks[j]|MUST[j])&(masks[j+1]|MUST[j+1]) for j in (0,2)):continue
                    out.add(tuple(masks))
    return minimal(out)

class Formula:
    def __init__(self):
        self.offset=(0,E4.n,2*E4.n,2*E4.n+E5.n)
        self.nv=2*E4.n+2*E5.n;self.clauses=[];self.rows=[]
        for s in (0,2):
            e=ENG[s]
            for i,mask in enumerate(e.compat):
                for j in range(e.n):
                    if mask>>j&1:self.clauses.append((-self.var(s,i),-self.var(s+1,j)))
        for s in range(4):
            for i in range(ENG[s].n):
                if NO[s]>>i&1:self.clauses.append((-self.var(s,i),))
                if MUST[s]>>i&1:self.clauses.append((self.var(s,i),))
    def var(self,s,i):return self.offset[s]+i+1
    def demand(self,name,opts,condition=None):
        row=[]
        for masks in opts:
            self.nv+=1;v=self.nv;row.append(v)
            for s,mask in enumerate(masks):
                for i in range(ENG[s].n):
                    if mask>>i&1:self.clauses.append((-v,self.var(s,i)))
        self.clauses.append(tuple(row) if condition is None else (-condition,*row));self.rows.append((name,len(row)))
        print('DEMAND',name,len(row),flush=True)
    def solve(self,solver,out,check=None,expected=None):
        cnf=out.with_suffix('.cnf');lrat=out.with_suffix('.lrat')
        cnf.write_text(f'p cnf {self.nv} {len(self.clauses)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in self.clauses))
        run=subprocess.run([solver,'-q','--lrat','--no-binary',str(cnf),str(lrat)],capture_output=True,text=True)
        assert run.returncode in (10,20),(run.returncode,run.stderr)
        if run.returncode==10:
            vals={int(x) for l in run.stdout.splitlines() if l.startswith('v ') for x in l.split()[1:] if x!='0'}
            assert all(-x not in vals for x in vals)
            assert all(any(x in vals for x in c) for c in self.clauses)
            sigs=[(s,[sig for j,sig in enumerate(ENG[s].sigs) if self.var(s,j) in vals]) for s in range(4)]
            print('SAT',sigs,flush=True)
        else:
            empty=next((i for i,c in enumerate(self.clauses,1) if not c),None)
            if empty:lrat.write_text(f'{len(self.clauses)+1} 0 {empty} 0\n')
            print('UNSAT',self.nv,len(self.clauses),flush=True)
            if check:subprocess.run(['lean','--run',str(check),str(cnf),str(lrat)],check=True)
        print('RESULT',run.returncode,'vars',self.nv,'clauses',len(self.clauses),'sha256',hashlib.sha256(cnf.read_bytes()).hexdigest(),flush=True)
        if expected is not None:assert run.returncode==expected,(run.returncode,expected)
        return run.returncode

def build(level=2):
    f=Formula();p=Projection()
    # Main forced deletion witnesses. Order restrictions follow the proved root split.
    wedges=[((0,4),(0,5),(0,0),(1,0),((0,1,2),(0,2,1))),
            ((0,4),(0,6),(0,1),(1,1),((1,0,2),(1,2,0))),
            ((0,0),(0,1),(0,4),(0,7),((3,),))]
    for a,b,w,c,orders in wedges:
        for u,v in [(a,b),(b,a)]:f.demand('fixed '+str((u,v)),p.oriented(u,v,(u,w,c),orders=orders))
    for a,b in combinations(p.verts,2):
        if b in p.adj[a]:continue
        for name,opts in p.demand(a,b):f.demand('base '+name,opts)
    p.clear()
    if level>=1:
        # For each shifted F port, mark its two private neighbors. P3 theorem:
        # no nonport has two F port neighbors; T is fully saturated. Thus their
        # only named adjacencies are to the specified F port, and they are distinct.
        for u,v in zip(NEW_A,(0,1,4,2,3)):
            p=Projection(an=(8,9),ae=((u,8),(u,9)))
            other=(0,v) if v in T else (1,v)
            for a,b in [(8,9),(9,8)]:
                f.demand(f'F wedge {u}:{a}',p.oriented((0,a),(0,b),((0,a),(0,u),other),crossings=(3,) if u in (2,3) else ()))
            p.clear()
    if level>=2:
        # B old ports have disjoint neighbor pairs by unique shared neighbor.
        for i in P:
            p=Projection(bn=(8,9),be=((i,8),(i,9)))
            for a,b in [(8,9),(9,8)]:f.demand(f'B wedge {i}:{a}',p.oriented((1,a),(1,b),((1,a),(1,i),(0,i)),crossings=(3,)))
            p.clear()
    if level>=3:
        for s in range(4):
            for j,signature in enumerate(ENG[s].sigs):
                if NO[s]>>j&1:continue
                opts=forest_options(s,signature)
                f.demand(f'closure {s} {signature}',opts,condition=f.var(s,j))
    return f

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--solver',default='cadical');ap.add_argument('--out',type=Path,default=Path('/tmp/joint18'));ap.add_argument('--level',type=int,choices=(0,1,2,3),default=3);ap.add_argument('--check',type=Path);ap.add_argument('--expect',type=int,choices=(10,20));a=ap.parse_args()
    build(a.level).solve(a.solver,a.out,a.check,a.expect)
if __name__=='__main__':main()
