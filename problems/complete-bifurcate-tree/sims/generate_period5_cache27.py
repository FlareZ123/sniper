#!/usr/bin/env python3
"""Generate literal caches and split kernel checks for PeriodFive27.
The Lean source verifies equality of every cache to its defining computation.
"""
from itertools import permutations
from verify_period5_27 import P,A,good
from pathlib import Path
ps=list(permutations(A))
F={tuple(p[i] for i in w) for p in ps for w in P}
trie={}
for w in F:
 t=trie
 for x in w:t=t.setdefault(x,{})
 t['end']=True
terms={}; lines=[]
def rec(t):
 if not t:return 'Trie.empty'
 sons=tuple(rec(t.get(x,{})) for x in A);key=(bool(t.get('end')),sons)
 if key not in terms:
  name=f'trieNode{len(terms)}';terms[key]=name
  lines.append(f'private def {name} : Trie := Trie.node {str(key[0]).lower()} '+ ' '.join(sons))
 return terms[key]
root=rec(trie)
print('unique trie nodes',len(terms))

def word(w):return '['+','.join(map(str,w))+']'
def tup(t):return '('+','.join(map(str,t))+')'
def near(n):return '('+word(n[0])+','+word(n[1])+')'
ns=[(w[:i],w[i+1:]) for w in P for i in range(len(w)) if good(w[:i]+w[i+1:])]
print('raw near rows',len(ns))
base=Path('PeriodFive27_core.lean').read_text()
# These are definitional caches. Explicit proof checks that the generated
# trie equals the actual list of all concrete relabelings.
base=base.replace('def trie : Trie := Trie.build forbidden','\n'.join(lines)+f'\ndef trie : Trie := {root}\nset_option maxHeartbeats 0 in\nset_option maxRecDepth 100000 in\ntheorem trie_eq : trie = Trie.build forbidden := by decide')
base=base.replace('simp [trie,Trie.hit_build,List.any_eq_true,List.isPrefixOf_iff_prefix]','rw [trie_eq]\n  simp [Trie.hit_build,List.any_eq_true,List.isPrefixOf_iff_prefix]')
base=base[:base.rfind('end PeriodFive27')]
base+='\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n'
base+='def permsCache : List Ren := [\n'+',\n'.join('  '+tup(p) for p in ps)+']\n'
base+='theorem perms_cache_eq : permsCache = perms := by decide\n'
base+='def nearCache : List Near := [\n'+',\n'.join('  '+near(n) for n in ns)+']\n'
base+='theorem near_cache_eq : nearCache = near := by decide\n'
base+='def rowCheck (n : Near) : Bool := nearCache.all fun m => permsCache.all fun r => pairCheck n m r\n'
for i,n in enumerate(ns):base+=f'private theorem row{i} : rowCheck {near(n)} = true := by decide\n'
base+='theorem all_rows : nearCache.all rowCheck = true := by\n  simp only [nearCache,List.all_cons,List.all_nil,'+','.join('row'+str(i) for i in range(len(ns)))+',Bool.and_self]\n'
base+='''theorem pair_property : PairProperty := by
  intro n hn m hm r hr
  rw [← near_cache_eq] at hn hm
  rw [← perms_cache_eq] at hr
  have h := List.all_eq_true.mp all_rows n hn
  have h' := List.all_eq_true.mp h m hm
  exact List.all_eq_true.mp h' r hr

def words : Nat → List Word
  | 0 => [[]]
  | n+1 => alphabet.flatMap fun a => (words n).map fun w => a::w

theorem words_complete (w : Word) : w ∈ words w.length := by
  induction w with
  | nil => simp [words]
  | cons a t ih =>
    simp only [List.length_cons,words,List.mem_flatMap,List.mem_map]
    exact ⟨a,alphabet_complete a,t,ih,rfl⟩

def squareCheck (n : Nat) : Bool := (words n).all fun t => badBool (t++t)
'''
for n in range(1,6):base+=f'private theorem squares{n} : squareCheck {n} = true := by decide\n'
base+='''theorem square_rejected (t : Word) (hne : t ≠ []) (hlen : t.length ≤ 5) : Bad (t++t) := by
  have hp : 0 < t.length := List.length_pos_iff.mpr hne
  have h : squareCheck t.length = true := by
    have hl : t.length=1 ∨ t.length=2 ∨ t.length=3 ∨ t.length=4 ∨ t.length=5 := by omega
    rcases hl with h|h|h|h|h <;> rw [h] <;> first | exact squares1 | exact squares2 | exact squares3 | exact squares4 | exact squares5
  exact (badBool_iff _).mp (List.all_eq_true.mp h t (words_complete t))

def SquareFree5 (w : Word) : Prop := ¬ ∃ l t r : Word, t ≠ [] ∧ t.length ≤ 5 ∧ w=l++t++t++r

theorem good_squarefree5 {w : Word} (h : Good w) : SquareFree5 w := by
  rintro ⟨l,t,r,hne,hlen,rfl⟩
  exact good_factor h (List.infix_append l (t++t) r) (square_rejected t hne hlen)

theorem singleton_good (a : Letter) : Good [a] := by
  apply (goodBool_iff _).mp
  rcases Trie.cases_letter a with rfl|rfl|rfl|rfl|rfl <;> decide

-- Exact formalized conclusion: the five-letter bounded-period-five game
-- has an insertion-closed squarefree predicate containing every singleton.
theorem five_letter_period_five_winning :
    ∃ P : Word → Prop, (∀ a : Letter, P [a]) ∧ (∀ w, P w → SquareFree5 w) ∧
      (∀ l r, P (l++r) → ∃ a : Letter, P (l++[a]++r)) :=
  ⟨Good,singleton_good,fun _ => good_squarefree5,insertion_closed_of_pair pair_property⟩

#print axioms trie_eq
#print axioms perms_cache_eq
#print axioms near_cache_eq
#print axioms pair_property
#print axioms five_letter_period_five_winning
end PeriodFive27
'''
Path('PeriodFive27.lean').write_text(base)
