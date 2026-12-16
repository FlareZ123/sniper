#!/usr/bin/env python3
"""Independent inverse contraction census, graph-isomorphism compression and exact rank.
Only standard library. The rank calculations use full squarefree monomial vectors,
not the original checker's sparse online-pivot implementation.
"""
from itertools import combinations, permutations
from collections import Counter, defaultdict
from math import comb
from functools import lru_cache

@lru_cache(None)
def pairs(n): return tuple(combinations(range(n),2))
@lru_cache(None)
def pi(n): return {e:i for i,e in enumerate(pairs(n))}
def encode(n,E): return sum(1<<pi(n)[tuple(sorted(e))] for e in set(map(lambda e:tuple(sorted(e)),E)))
@lru_cache(None)
def edges(n,g): return tuple(e for i,e in enumerate(pairs(n)) if g>>i&1)

def conn4(n,g):
    # Vertex adjacency bitmasks; every three-vertex deletion must be connected.
    a=[0]*n
    for u,v in edges(n,g): a[u]|=1<<v; a[v]|=1<<u
    if min(map(int.bit_count,a))<4:return False
    for T in combinations(range(n),3):
        rem=((1<<n)-1)^sum(1<<t for t in T)
        seen=rem&-rem
        while True:
            new=seen
            for u in range(n):
                if seen>>u&1:new|=a[u]&rem
            if new==seen:break
            seen=new
        if seen!=rem:return False
    return True

def bases():
    # A and B have four vertices; cross matching plus a 2-by-2 block.
    K=list(combinations(range(4),2))+list(combinations(range(4,8),2))
    D=[(j,j+4) for j in range(4)]
    P=set(K+D); Q=P|{(0,5),(1,4)}
    return [encode(8,G) for G in (P,P|{(0,5)},Q,Q-{(0,1)},Q-{(0,1),(4,5)})]

def rook(): return encode(9,((u,v) for u,v in pairs(9) if u//3==v//3 or u%3==v%3))

def splits(n,g):
    # A split is determined by the two subsets of the old neighbors. No
    # symmetry reduction at generation: all ordered choices, then deduplicate.
    for v in range(n):
        nb=tuple(b if a==v else a for a,b in edges(n,g) if v in (a,b))
        fixed=[e for e in edges(n,g) if v not in e]+[(v,n)]
        D=frozenset(nb)
        S=[frozenset(s) for k in range(3,len(nb)+1) for s in combinations(nb,k)]
        for A in S:
            for B in S:
                if A|B==D:
                    yield encode(n+1,fixed+[(v,u) for u in A]+[(n,u) for u in B])

def canonical(n,g):
    # Canonicalize by degree partition, then stable equitable refinement.
    # Enumerate every remaining permutation within the final cells.
    adj=[set() for _ in range(n)]
    for u,v in edges(n,g):adj[u].add(v);adj[v].add(u)
    cells=[tuple(u for u in range(n) if len(adj[u])==d) for d in sorted(set(map(len,adj)))]
    while True:
        out=[]
        for cell in cells:
            buckets=defaultdict(list)
            for u in cell:buckets[tuple(len(adj[u].intersection(c)) for c in cells)].append(u)
            out.extend(tuple(buckets[k]) for k in sorted(buckets))
        if out==cells:break
        cells=out
    E=edges(n,g); best=(1<<len(pairs(n)))-1; ix=pi(n)
    from itertools import product
    for p in product(*(permutations(c) for c in cells)):
        order=sum(p,()); mp=[0]*n
        for i,u in enumerate(order):mp[u]=i
        k=sum(1<<ix[tuple(sorted((mp[u],mp[v])))] for u,v in E)
        best=min(best,k)
    return best

@lru_cache(None)
def fullmatchings(n,k):
    # Recursively decide whether the least available vertex is unused or paired;
    # the complete-graph generation therefore emits each matching exactly once.
    def go(V,k):
        if k==0:yield ();return
        if len(V)<2*k:return
        u,*R=V
        yield from go(R,k)
        for v in R:
            for M in go([w for w in R if w!=v],k-1):yield ((u,v),)+M
    return tuple(go(list(range(n)),k))

@lru_cache(None)
def vectors(n,k):
    C=tuple(combinations(range(n),k));ix={sum(1<<u for u in S):j for j,S in enumerate(C)}
    out=[]
    for M in fullmatchings(n,k):
        row=[0]*len(C)
        for s in range(1<<k):
            c=ix[sum(1<<M[j][s>>j&1] for j in range(k))]
            row[c]=(-1)**s.bit_count()
        out.append((encode(n,M),tuple(row)))
    return tuple(out)

def rank(n,g,k=4):
    # Dense column elimination: choose a unit in the whole remaining matrix,
    # swap its row to the front, eliminate its column from all remaining rows.
    # Integer unit operations are valid over every field, including F2.
    A=[list(row) for mask,row in vectors(n,k) if mask&g==mask]
    r=0; C=comb(n,k); B=0
    for _ in range(C):
        unit=next(((i,j) for i in range(r,len(A)) for j,x in enumerate(A[i]) if abs(x)==1),None)
        if unit is None:break
        i,j=unit;A[r],A[i]=A[i],A[r]
        if A[r][j]==-1:A[r]=[-x for x in A[r]]
        for i in range(r+1,len(A)):
            a=A[i][j]
            if a:
                A[i]=[x-a*y for x,y in zip(A[i],A[r])]
                B=max(B,max(map(abs,A[i])))
        r+=1
        if r==comb(n,k)-comb(n,k-1):return r,True,B
    return r,not any(any(row) for row in A[r:]),B


from pathlib import Path
import argparse
import subprocess

ROOT=Path(__file__).parent

def split_cases(n,g,v):
    ns=sorted(b if a==v else a for a,b in edges(n,g) if v in (a,b))
    S=list(combinations(ns,3));fixed=[e for e in edges(n,g) if v not in e]+[(v,n)]
    return [encode(n+1,fixed+[(v,u) for u in A]+[(n,u) for u in B])
            for A in S for B in S if set(A)|set(B)==set(ns)]

def canonical_map(n,g):
    # Return canonical mask and permutation from canonical labels to original.
    # The kernel checks the resulting map, not the canonicalization algorithm.
    adj=[set() for _ in range(n)]
    for u,v in edges(n,g):adj[u].add(v);adj[v].add(u)
    cells=[tuple(u for u in range(n) if len(adj[u])==d) for d in sorted(set(map(len,adj)))]
    while True:
        out=[]
        for c in cells:
            buckets=defaultdict(list)
            for u in c:buckets[tuple(len(adj[u].intersection(d)) for d in cells)].append(u)
            out.extend(tuple(buckets[k]) for k in sorted(buckets))
        if cells==out:break
        cells=out
    E=edges(n,g);ix=pi(n);best=None;perm=None
    from itertools import product
    for p in product(*(permutations(c) for c in cells)):
        order=sum(p,()); mp=[0]*n
        for i,u in enumerate(order):mp[u]=i
        k=sum(1<<ix[tuple(sorted((mp[u],mp[v])))] for u,v in E)
        if best is None or k<best:best=k;perm=order
    return best,list(perm)

def unit_witness(n,g):
    # Greedy exact integer elimination; retain original matching and pivot
    # column indices. Choose sparse rows first to reduce kernel work.
    C=[sum(1<<u for u in S) for S in combinations(range(n),4)]
    rr=[(M,list(row)) for M,row in vectors(n,4) if M&g==M]
    need=comb(n,4)-comb(n,3);sel=[];cols=[]
    for _ in range(need):
        # Every previously pivoted column is zero in all remaining rows.
        choices=[(sum(x!=0 for x in row),i) for i,(_,row) in enumerate(rr) if any(abs(x)==1 for x in row)]
        assert choices,(n,g,len(sel))
        _,i=min(choices);m,p=rr.pop(i)
        # A sparse column is preferable for subsequent elimination.
        j=min((j for j,x in enumerate(p) if abs(x)==1),key=lambda j:sum(row[j]!=0 for _,row in rr))
        a=p[j];sel.append(list(edges(n,m)));cols.append(C[j])
        rr=[(M,[x-row[j]*a*y for x,y in zip(row,p)]) if row[j] else (M,row) for M,row in rr]
    return sel,cols

def lean(x):
    if isinstance(x,list):return '['+', '.join(map(lean,x))+']'
    if isinstance(x,tuple):return '('+', '.join(map(lean,x))+')'
    return str(x)

def prepare(n,bs):
    G=sorted({g for b in bs for v in range(n) for g in split_cases(n,b,v)},key=lambda g:(g.bit_count(),g))
    minima=[]
    for g in G:
        if not any(h&g==h for h in minima):minima.append(g)
    maps={h:canonical_map(n+1,h) for h in minima}
    reps=sorted({x for x,p in maps.values()})
    def witness(g):
        h=next(h for h in minima if h&g==h)
        return maps[h]
    ws={(i,v):[witness(g) for g in split_cases(n,b,v)] for i,b in enumerate(bs) for v in range(n)}
    print(n+1,'distinct minimal-attachment splits',len(G),'inclusion minima',len(minima),'templates',len(reps),'cases',sum(map(len,ws.values())),flush=True)
    return reps,ws


def header(name):
    return ('import SplitUnit24\n\nnamespace SplitUnit24.'+name+'\nopen SplitUnit24\n'
            +'set_option maxRecDepth 8192\nset_option maxHeartbeats 0\n')

def rank_source(n,g):
    name=f'Minor{n}_{g}';ms,ss=unit_witness(n,g)
    return (header(name)+f'def ms : List Matching := {lean(ms)}\ndef ss : List Nat := {lean(ss)}\n'
            +f'theorem minor_checked : unitMinor {n} {g} ms ss = true := by decide\n'
            +f'theorem certified : RankCertificate {n} {g} := ⟨ms, ss, minor_checked⟩\n'
            +'#print axioms minor_checked\n#print axioms certified\nend SplitUnit24.'+name+'\n')

def cover_source(n,bs,ts,ws,i):
    name=f'Cover{n}_{i}';b=bs[i];s=header(name)+f'def templates : List Nat := {lean(ts)}\n'
    for v in range(n):
        s+=f'def w{v} : List CoverWitness := {lean(ws[i,v])}\n'
        s+=f'theorem cover{v} : ∀ g ∈ minimalSplits {n} {b} {v}, ∃ w ∈ w{v}, coverCase {n+1} templates g w = true := coverCases_sound (by decide)\n'
        s+=f'#print axioms cover{v}\n'
    disj=' ∨ '.join(f'v={v}' for v in range(n));cases=' | '.join('rfl' for _ in range(n))
    s+=f'theorem covered (v : Nat) (hv : v < {n}) (g : Graph) (hg : g ∈ minimalSplits {n} {b} v) : ∃ w, coverCase {n+1} templates g w = true := by\n'
    s+=f'  have hs : {disj} := by omega\n  rcases hs with {cases}\n'
    for v in range(n):s+=f'  · obtain ⟨w,_,hw⟩ := cover{v} g hg\n    exact ⟨w,hw⟩\n'
    s+=f'theorem degree_bound (v : Nat) (hv : v < {n}) : (neighbors {n} {b} v).length ≤ 6 := by\n'
    s+=f'  have hs : {disj} := by omega\n  rcases hs with {cases} <;> decide\n'
    s+='#print axioms covered\n#print axioms degree_bound\nend SplitUnit24.'+name+'\n';return s

def aggregate(data,names):
    s='import SplitUnit24\n'+''.join('import '+x+'\n' for x in names)+'\nnamespace SplitUnit24\nuniverse u\n'
    s+='set_option maxRecDepth 8192\nset_option maxHeartbeats 0\n'
    for n,bs,ts in data:
        m=n+1
        s+=f'def bases{n} : List Nat := {lean(bs)}\ndef templates{m} : List Nat := {lean(ts)}\n'
        s+=f'theorem rankTemplates{m} : ∀ t ∈ templates{m}, RankCertificate {m} t := by\n  intro t ht\n  simp only [templates{m}, List.mem_cons, List.not_mem_nil, or_false] at ht\n'
        s+='  rcases ht with '+' | '.join('rfl' for _ in ts)+'\n'
        for g in ts:s+=f'  · exact Minor{m}_{g}.certified\n'
        s+=f'''theorem all_exception_splits{m} (b v : Nat) (A B : List Nat)
    (hbase : b ∈ bases{n}) (hv : v < {n})
    (hA : A.Sublist (neighbors {n} b v)) (hB : B.Sublist (neighbors {n} b v))
    (ha : 3 ≤ A.length) (hb : 3 ≤ B.length)
    (hc : ∀ z ∈ neighbors {n} b v, z ∈ A ∨ z ∈ B) :
    ∃ t p, RankCertificate {m} t ∧ embeds {m} t (splitEdges {n} b v A B) p = true := by
  apply allSplits_covered ?_ hA hB ha hb hc ?_
  · simp only [bases{n}, List.mem_cons, List.not_mem_nil, or_false] at hbase
'''
        cases=' | '.join('rfl' for _ in bs)
        if len(bs)>1:s+=f'    rcases hbase with {cases}\n';s+=''.join(f'    · exact Cover{n}_{i}.degree_bound v hv\n' for i in range(len(bs)))
        else:s+=f'    subst b\n    exact Cover{n}_0.degree_bound v hv\n'
        s+=f'''  · intro g hg
    have hcov : ∃ w, coverCase {m} templates{m} g w = true := by
      simp only [bases{n}, List.mem_cons, List.not_mem_nil, or_false] at hbase
'''
        if len(bs)>1:s+=f'      rcases hbase with {cases}\n';s+=''.join(f'      · exact Cover{n}_{i}.covered v hv g hg\n' for i in range(len(bs)))
        else:s+=f'      subst b\n      exact Cover{n}_0.covered v hv g hg\n'
        s+=f'    obtain ⟨w,hw⟩ := hcov\n    exact rank_of_covered hw rankTemplates{m}\n'
        # Link literal split coverage to the integer-module injectivity theorem.
        s+=f'''theorem all_exception_splits_unit_injective{m} (b v : Nat) (A B : List Nat)
    (hbase : b ∈ bases{n}) (hv : v < {n})
    (hA : A.Sublist (neighbors {n} b v)) (hB : B.Sublist (neighbors {n} b v))
    (ha : 3 ≤ A.length) (hb : 3 ≤ B.length)
    (hc : ∀ z ∈ neighbors {n} b v, z ∈ A ∨ z ∈ B) :
    ∃ (t : Nat) (p : List Nat) (ms : List Matching) (ss : List Nat),
      embeds {m} t (splitEdges {n} b v A B) p = true ∧ unitMinor {m} t ms ss = true ∧
      ∀ (F : Type u) (M : ZSpace F) (z : List F), z.length = rankTarget {m} →
        (∀ r ∈ rowMatrix ms ss, dot M r z = M.zero) → ∀ x ∈ z, x = M.zero := by
  obtain ⟨t,p,⟨ms,ss,hu⟩,he⟩ := all_exception_splits{m} b v A B hbase hv hA hB ha hb hc
  exact ⟨t,p,ms,ss,he,hu,fun F M z hz hn => unitMinor_injective M z hu hz hn⟩
#print axioms rankTemplates{m}
#print axioms all_exception_splits{m}
#print axioms all_exception_splits_unit_injective{m}
'''
    return s+'end SplitUnit24\n'

def generate(out):
    out.mkdir(parents=True,exist_ok=True);data=[];names=[]
    for n,bs in [(8,bases()),(9,[rook()])]:
        ts,ws=prepare(n,bs);data.append((n,bs,ts))
        for i in range(len(bs)):
            name=f'Cover{n}_{i}';(out/(name+'.lean')).write_text(cover_source(n,bs,ts,ws,i));names.append(name)
        for g in ts:
            name=f'Minor{n+1}_{g}';(out/(name+'.lean')).write_text(rank_source(n+1,g));names.append(name)
    (out/'AllExceptionSplits24.lean').write_text(aggregate(data,names))
    (out/'modules.txt').write_text('\n'.join(names)+'\n')
    return names

def compile_all(out,tool,names,jobs):
    from concurrent.futures import ThreadPoolExecutor
    import os
    env=dict(os.environ,LEAN_PATH=str(out.resolve()))
    (out/'SplitUnit24.lean').write_text((ROOT/'SplitUnit24.lean').read_text())
    def build(name):
        r=subprocess.run([tool,'-o',name+'.olean',name+'.lean'],cwd=out,env=env,capture_output=True,text=True)
        log=r.stdout+r.stderr;(out/(name+'.log')).write_text(log)
        assert r.returncode==0,(name,log)
        assert 'sorryAx' not in log and 'native' not in log,(name,log)
        print('PASS',name,flush=True)
    build('SplitUnit24')
    with ThreadPoolExecutor(max_workers=jobs) as pool:list(pool.map(build,names))
    build('AllExceptionSplits24')

def independent_census():
    for n,bs in [(8,bases()),(9,[rook()])]:
        by_base=[];graphs=set()
        for g in bs:
            q={x for x in splits(n,g) if conn4(n+1,x)}
            by_base.append(len(q));graphs|=q
        orbit=defaultdict(list)
        for g in sorted(graphs):orbit[canonical(n+1,g)].append(g)
        result=Counter();mx=0
        for g in orbit:
            r,ok,b=rank(n+1,g)
            assert ok and r==comb(n+1,4)-comb(n+1,3),(n,g,r,ok)
            result[r]+=1;mx=max(mx,b)
        print(n+1,'ordered split graphs by base',by_base,'union',len(graphs),'isomorphism classes',len(orbit),'exact ranks',dict(result),'max coefficient',mx,flush=True)
    for n,g in [(8,x) for x in bases()]+[(9,rook())]:
        print('exception',n,g,rank(n,g),flush=True)

if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('--out',type=Path,default=ROOT/'generated');a.add_argument('--lean',default='lean');a.add_argument('--generate-only',action='store_true');a.add_argument('--jobs',type=int,default=2);a.add_argument('--census',action='store_true');x=a.parse_args()
    if x.census:independent_census()
    else:
        names=generate(x.out)
        if not x.generate_only:compile_all(x.out,x.lean,names,x.jobs)
