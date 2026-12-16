import Std

namespace DeficitCensus81

/-- The order-independent hereditary condition used in the census. -/
def Bound {V : Type} (card rank : (V → Prop) → Nat) (k : Nat) (S : V → Prop) : Prop :=
  ∀ W : V → Prop, (∀ x, W x → S x) → card W ≤ rank W + k

theorem hereditary_step {V : Type} (card rank : (V → Prop) → Nat)
    (k : Nat) (S : V → Prop) :
    Bound card rank k S ↔
      card S ≤ rank S + k ∧
      ∀ v, S v → Bound card rank k (fun x => S x ∧ x ≠ v) := by
  classical
  constructor
  · intro h
    refine ⟨h S (fun _ hx => hx), ?_⟩
    intro v _ W hW
    exact h W (fun x hx => (hW x hx).1)
  · intro ⟨hS, hdel⟩ W hW
    by_cases h : ∀ x, S x → W x
    · have eq : W = S := funext (fun x => propext ⟨hW x, h x⟩)
      simpa only [eq] using hS
    · have hex : ∃ v, S v ∧ ¬ W v := by
        apply Classical.byContradiction
        intro hn
        apply h
        intro v hv
        apply Classical.byContradiction
        intro hw
        exact hn ⟨v, hv, hw⟩
      obtain ⟨v, hv, hw⟩ := hex
      apply hdel v hv W
      intro x hx
      exact ⟨hW x hx, fun eq => hw (eq ▸ hx)⟩

/-- Valid pairings in a proposed chronological sequence of vertices and Gram labels. -/
def Valid {V L : Type} (R : V → V → Bool) (G : L → L → Bool)
    (dom : V → L → Prop) : List (V × L) → Prop
  | [] => True
  | (v,a)::xs => dom v a ∧ (∀ p ∈ xs, G a p.2 = R p.1 v) ∧ Valid R G dom xs

def Restrict {V L : Type} (R : V → V → Bool) (G : L → L → Bool)
    (dom : V → L → Prop) (v : V) (a : L) (w : V) (b : L) : Prop :=
  dom w b ∧ G a b = R w v

theorem valid_restrict {V L : Type} (R : V → V → Bool) (G : L → L → Bool)
    (dom : V → L → Prop) (v : V) (a : L) (xs : List (V × L)) :
    Valid R G (Restrict R G dom v a) xs ↔
    Valid R G dom xs ∧ (∀ p ∈ xs, G a p.2 = R p.1 v) := by
  induction xs with
  | nil => simp [Valid]
  | cons p xs ih =>
    rcases p with ⟨w,b⟩
    simp only [Valid, Restrict, ih, List.mem_cons, forall_eq_or_imp]
    constructor
    · intro h
      exact ⟨⟨h.1.1, h.2.1, h.2.2.1⟩, h.1.2, h.2.2.2⟩
    · intro h
      exact ⟨⟨h.1.1, h.2.1⟩, h.1.2.1, h.1.2.2, h.2.2⟩

theorem valid_cons_iff {V L : Type} (R : V → V → Bool) (G : L → L → Bool)
    (dom : V → L → Prop) (v : V) (a : L) (xs : List (V × L)) :
    Valid R G dom ((v,a)::xs) ↔
      dom v a ∧ Valid R G (Restrict R G dom v a) xs := by
  rw [valid_restrict]
  simp only [Valid]
  constructor
  · intro h
    exact ⟨h.1, h.2.2, h.2.1⟩
  · intro h
    exact ⟨h.1, h.2.2, h.2.1⟩

/-- Rank two alternating labels embed in the rank-three ordinary dot space. -/
def dot3 (a b : Nat) : Bool :=
  (a.testBit 0 && b.testBit 0) ^^ (a.testBit 1 && b.testBit 1) ^^ (a.testBit 2 && b.testBit 2)
def hyp2 (a b : Nat) : Bool :=
  (a.testBit 0 && b.testBit 1) ^^ (a.testBit 1 && b.testBit 0)
def embed (a : Fin 4) : Nat :=
  (if a.val.testBit 0 then 3 else 0) ^^^ (if a.val.testBit 1 then 6 else 0)
theorem hyp2_in_dot3 : ∀ a b : Fin 4, dot3 (embed a) (embed b) = hyp2 a.val b.val := by decide

/-- A19's sharp ratio, plus D≥d, forces this finite-order bound. -/
theorem saving_order (n rho e q d : Nat) (hgap : rho ≥ e+q)
    (hratio : 3*rho ≤ 4*e) (hdeficit : n ≥ rho+d) : n ≥ 4*q+d := by omega

theorem two_saving_seven_deficit (n rho e : Nat) (hgap : rho ≥ e+2)
    (hratio : 3*rho ≤ 4*e) (hdeficit : n ≥ rho+7) : n ≥ 15 := by omega

/-- A literal four-coordinate decycling of an eleven-vertex induced subset. -/
structure Cert where
  base : Nat
  incidence : Nat
  deleted : Nat
  order : List Nat
  labels : List Nat

def arc (code i j : Nat) : Bool :=
  if i < j then code.testBit (j*(j-1)/2+i)
  else if j < i then !(code.testBit (i*(i-1)/2+j)) else false

def dot4 (a b : Nat) : Bool := dot3 a b ^^ (a.testBit 3 && b.testBit 3)

def checkCert (c : Cert) : Bool :=
  let code := c.base + c.incidence * 2^55
  c.order.length == 11 && c.labels.length == 12 && c.deleted < 12 &&
  (List.range 12).all (fun v => (c.order.count v == (if v == c.deleted then 0 else 1))) &&
  c.labels.all (fun a => a < 16) &&
  (List.range 11).all (fun i => (List.range 11).all (fun j =>
    if i < j then
      let u := c.order[i]!
      let v := c.order[j]!
      arc code u v ^^ dot4 c.labels[u]! c.labels[v]!
    else true))

def certificates : List Cert := [
  ⟨6775195364942488, 149, 3, [0, 2, 7, 4, 11, 9, 1, 10, 6, 8, 5], [15, 7, 11, 0, 1, 2, 9, 8, 12, 11, 1, 0]⟩,
  ⟨11828861911359846, 2003, 0, [8, 3, 11, 5, 9, 4, 1, 10, 2, 7, 6], [0, 1, 6, 10, 2, 14, 7, 2, 6, 12, 9, 7]⟩,
  ⟨12394297006908851, 331, 0, [3, 2, 8, 6, 5, 10, 4, 9, 11, 7, 1], [0, 7, 11, 15, 4, 5, 3, 2, 2, 6, 8, 12]⟩,
  ⟨12402786474995859, 1251, 10, [11, 1, 6, 9, 5, 8, 4, 0, 7, 2, 3], [1, 3, 2, 7, 0, 10, 8, 13, 2, 14, 0, 13]⟩,
  ⟨14654878009919560, 1231, 0, [1, 2, 7, 8, 11, 10, 4, 3, 5, 6, 9], [0, 15, 7, 1, 2, 15, 11, 2, 9, 2, 4, 5]⟩,
  ⟨14659828782848741, 705, 2, [5, 3, 8, 1, 9, 11, 7, 4, 10, 6, 0], [3, 1, 0, 4, 2, 11, 14, 3, 6, 15, 7, 5]⟩,
  ⟨15769231369745206, 1097, 9, [4, 7, 10, 8, 5, 11, 6, 1, 3, 0, 2], [1, 0, 6, 2, 10, 2, 15, 1, 12, 0, 8, 7]⟩,
  ⟨20269260710743116, 449, 9, [1, 7, 6, 10, 2, 8, 0, 5, 11, 3, 4], [0, 1, 14, 3, 5, 8, 5, 15, 3, 0, 7, 15]⟩,
  ⟨20293192397269528, 453, 6, [5, 7, 8, 1, 4, 9, 2, 0, 3, 11, 10], [7, 3, 13, 3, 5, 5, 0, 7, 11, 14, 1, 14]⟩,
  ⟨21420739392116801, 1507, 3, [5, 7, 1, 10, 0, 8, 6, 11, 4, 9, 2], [7, 9, 10, 0, 5, 8, 9, 14, 10, 1, 5, 0]⟩,
  ⟨23092098987529511, 448, 0, [10, 3, 7, 9, 1, 6, 8, 2, 4, 11, 5], [0, 7, 3, 13, 15, 4, 0, 12, 10, 15, 11, 1]⟩,
  ⟨23113956148716876, 791, 1, [6, 4, 5, 0, 2, 3, 7, 10, 8, 9, 11], [3, 0, 1, 7, 13, 10, 8, 6, 2, 1, 9, 12]⟩,
  ⟨23950701186415193, 1843, 11, [7, 6, 0, 1, 9, 10, 8, 5, 4, 2, 3], [1, 14, 3, 6, 4, 13, 10, 8, 7, 15, 3, 0]⟩,
  ⟨24797312745620822, 1346, 9, [11, 10, 4, 7, 0, 5, 2, 6, 1, 3, 8], [1, 3, 14, 15, 15, 0, 7, 4, 13, 0, 12, 10]⟩,
  ⟨28151399699220906, 1267, 0, [1, 10, 11, 6, 5, 3, 7, 8, 9, 4, 2], [0, 3, 13, 13, 4, 11, 9, 5, 2, 14, 2, 12]⟩,
  ⟨31540628329390454, 997, 1, [9, 10, 0, 7, 2, 11, 5, 8, 4, 6, 3], [7, 0, 3, 7, 3, 1, 6, 10, 15, 3, 8, 11]⟩
]

theorem all_H12_certificates : certificates.all checkCert = true := by decide

#print axioms all_H12_certificates

#print axioms hereditary_step
#print axioms valid_restrict
#print axioms valid_cons_iff
#print axioms hyp2_in_dot3
#print axioms saving_order
#print axioms two_saving_seven_deficit
end DeficitCensus81
