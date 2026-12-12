import Lean
namespace Response21
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- A normal-play turn; a and b are the current player's and opponent's occupied masks.
def legal (n : Nat) (M : Nat → Nat → Bool) (a b x : Nat) : Bool :=
  x < n && !(a.testBit x) && (List.range n).all (fun y => !(b.testBit y) || M x y)

def win (n : Nat) (M : Nat → Nat → Bool) : Nat → Nat → Nat → Bool
  | 0, _, _ => false
  | fuel+1, a,b => (List.range n).any (fun x => legal n M a b x && !(win n M fuel b (a ||| 2^x)))

def response (n : Nat) (M : Nat → Nat → Bool) (x y : Nat) : Bool :=
  x<n && y<n && M x y && !(win n M (n-2) (2^x) (2^y)) && !(win n M (n-2) (2^y) (2^x))

def cover (n : Nat) (M : Nat → Nat → Bool) : Bool :=
  !(win n M n 0 0) && (List.range n).all (fun x => (List.range n).any (response n M x))

-- Genuine fixed-response rule: permutation, legal first replies and symmetric cross terms.
def Policy {n : Nat} (M : Fin n → Fin n → Bool) (f : Fin n → Fin n) : Prop :=
  Function.Injective f ∧ (∀ x, M x (f x)=true) ∧ (∀ x y, M x (f y)=M y (f x))

def Opposition {n : Nat} (M : Fin n → Fin n → Bool) (f : Fin n → Fin n) : Prop :=
  (∀ x, f (f x)=x) ∧ (∀ x, M x (f x)=true) ∧ (∀ x y, M (f x) (f y)=M x y)

theorem opposition_policy {n : Nat} {M : Fin n → Fin n → Bool}
    (sym : ∀ x y, M x y=M y x) {f : Fin n → Fin n} (h : Opposition M f) : Policy M f := by
  obtain ⟨inv,diag,aut⟩ := h
  refine ⟨?_, diag, ?_⟩
  · intro x y he
    rw [← inv x, ← inv y, he]
  · intro x y
    calc M x (f y) = M (f (f x)) (f y) := by rw [inv]
         _ = M (f x) y := aut _ _
         _ = M y (f x) := sym _ _

-- Necessary property for the prescribed response to survive every two-round play.
def TwoRound {n : Nat} (M : Fin n → Fin n → Bool) (f : Fin n → Fin n) : Prop :=
  (∀ x, M x (f x)=true) ∧
  (∀ x y, x≠y → M x (f y)=true → f x≠f y ∧ M y (f x)=true)

theorem twoRound_policy {n : Nat} {M : Fin n → Fin n → Bool} {f : Fin n → Fin n}
    (h : TwoRound M f) : Policy M f := by
  obtain ⟨diag,second⟩ := h
  refine ⟨?_,diag,?_⟩
  · intro x y he
    by_cases hn : x=y
    · exact hn
    · have hx : M x (f y)=true := by rw [← he]; exact diag x
      exact False.elim ((second x y hn hx).1 he)
  · intro x y
    by_cases hxy : x=y
    · subst y; rfl
    · cases h1 : M x (f y) <;> cases h2 : M y (f x) <;> try rfl
      · have hb := (second y x (Ne.symm hxy) h2).2
        simp [h1] at hb
      · have hb := (second x y hxy h1).2
        simp [h2] at hb

-- Exact legality implication in arbitrary histories. Same-player edges do not matter.
theorem legal_reply {n : Nat} {M : Fin n → Fin n → Bool} {f : Fin n → Fin n}
    (sym : ∀ x y, M x y=M y x) (h : Policy M f)
    (X : List (Fin n)) (x : Fin n) (fresh : x ∉ X)
    (legalAgainst : ∀ y ∈ X, M x (f y)=true) :
    f x ∉ X.map f ∧ M (f x) x=true ∧ ∀ y ∈ X, M (f x) y=true := by
  obtain ⟨inj,diag,cross⟩ := h
  refine ⟨?_, ?_, ?_⟩
  · intro hm
    obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
    have hyx := inj he
    exact fresh (hyx ▸ hy)
  · rw [sym]; exact diag x
  · intro y hy
    rw [sym, ← cross x y]; exact legalAgainst y hy

-- Explicit graph with 8 vertices from independent complete graph enumeration.
def edges8 : List (Nat × Nat) := [(0,4),(0,5),(0,6),(1,4),(1,5),(2,6),(2,7),(3,6),(3,7),(4,7)]
def complement (es : List (Nat × Nat)) (x y : Nat) : Bool :=
  x != y && !(es.contains (x,y) || es.contains (y,x))
def M8 := complement edges8
def F8 (x y : Fin 8) := M8 x.val y.val

def expectedPairs8 : List (Nat × Nat) := [(0,7),(1,2),(1,3),(2,3),(2,5),(3,5),(4,6)]
def expectedResponse8 (x y : Nat) : Bool := expectedPairs8.contains (x,y) || expectedPairs8.contains (y,x)

theorem table8 : (List.range 8).all (fun x => (List.range 8).all (fun y => response 8 M8 x y == expectedResponse8 x y)) = true := by decide

theorem cover8 : cover 8 M8=true := by decide

-- An independent obstruction not requiring the response-pair computation:
-- every two-round policy on the graph is impossible by finite elimination.
def policyCheck (n : Nat) (M : Nat → Nat → Bool) (f : List Nat) : Bool :=
  f.length==n && f.Nodup && (List.range n).all (fun x => f[x]!<n && M x f[x]! && (List.range n).all (fun y => M x f[y]! == M y f[x]!))

def search (n : Nat) (M : Nat → Nat → Bool) : Nat → List Nat → Bool
  | 0, p => policyCheck n M p
  | k+1,p => (List.range n).any (fun y => !(p.contains y) && M p.length y && (List.range p.length).all (fun x => M p.length p[x]! == M x y) && search n M k (p++[y]))

theorem noPolicySearch8 : search 8 M8 8 []=false := by decide

-- The exact legal two-sided response-pair table plus policy pair necessity
-- gives a short, universally quantified impossibility certificate.
def PairPolicy8 (f : Fin 8 → Fin 8) : Prop := Policy F8 f ∧ ∀ x, expectedResponse8 x.val (f x).val=true

theorem forced0 (y : Fin 8) (h : expectedResponse8 0 y.val=true) : y=7 := by
  have hAll : ∀ y : Fin 8, expectedResponse8 0 y.val=true → y=7 := by decide
  exact hAll y h

theorem forced2 (y : Fin 8) (h1 : expectedResponse8 2 y.val=true) (h2 : M8 0 y.val=M8 2 7) : y=5 := by
  have hAll : ∀ y : Fin 8, expectedResponse8 2 y.val=true → M8 0 y.val=M8 2 7 → y=5 := by decide
  exact hAll y h1 h2

theorem forced3 (y : Fin 8) (h1 : expectedResponse8 3 y.val=true) (h2 : M8 0 y.val=M8 3 7) : y=5 := by
  have hAll : ∀ y : Fin 8, expectedResponse8 3 y.val=true → M8 0 y.val=M8 3 7 → y=5 := by decide
  exact hAll y h1 h2

theorem noPairPolicy8 : ¬ ∃ f : Fin 8 → Fin 8, PairPolicy8 f := by
  intro ⟨f,⟨inj,diag,cross⟩,pairs⟩
  have hf0 : f 0=7 := forced0 (f 0) (pairs 0)
  have h2 := cross 0 2
  have h3 := cross 0 3
  rw [hf0] at h2 h3
  have hf2 : f 2=5 := forced2 (f 2) (pairs 2) h2
  have hf3 : f 3=5 := forced3 (f 3) (pairs 3) h3
  have he : (2 : Fin 8)=3 := inj (hf2.trans hf3.symm)
  contradiction

-- A genuine policy preserves complement degrees, even if not itself an automorphism.
theorem finRange_perm_of_inj {n : Nat} {f : Fin n → Fin n} (inj : Function.Injective f) :
    ((List.finRange n).map f).Perm (List.finRange n) := by
  have nd : ((List.finRange n).map f).Nodup := by
    apply List.pairwise_map.mpr
    exact (List.nodup_finRange n).imp (fun h he => h (inj he))
  apply (List.perm_ext_iff_of_nodup nd (List.nodup_finRange n)).2
  intro x
  refine ⟨fun _ => List.mem_finRange x, fun _ => ?_⟩
  by_cases hm : x ∈ (List.finRange n).map f
  · exact hm
  · have hnd : (x::(List.finRange n).map f).Nodup := List.nodup_cons.mpr ⟨hm,nd⟩
    have hlen := hnd.length_le_of_subset (l₂:=List.finRange n) (fun {y} _ => List.mem_finRange y)
    simp at hlen
    omega

def degree {n : Nat} (M : Fin n → Fin n → Bool) (x : Fin n) : Nat := (List.finRange n).countP (M x)

theorem degree_policy {n : Nat} {M : Fin n → Fin n → Bool} {f : Fin n → Fin n}
    (sym : ∀ x y, M x y=M y x) (h : Policy M f) (x : Fin n) : degree M x=degree M (f x) := by
  have perm := finRange_perm_of_inj h.1
  unfold degree
  calc
    (List.finRange n).countP (M x) = ((List.finRange n).map f).countP (M x) := (perm.countP_eq (M x)).symm
    _ = (List.finRange n).countP (M x ∘ f) := List.countP_map
    _ = (List.finRange n).countP (M (f x)) := by
      apply List.countP_congr
      intro y _
      change (M x (f y)=true) ↔ (M (f x) y=true)
      rw [h.2.2 x y,sym y (f x)]

theorem literal_no_policy8 : ¬ ∃ f : Fin 8 → Fin 8, Policy F8 f := by
  intro ⟨f,h⟩
  have sy : ∀ x y : Fin 8, F8 x y=F8 y x := by decide
  have h0 := degree_policy sy h 0
  have h2 := degree_policy sy h 2
  have h3 := degree_policy sy h 3
  have lem0 : ∀ y : Fin 8, F8 0 y=true → degree F8 0=degree F8 y → y=7 := by decide
  have hf0 := lem0 (f 0) (h.2.1 0) h0
  have hc2 := h.2.2 0 2
  have hc3 := h.2.2 0 3
  rw [hf0] at hc2 hc3
  have lem2 : ∀ y : Fin 8, F8 2 y=true → degree F8 2=degree F8 y → F8 0 y=F8 2 7 → y=5 := by decide
  have lem3 : ∀ y : Fin 8, F8 3 y=true → degree F8 3=degree F8 y → F8 0 y=F8 3 7 → y=5 := by decide
  have hf2 := lem2 (f 2) (h.2.1 2) h2 hc2
  have hf3 := lem3 (f 3) (h.2.1 3) h3 hc3
  have he : (2 : Fin 8)=3 := h.1 (hf2.trans hf3.symm)
  contradiction

theorem literal_no_opposition8 : ¬ ∃ f : Fin 8 → Fin 8, Opposition F8 f := by
  intro ⟨f,h⟩
  have sy : ∀ x y : Fin 8, F8 x y=F8 y x := by decide
  exact literal_no_policy8 ⟨f,opposition_policy sy h⟩

-- Additional independent source-level finite checks for A16's Wagner and ten-vertex graphs.
def wagner (x y : Nat) : Bool := x != y && (x+1)%8 != y && (y+1)%8 != x && (x+4)%8 != y
def fw (x : Fin 8) : Fin 8 := ⟨if x.val%2=0 then (x.val+2)%8 else (x.val+6)%8,by split <;> omega⟩
def MW (x y : Fin 8) := wagner x.val y.val

theorem wagner_policy : Policy MW fw := by unfold Policy Function.Injective; decide

theorem wagner_cover : cover 8 wagner=true := by decide

def M10 (x y : Nat) : Bool := x != y && ((decide (x<5)) != (decide (y<5)) || ([(0,1),(1,0),(5,6),(6,5),(7,8),(8,7)] : List (Nat×Nat)).contains (x,y))
def F10 (x y : Fin 10) := M10 x.val y.val

theorem cover10 : cover 10 M10=true := by decide

theorem noPolicy10 : ¬ ∃ f : Fin 10 → Fin 10, Policy F10 f := by
  intro ⟨f,h⟩
  have sy : ∀ x y : Fin 10, F10 x y=F10 y x := by decide
  have hd2 := degree_policy sy h 2
  have hd3 := degree_policy sy h 3
  have lem2 : ∀ y : Fin 10, F10 2 y=true → degree F10 2=degree F10 y → y=9 := by decide
  have lem3 : ∀ y : Fin 10, F10 3 y=true → degree F10 3=degree F10 y → y=9 := by decide
  have hf2 := lem2 (f 2) (h.2.1 2) hd2
  have hf3 := lem3 (f 3) (h.2.1 3) hd3
  have he : (2 : Fin 10)=3 := h.1 (hf2.trans hf3.symm)
  contradiction

-- Every odd power of a policy is again a policy, universally.
def iter {α : Type} (f : α → α) : Nat → α → α
  | 0,x => x
  | k+1,x => f (iter f k x)

theorem iter_inj {α : Type} {f : α → α} (inj : Function.Injective f) (k : Nat) : Function.Injective (iter f k) := by
  induction k with
  | zero => intro x y he; exact he
  | succ k ih => intro x y he; exact ih (inj he)

theorem iter_comm {α : Type} (f : α → α) (k : Nat) (z : α) : iter f k (f z)=f (iter f k z) := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [iter, ih]

theorem move_iter {n : Nat} {M : Fin n → Fin n → Bool} {f : Fin n → Fin n}
    (sym : ∀ x y, M x y=M y x) (h : Policy M f) (k : Nat) (x y : Fin n) :
    M (iter f k x) y = M x (iter f k y) := by
  induction k generalizing y with
  | zero => rfl
  | succ k ih =>
    change M (f (iter f k x)) y = M x (f (iter f k y))
    have shift (a b : Fin n) : M (f a) b=M a (f b) := (sym _ _).trans (h.2.2 _ _).symm
    -- Move one application and commute iterates with f.
    rw [shift,ih,iter_comm]

theorem iter_add {α : Type} (f : α → α) (a b : Nat) (x : α) :
    iter f (a+b) x=iter f a (iter f b x) := by
  induction a with
  | zero => simp [iter]
  | succ a ih => rw [show a+1+b=a+b+1 by omega]; simp only [iter,ih]

theorem odd_power_policy {n : Nat} {M : Fin n → Fin n → Bool} {f : Fin n → Fin n}
    (sym : ∀ x y, M x y=M y x) (h : Policy M f) (k : Nat) : Policy M (iter f (k+k+1)) := by
  refine ⟨iter_inj h.1 _,?_,?_⟩
  · intro x
    have hx := move_iter sym h k x (iter f (k+1) x)
    rw [← iter_add] at hx
    rw [show k+(k+1)=k+k+1 by omega] at hx
    rw [← hx]
    exact h.2.1 (iter f k x)
  · intro x y
    rw [← move_iter sym h (k+k+1) x y,sym]

-- Local block algebra used in the subcubic classification.
def refl4 (c x : Fin 4) : Fin 4 := ⟨(c.val+4-x.val)%4,by omega⟩
def odd4 (x : Fin 4) : Prop := x.val%2=1

theorem refl4_involution : ∀ c x : Fin 4, refl4 c (refl4 c x)=x := by decide

theorem refl4_flips_parity : ∀ c x : Fin 4, odd4 c → (refl4 c x).val%2 ≠ x.val%2 := by unfold odd4; decide

theorem refl4_matching : ∀ c d a x y : Fin 4,
    (c.val+d.val)%4=(2*a.val)%4 →
    (((refl4 c x).val+(refl4 d y).val)%4=a.val ↔ (x.val+y.val)%4=a.val) := by decide

theorem refl4_constraint : ∀ b e a : Fin 2,
    ((1+2*b.val)+(1+2*e.val))%4=(2*a.val)%4 ↔ (1+b.val+e.val)%2=a.val := by decide

theorem odd_monodromy : ∀ a x : Fin 4, odd4 a →
    (x.val+2*a.val)%4=(x.val+2)%4 ∧
    (x.val+a.val)%4≠x.val ∧ (x.val+2*a.val)%4≠x.val ∧ (x.val+3*a.val)%4≠x.val ∧ (x.val+4*a.val)%4=x.val := by unfold odd4; decide

theorem original_counterexample8 : cover 8 M8=true ∧
    (¬ ∃ f : Fin 8 → Fin 8, Policy F8 f) ∧ (¬ ∃ f : Fin 8 → Fin 8, Opposition F8 f) :=
  ⟨cover8,literal_no_policy8,literal_no_opposition8⟩

#print axioms odd_power_policy
#print axioms refl4_involution
#print axioms refl4_flips_parity
#print axioms refl4_matching
#print axioms refl4_constraint
#print axioms odd_monodromy
#print axioms original_counterexample8
#print axioms degree_policy
#print axioms literal_no_policy8
#print axioms literal_no_opposition8
#print axioms wagner_policy
#print axioms wagner_cover
#print axioms cover10
#print axioms noPolicy10
#print axioms opposition_policy
#print axioms twoRound_policy
#print axioms legal_reply
#print axioms table8
#print axioms cover8
#print axioms noPolicySearch8
#print axioms noPairPolicy8
end Response21
