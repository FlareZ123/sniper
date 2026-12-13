import Std

namespace VariablePairing91
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000
set_option maxRecDepth 100000
abbrev C15 := Fin 15
abbrev C12 := Fin 12
abbrev H3 := Fin 3 → C15

-- A block consists of two disjoint three-pair components and one fixed triple.
def baseA : List Nat := [0,3,13,5,4,12,11,6,8,7,2,14,10,9,1]
def baseB : List Nat := [10,9,5,8,13,6,4,7,3,2,0,12,1,11,14]
def blocks : List (List Nat) := [baseA,baseB].flatMap fun b => (List.range 15).map fun t => b.map (fun x => (x+t)%15)

def pairTriples (b : List Nat) (i : Nat) : List (List Nat) :=
  (List.range 2).flatMap fun x => (List.range 2).flatMap fun y => (List.range 2).map fun z =>
  [b[i+x]!,b[i+2+y]!,b[i+4+z]!]
def componentTriples (b : List Nat) : List (List Nat) := pairTriples b 0 ++ pairTriples b 6 ++ [b.drop 12]
-- A three-set is represented by its 15-bit membership mask.
def mask (a : List Nat) : Nat := a.foldl (fun m x => m ||| (1 <<< x)) 0
def tripleID (a b c : Nat) : Nat :=
  let x := min a (min b c)
  let z := max a (max b c)
  let y := a+b+c-x-z
  z*(z-1)*(z-2)/6 + y*(y-1)/2 + x

def idOf (t : List Nat) : Nat := tripleID t[0]! t[1]! t[2]!
def coverageMask : Nat := blocks.foldl (fun m b => (componentTriples b).foldl (fun n t => n ||| (1 <<< idOf t)) m) 0

theorem block_count : blocks.length = 30 := by decide
theorem block_perms : blocks.all (fun b => b.length == 15 && mask b == 32767) = true := by decide
theorem coverage : coverageMask = 2^455-1 := by decide

-- The actual path template, independently replayed from the Agent 19 proof.
abbrev Rel := List Nat
def L0 : Rel := [3814,3548,3001,1907,3694,3533,2971,1847,1774,3293,2491,887]
def L1 : Rel := [3854,3853,251,247,4064,4048,191,127,3824,3568,2831,1807]
def L2 : Rel := [3852,3852,243,243,4032,4032,63,63,3312,3312,783,783]
def R0 : Rel := [3546,3813,1913,2998,3757,3422,2967,1899,2797,1502,2487,1659]
def R1 : Rel := [3854,253,251,3847,239,4048,4016,127,3599,3568,3056,1807]
def R2 : Rel := [3846,249,249,3846,111,3984,3984,111,1551,2544,2544,1551]
def mem (R : Rel) (c a : C12) : Bool := (R[c.val]!).testBit a.val
def ep (R : Rel) (c : C12) : List C12 := (List.finRange 12).filter (fun a => decide (a≠c) && !mem R c a)
def tr (X Y : Rel) (a c : C12) : List C12 := (List.finRange 12).filter (fun b => decide (b≠c) && mem X b a && !mem Y c b)
def mid (b d : C12) : List C12 := (List.finRange 12).filter (fun c => mem L2 c b && mem R2 c d)

def template (i : Fin 7) (a b : C12) : List C12 :=
  match i.val with
  | 0 => ep L0 b
  | 1 => tr L0 L1 a b
  | 2 => tr L1 L2 a b
  | 3 => mid a b
  | 4 => tr R1 R2 b a
  | 5 => tr R0 R1 b a
  | _ => ep R0 a

theorem template_cap : ∀ i a b, (template i a b).length ≤ 3 := by decide

theorem ep_miss (X : Rel) (a c : C12) (h : a≠c) (hm : a∉ep X c) : mem X c a=true := by
  by_cases hb : mem X c a=true
  · exact hb
  · exfalso; apply hm; simp [ep,h,hb]
theorem tr_miss (X Y : Rel) (a b c : C12) (h : b≠c) (hp : mem X b a=true) (hm : b∉tr X Y a c) : mem Y c b=true := by
  by_cases hb : mem Y c b=true
  · exact hb
  · exfalso; apply hm; simp [tr,h,hp,hb]

theorem path7_wins (a b c d e f g : C12) (hab : a≠b) (hbc : b≠c) (hcd : c≠d)
    (hde : d≠e) (hef : e≠f) (hfg : f≠g) :
    a∈ep L0 b ∨ b∈tr L0 L1 a c ∨ c∈tr L1 L2 b d ∨ d∈mid c e ∨
    e∈tr R1 R2 f d ∨ f∈tr R0 R1 g e ∨ g∈ep R0 f := by
  apply Classical.byContradiction
  intro hn
  have h1 : a∉ep L0 b := fun h => hn (Or.inl h)
  have h2 : b∉tr L0 L1 a c := fun h => hn (Or.inr (Or.inl h))
  have h3 : c∉tr L1 L2 b d := fun h => hn (Or.inr (Or.inr (Or.inl h)))
  have h4 : d∉mid c e := fun h => hn (Or.inr (Or.inr (Or.inr (Or.inl h))))
  have h5 : e∉tr R1 R2 f d := fun h => hn (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))
  have h6 : f∉tr R0 R1 g e := fun h => hn (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))
  have h7 : g∉ep R0 f := fun h => hn (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))))
  have hl0 := ep_miss L0 a b hab h1
  have hl1 := tr_miss L0 L1 a b c hbc hl0 h2
  have hl2 := tr_miss L1 L2 b c d hcd hl1 h3
  have hr0 := ep_miss R0 g f hfg.symm h7
  have hr1 := tr_miss R0 R1 g f e hef.symm hr0 h6
  have hr2 := tr_miss R1 R2 f e d hde.symm hr1 h5
  apply h4
  simp [mid,hl2,hr2]


-- Each missing transversal selects one hub in each of the three pairs.
def pairHub (u : Fin 8) (j : Fin 3) : C15 := Fin.ofNat 15 (2*j.val + (u.val / 2^j.val)%2)
def fixedHub (j : Fin 3) : C15 := Fin.ofNat 15 (12+j.val)
def allowed (H : H3) (x : C15) : Prop := ∀ j, x ≠ H j
instance (H : H3) (x : C15) : Decidable (allowed H x) := inferInstanceAs (Decidable (∀ j, x ≠ H j))

def encodePair (x : C15) : C12 := Fin.ofNat 12 (if x.val < 6 then x.val/2 else x.val-3)
def encodeFixed (x : C15) : C12 := Fin.ofNat 12 x.val
def decodePair (h : C15) (x : C12) : C15 :=
  Fin.ofNat 15 (if x.val<3 then if h.val%2=0 then h.val+1 else h.val-1 else x.val+3)
def decodeFixed (x : C12) : C15 := Fin.ofNat 15 x.val

def assignPair (xs : List C12) (j : Fin 3) : Option C12 :=
  if xs.contains (Fin.ofNat 12 j.val) then some (Fin.ofNat 12 j.val) else
  let k := ((List.range j.val).filter fun z => !(xs.contains (Fin.ofNat 12 z))).length
  (xs.filter fun x => x.val≥3)[k]?
def assignFixed (xs : List C12) (j : Fin 3) : Option C12 := xs[j.val]?

def pairGuess (i : Fin 7) (h a b : C15) : Option C15 :=
  (assignPair (template i (encodePair a) (encodePair b)) (Fin.ofNat 3 (h.val/2))).map (decodePair h)
def fixedGuess (i : Fin 7) (h a b : C15) : Option C15 :=
  (assignFixed (template i (encodeFixed a) (encodeFixed b)) (Fin.ofNat 3 (h.val-12))).map decodeFixed

theorem pair_slot : ∀ u j, Fin.ofNat 3 ((pairHub u j).val/2) = j := by decide
theorem fixed_slot : ∀ j, Fin.ofNat 3 ((fixedHub j).val-12) = j := by decide
theorem pair_decode : ∀ (u : Fin 8) (x : C15) (j : Fin 3), allowed (pairHub u) x →
  ((encodePair x).val<3 → j.val=(encodePair x).val) → decodePair (pairHub u j) (encodePair x)=x := by decide
theorem fixed_decode : ∀ x : C15, allowed fixedHub x → decodeFixed (encodeFixed x)=x := by decide
theorem pair_inj : ∀ (u : Fin 8) (x y : C15), allowed (pairHub u) x → allowed (pairHub u) y →
  encodePair x=encodePair y → x=y := by decide
theorem fixed_inj : ∀ x y : C15, allowed fixedHub x → allowed fixedHub y → encodeFixed x=encodeFixed y → x=y := by decide

-- Only 1008 actual template lists need checking; the list assignment is independent of u.
theorem pair_alloc : ∀ i a b x, x∈template i a b →
  ∃ j : Fin 3, assignPair (template i a b) j=some x ∧ (x.val<3 → j.val=x.val) := by decide
theorem fixed_alloc : ∀ i a b x, x∈template i a b → ∃ j : Fin 3, assignFixed (template i a b) j=some x := by decide

theorem pair_lift (u : Fin 8) (i : Fin 7) (a b x : C15) (hx : allowed (pairHub u) x)
    (ht : encodePair x ∈ template i (encodePair a) (encodePair b)) :
    ∃ j : Fin 3, pairGuess i (pairHub u j) a b = some x := by
  obtain ⟨j,hj,hcode⟩ := pair_alloc i (encodePair a) (encodePair b) (encodePair x) ht
  refine ⟨j,?_⟩
  simp [pairGuess, pair_slot, hj, pair_decode u x j hx hcode]
theorem fixed_lift (i : Fin 7) (a b x : C15) (hx : allowed fixedHub x)
    (ht : encodeFixed x ∈ template i (encodeFixed a) (encodeFixed b)) :
    ∃ j : Fin 3, fixedGuess i (fixedHub j) a b = some x := by
  obtain ⟨j,hj⟩ := fixed_alloc i (encodeFixed a) (encodeFixed b) (encodeFixed x) ht
  refine ⟨j,?_⟩
  simp [fixedGuess, fixed_slot, hj, fixed_decode x hx]

def left (i : Fin 7) : Fin 7 := Fin.ofNat 7 (i.val-1)
def right (i : Fin 7) : Fin 7 := Fin.ofNat 7 (min (i.val+1) 6)
def proper7 {C : Type} (w : Fin 7 → C) : Prop :=
  w 0≠w 1 ∧ w 1≠w 2 ∧ w 2≠w 3 ∧ w 3≠w 4 ∧ w 4≠w 5 ∧ w 5≠w 6

theorem template_win (w : Fin 7 → C12) (hp : proper7 w) :
    ∃ i : Fin 7, w i ∈ template i (w (left i)) (w (right i)) := by
  rcases hp with ⟨h0,h1,h2,h3,h4,h5⟩
  rcases path7_wins (w 0) (w 1) (w 2) (w 3) (w 4) (w 5) (w 6) h0 h1 h2 h3 h4 h5 with h|h|h|h|h|h|h
  · exact ⟨0,h⟩
  · exact ⟨1,h⟩
  · exact ⟨2,h⟩
  · exact ⟨3,h⟩
  · exact ⟨4,h⟩
  · exact ⟨5,h⟩
  · exact ⟨6,h⟩

theorem map_proper {C D : Type} (f : C → D) (w : Fin 7 → C) (hp : proper7 w)
    (hinj : ∀ i j, f (w i)=f (w j) → w i=w j) : proper7 (f ∘ w) := by
  rcases hp with ⟨h0,h1,h2,h3,h4,h5⟩
  exact ⟨fun h=>h0 (hinj 0 1 h), fun h=>h1 (hinj 1 2 h), fun h=>h2 (hinj 2 3 h),
    fun h=>h3 (hinj 3 4 h), fun h=>h4 (hinj 4 5 h), fun h=>h5 (hinj 5 6 h)⟩

theorem pair_path_win (u : Fin 8) (w : Fin 7 → C15) (hp : proper7 w)
    (hh : ∀ i, allowed (pairHub u) (w i)) :
    ∃ i : Fin 7, ∃ j : Fin 3, pairGuess i (pairHub u j) (w (left i)) (w (right i)) = some (w i) := by
  have p := map_proper encodePair w hp (fun i j he => pair_inj u (w i) (w j) (hh i) (hh j) he)
  obtain ⟨i,hi⟩ := template_win (encodePair ∘ w) p
  obtain ⟨j,hj⟩ := pair_lift u i (w (left i)) (w (right i)) (w i) (hh i) hi
  exact ⟨i,j,hj⟩
theorem fixed_path_win (w : Fin 7 → C15) (hp : proper7 w)
    (hh : ∀ i, allowed fixedHub (w i)) :
    ∃ i : Fin 7, ∃ j : Fin 3, fixedGuess i (fixedHub j) (w (left i)) (w (right i)) = some (w i) := by
  have p := map_proper encodeFixed w hp (fun i j he => fixed_inj (w i) (w j) (hh i) (hh j) he)
  obtain ⟨i,hi⟩ := template_win (encodeFixed ∘ w) p
  obtain ⟨j,hj⟩ := fixed_lift i (w (left i)) (w (right i)) (w i) (hh i) hi
  exact ⟨i,j,hj⟩

#print axioms coverage
#print axioms template_cap
#print axioms path7_wins
#print axioms pair_alloc
#print axioms pair_path_win
#print axioms fixed_path_win
end VariablePairing91
