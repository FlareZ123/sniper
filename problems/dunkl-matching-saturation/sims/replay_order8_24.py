#!/usr/bin/env python3
"""Kernel certificate for the order-eight base of degree-four saturation.
Uses only the standard library and the previously checked split certificate.
Graph/permutation/minor searches are untrusted witness generation.
"""
from itertools import combinations, combinations_with_replacement, permutations
from pathlib import Path
from collections import defaultdict
from functools import lru_cache
import argparse, os, subprocess
from replay_split_unit24 import (pairs, pi, encode, edges, bases, vectors, rank, lean,
                                  canonical_map)

canonical_map=lru_cache(None)(canonical_map)

ROOT=Path(__file__).parent
FULL=(1<<28)-1
MINS=[4185720,7839358,7839484,7847544,15409150,15416958,15417084,
      15432829,15432956,15433080,15694963,48675320,48675698]
BAD_MINS=[7847544,48675320]
EXTRA=[127851252,131513202,145735288,179231224,253680372]
SAT=[g for g in MINS if g not in BAD_MINS]+EXTRA
EXCEPTIONS=bases()
RANKS=[11,13,13,13,13]
SHAPES=[0,1,3,7]

def anchored(s,a,b,c,d,t):
    return encode(8,[(0,i) for i in [1,2,3]]+
        [(i,j) for k,(i,j) in enumerate(combinations(range(1,4),2)) if s>>k&1]+
        [(i+1,j+4) for j,m in enumerate([a,b,c,d]) for i in range(3) if m>>i&1]+
        [(i,j) for k,(i,j) in enumerate(combinations(range(4,8),2)) if t>>k&1])

@lru_cache(None)
def valid(m):
    rs=[0]*8
    for u,v in edges(8,m):rs[u]|=1<<v;rs[v]|=1<<u
    return max(map(int.bit_count,rs))<=3 and all((rs[i]&rs[j]).bit_count()<=2 for i,j in pairs(8))

def maximal(m):return valid(m) and not any(valid(m|(1<<i)) for i in range(28) if not m>>i&1)

def cases(s,a):
    for b in range(a,8):
        for c in range(b,8):
            for d in range(c,8):
                if not valid(anchored(s,a,b,c,d,0)):continue
                for t in range(64):
                    h=anchored(s,a,b,c,d,t)
                    if maximal(h):yield FULL^h

# canonical_map returns a literal permutation canonical->original. Compose
# with its inverse for the representative to obtain template->case.
def iso_witness(g,templates):
    k,q=canonical_map(8,g)
    for t in templates:
        l,p=canonical_map(8,t)
        if k==l:
            inv=[p.index(i) for i in range(8)]
            return (t,[q[i] for i in inv])
    raise ValueError(('no isomorphism',g))

def unit_witness(g,need):
    C=[sum(1<<u for u in S) for S in combinations(range(8),4)]
    rr=[(M,list(row)) for M,row in vectors(8,4) if M&g==M]
    sel=[];cols=[]
    for _ in range(need):
        choices=[(sum(x!=0 for x in row),i) for i,(_,row) in enumerate(rr) if any(abs(x)==1 for x in row)]
        assert choices,(g,len(sel))
        _,i=min(choices);m,p=rr.pop(i)
        j=min((j for j,x in enumerate(p) if abs(x)==1),key=lambda j:sum(row[j]!=0 for _,row in rr))
        a=p[j];sel.append(list(edges(8,m)));cols.append(C[j])
        rr=[(M,[x-row[j]*a*y for x,y in zip(row,p)]) if row[j] else (M,row) for M,row in rr]
    return sel,cols

def bad_nodes():
    # Only expand a deficient graph. No graph with a saturated ancestor needs
    # expansion. The resulting list and every immediate extension are checked.
    todo=list(BAD_MINS);seen=set();bad=set()
    while todo:
        g=todo.pop()
        if g in seen:continue
        seen.add(g);r,ok,_=rank(8,g);assert ok
        if r==14:continue
        bad.add(g)
        todo.extend(g|(1<<i) for i in range(28) if not g>>i&1)
    return sorted(bad)

def sat_orbits():
    p=list(permutations(range(8)));out={}
    ix=pi(8)
    for t in SAT:
        E=edges(8,t)
        for q in p:
            h=sum(1<<ix[tuple(sorted((q[u],q[v])))] for u,v in E)
            if h not in out:out[h]=(t,list(q))
    return out

def sub_witness(g,orbit):
    ids=[i for i in range(28) if g>>i&1]
    mn=min(t.bit_count() for t in SAT)
    for k in range(len(ids)-mn+1):
        for es in combinations(ids,k):
            h=g^sum(1<<i for i in es)
            if h in orbit:return orbit[h]
    raise ValueError(('no sat subgraph',g))

def header(name):
    return ('import Order8Core24\n\nnamespace Order8Core24.'+name+'\nopen SplitUnit24\nopen Order8Core24\n'
            +'set_option maxRecDepth 8192\nset_option maxHeartbeats 0\n')

def patterns(s,a):
    return [(b,c,d) for b in range(a,8) for c in range(b,8) for d in range(c,8)
            if valid(anchored(s,a,b,c,d,0))]

def cover_source(s,a):
    name=f'Anchor{s}_{a}';ps=patterns(s,a);count=0
    src=header(name)+f'def templates : List Nat := {lean(MINS)}\ndef pats : List Pattern := {lean(ps)}\n'
    src+=f'theorem patterns_checked : validPatterns {s} {a} = pats := by decide\n'
    for i,(b,c,d) in enumerate(ps):
        gs=[FULL^anchored(s,a,b,c,d,t) for t in range(64) if maximal(anchored(s,a,b,c,d,t))]
        count+=len(gs);ws=[iso_witness(g,MINS) for g in gs];p=lean((b,c,d))
        src+=f'def w{i} : List CoverWitness := {lean(ws)}\n'
        src+=f'theorem covered{i} : ∀ g ∈ patternMaxGraphs {s} {a} {p}, ∃ t q, t ∈ templates ∧ iso t g q = true := isoCases_sound (show isoCases templates (patternMaxGraphs {s} {a} {p}) w{i} = true from by decide)\n'
    src+=f'theorem covered (p : Pattern) (hp : p ∈ validPatterns {s} {a}) (g : Graph) (hg : g ∈ patternMaxGraphs {s} {a} p) : ∃ t q, t ∈ templates ∧ iso t g q = true := by\n'
    src+='  rw [patterns_checked] at hp\n  simp only [pats, List.mem_cons, List.not_mem_nil, or_false] at hp\n'
    if ps:
        src+='  rcases hp with '+' | '.join('rfl' for _ in ps)+'\n'
        for i in range(len(ps)):src+=f'  · exact covered{i} g hg\n'
    src+='#print axioms patterns_checked\n#print axioms covered\nend Order8Core24.'+name+'\n'
    return src,count

def rank_source(g,r):
    name=f'Rank8_{g}';ms,ss=unit_witness(g,r)
    return (header(name)+f'def ms : List Matching := {lean(ms)}\ndef ss : List Nat := {lean(ss)}\n'
            +f'theorem checked : minor8 {g} {r} ms ss = true := by decide\n'
            +f'theorem certified : RankLower8 {g} {r} := ⟨ms,ss,checked⟩\n'
            +'#print axioms certified\nend Order8Core24.'+name+'\n')

def extensions_source(bad,orbit):
    name='Extensions8';ws=[]
    for g in bad:
        for e in range(28):
            h=g|(1<<e)
            if h not in bad:ws.append(sub_witness(h,orbit))
    s=header(name)+f'def bad : List Nat := {lean(bad)}\ndef sat : List Nat := {lean(SAT)}\n'
    s+=f'def exceptions : List Nat := {lean(EXCEPTIONS)}\n'
    s+=f'def badWitnesses : List CoverWitness := {lean([iso_witness(g,EXCEPTIONS) for g in bad])}\n'
    s+=f'def extensionWitnesses : List CoverWitness := {lean(ws)}\n'
    s+='''theorem bad_iso : ∀ g ∈ bad.map (graphEdges 8), ∃ t p, t ∈ exceptions ∧ iso t g p = true :=
  isoCases_sound (show isoCases exceptions (bad.map (graphEdges 8)) badWitnesses = true from by decide)
theorem extension_cover : ∀ g ∈ extensions bad, ∃ w, coverCase 8 sat g w = true := by
  have h := coverCases_sound (show coverCases 8 sat (extensions bad) extensionWitnesses = true from by decide)
  intro g hg
  obtain ⟨w,_,hw⟩ := h g hg
  exact ⟨w,hw⟩
theorem all_extensions (g : Nat) (es : List Nat) (hg : g ∈ bad ∨ HasSat sat g)
    (he : ∀ e ∈ es, e < 28) :
    es.foldl addEdge g ∈ bad ∨ HasSat sat (es.foldl addEdge g) := extend_classify es hg he extension_cover
#print axioms bad_iso
#print axioms extension_cover
#print axioms all_extensions
end Order8Core24.Extensions8
'''
    return s,len(ws)

def aggregate_source(names):
    s='import Order8Core24\n'+''.join('import '+x+'\n' for x in names)
    s+='\nnamespace Order8Core24\nopen SplitUnit24\nopen Extensions8\nset_option maxRecDepth 8192\nset_option maxHeartbeats 0\n'
    s+=f'def minima : List Nat := {lean(MINS)}\n'
    s+='theorem minima_admissible : minima.all (fun g => maximalComp (complement g)) = true := by decide\n'
    s+='''''''''theorem all_normalized_maximal (s a b c d t : Nat)
    (hs : s = 0 ∨ s = 1 ∨ s = 3 ∨ s = 7) (ha : a < 8) (hb : b < 8) (hc : c < 8) (hd : d < 8)
    (ht : t < 64) (hab : a <= b) (hbc : b <= c) (hcd : c <= d)
    (hbase : validRows (anchorRows s a b c d 0) = true)
    (hm : maximalRows (anchorRows s a b c d t) = true) :
    ∃ q p, q ∈ minima ∧ iso q (graphEdges 8 (complement (anchor s a b c d t))) p = true := by
  have hp := validPatterns_mem hb hc hd hab hbc hcd hbase
  have hg := patternMaxGraphs_mem (s:=s) (a:=a) (p:=(b,c,d)) ht hm
  have has : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 ∨ a = 5 ∨ a = 6 ∨ a = 7 := by omega
  rcases hs with rfl | rfl | rfl | rfl <;> rcases has with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
'''''''''
    for sh in SHAPES:
        for a in range(8):s+=f'  · exact Anchor{sh}_{a}.covered (b,c,d) hp _ hg\n'
    s+='theorem sat_rank : ∀ g ∈ sat, RankLower8 g 14 := by\n  intro g hg\n  simp only [sat, List.mem_cons, List.not_mem_nil, or_false] at hg\n'
    s+='  rcases hg with '+' | '.join('rfl' for _ in SAT)+'\n'
    for g in SAT:s+=f'  · exact Rank8_{g}.certified\n'
    s+='theorem initial_class (g : Nat) (hg : g ∈ minima) : g ∈ bad ∨ HasSat sat g := by\n  simp only [minima, List.mem_cons, List.not_mem_nil, or_false] at hg\n'
    s+='  rcases hg with '+' | '.join('rfl' for _ in MINS)+'\n'
    for g in MINS:
        if g in BAD_MINS:s+='  · exact Or.inl (by decide)\n'
        else:s+=f'  · exact Or.inr ⟨{g}, [0,1,2,3,4,5,6,7], by decide, by decide⟩\n'
    s+=f'def exceptionalRanks : List (Nat × Nat) := {lean(list(zip(EXCEPTIONS,RANKS)))}\n'
    s+='theorem exceptional_lower (g r : Nat) (h : (g,r) ∈ exceptionalRanks) : RankLower8 g r := by\n  simp only [exceptionalRanks, List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at h\n'
    s+='  rcases h with '+' | '.join('⟨rfl,rfl⟩' for _ in EXCEPTIONS)+'\n'
    for g in EXCEPTIONS:s+=f'  · exact Rank8_{g}.certified\n'
    s+='''''''''theorem exceptional_connected : exceptions.all (fun g => validComp (complement g)) = true := by decide

theorem all_minimal_extensions (g : Nat) (es : List Nat) (hg : g ∈ minima)
    (he : ∀ e ∈ es, e < 28) :
    (∃ t p, RankLower8 t 14 ∧ embeds 8 t (graphEdges 8 (es.foldl addEdge g)) p = true) ∨
    (∃ t p, t ∈ exceptions ∧ iso t (graphEdges 8 (es.foldl addEdge g)) p = true) := by
  rcases all_extensions g es (initial_class g hg) he with hbad | hsat
  · exact Or.inr (bad_iso _ (List.mem_map.mpr ⟨_,hbad,rfl⟩))
  · obtain ⟨t,p,ht,hp⟩ := hsat
    exact Or.inl ⟨t,p,sat_rank t ht,hp⟩

#print axioms minima_admissible
#print axioms all_normalized_maximal
#print axioms sat_rank
#print axioms exceptional_lower
#print axioms exceptional_connected
#print axioms all_minimal_extensions
end Order8Core24
'''''''''
    return s

def generate(out):
    out.mkdir(parents=True,exist_ok=True);names=[];total=0
    for s in SHAPES:
        for a in range(8):
            n=f'Anchor{s}_{a}';src,count=cover_source(s,a);total+=count
            (out/(n+'.lean')).write_text(src);names.append(n)
            print('normalized maximal cases',s,a,count,flush=True)
    assert total==94
    for g,r in [(g,14) for g in SAT]+list(zip(EXCEPTIONS,RANKS)):
        n=f'Rank8_{g}';(out/(n+'.lean')).write_text(rank_source(g,r));names.append(n)
    bad=bad_nodes();orbit=sat_orbits();src,n=extensions_source(bad,orbit)
    (out/'Extensions8.lean').write_text(src);names.append('Extensions8')
    print('maxima',total,'bad labeled nodes',len(bad),'immediate sat extension cases',n,'rank minors',len(SAT)+len(EXCEPTIONS),flush=True)
    (out/'AllOrder8_24.lean').write_text(aggregate_source(names))
    (out/'modules.txt').write_text('\n'.join(names)+'\n')
    return names

def compile_all(out,tool,names,jobs):
    from concurrent.futures import ThreadPoolExecutor
    env=dict(os.environ,LEAN_PATH=str(out.resolve()))
    for name in ['SplitUnit24','Order8Core24']:
        p=ROOT/(name+'.lean')
        (out/p.name).write_text(p.read_text())
    def build(name):
        r=subprocess.run([tool,'-o',name+'.olean',name+'.lean'],cwd=out,env=env,capture_output=True,text=True)
        log=r.stdout+r.stderr;(out/(name+'.log')).write_text(log)
        assert r.returncode==0,(name,log)
        for line in log.splitlines():
            if 'depends on axioms:' in line:
                assert set(line.split('[',1)[1].split(']',1)[0].split(', ')) <= {'propext','Classical.choice','Quot.sound'},(name,line)
        print('PASS',name,flush=True)
    build('SplitUnit24');build('Order8Core24')
    with ThreadPoolExecutor(max_workers=jobs) as pool:list(pool.map(build,names))
    build('AllOrder8_24')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--out',type=Path,default=ROOT/'generated');p.add_argument('--lean',default='lean');p.add_argument('--generate-only',action='store_true');p.add_argument('--jobs',type=int,default=2);a=p.parse_args()
    names=generate(a.out)
    if not a.generate_only:compile_all(a.out,a.lean,names,a.jobs)
