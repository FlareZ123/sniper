import sys
from pathlib import Path
# The independently replayed generator/checker is in the sibling directory.
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"quotient96"))
from verify import *
from itertools import product,combinations
from testsplit import proof

def encode(v):return sum(x*5**i for i,x in enumerate(v))

def gen(case,cert):
 i,S,F,D=case;ic,h,g,C=cert;assert i==ic;p=next(j for j in range(4) if V[h][j]);inv=pow(V[h][p],-1,5)
 q=lambda a: ADD[a][MUL[(-V[a][p]*inv)%5][h]]
 groups={}
 for a in D:groups.setdefault(q(a),[]).append(a)
 keys=sorted(groups); assert len(keys)==g; B=sum(1<<v for v in set(F)|{0,S}); caps=[max(c[j] for c in C) for j in range(g)]
 # Find a four-column independent system, keeping low-cap free columns first.
 # Rows are linear functionals on (length mod5, quotient vector).
 cols=[(1,)+V[x] for x in keys]
 forms=list(product(range(5),repeat=5))
 def dot(a,b):return sum(x*y for x,y in zip(a,b))%5
 # Maximize the product of pivot caps; keeps the free branching small.
 for piv in sorted(combinations(range(g),4),key=lambda p:-__import__('math').prod(caps[j]+1 for j in p)):
  fs=[next((f for f in forms if dot(f,cols[j])==1 and all(dot(f,cols[k])==0 for k in piv if k!=j)),None) for j in piv]
  if all(f is not None for f in fs):break
 else:raise ValueError('rank not four')
 free=sorted(set(range(g))-set(piv),key=lambda j:caps[j]);order=free+list(piv)
 keys=[keys[j] for j in order];caps=[caps[j] for j in order];C=[[c[j] for j in order] for c in C]
 forms=[None]*len(free)+fs
 tables=[]
 for k,cap in zip(keys,caps):
  table=[(1,)]
  for n in range(1,cap+1):
   cand=set()
   for m in table[-1]:
    for a in groups[k]:
     z=translate(a,m)
     if not(z&B):cand.add(z|m)
   table.append(antichain(cand))
  tables.append(table)
 def vl(xs):return '['+','.join('decode '+str(x) for x in xs)+']'
 def nl(xs):return '['+','.join(map(str,xs))+']'
 def maskrow(xs):return '['+','.join(hex(x) for x in xs)+']'
 s='import Adapter96\n\nopen Quotient96 Mask96 Checker96 Cover96 Linear96 Ordered96 Witness96 Split96\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\nset_option exponentiation.threshold 10000\n'
 s+=f'namespace Case{i}\n'
 s+=f'def D : List V := {vl(D)}\ndef Fbad : List V := {vl(F)}\ndef S : V := decode {S}\n'
 s+=f'def h : V := decode {h}\ndef q : V → V := project h {p} {inv}\n'
 s+='def gs : List Fiber := ['+','.join(f'⟨decode {k}, {vl(groups[k])}⟩' for k in keys)+']\n'
 for k,b in enumerate(C):s+=f'def b{k} : List Nat := {nl(b)}\n'
 s+='def Bs : List (List Nat) := ['+','.join('b'+str(k) for k in range(len(C)))+']\n'
 s+='def Ts : List Table := ['+','.join('['+','.join(maskrow(row) for row in table)+']' for table in tables)+']\n'
 s+=f'def B : Mask := {hex(B)}\n'
 s+='theorem B_eq : B=maskOf (zero::S::Fbad) := by decide\n'
 s+='def Fs : List (Option Form) := ['+','.join('none' if f is None else f'some ({f[0]}, decode {encode(f[1:])})' for f in forms)+']\n'
 s+='theorem hD : ∀ x ∈ D, x ∈ gs.flatMap Fiber.members := by decide\n'
 s+='theorem hp : ∀ g ∈ gs, ∀ x ∈ g.members, q x=g.representative := by decide\n'
 s+='theorem table_ok : validTables B gs Ts=true := by decide\n'
 def emit(t):
  if t[0]=='e':return 'Tree.empty'
  if t[0]=='h':return '(Tree.hit '+nl(t[1])+')'
  return f'(Tree.split {t[1]} {t[2]} {emit(t[3])} {emit(t[4])})'
 for k,b in enumerate(C):
  tree,cnt,_=proof(B,[tables[j][n] for j,n in enumerate(b)],1)
  s+=f'def w{k} : Tree := {emit(tree)}\n'
  s+=f'theorem ok{k} : checkSplitBlock B Ts b{k} w{k}=true := by decide\n'
 s+='def Ws : List Tree := ['+','.join('w'+str(k) for k in range(len(C)))+']\n'
 s+='theorem blocks_lengths : Bs.length=Ws.length := by decide\n'
 s+='theorem blocks_ok : (Bs.zip Ws).all (fun (b,w) => checkSplitBlock B Ts b w)=true := by\n  simp only [Bs,Ws,List.zip_cons_cons,List.zip_nil_left,List.all_cons,List.all_nil,Bool.true_and,'+','.join('ok'+str(k) for k in range(len(C)))+']\n' 
 s+='theorem cover_ok : pivotCheck (q S) gs Fs Bs=true := by decide\n'
 s+='theorem no_survivor (l : List V) (hl : l.length=13) (hmem : ∀ x ∈ l, x ∈ D) (ht : total l=S) (hg : FullGood (fun x => x ∈ Fbad) l) : False := by\n'
 s+='  refine exclude D (fun x => x ∈ Fbad) S gs q (project_zero h _ _) (project_add h _ _) hD hp Bs ?_ (pivot_sound (q S) gs Fs Bs cover_ok) l hl hmem ht hg\n  intro b hb\n  obtain ⟨w,hw⟩ := Split96.zip_mem_left blocks_lengths hb\n  refine split_sound (B:=B) (bad:=ProperBad (fun x => x ∈ Fbad) S) ?_ (validTables_sound table_ok) (List.all_eq_true.mp blocks_ok (b,w) hw)\n  intro v hv\n  rw [B_eq] at hv\n  simpa [ProperBad] using (bit_code (zero::S::Fbad) v).mp hv\n'
 s+='def F : V → Bool := fun x => decide (x ∈ Fbad)\n'
 s+='theorem F_zero : F zero = false := by decide\n'
 s+='theorem no_survivor_original (l : List V) (hl : l.length=13) (hmem : ∀ x ∈ l, x ∈ D) (ht : MeetPairs79.total l=S) (hg : MeetPairs79.Good l (fun x => x ∈ Fbad)) : False := by\n'
 s+='  exact no_survivor l hl hmem ((Adapter96.total_eq l).trans ht) (Adapter96.good_to_fullGood hg)\n'
 s+='theorem sorted_no_survivor : SortedMeet65.survivor D F S = false := by\n'
 s+='  apply Adapter96.exclude_implies_sorted_no_survivor D F S F_zero\n'
 s+='  intro l hl hmem ht hg\n'
 s+='  exact no_survivor l hl hmem ht (by simpa [F] using hg)\n'
 s+=f'#print axioms no_survivor\n#print axioms no_survivor_original\n#print axioms sorted_no_survivor\nend Case{i}\n'
 return s

if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser(description="Emit a proof-carrying Lean terminal row")
 ap.add_argument("domains");ap.add_argument("certificate");ap.add_argument("row",type=int)
 a=ap.parse_args()
 cases=list(parse_domains(a.domains));certs=list(parse_cert(a.certificate))
 assert len(cases)==len(certs) and [x[0] for x in cases]==list(range(len(cases)))
 assert 0<=a.row<len(cases)
 print(gen(cases[a.row],certs[a.row]))
