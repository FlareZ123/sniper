import Std.Tactic.BVDecide
import Std.Sat.CNF.Dimacs

set_option maxHeartbeats 0
set_option maxRecDepth 10000

open Std.Sat
open Std.Tactic.BVDecide
namespace C6Formal67

abbrev Q := Fin 5
abbrev V := Fin 6
abbrev World := V → Q
abbrev Rule := V → Q → Q → Q
abbrev Lit := Nat × Bool
abbrev Cl := List Lit
abbrev Cs := List Cl

-- Literal arbitrary-rule game: the two visible neighbours are ordered.
def prev (i : V) : V := i - 1
def next (i : V) : V := i + 1
def Proper (w : World) : Prop := ∀ i, w i ≠ w (next i)
def Wins (f : Rule) : Prop := ∀ w, Proper w → ∃ i, f i (w (prev i)) (w (next i)) = w i
def Legal (f : Rule) : Prop := ∀ i a c, f i a c ≠ a ∧ f i a c ≠ c

def vs := List.finRange 6
def qs := List.finRange 5

theorem prev_next (i : V) : prev (next i) = i := by
  apply Fin.ext
  simp [prev,next,Fin.val_sub,Fin.val_add]
  omega

theorem next_prev (i : V) : next (prev i) = i := by
  apply Fin.ext
  simp [prev,next,Fin.val_sub,Fin.val_add]
  omega

def fallback (a c : Q) : Q := if a+1 = c then a+2 else a+1

theorem fallback_legal (a c : Q) : fallback a c ≠ a ∧ fallback a c ≠ c := by
  revert a c
  decide

def legalize (f : Rule) : Rule := fun i a c =>
  if f i a c = a ∨ f i a c = c then fallback a c else f i a c

theorem legalize_legal (f : Rule) : Legal (legalize f) := by
  intro i a c
  unfold legalize
  split
  · exact fallback_legal a c
  · rename_i h
    exact ⟨fun h1 => h (Or.inl h1), fun h2 => h (Or.inr h2)⟩

theorem legalize_wins (f : Rule) (hf : Wins f) : Wins (legalize f) := by
  intro w hw
  obtain ⟨i, hi⟩ := hf w hw
  refine ⟨i, ?_⟩
  have h1 : w i ≠ w (prev i) := by
    have h := hw (prev i)
    rw [next_prev] at h
    exact Ne.symm h
  have h2 := hw i
  simp [legalize, hi, h1, h2]

-- Atom numbering is independent of enumeration order, including unused illegal outputs.
def atom (i : V) (a c b : Q) : Nat := ((i.val*5+a.val)*5+c.val)*5+b.val

def assign (f : Rule) (n : Nat) : Bool :=
  decide (f (Fin.ofNat 6 (n/125)) (Fin.ofNat 5 (n/25)) (Fin.ofNat 5 (n/5)) = Fin.ofNat 5 n)

theorem assign_atom (f : Rule) (i : V) (a c b : Q) :
    assign f (atom i a c b) = decide (f i a c = b) := by
  have hi : Fin.ofNat 6 (atom i a c b / 125) = i := by
    apply Fin.ext
    simp [atom,Fin.val_ofNat]
    omega
  have ha : Fin.ofNat 5 (atom i a c b / 25) = a := by
    apply Fin.ext
    simp [atom,Fin.val_ofNat]
    omega
  have hc : Fin.ofNat 5 (atom i a c b / 5) = c := by
    apply Fin.ext
    simp [atom,Fin.val_ofNat]
    omega
  have hb : Fin.ofNat 5 (atom i a c b) = b := by
    apply Fin.ext
    simp [atom,Fin.val_ofNat]
  simp [assign,hi,ha,hc,hb]

def mkCNF (cs : Cs) : CNF Nat := ⟨(cs.map CNF.Clause.ofLiterals).toArray⟩

def Holds (s : Nat → Bool) (c : Cl) : Prop := ∃ l ∈ c, s l.1 = l.2

def HoldsAll (s : Nat → Bool) (cs : Cs) : Prop := ∀ c ∈ cs, Holds s c

theorem cnf_sat_iff (s : Nat → Bool) (cs : Cs) : (mkCNF cs).Sat s ↔ HoldsAll s cs := by
  rw [CNF.sat_iff_all_mem_sat]
  simp only [HoldsAll,Holds,mkCNF,CNF.Internal.mem_iff, List.mem_toArray, List.mem_map]
  constructor
  · intro h c hc
    have hh := h (CNF.Clause.ofLiterals c) ⟨c,hc,rfl⟩
    rw [CNF.Clause.sat_iff_exists_mem_eq] at hh
    simpa only [← CNF.Clause.mem_literals_iff, CNF.Clause.literals_ofLiterals] using hh
  · intro h c hc
    obtain ⟨d,hd,rfl⟩ := hc
    rw [CNF.Clause.sat_iff_exists_mem_eq]
    simpa only [← CNF.Clause.mem_literals_iff, CNF.Clause.literals_ofLiterals] using h d hd

theorem holds_append {s : Nat → Bool} {a b : Cs} (ha : HoldsAll s a) (hb : HoldsAll s b) : HoldsAll s (a++b) := by
  intro c hc
  rcases List.mem_append.mp hc with h | h
  · exact ha c h
  · exact hb c h

def outputs (a c : Q) : List Q := qs.filter (fun b => b != a && b != c)

def rowClause (i : V) (a c : Q) : Cl := (outputs a c).map (fun b => (atom i a c b,true))

def rowPairs (i : V) (a c : Q) : Cs := (outputs a c).flatMap fun b =>
  ((outputs a c).filter (fun d => b.val < d.val)).map fun d => [(atom i a c b,false),(atom i a c d,false)]

def rowCs (B : List Q) (i : V) (a c : Q) : Cs :=
  (if i != 0 || B.length == 5 then [rowClause i a c] else []) ++ rowPairs i a c

def allRows (B : List Q) : Cs := vs.flatMap fun i => qs.flatMap fun a => qs.flatMap fun c => rowCs B i a c

def world (n : Nat) : World := fun i => Fin.ofNat 5 (n / 5^(5-i.val))

def properB (w : World) : Bool := vs.all fun i => w i != w (next i)

theorem properB_sound (w : World) (h : properB w = true) : Proper w := by
  intro i
  have hh := List.all_eq_true.mp h i (List.mem_finRange i)
  simpa using hh

def worldClause (w : World) : Cl := vs.map fun i => (atom i (w (prev i)) (w (next i)) (w i), true)

def worldCs (B : List Q) : Cs := ((List.range (5^6)).filter fun n =>
    B.contains (world n 0) && properB (world n)).map fun n => worldClause (world n)

def base (B : List Q) : Cs := allRows B ++ worldCs B

theorem rowClause_sound (f : Rule) (hf : Legal f) (i : V) (a c : Q) : Holds (assign f) (rowClause i a c) := by
  refine ⟨(atom i a c (f i a c),true), ?_, ?_⟩
  · apply List.mem_map.mpr
    refine ⟨f i a c, ?_, rfl⟩
    exact List.mem_filter.mpr ⟨List.mem_finRange _, by simpa using hf i a c⟩
  · simp [assign_atom]

theorem rowPairs_sound (f : Rule) (i : V) (a c : Q) : HoldsAll (assign f) (rowPairs i a c) := by
  intro cl hcl
  obtain ⟨b, hb, h⟩ := List.mem_flatMap.mp hcl
  obtain ⟨d, hd, rfl⟩ := List.mem_map.mp h
  have hbd : b ≠ d := by
    have hh := (List.mem_filter.mp hd).2
    intro he
    subst d
    simp at hh
  by_cases hfb : f i a c = b
  · refine ⟨(atom i a c d,false), by simp, ?_⟩
    simp [assign_atom,hfb,hbd]
  · refine ⟨(atom i a c b,false), by simp, ?_⟩
    simp [assign_atom,hfb]

theorem allRows_sound (f : Rule) (hf : Legal f) (B : List Q) : HoldsAll (assign f) (allRows B) := by
  intro cl hcl
  obtain ⟨i, _, h1⟩ := List.mem_flatMap.mp hcl
  obtain ⟨a, _, h2⟩ := List.mem_flatMap.mp h1
  obtain ⟨c, _, h3⟩ := List.mem_flatMap.mp h2
  unfold rowCs at h3
  rcases List.mem_append.mp h3 with h | h
  · split at h
    · simp at h
      subst cl
      exact rowClause_sound f hf i a c
    · simp at h
  · exact rowPairs_sound f i a c cl h

theorem worldClause_sound (f : Rule) (hf : Wins f) (w : World) (hw : Proper w) : Holds (assign f) (worldClause w) := by
  obtain ⟨i,hi⟩ := hf w hw
  refine ⟨(atom i (w (prev i)) (w (next i)) (w i),true), ?_, ?_⟩
  · exact List.mem_map.mpr ⟨i,List.mem_finRange i,rfl⟩
  · simp [assign_atom,hi]

theorem worldCs_sound (f : Rule) (hf : Wins f) (B : List Q) : HoldsAll (assign f) (worldCs B) := by
  intro cl hcl
  obtain ⟨n,hn,rfl⟩ := List.mem_map.mp hcl
  have hh := (List.mem_filter.mp hn).2
  have hp : properB (world n) = true := by
    cases h : properB (world n) <;> simp_all
  exact worldClause_sound f hf (world n) (properB_sound _ hp)

theorem base_sound (f : Rule) (hl : Legal f) (hw : Wins f) (B : List Q) : HoldsAll (assign f) (base B) :=
  holds_append (allRows_sound f hl B) (worldCs_sound f hw B)

#print axioms legalize_wins
#print axioms assign_atom
#print axioms base_sound

-- All permitted reparametrizations are bijections, never a symmetry
-- restriction on the unknown local rules.
structure Palette where
  forward : Q → Q
  inverse : Q → Q
  leftInv : ∀ x, inverse (forward x) = x
  rightInv : ∀ x, forward (inverse x) = x

def shifted (b : Q) : Palette where
  forward := fun x => x+b
  inverse := fun x => x-b
  leftInv := by revert b; decide
  rightInv := by revert b; decide

def exchange (a b x : Q) : Q := if x=a then b else if x=b then a else x

theorem exchange_inv : ∀ a b x, exchange a b (exchange a b x) = x := by decide

def swapped (a b : Q) : Palette := ⟨exchange a b, exchange a b, exchange_inv a b, exchange_inv a b⟩

theorem vadd_sub : ∀ i k : V, i+k-k=i := by decide

theorem vsub_add : ∀ i k : V, i-k+k=i := by decide

theorem prev_translate : ∀ i k : V, prev (i-k) = prev i-k := by decide

theorem next_translate : ∀ i k : V, next (i-k) = next i-k := by decide

theorem prev_translate_add : ∀ i k : V, prev (i+k)-k = prev i := by decide

theorem next_translate_add : ∀ i k : V, next (i+k)-k = next i := by decide

-- At new index i use the old rule at i+k, with translated palette.
def transport (f : Rule) (k : V) (p : Palette) : Rule := fun i a c =>
  p.inverse (f (i+k) (p.forward a) (p.forward c))

theorem transport_legal (f : Rule) (k : V) (p : Palette) (hl : Legal f) : Legal (transport f k p) := by
  intro i a c
  obtain ⟨ha,hc⟩ := hl (i+k) (p.forward a) (p.forward c)
  constructor
  · intro h
    apply ha
    have hh := congrArg p.forward h
    simpa [transport,p.rightInv] using hh
  · intro h
    apply hc
    have hh := congrArg p.forward h
    simpa [transport,p.rightInv] using hh

theorem transport_wins (f : Rule) (k : V) (p : Palette) (hw : Wins f) : Wins (transport f k p) := by
  intro w hp
  let w' : World := fun j => p.forward (w (j-k))
  have hp' : Proper w' := by
    intro j h
    apply hp (j-k)
    rw [next_translate]
    have hh := congrArg p.inverse h
    simpa [w',p.leftInv] using hh
  obtain ⟨j,hj⟩ := hw w' hp'
  refine ⟨j-k,?_⟩
  have hh := congrArg p.inverse hj
  simpa [transport,w',vsub_add,prev_translate,next_translate,p.leftInv] using hh

abbrev J := Fin 16
def js : List J := List.finRange 16

def left (b : Q) (j : J) : Q := Fin.ofNat 5 (j.val/4+1)+b

def right (b : Q) (j : J) : Q := Fin.ofNat 5 (j.val%4+1)+b

def hitAtom (i : V) (b : Q) (j : J) : Nat := atom i (left b j) (right b j) b

def hit (f : Rule) (i : V) (b : Q) (j : J) : Bool := decide (f i (left b j) (right b j)=b)

theorem assign_hit (f : Rule) (i : V) (b : Q) (j : J) : assign f (hitAtom i b j) = hit f i b j := by
  simp [hitAtom,hit,assign_atom]

theorem shifted_hit (f : Rule) (i : V) (b : Q) (j : J) :
    hit (transport f i (shifted b)) 0 0 j = hit f i b j := by
  unfold hit transport left right shifted
  simp only [Fin.zero_add, Fin.add_zero]
  apply decide_eq_decide.mpr
  constructor
  · intro h
    have hh := congrArg (fun x : Q => x+b) h
    have hinv := (shifted b).rightInv (f i (Fin.ofNat 5 (j.val/4+1)+b) (Fin.ofNat 5 (j.val%4+1)+b))
    simp [shifted] at hinv
    rw [hinv] at hh
    simpa using hh
  · intro h
    rw [h]
    exact (show ∀ x : Q, x-x=0 from by decide) b

-- Only the list of masks used in the certificates matters. Its orbit
-- generation is computational; no assumed completeness of the orbit.
def seeds : List Nat := [51,85,107,109,124,205,206,295,299,327,345,369,397,433,440,1063,1077,1086,1130,1132,1182,4579,5080]
def perm4 : List (List Nat) := (List.range 4).flatMap fun a => (List.range 4).flatMap fun b =>
  (List.range 4).flatMap fun c => ((List.range 4).filter fun d => a != b && a != c && a != d && b != c && b != d && c != d).map fun d => [a,b,c,d]

def bits (m : Nat) : List J := js.filter fun j => m.testBit j.val

def imageMask (m : Nat) (p : List Nat) (tr : Bool) : Nat :=
  ((bits m).map fun j =>
    let a := p[j.val/4]!
    let c := p[j.val%4]!
    2^(if tr then 4*c+a else 4*a+c)).sum

def orbit : List Nat := (((seeds.flatMap fun m => perm4.flatMap fun p =>
  [imageMask m p false, imageMask m p true]).eraseDups).mergeSort).filter fun m => (m < 65536) && (4 ≤ (bits m).length)

def containsOrbit (m : Nat) : Bool := orbit.any fun o => (o &&& m) == o

-- Array zeta propagation is just a fast candidate generator. The final
-- direct filter is the actual certified property used by the proof.
def markMasks : Array Bool := Id.run do
  let mut ar := Array.replicate 65536 false
  for m in orbit do ar := ar.set! m true
  for j in List.range 16 do
    for m in List.range 65536 do
      if m.testBit j then ar := ar.set! m (ar[m]! || ar[m ^^^ (2^j)]!)
  return ar

def maxBad : List Nat :=
  let marked := markMasks
  ((List.range 65536).filter fun m => !marked[m]! &&
    (List.range 16).all (fun j => m.testBit j || marked[m ||| (2^j)]!)).filter fun m => !containsOrbit m

def maskClause (m : Nat) : Cl := (bits m).map fun j => (hitAtom 0 0 j,false)
def maskCs : Cs := base [0] ++ orbit.map maskClause

def containsHit (f : Rule) (i : V) (b : Q) : Prop := ∃ m ∈ orbit, ∀ j ∈ bits m, hit f i b j = true

theorem mask_necessary (f : Rule) (hl : Legal f) (hw : Wins f) (hu : (mkCNF maskCs).Unsat) :
    containsHit f 0 0 := by
  classical
  apply Classical.byContradiction
  intro hn
  have hmask : HoldsAll (assign f) (orbit.map maskClause) := by
    intro cl hcl
    obtain ⟨m,hm,rfl⟩ := List.mem_map.mp hcl
    have h : ¬ ∀ j ∈ bits m, hit f 0 0 j = true := fun hh => hn ⟨m,hm,hh⟩
    obtain ⟨j,hj⟩ := Classical.not_forall.mp h
    obtain ⟨hj,hfalse⟩ := Classical.not_imp.mp hj
    refine ⟨(hitAtom 0 0 j,false), List.mem_map.mpr ⟨j,hj,rfl⟩,?_⟩
    rw [assign_hit]
    cases hh : hit f 0 0 j <;> simp_all
  have hs := holds_append (base_sound f hl hw [0]) hmask
  have hsat : (mkCNF maskCs).Sat (assign f) := (cnf_sat_iff _ _).mpr hs
  have hn := hu (assign f)
  simp [CNF.Sat, hn] at hsat

theorem every_mask_necessary (f : Rule) (hl : Legal f) (hw : Wins f) (hu : (mkCNF maskCs).Unsat) (i : V) (b : Q) :
    containsHit f i b := by
  obtain ⟨m,hm,hj⟩ := mask_necessary (transport f i (shifted b)) (transport_legal f i _ hl) (transport_wins f i _ hw) hu
  exact ⟨m,hm,fun j hj' => (shifted_hit f i b j) ▸ hj j hj'⟩

def cutClause (i : V) (b : Q) (m : Nat) : Cl := (js.filter fun j => !m.testBit j.val).map fun j => (hitAtom i b j,true)

theorem cut_sound (f : Rule) (i : V) (b : Q) (h : containsHit f i b) (m : Nat) (hm : m ∈ maxBad) :
    Holds (assign f) (cutClause i b m) := by
  classical
  obtain ⟨o,ho,hj⟩ := h
  have hno : containsOrbit m = false := by
    have hb := (List.mem_filter.mp hm).2
    simpa using hb
  have hne : (o &&& m) ≠ o := by
    intro he
    have hh : containsOrbit m = true := List.any_eq_true.mpr ⟨o,ho,by simp [he]⟩
    simp_all
  have hbits : ∃ j ∈ bits o, m.testBit j.val = false := by
    apply Classical.byContradiction
    intro hn
    have hp : ∀ j ∈ bits o, m.testBit j.val = true := by
      intro j hj
      cases h : m.testBit j.val
      · exact False.elim (hn ⟨j,hj,h⟩)
      · rfl
    apply hne
    apply Nat.eq_of_testBit_eq
    intro k
    rw [Nat.testBit_and]
    by_cases hk : k < 16
    · by_cases hot : o.testBit k = true
      · have hb : (⟨k,hk⟩ : J) ∈ bits o := List.mem_filter.mpr ⟨List.mem_finRange _,hot⟩
        have hmt := hp ⟨k,hk⟩ hb
        cases hmk : m.testBit k <;> simp_all
      · cases hok : o.testBit k <;> simp_all
    · have hsmall : o < 65536 := by
        have hh := (List.mem_filter.mp ho).2
        exact (Bool.and_eq_true_iff.mp hh).1 |> of_decide_eq_true
      have hz : o.testBit k = false := by
        apply Nat.testBit_lt_two_pow
        calc
          o < 2^16 := hsmall
          _ ≤ 2^k := Nat.pow_le_pow_right (by decide) (by omega)
      simp [hz]
  obtain ⟨j,hjo,hjm⟩ := hbits
  refine ⟨(hitAtom i b j,true), List.mem_map.mpr ⟨j,List.mem_filter.mpr ⟨List.mem_finRange _,by simp [hjm]⟩,rfl⟩,?_⟩
  rw [assign_hit]
  exact hj j hjo

#print axioms transport_wins
#print axioms mask_necessary
#print axioms cut_sound

-- Threshold variables record the exact number of successes on the first j
-- of the sixteen possible observations for a particular true colour.
def pref (f : Rule) (i : V) (b : Q) (j : Nat) : Nat :=
  (List.range j).countP (fun n => hit f i b (Fin.ofNat 16 n))

def count (f : Rule) (i : V) (b : Q) : Nat := pref f i b 16

theorem prefix_zero (f : Rule) (i : V) (b : Q) : pref f i b 0 = 0 := rfl

theorem prefix_succ (f : Rule) (i : V) (b : Q) (j : Nat) :
    pref f i b (j+1) = pref f i b j + if hit f i b (Fin.ofNat 16 j) then 1 else 0 := by
  simp [pref,List.range_succ,List.countP_append]

theorem range16_map : (List.range 16).map (Fin.ofNat 16) = js := by decide

theorem count_eq_js (f : Rule) (i : V) (b : Q) : count f i b = js.countP (hit f i b) := by
  rw [← range16_map, List.countP_map]
  rfl

theorem four_necessary (f : Rule) (i : V) (b : Q) (h : containsHit f i b) : 4 ≤ count f i b := by
  obtain ⟨m,hm,hj⟩ := h
  have hlen : 4 ≤ (bits m).length := by
    have hb := (List.mem_filter.mp hm).2
    exact of_decide_eq_true (Bool.and_eq_true_iff.mp hb).2
  have hcount : (bits m).countP (hit f i b) = (bits m).length := List.countP_eq_length.mpr hj
  have hsub : (bits m).Sublist js := List.filter_sublist
  rw [count_eq_js]
  have hh := hsub.countP_le (p := hit f i b)
  omega

def allPairs : List (Q × Q) := qs.flatMap fun a => qs.map fun c => (a,c)

def normPairs (b : Q) : List (Q × Q) := js.map fun j => (left b j,right b j)

theorem normPairs_perm : ∀ b : Q, (normPairs b).Perm (allPairs.filter fun ac => ac.1 != b && ac.2 != b) := by decide

def rowHit (f : Rule) (i : V) (b : Q) (ac : Q × Q) : Bool := decide (f i ac.1 ac.2=b)

theorem count_eq_all (f : Rule) (hl : Legal f) (i : V) (b : Q) : count f i b = allPairs.countP (rowHit f i b) := by
  rw [count_eq_js]
  have hmap : js.countP (hit f i b) = (normPairs b).countP (rowHit f i b) := by
    rw [normPairs,List.countP_map]
    rfl
  rw [hmap, (normPairs_perm b).countP_eq, List.countP_filter]
  apply List.countP_congr
  intro ac hac
  simp only [rowHit, Bool.and_eq_true_iff, decide_eq_true_eq, bne_iff_ne]
  constructor
  · intro h
    exact h.1
  · intro h
    have hh := hl i ac.1 ac.2
    rw [h] at hh
    exact ⟨h,Ne.symm hh.1,Ne.symm hh.2⟩

theorem one_of_five : ∀ x : Q, (if x=0 then 1 else 0)+(if x=1 then 1 else 0)+(if x=2 then 1 else 0)+(if x=3 then 1 else 0)+(if x=4 then 1 else 0)=1 := by decide

theorem five_counts (l : List Q) :
    l.countP (fun x => decide (x=0)) + l.countP (fun x => decide (x=1)) +
    l.countP (fun x => decide (x=2)) + l.countP (fun x => decide (x=3)) +
    l.countP (fun x => decide (x=4)) = l.length := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [List.countP_cons,decide_eq_true_eq,List.length_cons]
    have h := one_of_five a
    omega

theorem count_sum (f : Rule) (hl : Legal f) (i : V) :
    count f i 0 + count f i 1 + count f i 2 + count f i 3 + count f i 4 = 25 := by
  let l := allPairs.map fun ac => f i ac.1 ac.2
  have hh := five_counts l
  simp only [l,List.countP_map,List.length_map] at hh
  simp only [count_eq_all f hl]
  exact hh

def mapPairs (p : Palette) : List (Q × Q) := allPairs.map fun ac => (p.forward ac.1,p.forward ac.2)

theorem shiftPairs_perm : ∀ b : Q, (mapPairs (shifted b)).Perm allPairs := by decide

theorem swapPairs_perm : ∀ a b : Q, (mapPairs (swapped a b)).Perm allPairs := by decide

theorem transport_count (f : Rule) (hl : Legal f) (k : V) (p : Palette)
    (hp : (mapPairs p).Perm allPairs) (i : V) (b : Q) :
    count (transport f k p) i b = count f (i+k) (p.forward b) := by
  rw [count_eq_all _ (transport_legal f k p hl),count_eq_all f hl]
  rw [← hp.countP_eq (rowHit f (i+k) (p.forward b))]
  rw [mapPairs,List.countP_map]
  apply List.countP_congr
  intro ac _
  change (decide (p.inverse (f (i+k) (p.forward ac.1) (p.forward ac.2)) = b) = true) ↔ (decide (f (i+k) (p.forward ac.1) (p.forward ac.2) = p.forward b) = true)
  simp only [decide_eq_true_eq]
  constructor
  · intro h
    have hh := congrArg p.forward h
    simpa [p.rightInv] using hh
  · intro h
    rw [h,p.leftInv]

theorem shift_count (f : Rule) (hl : Legal f) (i : V) (b c : Q) :
    count (transport f i (shifted b)) 0 c = count f i (c+b) := by
  simpa [shifted] using transport_count f hl i (shifted b) (shiftPairs_perm b) 0 c

theorem swap_count (f : Rule) (hl : Legal f) (a b : Q) (i : V) (c : Q) :
    count (transport f 0 (swapped a b)) i c = count f i (exchange a b c) := by
  simpa [swapped] using transport_count f hl 0 (swapped a b) (swapPairs_perm a b) i c

-- A threshold atom's truth value is its literal pref inequality.
def tAtom (width : Nat) (i : V) (b : Q) (j k : Nat) : Nat := 750+((i.val*5+b.val)*17+j)*width+k

def extAssign (f : Rule) (width n : Nat) : Bool :=
  if n<750 then assign f n else
    let t := n-750
    decide (t%width ≤ pref f (Fin.ofNat 6 (t/(width*85))) (Fin.ofNat 5 (t/(width*17))) (t/width%17))

theorem atom_lt (i : V) (a c b : Q) : atom i a c b < 750 := by
  unfold atom
  omega

theorem ext_atom (f : Rule) (width : Nat) (i : V) (a c b : Q) :
    extAssign f width (atom i a c b) = decide (f i a c=b) := by
  simp [extAssign,atom_lt,assign_atom]

theorem ext_hit (f : Rule) (width : Nat) (i : V) (b : Q) (j : J) :
    extAssign f width (hitAtom i b j) = hit f i b j := by
  simp [hitAtom,hit,ext_atom]

theorem ext_tAtom (f : Rule) (width : Nat) (hw : width=6 ∨ width=8) (i : V) (b : Q)
    (j k : Nat) (hj : j<17) (hk : k<width) :
    extAssign f width (tAtom width i b j k) = decide (k ≤ pref f i b j) := by
  let t := tAtom width i b j k - 750
  have ht : ¬ tAtom width i b j k < 750 := by unfold tAtom; omega
  have hk' : t%width=k := by
    rcases hw with rfl|rfl <;> dsimp [t,tAtom] <;> omega
  have hj' : t/width%17=j := by
    rcases hw with rfl|rfl <;> dsimp [t,tAtom] <;> omega
  have hi' : Fin.ofNat 6 (t/(width*85)) = i := by
    apply Fin.ext
    rcases hw with rfl|rfl <;> simp [t,tAtom,Fin.val_ofNat] <;> omega
  have hb' : Fin.ofNat 5 (t/(width*17)) = b := by
    apply Fin.ext
    rcases hw with rfl|rfl <;> simp [t,tAtom,Fin.val_ofNat] <;> omega
  unfold extAssign
  rw [ite_eq_right ht]
  change decide (t%width ≤ pref f (Fin.ofNat 6 (t/(width*85))) (Fin.ofNat 5 (t/(width*17))) (t/width%17)) = _
  simp [hk',hj',hi',hb']

-- The two threshold bases and four clauses for T = A or (Z and D).
def tBase (width : Nat) (i : V) (b : Q) : Cs :=
  ((List.range 17).map fun j => [(tAtom width i b j 0,true)]) ++
  ((List.range (width-1)).map fun k => [(tAtom width i b 0 (k+1),false)])

def tStep (width : Nat) (i : V) (b : Q) (j k : Nat) : Cs :=
  let t := tAtom width i b (j+1) (k+1)
  let a := tAtom width i b j (k+1)
  let z := hitAtom i b (Fin.ofNat 16 j)
  let d := tAtom width i b j k
  [[(a,false),(t,true)],[(z,false),(d,false),(t,true)],
   [(t,false),(a,true),(z,true)],[(t,false),(a,true),(d,true)]]

def thresholdCs (width : Nat) (i : V) (b : Q) : Cs :=
  tBase width i b ++ (List.range 16).flatMap fun j => (List.range (width-1)).flatMap fun k => tStep width i b j k

-- Reuse base/cut soundness under an assignment extending the base atoms.
def BaseLit (l : Lit) : Prop := l.1 < 750

def BaseClause (c : Cl) : Prop := ∀ l ∈ c, BaseLit l

def BaseCs (cs : Cs) : Prop := ∀ c ∈ cs, BaseClause c

theorem lift_holds (f : Rule) (width : Nat) (c : Cl) (h : Holds (assign f) c) (hb : BaseClause c) :
    Holds (extAssign f width) c := by
  obtain ⟨l,hl,hh⟩ := h
  refine ⟨l,hl,?_⟩
  have hlt : l.1<750 := hb l hl
  simp [extAssign,hlt,hh]

theorem lift_all (f : Rule) (width : Nat) (cs : Cs) (h : HoldsAll (assign f) cs) (hb : BaseCs cs) :
    HoldsAll (extAssign f width) cs := fun c hc => lift_holds f width c (h c hc) (hb c hc)

theorem baseClause_atom (i : V) (a c b : Q) (v : Bool) : BaseLit (atom i a c b,v) := atom_lt i a c b

theorem rowClause_base (i : V) (a c : Q) : BaseClause (rowClause i a c) := by
  intro l hl
  obtain ⟨b,_,rfl⟩ := List.mem_map.mp hl
  exact atom_lt i a c b

theorem rowPairs_base (i : V) (a c : Q) : BaseCs (rowPairs i a c) := by
  intro cl hcl l hl
  obtain ⟨b,_,h⟩ := List.mem_flatMap.mp hcl
  obtain ⟨d,_,rfl⟩ := List.mem_map.mp h
  simp only [List.mem_cons,List.mem_nil_iff,or_false] at hl
  rcases hl with rfl|rfl <;> exact atom_lt _ _ _ _

theorem base_base (B : List Q) : BaseCs (base B) := by
  intro cl hcl
  rcases List.mem_append.mp hcl with h | h
  · obtain ⟨i,_,h1⟩ := List.mem_flatMap.mp h
    obtain ⟨a,_,h2⟩ := List.mem_flatMap.mp h1
    obtain ⟨c,_,h3⟩ := List.mem_flatMap.mp h2
    unfold rowCs at h3
    rcases List.mem_append.mp h3 with hh | hh
    · split at hh
      · simp at hh
        subst cl
        exact rowClause_base i a c
      · simp at hh
    · exact rowPairs_base i a c cl hh
  · obtain ⟨n,_,rfl⟩ := List.mem_map.mp h
    intro l hl
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp hl
    exact atom_lt _ _ _ _

theorem cut_base (i : V) (b : Q) (m : Nat) : BaseClause (cutClause i b m) := by
  intro l hl
  obtain ⟨j,_,rfl⟩ := List.mem_map.mp hl
  exact atom_lt _ _ _ _

theorem tBase_sound (f : Rule) (width : Nat) (hw : width=6 ∨ width=8) (i : V) (b : Q) :
    HoldsAll (extAssign f width) (tBase width i b) := by
  intro cl hcl
  rcases List.mem_append.mp hcl with h | h
  · obtain ⟨j,hj,rfl⟩ := List.mem_map.mp h
    have hj' := List.mem_range.mp hj
    refine ⟨(tAtom width i b j 0,true),by simp,?_⟩
    rw [show (tAtom width i b j 0,true).1=tAtom width i b j 0 from rfl,ext_tAtom f width hw i b j 0 hj' (by omega)]
    simp
  · obtain ⟨k,hk,rfl⟩ := List.mem_map.mp h
    have hk' := List.mem_range.mp hk
    refine ⟨(tAtom width i b 0 (k+1),false),by simp,?_⟩
    rw [show (tAtom width i b 0 (k+1),false).1=tAtom width i b 0 (k+1) from rfl,ext_tAtom f width hw i b 0 (k+1) (by decide) (by omega)]
    simp [prefix_zero]

theorem tStep_sound (f : Rule) (width : Nat) (hw : width=6 ∨ width=8) (i : V) (b : Q)
    (j k : Nat) (hj : j<16) (hk : k<width-1) : HoldsAll (extAssign f width) (tStep width i b j k) := by
  intro cl hcl
  let s := extAssign f width
  let t := tAtom width i b (j+1) (k+1)
  let a := tAtom width i b j (k+1)
  let z := hitAtom i b (Fin.ofNat 16 j)
  let d := tAtom width i b j k
  have ht : s t = decide (k+1 ≤ pref f i b (j+1)) := ext_tAtom f width hw i b _ _ (by omega) (by omega)
  have ha : s a = decide (k+1 ≤ pref f i b j) := ext_tAtom f width hw i b _ _ (by omega) (by omega)
  have hz : s z = hit f i b (Fin.ofNat 16 j) := ext_hit f width i b _
  have hd : s d = decide (k ≤ pref f i b j) := ext_tAtom f width hw i b _ _ (by omega) (by omega)
  have heq : s t = (s a || (s z && s d)) := by
    rw [ht,ha,hz,hd,prefix_succ]
    cases hh : hit f i b (Fin.ofNat 16 j)
    · simp
    · apply Bool.eq_iff_iff.mpr
      simp only [Bool.true_and, Bool.or_eq_true, decide_eq_true_eq, ite_true]
      omega
  change cl ∈ [[(a,false),(t,true)],[(z,false),(d,false),(t,true)],[(t,false),(a,true),(z,true)],[(t,false),(a,true),(d,true)]] at hcl
  simp only [List.mem_cons,List.mem_nil_iff,or_false] at hcl
  change Holds s cl
  rcases hcl with rfl|rfl|rfl|rfl
  · cases h : s a
    · exact ⟨(a,false),by simp,h⟩
    · exact ⟨(t,true),by simp,by simp [heq,h]⟩
  · cases h : s z
    · exact ⟨(z,false),by simp,h⟩
    · cases h' : s d
      · exact ⟨(d,false),by simp,h'⟩
      · exact ⟨(t,true),by simp,by simp [heq,h,h']⟩
  · cases h : s t
    · exact ⟨(t,false),by simp,h⟩
    · cases h' : s a
      · have hh : s z = true := by cases h'' : s z <;> simp_all
        exact ⟨(z,true),by simp,hh⟩
      · exact ⟨(a,true),by simp,h'⟩
  · cases h : s t
    · exact ⟨(t,false),by simp,h⟩
    · cases h' : s a
      · have hh : s d = true := by cases h'' : s d <;> simp_all
        exact ⟨(d,true),by simp,hh⟩
      · exact ⟨(a,true),by simp,h'⟩

theorem threshold_sound (f : Rule) (width : Nat) (hw : width=6 ∨ width=8) (i : V) (b : Q) :
    HoldsAll (extAssign f width) (thresholdCs width i b) := by
  apply holds_append (tBase_sound f width hw i b)
  intro cl hcl
  obtain ⟨j,hj,h⟩ := List.mem_flatMap.mp hcl
  obtain ⟨k,hk,h'⟩ := List.mem_flatMap.mp h
  exact tStep_sound f width hw i b j k (List.mem_range.mp hj) (List.mem_range.mp hk) cl h'

#print axioms count_sum
#print axioms transport_count
#print axioms threshold_sound

-- A second certificate directly excludes TWO colours having at most four
-- hits, even before imposing any mask cut. It uses no mask selectors.
def pairPart (b : Q) : Cs := thresholdCs 6 0 b ++ [[(tAtom 6 0 b 16 5,false)]]
def pairCs : Cs := base [0,1] ++ pairPart 0 ++ pairPart 1

theorem threshold_unit (f : Rule) (width : Nat) (hw : width=6 ∨ width=8) (i : V) (b : Q)
    (k : Nat) (hk : k<width) (val : Bool) (hv : decide (k ≤ count f i b)=val) :
    Holds (extAssign f width) [(tAtom width i b 16 k,val)] := by
  refine ⟨(tAtom width i b 16 k,val),by simp,?_⟩
  exact (ext_tAtom f width hw i b 16 k (by decide) hk).trans hv

theorem pairPart_sound (f : Rule) (b : Q) (h : count f 0 b ≤ 4) :
    HoldsAll (extAssign f 6) (pairPart b) := by
  apply holds_append (threshold_sound f 6 (Or.inl rfl) 0 b)
  intro cl hcl
  simp at hcl
  subst cl
  exact threshold_unit f 6 (Or.inl rfl) 0 b 5 (by decide) false (by simp; omega)

theorem unsat_contradiction (s : Nat → Bool) (cs : Cs) (hs : HoldsAll s cs) (hu : (mkCNF cs).Unsat) : False := by
  have hsat := (cnf_sat_iff s cs).mpr hs
  have hno := hu s
  simp [CNF.Sat,hno] at hsat

theorem pair_exclusion (f : Rule) (hl : Legal f) (hw : Wins f) (hu : (mkCNF pairCs).Unsat) :
    ¬ (count f 0 0 ≤ 4 ∧ count f 0 1 ≤ 4) := by
  intro h
  have hb := lift_all f 6 (base [0,1]) (base_sound f hl hw _) (base_base _)
  have hsat : HoldsAll (extAssign f 6) pairCs :=
    holds_append (holds_append hb (pairPart_sound f 0 h.1)) (pairPart_sound f 1 h.2)
  exact unsat_contradiction _ _ hsat hu

theorem exchange_fix (a b x : Q) (ha : x≠a) (hb : x≠b) : exchange a b x = x := by simp [exchange,ha,hb]
theorem exchange_first : ∀ a b : Q, exchange a b a = b := by decide
theorem exchange_second : ∀ a b : Q, exchange a b b = a := by decide
theorem qsub_add : ∀ a b : Q, b-a+a=b := by decide
theorem qsub_ne : ∀ a b : Q, a≠b → b-a≠0 := by decide

theorem pair_everywhere (f : Rule) (hl : Legal f) (hw : Wins f) (hu : (mkCNF pairCs).Unsat)
    (i : V) (a b : Q) (hab : a≠b) : 5 ≤ count f i a ∨ 5 ≤ count f i b := by
  apply Classical.byContradiction
  intro hn
  have ha : count f i a ≤ 4 := by omega
  have hb : count f i b ≤ 4 := by omega
  let g := transport f i (shifted a)
  let c := b-a
  let g' := transport g 0 (swapped 1 c)
  have hgl : Legal g := transport_legal f i (shifted a) hl
  have hgw : Wins g := transport_wins f i (shifted a) hw
  have hcl : c≠0 := qsub_ne a b hab
  have h0 : count g' 0 0 = count f i a := by
    change count (transport g 0 (swapped 1 c)) 0 0 = _
    rw [swap_count g hgl,exchange_fix 1 c 0 (by decide) (Ne.symm hcl)]
    change count (transport f i (shifted a)) 0 0 = _
    rw [shift_count f hl,Fin.zero_add]
  have h1 : count g' 0 1 = count f i b := by
    change count (transport g 0 (swapped 1 c)) 0 1 = _
    rw [swap_count g hgl,exchange_first]
    change count (transport f i (shifted a)) 0 c = _
    rw [shift_count f hl]
    simp [c,qsub_add]
  exact pair_exclusion g' (transport_legal g 0 (swapped 1 c) hgl) (transport_wins g 0 (swapped 1 c) hgw) hu ⟨by omega,by omega⟩

-- The profile facts are derived from certificate 1, certificate 2 and the
-- literal partition of the 25 observations into their chosen guesses.
def Profile (f : Rule) : Prop :=
  (∀ i b, 4 ≤ count f i b ∧ count f i b ≤ 6) ∧
  (∀ i a b, a≠b → 5 ≤ count f i a ∨ 5 ≤ count f i b)

theorem fin5_cases (b : Q) : b=0 ∨ b=1 ∨ b=2 ∨ b=3 ∨ b=4 := by revert b; decide

theorem profile_necessary (f : Rule) (hl : Legal f) (hw : Wins f) (hm : (mkCNF maskCs).Unsat)
    (hp : (mkCNF pairCs).Unsat) : Profile f := by
  have hlow : ∀ i b, 4 ≤ count f i b := fun i b => four_necessary f i b (every_mask_necessary f hl hw hm i b)
  have hpair := pair_everywhere f hl hw hp
  refine ⟨?_,hpair⟩
  intro i b
  refine ⟨hlow i b,?_⟩
  have hsum := count_sum f hl i
  have h0 := hlow i 0
  have h1 := hlow i 1
  have h2 := hlow i 2
  have h3 := hlow i 3
  have h4 := hlow i 4
  have p01 := hpair i 0 1 (by decide)
  have p02 := hpair i 0 2 (by decide)
  have p03 := hpair i 0 3 (by decide)
  have p04 := hpair i 0 4 (by decide)
  have p12 := hpair i 1 2 (by decide)
  have p13 := hpair i 1 3 (by decide)
  have p14 := hpair i 1 4 (by decide)
  have p23 := hpair i 2 3 (by decide)
  have p24 := hpair i 2 4 (by decide)
  have p34 := hpair i 3 4 (by decide)
  rcases fin5_cases b with rfl|rfl|rfl|rfl|rfl <;> omega

theorem profile_cases (f : Rule) (hl : Legal f) (h : Profile f) :
    (∀ i b, count f i b = 5) ∨ ∃ i b, count f i b = 4 := by
  classical
  by_cases h4 : ∃ i b, count f i b=4
  · exact Or.inr h4
  · apply Or.inl
    intro i b
    have hb : ∀ c, 5 ≤ count f i c := by
      intro c
      have hh := (h.1 i c).1
      have hn : count f i c≠4 := fun he => h4 ⟨i,c,he⟩
      omega
    have hsum := count_sum f hl i
    have h0 := hb 0
    have h1 := hb 1
    have h2 := hb 2
    have h3 := hb 3
    have h4' := hb 4
    rcases fin5_cases b with rfl|rfl|rfl|rfl|rfl <;> omega

#print axioms pair_exclusion
#print axioms pair_everywhere
#print axioms profile_necessary
#print axioms profile_cases

-- Normalize three outputs by allowed colour permutations fixing colour 0.
def Normal (f : Rule) : Prop := f 0 0 0=1 ∧ f 0 0 1=2 ∧ f 0 0 2≠4

def swapRule (f : Rule) (a b : Q) : Rule := transport f 0 (swapped a b)

theorem swapRule_eval (f : Rule) (a b : Q) (i : V) (x y : Q) :
    swapRule f a b i x y = exchange a b (f i (exchange a b x) (exchange a b y)) := by
  simp [swapRule,transport,swapped]

theorem swapRule_legal (f : Rule) (a b : Q) (hl : Legal f) : Legal (swapRule f a b) :=
  transport_legal f 0 (swapped a b) hl

theorem swapRule_wins (f : Rule) (a b : Q) (hw : Wins f) : Wins (swapRule f a b) :=
  transport_wins f 0 (swapped a b) hw

theorem swapRule_count (f : Rule) (hl : Legal f) (a b : Q) (i : V) (c : Q) :
    count (swapRule f a b) i c = count f i (exchange a b c) := swap_count f hl a b i c

-- All three normalizations preserve a uniform profile and the count of
-- colour zero at vertex zero. No restriction is imposed on other rows.
theorem normalize (f : Rule) (hl : Legal f) (hw : Wins f) :
    ∃ g : Rule, Legal g ∧ Wins g ∧ Normal g ∧ count g 0 0=count f 0 0 ∧
      ((∀ i b, count f i b=5) → ∀ i b, count g i b=5) := by
  let t := f 0 0 0
  have ht : t≠0 := (hl 0 0 0).1
  let g := swapRule f 1 t
  have hgL : Legal g := swapRule_legal f 1 t hl
  have hgW : Wins g := swapRule_wins f 1 t hw
  have hfix0 : exchange 1 t 0 = 0 := exchange_fix _ _ _ (by decide) (Ne.symm ht)
  have hg1 : g 0 0 0=1 := by
    change swapRule f 1 t 0 0 0=1
    rw [swapRule_eval,hfix0]
    exact exchange_second 1 t
  have hg0 : count g 0 0=count f 0 0 := by
    change count (swapRule f 1 t) 0 0 = _
    rw [swapRule_count f hl,hfix0]
  have hgU : (∀ i b, count f i b=5) → ∀ i b, count g i b=5 := by
    intro hu i b
    change count (swapRule f 1 t) i b=5
    rw [swapRule_count f hl]
    exact hu _ _
  let u := g 0 0 1
  have hu0 : u≠0 := (hgL 0 0 1).1
  have hu1 : u≠1 := (hgL 0 0 1).2
  let h := swapRule g 2 u
  have hhL : Legal h := swapRule_legal g 2 u hgL
  have hhW : Wins h := swapRule_wins g 2 u hgW
  have hfix0' : exchange 2 u 0=0 := exchange_fix _ _ _ (by decide) (Ne.symm hu0)
  have hfix1' : exchange 2 u 1=1 := exchange_fix _ _ _ (by decide) (Ne.symm hu1)
  have hh1 : h 0 0 0=1 := by
    change swapRule g 2 u 0 0 0=1
    rw [swapRule_eval,hfix0',hg1,hfix1']
  have hh2 : h 0 0 1=2 := by
    change swapRule g 2 u 0 0 1=2
    rw [swapRule_eval,hfix0',hfix1']
    exact exchange_second 2 u
  have hh0 : count h 0 0=count f 0 0 := by
    change count (swapRule g 2 u) 0 0 = _
    rw [swapRule_count g hgL,hfix0',hg0]
  have hhU : (∀ i b, count f i b=5) → ∀ i b, count h i b=5 := by
    intro hu i b
    change count (swapRule g 2 u) i b=5
    rw [swapRule_count g hgL]
    exact hgU hu _ _
  by_cases h4 : h 0 0 2=4
  · let h' := swapRule h 3 4
    refine ⟨h',swapRule_legal h 3 4 hhL,swapRule_wins h 3 4 hhW,⟨?_,?_,?_⟩,?_,?_⟩
    · change swapRule h 3 4 0 0 0=1
      rw [swapRule_eval,show exchange 3 4 0=0 from by decide,hh1]
      decide
    · change swapRule h 3 4 0 0 1=2
      rw [swapRule_eval,show exchange 3 4 0=0 from by decide,show exchange 3 4 1=1 from by decide,hh2]
      decide
    · change swapRule h 3 4 0 0 2≠4
      rw [swapRule_eval,show exchange 3 4 0=0 from by decide,show exchange 3 4 2=2 from by decide,h4]
      decide
    · change count (swapRule h 3 4) 0 0 = _
      rw [swapRule_count h hhL,show exchange 3 4 0=0 from by decide,hh0]
    · intro hu i b
      change count (swapRule h 3 4) i b=5
      rw [swapRule_count h hhL]
      exact hhU hu _ _
  · exact ⟨h,hhL,hhW,⟨hh1,hh2,h4⟩,hh0,hhU⟩

-- Two final certificates suffice: all counts equal five, OR some count is
-- four (rotate and relabel it to colour zero at vertex zero).
def fullPart (i : V) (b : Q) : Cs :=
  maxBad.map (cutClause i b) ++ thresholdCs 8 i b ++ [[(tAtom 8 i b 16 4,true)],[(tAtom 8 i b 16 7,false)]]

def pairBounds (i : V) : Cs := qs.flatMap fun a => (qs.filter fun b => a.val < b.val).map fun b =>
  [(tAtom 8 i a 16 5,true),(tAtom 8 i b 16 5,true)]

def normalCs : Cs := [[(atom 0 0 0 1,true)],[(atom 0 0 1 2,true)],[(atom 0 0 2 4,false)]]

def fullCs : Cs := base qs ++ (vs.flatMap fun i => qs.flatMap fun b => fullPart i b) ++
  (vs.flatMap pairBounds) ++ normalCs

def uniformUnits : Cs := (vs.flatMap fun i => qs.map fun b => [(tAtom 8 i b 16 5,true)]) ++
  (vs.flatMap fun i => qs.map fun b => [(tAtom 8 i b 16 6,false)])

def uniformCs : Cs := fullCs ++ uniformUnits

def mixedCs : Cs := fullCs ++ [[(tAtom 8 0 0 16 5,false)]]

theorem fullPart_sound (f : Rule) (hl : Legal f) (hw : Wins f) (hm : (mkCNF maskCs).Unsat)
    (hp : Profile f) (i : V) (b : Q) : HoldsAll (extAssign f 8) (fullPart i b) := by
  have hc : HoldsAll (extAssign f 8) (maxBad.map (cutClause i b)) := by
    intro cl hcl
    obtain ⟨m,hm',rfl⟩ := List.mem_map.mp hcl
    exact lift_holds f 8 _ (cut_sound f i b (every_mask_necessary f hl hw hm i b) m hm') (cut_base i b m)
  apply holds_append (holds_append hc (threshold_sound f 8 (Or.inr rfl) i b))
  intro cl hcl
  simp only [List.mem_cons,List.mem_nil_iff,or_false] at hcl
  rcases hcl with rfl|rfl
  · exact threshold_unit f 8 (Or.inr rfl) i b 4 (by decide) true (by simpa using (hp.1 i b).1)
  · exact threshold_unit f 8 (Or.inr rfl) i b 7 (by decide) false (by simp; have hh := (hp.1 i b).2; omega)

theorem pairBounds_sound (f : Rule) (hp : Profile f) (i : V) : HoldsAll (extAssign f 8) (pairBounds i) := by
  intro cl hcl
  obtain ⟨a,_,h⟩ := List.mem_flatMap.mp hcl
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp h
  have hab : a≠b := by
    have hh := (List.mem_filter.mp hb).2
    intro he
    subst b
    simp at hh
  rcases hp.2 i a b hab with h|h
  · refine ⟨(tAtom 8 i a 16 5,true),by simp,?_⟩
    simpa [ext_tAtom f 8 (Or.inr rfl) i a 16 5 (by decide) (by decide),count] using h
  · refine ⟨(tAtom 8 i b 16 5,true),by simp,?_⟩
    simpa [ext_tAtom f 8 (Or.inr rfl) i b 16 5 (by decide) (by decide),count] using h

theorem normalCs_sound (f : Rule) (hn : Normal f) : HoldsAll (extAssign f 8) normalCs := by
  intro cl hcl
  change cl ∈ [[(atom 0 0 0 1,true)],[(atom 0 0 1 2,true)],[(atom 0 0 2 4,false)]] at hcl
  simp only [List.mem_cons,List.mem_nil_iff,or_false] at hcl
  rcases hcl with rfl|rfl|rfl
  · exact ⟨(atom 0 0 0 1,true),by simp,by simp [ext_atom,hn.1]⟩
  · exact ⟨(atom 0 0 1 2,true),by simp,by simp [ext_atom,hn.2.1]⟩
  · exact ⟨(atom 0 0 2 4,false),by simp,by simp [ext_atom,hn.2.2]⟩

theorem fullCs_sound (f : Rule) (hl : Legal f) (hw : Wins f) (hm : (mkCNF maskCs).Unsat)
    (hp : (mkCNF pairCs).Unsat) (hn : Normal f) : HoldsAll (extAssign f 8) fullCs := by
  have hprof := profile_necessary f hl hw hm hp
  have hbase := lift_all f 8 (base qs) (base_sound f hl hw qs) (base_base qs)
  have hparts : HoldsAll (extAssign f 8) (vs.flatMap fun i => qs.flatMap fun b => fullPart i b) := by
    intro cl hcl
    obtain ⟨i,_,h⟩ := List.mem_flatMap.mp hcl
    obtain ⟨b,_,h'⟩ := List.mem_flatMap.mp h
    exact fullPart_sound f hl hw hm hprof i b cl h'
  have hpairs : HoldsAll (extAssign f 8) (vs.flatMap pairBounds) := by
    intro cl hcl
    obtain ⟨i,_,h⟩ := List.mem_flatMap.mp hcl
    exact pairBounds_sound f hprof i cl h
  exact holds_append (holds_append (holds_append hbase hparts) hpairs) (normalCs_sound f hn)

theorem uniformUnits_sound (f : Rule) (hu : ∀ i b, count f i b=5) : HoldsAll (extAssign f 8) uniformUnits := by
  intro cl hcl
  rcases List.mem_append.mp hcl with h|h
  · obtain ⟨i,_,h'⟩ := List.mem_flatMap.mp h
    obtain ⟨b,_,rfl⟩ := List.mem_map.mp h'
    exact threshold_unit f 8 (Or.inr rfl) i b 5 (by decide) true (by simp [hu])
  · obtain ⟨i,_,h'⟩ := List.mem_flatMap.mp h
    obtain ⟨b,_,rfl⟩ := List.mem_map.mp h'
    exact threshold_unit f 8 (Or.inr rfl) i b 6 (by decide) false (by simp [hu])

-- This is the literal upper theorem, conditioned ONLY on the four specific
-- formulas being UNSAT. All implications from the game are kernel checked.
theorem no_win_of_unsat (hm : (mkCNF maskCs).Unsat) (hp : (mkCNF pairCs).Unsat)
    (hu : (mkCNF uniformCs).Unsat) (hx : (mkCNF mixedCs).Unsat) : ¬ ∃ f : Rule, Wins f := by
  intro ⟨f,hf⟩
  let g := legalize f
  have hgL : Legal g := legalize_legal f
  have hgW : Wins g := legalize_wins f hf
  rcases profile_cases g hgL (profile_necessary g hgL hgW hm hp) with hU | ⟨i,b,h4⟩
  · obtain ⟨h,hl,hw,hn,_,hUni⟩ := normalize g hgL hgW
    exact unsat_contradiction _ _ (holds_append (fullCs_sound h hl hw hm hp hn) (uniformUnits_sound h (hUni hU))) hu
  · let g' := transport g i (shifted b)
    have hg'L : Legal g' := transport_legal g i (shifted b) hgL
    have hg'W : Wins g' := transport_wins g i (shifted b) hgW
    have hg'4 : count g' 0 0=4 := by
      change count (transport g i (shifted b)) 0 0=4
      rw [shift_count g hgL,Fin.zero_add,h4]
    obtain ⟨h,hl,hw,hn,hc,_⟩ := normalize g' hg'L hg'W
    have hcut : HoldsAll (extAssign h 8) [[(tAtom 8 0 0 16 5,false)]] := by
      intro cl hcl
      simp at hcl
      subst cl
      exact threshold_unit h 8 (Or.inr rfl) 0 0 5 (by decide) false (by simp [hc,hg'4])
    exact unsat_contradiction _ _ (holds_append (fullCs_sound h hl hw hm hp hn) hcut) hx

-- The hypotheses are actual executable LRAT check results for the exact
-- formal formulas, not trusted claims about externally emitted CNFs.
theorem no_win_of_lrat (m p u x : Array LRAT.IntAction)
    (hm : LRAT.check m (mkCNF maskCs)) (hp : LRAT.check p (mkCNF pairCs))
    (hu : LRAT.check u (mkCNF uniformCs)) (hx : LRAT.check x (mkCNF mixedCs)) : ¬ ∃ f : Rule, Wins f :=
  no_win_of_unsat (LRAT.check_sound m _ hm) (LRAT.check_sound p _ hp)
    (LRAT.check_sound u _ hu) (LRAT.check_sound x _ hx)

#print axioms normalize
#print axioms fullCs_sound
#print axioms no_win_of_lrat

-- The actual hat number is a maximum over palette sizes; no monotonicity
-- is taken on faith. Restrict any larger palette to its first five colours.
abbrev WorldN (q : Nat) := V → Fin q
abbrev RuleN (q : Nat) := V → Fin q → Fin q → Fin q

def ProperN {q : Nat} (w : WorldN q) : Prop := ∀ i, w i ≠ w (next i)
def WinsN {q : Nat} (f : RuleN q) : Prop := ∀ w, ProperN w → ∃ i, f i (w (prev i)) (w (next i)) = w i

def embed5 {q : Nat} (hq : 5 ≤ q) (c : Q) : Fin q := ⟨c.val,by omega⟩

def restrict5 {q : Nat} (hq : 5 ≤ q) (f : RuleN q) : Rule := fun i a c =>
  Fin.ofNat 5 (f i (embed5 hq a) (embed5 hq c)).val

theorem embed_injective {q : Nat} (hq : 5 ≤ q) (a b : Q) (h : embed5 hq a=embed5 hq b) : a=b := by
  apply Fin.ext
  exact congrArg (fun x : Fin q => x.val) h

theorem restrict_wins {q : Nat} (hq : 5 ≤ q) (f : RuleN q) (hf : WinsN f) : Wins (restrict5 hq f) := by
  intro w hp
  let w' : WorldN q := fun i => embed5 hq (w i)
  have hp' : ProperN w' := fun i h => hp i (embed_injective hq _ _ h)
  obtain ⟨i,hi⟩ := hf w' hp'
  refine ⟨i,?_⟩
  unfold restrict5
  change Fin.ofNat 5 (f i (w' (prev i)) (w' (next i))).val = w i
  rw [hi]
  apply Fin.ext
  simp [w',embed5]

abbrev Q4 := Fin 4

def center4 (a c : Q4) : Q4 :=
  ((List.finRange 4).find? fun b => b != a && b != c && a != b+1 && c != b+2).getD 0

theorem three_vertex4 : ∀ a b c : Q4, b≠a → b≠c → a=b+1 ∨ c=b+2 ∨ center4 a c=b := by decide

def rule4 : RuleN 4 := fun i a c => if i=0 then c+1 else if i=1 then center4 a c else if i=2 then a+2 else 0

theorem wins_four : WinsN rule4 := by
  intro w hp
  have h01 : w 1≠w 0 := Ne.symm (hp 0)
  have h12 : w 1≠w 2 := hp 1
  rcases three_vertex4 (w 0) (w 1) (w 2) h01 h12 with h|h|h
  · exact ⟨0,h.symm⟩
  · exact ⟨2,h.symm⟩
  · exact ⟨1,h⟩

-- Exact maximum 4: a four-colour winner exists, and all q≥5 lose.
theorem exact_hat_number_of_lrat (m p u x : Array LRAT.IntAction)
    (hm : LRAT.check m (mkCNF maskCs)) (hp : LRAT.check p (mkCNF pairCs))
    (hu : LRAT.check u (mkCNF uniformCs)) (hx : LRAT.check x (mkCNF mixedCs)) :
    (∃ f : RuleN 4, WinsN f) ∧ (∀ q : Nat, 5 ≤ q → ¬ ∃ f : RuleN q, WinsN f) := by
  refine ⟨⟨rule4,wins_four⟩,?_⟩
  intro q hq ⟨f,hf⟩
  exact no_win_of_lrat m p u x hm hp hu hx ⟨restrict5 hq f,restrict_wins hq f hf⟩

#print axioms wins_four
#print axioms restrict_wins
#print axioms exact_hat_number_of_lrat
#print axioms LRAT.check_sound

-- All certificates are checked against the very definitions appearing in
-- exact_hat_number_of_lrat, with no external CNF parser or formula mapping.
def formulaFor (s : String) : Option (CNF Nat) :=
  if s="mask" then some (mkCNF maskCs) else if s="paircount" then some (mkCNF pairCs) else
  if s="uniform" then some (mkCNF uniformCs) else if s="mixed" then some (mkCNF mixedCs) else none
end C6Formal67

def main (args : List String) : IO UInt32 := do
  match args with
  | [mode,name,path] =>
    match C6Formal67.formulaFor name with
    | none => IO.eprintln "Unknown case"; return 2
    | some formula =>
      if mode="emit" then IO.FS.writeFile path formula.dimacs; return 0
      else if mode="check" then
        let data ← IO.FS.readBinFile path
        match Std.Tactic.BVDecide.LRAT.parseLRATProof data with
        | .error msg => IO.eprintln msg; return 1
        | .ok proof =>
          let ok := Std.Tactic.BVDecide.LRAT.check proof formula
          IO.println s!"case={name}; actions={proof.size}; LRAT.check={ok}"
          return if ok then 0 else 1
      else return 2
  | _ => IO.eprintln "usage: emit|check mask|paircount|uniform|mixed PATH"; return 2
