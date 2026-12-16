import Std

/- Independent finite relational classification.  Labels 0..3 are nonzero;
   label 4 is additive zero.  Cases are C4/e=0,C4/e=2,V4/e=0,V4/e=1. -/
namespace HyperfiveStructural57
abbrev G := Fin 4
abbrev H := Fin 5
abbrev K := Fin 4
abbrev Rel := H → H → H → Bool

def nz (a : G) : H := ⟨a.val, by omega⟩
def e (k : K) : G := if k = 1 then 2 else if k = 3 then 1 else 0
def add (k : K) (a b : G) : G := ⟨(if k.val < 2 then a.val + b.val else a.val ^^^ b.val) % 4, by omega⟩
def sub (k : K) (a b : G) : G := ⟨(if k.val < 2 then a.val + 4 - b.val else a.val ^^^ b.val) % 4, by omega⟩
def mul (k : K) (a b : H) : H :=
  if a = 4 ∨ b = 4 then 4 else ⟨(if k.val < 2 then a.val + b.val else a.val ^^^ b.val) % 4, by omega⟩
def neg (k : K) (a : H) : H := mul k (nz (e k)) a

theorem mul_nz : ∀ (k : K) (a b : G), mul k (nz a) (nz b) = nz (add k a b) := by decide
theorem neg_inv : ∀ (k : K) (a : H), neg k (neg k a) = a := by decide
theorem neg_mul : ∀ (k : K) (g a : H), neg k (mul k g a) = mul k g (neg k a) := by decide
theorem nz_ne_zero : ∀ a : G, nz a ≠ 4 := by decide

structure Axioms (k : K) (A : Rel) : Prop where
  nonempty : ∀ a b, ∃ c, A a b c = true
  identityL : ∀ b c, A 4 b c = (b == c)
  identityR : ∀ a c, A a 4 c = (a == c)
  inverse : ∀ a b, A a b 4 = (b == neg k a)
  comm : ∀ a b c, A a b c = A b a c
  rev : ∀ a b c, A a b c = A (neg k c) b (neg k a)
  dist : ∀ g a b c, g ≠ 4 → A (mul k g a) (mul k g b) (mul k g c) = A a b c
  assoc : ∀ a b c z, (∃ d, A a b d = true ∧ A d c z = true) ↔ (∃ d, A b c d = true ∧ A a d z = true)

def T (k : K) (A : Rel) (a b c : G) : Bool := A (nz a) (nz b) (neg k (nz c))
def orb (k : K) (a b c : G) : H :=
  if a = b then nz (sub k c a) else if a = c then nz (sub k b a) else if b = c then nz (sub k a b) else 4

def rep (o : H) : G × G × G := if o = 4 then (0,1,2) else (0,0,⟨o.val % 4, by omega⟩)

def samePerm (a b c x y z : G) : Prop :=
  (a=x ∧ b=y ∧ c=z) ∨ (a=x ∧ b=z ∧ c=y) ∨
  (a=y ∧ b=x ∧ c=z) ∨ (a=y ∧ b=z ∧ c=x) ∨
  (a=z ∧ b=x ∧ c=y) ∨ (a=z ∧ b=y ∧ c=x)

instance (a b c x y z : G) : Decidable (samePerm a b c x y z) := by unfold samePerm; infer_instance

theorem orbit_reach : ∀ (k : K) (a b c : G), ∃ g : G,
    samePerm a b c (add k g (rep (orb k a b c)).1)
      (add k g (rep (orb k a b c)).2.1) (add k g (rep (orb k a b c)).2.2) := by decide

theorem T_swap12 {k A} (h : Axioms k A) (a b c : G) : T k A a b c = T k A b a c := h.comm _ _ _
theorem T_swap13 {k A} (h : Axioms k A) (a b c : G) : T k A a b c = T k A c b a := by
  unfold T
  rw [h.rev (nz a) (nz b) (neg k (nz c)), neg_inv]

theorem T_swap23 {k A} (h : Axioms k A) (a b c : G) : T k A a b c = T k A a c b := by
  calc
    T k A a b c = T k A b a c := T_swap12 h _ _ _
    _ = T k A c a b := T_swap13 h _ _ _
    _ = T k A a c b := T_swap12 h _ _ _

theorem T_perm {k A} (h : Axioms k A) (a b c x y z : G) (hp : samePerm a b c x y z) : T k A a b c = T k A x y z := by
  rcases hp with h1|h2|h3|h4|h5|h6
  · rcases h1 with ⟨rfl,rfl,rfl⟩; rfl
  · rcases h2 with ⟨rfl,rfl,rfl⟩; exact T_swap23 h _ _ _
  · rcases h3 with ⟨rfl,rfl,rfl⟩; exact T_swap12 h _ _ _
  · rcases h4 with ⟨rfl,rfl,rfl⟩; exact (T_swap13 h _ _ _).trans (T_swap23 h _ _ _)
  · rcases h5 with ⟨rfl,rfl,rfl⟩; exact (T_swap12 h _ _ _).trans (T_swap23 h _ _ _)
  · rcases h6 with ⟨rfl,rfl,rfl⟩; exact T_swap13 h _ _ _

theorem T_translate {k A} (h : Axioms k A) (g a b c : G) : T k A (add k g a) (add k g b) (add k g c) = T k A a b c := by
  unfold T
  rw [← mul_nz, ← mul_nz, ← mul_nz, neg_mul]
  exact h.dist _ _ _ _ (nz_ne_zero g)

theorem T_orbit {k A} (h : Axioms k A) (a b c : G) : T k A a b c = T k A (rep (orb k a b c)).1 (rep (orb k a b c)).2.1 (rep (orb k a b c)).2.2 := by
  obtain ⟨g,hg⟩ := orbit_reach k a b c
  rw [T_perm h _ _ _ _ _ _ hg, T_translate h]

/- Five bits encode every possible ternary relation. Use an arbitrary five-entry
   bit function rather than any assumption about a particular author table. -/
def encode (k : K) (W : H → Bool) : Rel := fun a b c =>
  if a = 4 then b == c else if b = 4 then a == c else if c = 4 then b == neg k a
  else W (orb k ⟨a.val%4, by omega⟩ ⟨b.val%4, by omega⟩ (add k (e k) ⟨c.val%4, by omega⟩))

theorem cast_mod_nz : ∀ a : H, a ≠ 4 → nz ⟨a.val%4, by omega⟩ = a := by decide
theorem fin4_mod : ∀ a : G, (⟨(nz a).val%4, by omega⟩ : G) = a := by decide

theorem represent {k A} (h : Axioms k A) : ∃ W : H → Bool, ∀ a b c, A a b c = encode k W a b c := by
  let W : H → Bool := fun o => T k A (rep o).1 (rep o).2.1 (rep o).2.2
  refine ⟨W, ?_⟩
  intro a b c
  by_cases ha : a = 4
  · subst a; simpa [encode] using h.identityL b c
  by_cases hb : b = 4
  · subst b; simpa [encode, ha] using h.identityR a c
  by_cases hc : c = 4
  · subst c; simpa [encode, ha, hb] using h.inverse a b
  simp only [encode, ha, hb, hc, ite_false]
  let a' : G := ⟨a.val%4, by omega⟩
  let b' : G := ⟨b.val%4, by omega⟩
  let c' : G := ⟨c.val%4, by omega⟩
  change A a b c = W (orb k a' b' (add k (e k) c'))
  have h1 : nz a' = a := cast_mod_nz a ha
  have h2 : nz b' = b := cast_mod_nz b hb
  have h3 : nz c' = c := cast_mod_nz c hc
  have h4 : neg k (nz (add k (e k) c')) = c := by
    rw [← mul_nz, ← neg, neg_inv, h3]
  calc
    A a b c = T k A a' b' (add k (e k) c') := by unfold T; rw [h1,h2,h4]
    _ = W (orb k a' b' (add k (e k) c')) := T_orbit h _ _ _


def bits (w : Fin 32) (o : H) : Bool := w.val.testBit o.val

theorem mask_exists : ∀ a b c d f : Bool, ∃ w : Fin 32,
  bits w 0 = a ∧ bits w 1 = b ∧ bits w 2 = c ∧ bits w 3 = d ∧ bits w 4 = f := by decide

theorem all_labels : ∀ x : H, x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 := by decide

theorem mask_surj (W : H → Bool) : ∃ w : Fin 32, ∀ o, bits w o = W o := by
  obtain ⟨w,h0,h1,h2,h3,h4⟩ := mask_exists (W 0) (W 1) (W 2) (W 3) (W 4)
  refine ⟨w,?_⟩
  intro o
  rcases all_labels o with h|h|h|h|h <;> subst o <;> assumption

def R (k : K) (w : Fin 32) : Rel := encode k (bits w)

theorem mask_represent {k A} (h : Axioms k A) : ∃ w : Fin 32, A = R k w := by
  obtain ⟨W,hW⟩ := represent h
  obtain ⟨w,hw⟩ := mask_surj W
  have hw' : bits w = W := funext hw
  refine ⟨w,?_⟩
  unfold R
  rw [hw']
  funext a b c
  exact hW a b c

/- Necessary normalized tests and full literal tests for soundness. -/
def Necessary (k : K) (w : Fin 32) : Prop :=
  (∀ a b : H, ∃ c : H, R k w a b c = true) ∧
  (∀ b c z : H, (∃ d : H, R k w 0 b d = true ∧ R k w d c z = true) ↔
                 (∃ d : H, R k w b c d = true ∧ R k w 0 d z = true))
instance (k : K) (w : Fin 32) : Decidable (Necessary k w) := by unfold Necessary; infer_instance

theorem necessary {k w} (h : Axioms k (R k w)) : Necessary k w := ⟨h.nonempty, h.assoc 0⟩

def Full (k : K) (w : Fin 32) : Prop :=
  (∀ a b : H, ∃ c : H, R k w a b c = true) ∧
  (∀ b c : H, R k w 4 b c = (b == c)) ∧
  (∀ a c : H, R k w a 4 c = (a == c)) ∧
  (∀ a b : H, R k w a b 4 = (b == neg k a)) ∧
  (∀ a b c : H, R k w a b c = R k w b a c) ∧
  (∀ a b c : H, R k w a b c = R k w (neg k c) b (neg k a)) ∧
  (∀ g a b c : H, g ≠ 4 → R k w (mul k g a) (mul k g b) (mul k g c) = R k w a b c) ∧
  (∀ a b c z : H, (∃ d : H, R k w a b d = true ∧ R k w d c z = true) ↔
                  (∃ d : H, R k w b c d = true ∧ R k w a d z = true))
instance (k : K) (w : Fin 32) : Decidable (Full k w) := by unfold Full; infer_instance

theorem full_axioms {k w} (h : Full k w) : Axioms k (R k w) := by
  rcases h with ⟨h1,h2,h3,h4,h5,h6,h7,h8⟩
  exact ⟨h1,h2,h3,h4,h5,h6,h7,h8⟩

def reps (k : K) : List (Fin 32) :=
  if k=0 then [14,15,17,22,23,30,31] else if k=1 then [8,20,21,25,27,28,29,30,31]
  else if k=2 then [14,15,17,30,31] else [18,19,26,29,30,31]

def pLists : List (List H) := [[0,1,2,3,4],[0,1,3,2,4],[0,2,1,3,4],[0,2,3,1,4],[0,3,1,2,4],[0,3,2,1,4]]
def perm (p : Fin 6) (a : H) : H := ((pLists[p.val]?).getD [])[a.val]?.getD 4

def Aut (k : K) (p : Fin 6) : Prop :=
  perm p 0 = 0 ∧ perm p 4 = 4 ∧ perm p (nz (e k)) = nz (e k) ∧
  (∀ a b : H, perm p a = perm p b → a=b) ∧
  (∀ b : H, ∃ a : H, perm p a = b) ∧
  (∀ a b : H, perm p (mul k a b) = mul k (perm p a) (perm p b))
instance (k : K) (p : Fin 6) : Decidable (Aut k p) := by unfold Aut; infer_instance

def Iso (k : K) (w v : Fin 32) (p : Fin 6) : Prop :=
  Aut k p ∧ ∀ a b c : H, R k w a b c = R k v (perm p a) (perm p b) (perm p c)
instance (k : K) (w v : Fin 32) (p : Fin 6) : Decidable (Iso k w v p) := by unfold Iso; infer_instance

def HasRep (k : K) (w : Fin 32) : Prop := ∃ v : Fin 32, v ∈ reps k ∧ ∃ p : Fin 6, Iso k w v p
instance (k : K) (w : Fin 32) : Decidable (HasRep k w) := by unfold HasRep; infer_instance

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem completeness0 : ∀ w : Fin 32, Necessary 0 w → HasRep 0 w := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem completeness1 : ∀ w : Fin 32, Necessary 1 w → HasRep 1 w := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem completeness2 : ∀ w : Fin 32, Necessary 2 w → HasRep 2 w := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem completeness3 : ∀ w : Fin 32, Necessary 3 w → HasRep 3 w := by decide

theorem all_cases : ∀ k : K, k=0 ∨ k=1 ∨ k=2 ∨ k=3 := by decide

theorem classified {k A} (h : Axioms k A) : ∃ v : Fin 32, v ∈ reps k ∧ ∃ p : Fin 6, Aut k p ∧
  ∀ a b c : H, A a b c = R k v (perm p a) (perm p b) (perm p c) := by
  obtain ⟨w,rfl⟩ := mask_represent h
  have hn := necessary h
  have hr : HasRep k w := by
    rcases all_cases k with hk|hk|hk|hk <;> subst k
    · exact completeness0 w hn
    · exact completeness1 w hn
    · exact completeness2 w hn
    · exact completeness3 w hn
  exact hr



/- Check equalities of symbolic table cells independently of the five bits. -/
inductive Cell where
  | fixed : Bool → Cell
  | variable : H → Cell
  deriving DecidableEq

def shape (k : K) (a b c : H) : Cell :=
  if a=4 then .fixed (b==c) else if b=4 then .fixed (a==c)
  else if c=4 then .fixed (b==neg k a)
  else .variable (orb k ⟨a.val%4, by omega⟩ ⟨b.val%4, by omega⟩ (add k (e k) ⟨c.val%4, by omega⟩))
def eval (W : H → Bool) : Cell → Bool
  | .fixed b => b
  | .variable i => W i

theorem encoded_shape (k : K) (W : H → Bool) (a b c : H) : encode k W a b c = eval W (shape k a b c) := by
  unfold encode shape
  split <;> try rfl
  split <;> try rfl
  split <;> rfl

theorem shape_comm : ∀ (k : K) (a b c : H), shape k a b c = shape k b a c := by decide
theorem shape_rev : ∀ (k : K) (a b c : H), shape k a b c = shape k (neg k c) b (neg k a) := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem shape_dist : ∀ (k : K) (g a b c : H), g≠4 → shape k (mul k g a) (mul k g b) (mul k g c) = shape k a b c := by decide

theorem inv_shape : ∀ (k : K) (a b : H), shape k a b 4 = Cell.fixed (b==neg k a) := by decide
theorem idR_shape : ∀ (k : K) (a c : H), shape k a 4 c = Cell.fixed (a==c) := by decide

theorem inv_exists : ∀ (k : K) (a : H), a≠4 → ∃ g : H, g≠4 ∧ mul k g a=0 := by decide
theorem trans_surj : ∀ (k : K) (g : H), g≠4 → ∀ d : H, ∃ d' : H, mul k g d'=d := by decide

theorem dist_R (k : K) (w : Fin 32) (g a b c : H) (hg : g≠4) :
  R k w (mul k g a) (mul k g b) (mul k g c) = R k w a b c := by
  unfold R
  rw [encoded_shape, encoded_shape, shape_dist k g a b c hg]

theorem assoc_full {k w} (hn : Necessary k w) (a b c z : H) :
  (∃ d, R k w a b d = true ∧ R k w d c z = true) ↔
  (∃ d, R k w b c d = true ∧ R k w a d z = true) := by
  by_cases ha : a=4
  · subst a
    constructor
    · rintro ⟨d,h1,h2⟩
      have hd : b=d := by simpa [R,encode] using h1
      subst d
      exact ⟨z,h2,by simp [R,encode]⟩
    · rintro ⟨d,h1,h2⟩
      have hd : d=z := by simpa [R,encode] using h2
      subst d
      exact ⟨b,by simp [R,encode],h1⟩
  obtain ⟨g,hg,hga⟩ := inv_exists k a ha
  have d := dist_R k w g
  have forward : (∃ x, R k w a b x = true ∧ R k w x c z = true) ↔
       (∃ y, R k w 0 (mul k g b) y = true ∧ R k w y (mul k g c) (mul k g z) = true) := by
    constructor
    · rintro ⟨x,h1,h2⟩
      refine ⟨mul k g x, ?_, ?_⟩
      · rw [← hga, d a b x hg]; exact h1
      · rw [d x c z hg]; exact h2
    · rintro ⟨y,h1,h2⟩
      obtain ⟨x,hx⟩ := trans_surj k g hg y
      refine ⟨x, ?_, ?_⟩
      · rw [← d a b x hg, hga, hx]; exact h1
      · rw [← d x c z hg, hx]; exact h2
  have backward : (∃ x, R k w b c x = true ∧ R k w a x z = true) ↔
       (∃ y, R k w (mul k g b) (mul k g c) y = true ∧ R k w 0 y (mul k g z) = true) := by
    constructor
    · rintro ⟨x,h1,h2⟩
      refine ⟨mul k g x, ?_, ?_⟩
      · rw [d b c x hg]; exact h1
      · rw [← hga, d a x z hg]; exact h2
    · rintro ⟨y,h1,h2⟩
      obtain ⟨x,hx⟩ := trans_surj k g hg y
      refine ⟨x, ?_, ?_⟩
      · rw [← d b c x hg, hx]; exact h1
      · rw [← d a x z hg, hga, hx]; exact h2
  exact forward.trans ((hn.2 _ _ _).trans backward.symm)

theorem sufficient {k w} (hn : Necessary k w) : Axioms k (R k w) := by
  refine ⟨hn.1, ?_, ?_, ?_, ?_, ?_, dist_R k w, assoc_full hn⟩
  · intro b c; simp [R, encode]
  · intro a c; unfold R; rw [encoded_shape, idR_shape]; rfl
  · intro a b; unfold R; rw [encoded_shape, inv_shape]; rfl
  · intro a b c; unfold R; rw [encoded_shape, encoded_shape, shape_comm]
  · intro a b c; unfold R; rw [encoded_shape, encoded_shape, shape_rev]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem sound0 : ∀ w : Fin 32, w ∈ reps 0 → Necessary 0 w := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem sound1 : ∀ w : Fin 32, w ∈ reps 1 → Necessary 1 w := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem sound2 : ∀ w : Fin 32, w ∈ reps 2 → Necessary 2 w := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem sound3 : ∀ w : Fin 32, w ∈ reps 3 → Necessary 3 w := by decide

theorem rep_sound {k w} (hw : w ∈ reps k) : Axioms k (R k w) := by
  apply sufficient
  rcases all_cases k with hk|hk|hk|hk <;> subst k
  · exact sound0 w hw
  · exact sound1 w hw
  · exact sound2 w hw
  · exact sound3 w hw


def RowIso (k : K) (w v : Fin 32) (p : Fin 6) : Prop :=
  (∀ b c : H, R k w 0 b c = R k v 0 (perm p b) (perm p c)) ∧ Aut k p
instance (k : K) (w v : Fin 32) (p : Fin 6) : Decidable (RowIso k w v p) := by unfold RowIso; infer_instance

def Distinct (k : K) : Prop := ∀ w v : Fin 32, w ∈ reps k → v ∈ reps k → w≠v → ∀ p : Fin 6, ¬ RowIso k w v p
instance (k : K) : Decidable (Distinct k) := by unfold Distinct; infer_instance
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem distinct0 : Distinct 0 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem distinct1 : Distinct 1 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem distinct2 : Distinct 2 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem distinct3 : Distinct 3 := by decide

theorem distinct_all (k : K) : Distinct k := by
  rcases all_cases k with hk|hk|hk|hk <;> subst k
  · exact distinct0
  · exact distinct1
  · exact distinct2
  · exact distinct3

theorem perm_tuple : ∀ a b c : H, a≠0 → a≠4 → b≠0 → b≠4 → c≠0 → c≠4 → a≠b → a≠c → b≠c →
  ∃ p : Fin 6, perm p 1=a ∧ perm p 2=b ∧ perm p 3=c := by decide

theorem perm_fixed : ∀ p : Fin 6, perm p 0=0 ∧ perm p 4=4 := by decide

theorem all_perms (f : H → H) (h0 : f 0=0) (h4 : f 4=4) (hi : ∀ a b, f a=f b → a=b) :
  ∃ p : Fin 6, ∀ a, f a=perm p a := by
  have hne : ∀ a b : H, a≠b → f a≠f b := fun a b hab he => hab (hi a b he)
  obtain ⟨p,h1,h2,h3⟩ := perm_tuple (f 1) (f 2) (f 3)
    (by rw [← h0]; exact hne _ _ (by decide)) (by rw [← h4]; exact hne _ _ (by decide))
    (by rw [← h0]; exact hne _ _ (by decide)) (by rw [← h4]; exact hne _ _ (by decide))
    (by rw [← h0]; exact hne _ _ (by decide)) (by rw [← h4]; exact hne _ _ (by decide))
    (hne _ _ (by decide)) (hne _ _ (by decide)) (hne _ _ (by decide))
  refine ⟨p,?_⟩
  intro a
  rcases all_labels a with h|h|h|h|h <;> subst a
  · exact h0.trans (perm_fixed p).1.symm
  · exact h1.symm
  · exact h2.symm
  · exact h3.symm
  · exact h4.trans (perm_fixed p).2.symm

def CrossAut (k l : K) (p : Fin 6) : Prop :=
  perm p (nz (e k)) = nz (e l) ∧
  ∀ a b : H, perm p (mul k a b) = mul l (perm p a) (perm p b)
instance (k l : K) (p : Fin 6) : Decidable (CrossAut k l p) := by unfold CrossAut; infer_instance

theorem cross_case : ∀ k l : K, ∀ p : Fin 6, CrossAut k l p → k=l := by decide

/- Any isomorphism of valid labeled hyperfields, not merely a supplied
   permutation, must preserve the case and the representative. -/
theorem no_duplicate (k l : K) (w v : Fin 32) (hw : w∈reps k) (hv : v∈reps l)
    (f : H → H) (h0 : f 0=0) (h4 : f 4=4)
    (hi : ∀ a b, f a=f b → a=b) (hs : ∀ b, ∃ a, f a=b)
    (hm : ∀ a b, f (mul k a b)=mul l (f a) (f b))
    (ha : ∀ a b c, R k w a b c=R l v (f a) (f b) (f c)) : k=l ∧ w=v := by
  obtain ⟨p,hp⟩ := all_perms f h0 h4 hi
  have fe : f (nz (e k)) = nz (e l) := by
    have he := (rep_sound hw).inverse 0 (nz (e k))
    have he0 : R k w 0 (nz (e k)) 4 = true := by
      rw [he]
      have hn : ∀ k : K, neg k 0=nz (e k) := by decide
      rw [hn]; simp
    rw [ha, h0, h4] at he0
    rw [(rep_sound hv).inverse] at he0
    have hn : ∀ k : K, neg k 0=nz (e k) := by decide
    rw [hn] at he0
    exact of_decide_eq_true he0
  have hc : CrossAut k l p := by
    refine ⟨?_,?_⟩
    · rw [← hp, fe]
    · intro a b; rw [← hp, ← hp, ← hp, hm]
  have hkl := cross_case k l p hc
  subst l
  refine ⟨rfl,?_⟩
  by_cases hn : w=v
  · exact hn
  exfalso
  have aut : Aut k p := by
    refine ⟨(perm_fixed p).1,(perm_fixed p).2,hc.1,?_,?_,hc.2⟩
    · intro a b hab; apply hi; simpa only [hp] using hab
    · intro b; obtain ⟨a,ha⟩ := hs b; exact ⟨a,(hp a).symm.trans ha⟩
  have hrow : RowIso k w v p := by
    refine ⟨?_,aut⟩
    intro b c; rw [ha,h0,hp b,hp c]
  exact distinct_all k w v hw hv hn p hrow

/- Literal row masks, for comparison with the human manuscript. -/
def row (k : K) (w : Fin 32) : List Nat :=
  List.ofFn fun b : G => (List.ofFn fun c : H => if R k w 0 (nz b) c then 2^c.val else 0).foldl (·+·) 0

def rows (k : K) := (reps k).map (row k)
theorem literal0 : rows 0 = [[30,3,5,9],[31,3,5,9],[17,12,10,6],[22,13,15,14],[23,13,15,14],[30,15,15,15],[31,15,15,15]] := by decide
theorem literal1 : rows 1 = [[2,8,16,4],[1,3,31,9],[5,3,31,9],[6,11,26,13],[14,15,26,15],[3,11,31,13],[7,11,31,13],[11,15,31,15],[15,15,31,15]] := by decide
theorem literal2 : rows 2 = [[30,3,5,9],[31,3,5,9],[17,12,10,6],[30,15,15,15],[31,15,15,15]] := by decide
theorem literal3 : rows 3 = [[1,31,5,9],[3,31,5,9],[5,31,5,15],[14,28,15,15],[13,31,15,15],[15,31,15,15]] := by decide

theorem counts : (List.ofFn fun k : K => (reps k).length) = [7,9,5,6] := by decide

#print axioms classified
#print axioms rep_sound
#print axioms no_duplicate
#print axioms literal0
#print axioms literal1
#print axioms literal2
#print axioms literal3
#print axioms counts
end HyperfiveStructural57
