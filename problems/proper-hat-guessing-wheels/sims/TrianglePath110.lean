import Std

/-! Simultaneous three-hub pair separation on proper paths with eight colours.
   The three-vertex obstruction uses a middle-player demand count. -/
namespace TrianglePath110
set_option maxHeartbeats 0
set_option synthInstance.maxSize 2048
set_option synthInstance.maxHeartbeats 0
set_option maxRecDepth 100000
abbrev C := Fin 8
abbrev Ends := C → C → C
abbrev Mid := C → C → C → C

def s8 (f : C → Nat) : Nat := f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7

def bn (b : Bool) : Nat := if b then 1 else 0

theorem s8_mono {f g : C → Nat} (h : ∀ i, f i ≤ g i) : s8 f ≤ s8 g := by
  have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3
  have h4 := h 4; have h5 := h 5; have h6 := h 6; have h7 := h 7
  simp only [s8]; omega

theorem s8_congr {f g : C → Nat} (h : ∀ i, f i = g i) : s8 f = s8 g := by
  congr 1; funext i; exact h i

theorem s8_add (f g : C → Nat) : s8 (fun i => f i + g i) = s8 f + s8 g := by
  simp only [s8]; omega

theorem s8_swap (f : C → C → Nat) : s8 (fun i => s8 (f i)) = s8 (fun j => s8 (fun i => f i j)) := by
  simp only [s8]; omega

theorem s8_mul (f g : C → Nat) : s8 (fun a => s8 (fun b => f a * g b)) = s8 f * s8 g := by
  simp only [s8, Nat.mul_add, Nat.add_mul]; omega

theorem bn_and (a b : Bool) : bn (a && b) = bn a * bn b := by cases a <;> cases b <;> decide

def side (h c g a : C) : Bool := decide (h ≠ c ∧ a ≠ h ∧ a ≠ c ∧ a ≠ g)

def pairSide (h k c g0 g1 : C) : Nat := s8 (fun a => bn (side h c g0 a && side k c g1 a))
def tripleSide (c g0 g1 g2 : C) : Nat := s8 (fun a => bn (side 0 c g0 a && side 1 c g1 a && side 2 c g2 a))

-- Only a small one-side finite calculation (8^4 possible inputs).
theorem side_bounds : ∀ c g0 g1 g2 : C, 3 ≤ c.val →
    let p := pairSide 0 1 c g0 g1
    let q := pairSide 0 2 c g0 g2
    let r := pairSide 1 2 c g1 g2
    let t := tripleSide c g0 g1 g2
    3 ≤ p ∧ 3 ≤ q ∧ 3 ≤ r ∧ 1 ≤ t ∧ t ≤ 4 ∧ 8 + t ≤ p+q+r := by decide

theorem side_0 : ∀ g1 g2 : C, 3 ≤ pairSide 1 2 0 g1 g2 := by decide
theorem side_1 : ∀ g0 g2 : C, 3 ≤ pairSide 0 2 1 g0 g2 := by decide
theorem side_2 : ∀ g0 g1 : C, 3 ≤ pairSide 0 1 2 g0 g1 := by decide

theorem prod_lb (p q : Nat) (hp : 3 ≤ p) (hq : 3 ≤ q) : 3*p+3*q ≤ p*q+9 := by
  obtain ⟨x, rfl⟩ := Nat.exists_eq_add_of_le hp
  obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le hq
  simp only [Nat.add_mul, Nat.mul_add]; omega

theorem scalar (p q r t P Q R T : Nat)
    (hp : 3 ≤ p) (hq : 3 ≤ q) (hr : 3 ≤ r) (ht : 1 ≤ t) (ht' : t ≤ 4)
    (hs : 8+t ≤ p+q+r)
    (hP : 3 ≤ P) (hQ : 3 ≤ Q) (hR : 3 ≤ R) (hT : 1 ≤ T) (hT' : T ≤ 4)
    (hS : 8+T ≤ P+Q+R) : 26+t*T ≤ p*P+q*Q+r*R := by
  have a := prod_lb p P hp hP
  have b := prod_lb q Q hq hQ
  have c := prod_lb r R hr hR
  have d : 26+t*T ≤ 21+3*t+3*T := by
    have e : t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by omega
    rcases e with e|e|e|e <;> subst t <;> omega
  omega

def miss (l r : Ends) (h a c b : C) : Bool := side h c (l h c) a && side h c (r h c) b

def demandB (x y z : Bool) : Nat :=
  if x && y && z then 2 else if (x && y) || (x && z) || (y && z) then 1 else 0

def demand (l r : Ends) (a c b : C) : Nat := demandB (miss l r 0 a c b) (miss l r 1 a c b) (miss l r 2 a c b)

theorem demand_identity (x y z : Bool) :
    demandB x y z + bn (x && y && z) = bn (x && y) + bn (x && z) + bn (y && z) := by
  cases x <;> cases y <;> cases z <;> decide

theorem pair_factor (l r : Ends) (h k c a b : C) :
    bn (miss l r h a c b && miss l r k a c b) =
      bn (side h c (l h c) a && side k c (l k c) a) *
      bn (side h c (r h c) b && side k c (r k c) b) := by
  unfold miss
  generalize side h c (l h c) a = x
  generalize side h c (r h c) b = y
  generalize side k c (l k c) a = z
  generalize side k c (r k c) b = w
  cases x <;> cases y <;> cases z <;> cases w <;> decide

theorem triple_factor (l r : Ends) (c a b : C) :
    bn (miss l r 0 a c b && miss l r 1 a c b && miss l r 2 a c b) =
      bn (side 0 c (l 0 c) a && side 1 c (l 1 c) a && side 2 c (l 2 c) a) *
      bn (side 0 c (r 0 c) b && side 1 c (r 1 c) b && side 2 c (r 2 c) b) := by
  unfold miss
  generalize side 0 c (l 0 c) a = x0
  generalize side 1 c (l 1 c) a = x1
  generalize side 2 c (l 2 c) a = x2
  generalize side 0 c (r 0 c) b = y0
  generalize side 1 c (r 1 c) b = y1
  generalize side 2 c (r 2 c) b = y2
  cases x0 <;> cases x1 <;> cases x2 <;> cases y0 <;> cases y1 <;> cases y2 <;> decide

def demandAt (l r : Ends) (c : C) : Nat := s8 (fun a => s8 (fun b => demand l r a c b))

theorem demandAt_identity (l r : Ends) (c : C) :
    demandAt l r c + tripleSide c (l 0 c) (l 1 c) (l 2 c) * tripleSide c (r 0 c) (r 1 c) (r 2 c) =
    pairSide 0 1 c (l 0 c) (l 1 c) * pairSide 0 1 c (r 0 c) (r 1 c) +
    pairSide 0 2 c (l 0 c) (l 2 c) * pairSide 0 2 c (r 0 c) (r 2 c) +
    pairSide 1 2 c (l 1 c) (l 2 c) * pairSide 1 2 c (r 1 c) (r 2 c) := by
  have H := s8_congr (fun a => s8_congr (fun b => demand_identity (miss l r 0 a c b) (miss l r 1 a c b) (miss l r 2 a c b)))
  simp only [s8_add, pair_factor, triple_factor, s8_mul] at H
  exact H

theorem outsider_demand (l r : Ends) (c : C) (hc : 3 ≤ c.val) : 26 ≤ demandAt l r c := by
  obtain ⟨hp,hq,hr,ht,ht',hs⟩ := side_bounds c (l 0 c) (l 1 c) (l 2 c) hc
  obtain ⟨hP,hQ,hR,hT,hT',hS⟩ := side_bounds c (r 0 c) (r 1 c) (r 2 c) hc
  have B := scalar _ _ _ _ _ _ _ _ hp hq hr ht ht' hs hP hQ hR hT hT' hS
  have E := demandAt_identity l r c
  omega

theorem side_self (c g a : C) : side c c g a = false := by simp [side]

theorem insider_0 (l r : Ends) : 9 ≤ demandAt l r 0 := by
  have E := demandAt_identity l r 0
  have Z (f : Ends) : tripleSide 0 (f 0 0) (f 1 0) (f 2 0) = 0 := by simp [tripleSide,s8,side_self,bn]
  have Z1 (f : Ends) : pairSide 0 1 0 (f 0 0) (f 1 0) = 0 := by simp [pairSide,s8,side_self,bn]
  have Z2 (f : Ends) : pairSide 0 2 0 (f 0 0) (f 2 0) = 0 := by simp [pairSide,s8,side_self,bn]
  rw [Z l,Z r,Z1 l,Z1 r,Z2 l,Z2 r] at E
  have B := Nat.mul_le_mul (side_0 (l 1 0) (l 2 0)) (side_0 (r 1 0) (r 2 0))
  omega

theorem insider_1 (l r : Ends) : 9 ≤ demandAt l r 1 := by
  have E := demandAt_identity l r 1
  have Z (f : Ends) : tripleSide 1 (f 0 1) (f 1 1) (f 2 1) = 0 := by simp [tripleSide,s8,side_self,bn]
  have Z1 (f : Ends) : pairSide 0 1 1 (f 0 1) (f 1 1) = 0 := by simp [pairSide,s8,side_self,bn]
  have Z2 (f : Ends) : pairSide 1 2 1 (f 1 1) (f 2 1) = 0 := by simp [pairSide,s8,side_self,bn]
  rw [Z l,Z r,Z1 l,Z1 r,Z2 l,Z2 r] at E
  have B := Nat.mul_le_mul (side_1 (l 0 1) (l 2 1)) (side_1 (r 0 1) (r 2 1))
  omega

theorem insider_2 (l r : Ends) : 9 ≤ demandAt l r 2 := by
  have E := demandAt_identity l r 2
  have Z (f : Ends) : tripleSide 2 (f 0 2) (f 1 2) (f 2 2) = 0 := by simp [tripleSide,s8,side_self,bn]
  have Z1 (f : Ends) : pairSide 0 2 2 (f 0 2) (f 2 2) = 0 := by simp [pairSide,s8,side_self,bn]
  have Z2 (f : Ends) : pairSide 1 2 2 (f 1 2) (f 2 2) = 0 := by simp [pairSide,s8,side_self,bn]
  rw [Z l,Z r,Z1 l,Z1 r,Z2 l,Z2 r] at E
  have B := Nat.mul_le_mul (side_2 (l 0 2) (l 1 2)) (side_2 (r 0 2) (r 1 2))
  omega

theorem total_demand (l r : Ends) : 157 ≤ s8 (demandAt l r) := by
  have a := insider_0 l r; have b := insider_1 l r; have c := insider_2 l r
  have d := outsider_demand l r 3 (by decide); have e := outsider_demand l r 4 (by decide)
  have f := outsider_demand l r 5 (by decide); have g := outsider_demand l r 6 (by decide)
  have h := outsider_demand l r 7 (by decide)
  simp only [s8]; omega

-- Literal local rule statement, no legality assumptions on guesses themselves.
def Proper3 (h k a c b : C) : Prop := a ≠ c ∧ c ≠ b ∧ a ≠ h ∧ a ≠ k ∧ c ≠ h ∧ c ≠ k ∧ b ≠ h ∧ b ≠ k

def Hits3 (l r : Ends) (m : Mid) (h a c b : C) : Prop := l h c = a ∨ m h a b = c ∨ r h c = b

def Sep3 (l r : Ends) (m : Mid) (h k : C) : Prop := ∀ a c b, Proper3 h k a c b → Hits3 l r m h a c b ∨ Hits3 l r m k a c b

def useMid (m : Mid) (h a b c : C) : Bool := decide (a ≠ h ∧ b ≠ h ∧ m h a b = c)

theorem edge_middle (l r : Ends) (m : Mid) (h k a c b : C)
    (H : Sep3 l r m h k) (hh : miss l r h a c b = true) (hk : miss l r k a c b = true) :
    useMid m h a b c = true ∨ useMid m k a b c = true := by
  simp [miss,side] at hh hk
  have P : Proper3 h k a c b := by
    unfold Proper3
    exact ⟨hh.1.2.2.1,Ne.symm hh.2.2.2.1,hh.1.2.1,hk.1.2.1,Ne.symm hh.1.1,Ne.symm hk.1.1,hh.2.2.1,hk.2.2.1⟩
  have K := H a c b P
  simp [Hits3] at K
  rcases K with (K|K|K)|(K|K|K)
  · exact False.elim (hh.1.2.2.2 K.symm)
  · exact Or.inl (by simp [useMid,hh.1.2.1,hh.2.2.1,K])
  · exact False.elim (hh.2.2.2.2 K.symm)
  · exact False.elim (hk.1.2.2.2 K.symm)
  · exact Or.inr (by simp [useMid,hk.1.2.1,hk.2.2.1,K])
  · exact False.elim (hk.2.2.2.2 K.symm)

theorem bool_cover : ∀ x y z A B C : Bool,
    (x = true → y = true → A = true ∨ B = true) →
    (x = true → z = true → A = true ∨ C = true) →
    (y = true → z = true → B = true ∨ C = true) →
    demandB x y z ≤ bn A + bn B + bn C := by decide

theorem demand_use (l r : Ends) (m : Mid) (H01 : Sep3 l r m 0 1) (H02 : Sep3 l r m 0 2)
    (H12 : Sep3 l r m 1 2) (a c b : C) : demand l r a c b ≤
    bn (useMid m 0 a b c) + bn (useMid m 1 a b c) + bn (useMid m 2 a b c) := by
  exact bool_cover _ _ _ _ _ _ (edge_middle l r m 0 1 a c b H01) (edge_middle l r m 0 2 a c b H02) (edge_middle l r m 1 2 a c b H12)

theorem singleton_count : ∀ x : C, s8 (fun c => bn (decide (x = c))) = 1 := by decide

theorem seven_count : ∀ h : C, s8 (fun c => bn (decide (c ≠ h))) = 7 := by decide

theorem mid_sum (m : Mid) (h a b : C) : s8 (fun c => bn (useMid m h a b c)) =
    bn (decide (a ≠ h)) * bn (decide (b ≠ h)) := by
  by_cases ha : a = h
  · simp [useMid,ha,bn,s8]
  by_cases hb : b = h
  · simp [useMid,hb,bn,s8]
  simp only [useMid,ha,hb,ne_eq,not_false_eq_true,true_and]
  rw [singleton_count]
  decide

theorem mid_total (m : Mid) (h : C) :
    s8 (fun c => s8 (fun a => s8 (fun b => bn (useMid m h a b c)))) = 49 := by
  rw [s8_swap]
  have H := s8_congr (fun a => s8_swap (fun c b => bn (useMid m h a b c)))
  rw [H]
  rw [s8_congr (fun a => s8_congr (fun b => mid_sum m h a b))]
  rw [s8_mul,seven_count]

theorem no_triangle3 (l r : Ends) (m : Mid) : ¬ (Sep3 l r m 0 1 ∧ Sep3 l r m 0 2 ∧ Sep3 l r m 1 2) := by
  rintro ⟨H01,H02,H12⟩
  have H := s8_mono (fun c => s8_mono (fun a => s8_mono (fun b => demand_use l r m H01 H02 H12 a c b)))
  simp only [s8_add,mid_total] at H
  have D := total_demand l r
  change 157 ≤ s8 (fun c => s8 (fun a => s8 (demand l r a c))) at D
  omega

def codeRows : Array (Array Nat) := #[
  #[2397017, 198, 60, 322, 447, 198, 317, 305],
  #[2397113, 4793554, 2396761, 2397169, 2397169, 2397153, 2397153, 2396977, 4793554, 261, 3, 453, 387, 198, 261, 259, 2396761, 3, 38, 47, 55, 38, 60, 53, 2397169, 452, 38, 447, 442, 486, 295, 309, 2396905, 323, 30, 47, 379, 241, 321, 235, 2397113, 263, 28, 503, 442, 481, 100, 307, 2396905, 451, 35, 47, 234, 231, 324, 235, 2396905, 323, 43, 41, 238, 409, 69, 235],
  #[2397161, 4793554, 2396761, 2397153, 2397049, 2397113, 2397153, 2396969, 4793554, 196, 3, 263, 391, 259, 263, 323, 2396761, 3, 29, 62, 55, 30, 47, 29, 2397113, 326, 37, 358, 433, 118, 101, 421, 2396913, 323, 31, 327, 55, 195, 95, 221, 2397169, 259, 28, 500, 498, 307, 468, 218, 2396905, 197, 35, 103, 111, 91, 103, 339, 2397081, 262, 44, 294, 434, 310, 298, 426],
  #[2397113, 199, 43, 294, 47, 412, 250, 85]
]

def guess4 (i : Fin 4) (h a b : C) : C :=
  let idx := if i.val == 0 then b.val else if i.val == 3 then a.val else 8*a.val+b.val
  Fin.ofNat 8 ((codeRows[i.val]![idx]! / 8^h.val) % 8)

def Hit4 (l r : Ends) (m n : Mid) (h a b c d : C) : Prop :=
  l h b = a ∨ m h a c = b ∨ n h b d = c ∨ r h c = d

def Proper4 (h k a b c d : C) : Prop :=
  a ≠ b ∧ b ≠ c ∧ c ≠ d ∧ a ≠ h ∧ a ≠ k ∧ b ≠ h ∧ b ≠ k ∧ c ≠ h ∧ c ≠ k ∧ d ≠ h ∧ d ≠ k

def Sep4 (l r : Ends) (m n : Mid) (h k : C) : Prop :=
  ∀ a b c d, Proper4 h k a b c d → Hit4 l r m n h a b c d ∨ Hit4 l r m n k a b c d

instance (l r : Ends) (m n : Mid) (h k : C) : Decidable (Sep4 l r m n h k) := by
  unfold Sep4 Proper4 Hit4; infer_instance

def left4 : Ends := fun h b => guess4 0 h 0 b
def right4 : Ends := fun h c => guess4 3 h c 0
def mid14 : Mid := guess4 1
def mid24 : Mid := guess4 2

theorem sep4_01 : Sep4 left4 right4 mid14 mid24 0 1 := by decide
theorem sep4_02 : Sep4 left4 right4 mid14 mid24 0 2 := by decide
theorem sep4_12 : Sep4 left4 right4 mid14 mid24 1 2 := by decide

theorem triangle4_strategy : ∃ (l r : Ends) (m n : Mid),
    Sep4 l r m n 0 1 ∧ Sep4 l r m n 0 2 ∧ Sep4 l r m n 1 2 :=
  ⟨left4, right4, mid14, mid24, sep4_01, sep4_02, sep4_12⟩

-- Four-vertex endpoint elimination, independent of the palette and rule system.
theorem independent_sides {A B : Type} (L : A → Prop) (R : B → Prop) :
    (∀ a b, L a ∨ R b) ↔ (∀ a, L a) ∨ (∀ b, R b) := by
  classical
  constructor
  · intro h
    by_cases hL : ∀ a, L a
    · exact Or.inl hL
    · right
      have hex : ∃ a, ¬ L a := Classical.not_forall.mp hL
      obtain ⟨a, ha⟩ := hex
      intro b
      exact (h a b).resolve_left ha
  · rintro (h|h) a b
    · exact Or.inl (h a)
    · exact Or.inr (h b)

#print axioms triangle4_strategy
#print axioms independent_sides

#print axioms side_bounds
#print axioms scalar
#print axioms demandAt_identity
#print axioms total_demand
#print axioms no_triangle3
end TrianglePath110
