import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

abbrev Pt := Int × Int

def plus (p q : Pt) : Pt := (p.1+q.1,p.2+q.2)
def minus (p q : Pt) : Pt := (p.1-q.1,p.2-q.2)
def pairs {α β : Type} (f : α → α → β) (l : List α) : List β :=
  l.flatMap (fun x => l.map (f x))
def card {α : Type} [BEq α] (l : List α) : Nat := l.eraseDups.length

def enc (M : Int) (p : Pt) : Int := p.1 + M*p.2

theorem enc_eq_iff (M B : Int) (p q : Pt) (hM : 2*B < M) (hB : 0 ≤ B)
    (hp : -B ≤ p.1 ∧ p.1 ≤ B) (hq : -B ≤ q.1 ∧ q.1 ≤ B) :
    enc M p = enc M q ↔ p = q := by
  constructor
  · intro h
    have hpos : 0 ≤ M := by omega
    have he : M*(p.2-q.2) = q.1-p.1 := by
      rw [Int.mul_sub]
      unfold enc at h
      omega
    have hy : p.2 = q.2 := by
      by_cases hn : p.2 = q.2
      · exact hn
      · exfalso
        by_cases hlt : p.2 < q.2
        · have hh : p.2-q.2 ≤ -1 := by omega
          have hh' := Int.mul_le_mul_of_nonneg_left hh hpos
          simp at hh'
          omega
        · have hh : 1 ≤ p.2-q.2 := by omega
          have hh' := Int.mul_le_mul_of_nonneg_left hh hpos
          simp at hh'
          omega
    have hx : p.1 = q.1 := by simp [hy] at he; omega
    exact Prod.ext hx hy
  · intro h; rw [h]

def p11 : List Pt := [(1,0),(3,0),(5,0),(0,1),(1,1),(2,1),(6,1),(7,1),(2,2),(4,2),(6,2)]
def p12 : List Pt := [(0,0),(3,0),(6,0),(0,1),(1,1),(4,1),(5,1),(9,1),(10,1),(4,2),(7,2),(10,2)]
def p13 : List Pt := [(4,0),(5,0),(6,0),(3,1),(4,1),(6,1),(1,2),(5,2),(0,3),(3,3),(0,4),(1,4),(2,4)]

theorem witness11 : card p11 = 11 ∧ card (pairs plus p11) = 48 ∧ card (pairs minus p11) = 47 := by decide
theorem witness12 : card p12 = 12 ∧ card (pairs plus p12) = 58 ∧ card (pairs minus p12) = 57 := by decide
theorem witness13 : card p13 = 13 ∧ card (pairs plus p13) = 60 ∧ card (pairs minus p13) = 59 := by decide

#print axioms witness11
#print axioms witness12
#print axioms witness13
#print axioms enc_eq_iff

theorem dedup_map_local {α β : Type} [BEq α] [LawfulBEq α] [BEq β] [LawfulBEq β]
    (f : α → β) (l : List α)
    (hi : ∀ a ∈ l, ∀ b ∈ l, f a = f b → a = b) :
    (l.map f).eraseDups = l.eraseDups.map f := by
  match l with
  | [] => rfl
  | a :: as =>
    simp only [List.map_cons, List.eraseDups_cons]
    rw [List.filter_map]
    have he : as.filter ((fun b => !(b == f a)) ∘ f) = as.filter (fun b => !(b == a)) := by
      apply List.filter_congr
      intro b hb
      have hiff : f b = f a ↔ b = a :=
        ⟨hi b (List.mem_cons.mpr (Or.inr hb)) a (List.mem_cons.mpr (Or.inl rfl)), fun h => congrArg f h⟩
      simp only [Function.comp_apply]
      have hbq : (f b == f a) = (b == a) := by
        cases h1 : (f b == f a) <;> cases h2 : (b == a) <;> simp_all [beq_iff_eq]
      rw [hbq]
    rw [he]
    have hs : ∀ b ∈ as.filter (fun b => !(b == a)), b ∈ a :: as := by
      intro b hb
      exact List.mem_cons.mpr (Or.inr (List.mem_filter.mp hb).1)
    rw [dedup_map_local f (as.filter (fun b => !(b == a))) (fun b hb c hc => hi b (hs b hb) c (hs c hc))]
termination_by l.length
decreasing_by
  have h := List.length_filter_le (fun b => !(b == a)) as
  simp only [List.length_cons]
  omega

theorem card_enc (M B : Int) (l : List Pt) (hM : 2*B < M) (hB : 0 ≤ B)
    (hl : ∀ p ∈ l, -B ≤ p.1 ∧ p.1 ≤ B) : card (l.map (enc M)) = card l := by
  unfold card
  rw [dedup_map_local (enc M) l (fun a ha b hb => (enc_eq_iff M B a b hM hB (hl a ha) (hl b hb)).mp), List.length_map]

theorem pairs_map_enc_plus (M : Int) (l : List Pt) :
    pairs (·+·) (l.map (enc M)) = (pairs plus l).map (enc M) := by
  simp only [pairs, List.flatMap_map, List.map_flatMap, List.map_map]
  apply congrArg (fun f => l.flatMap f)
  funext a
  apply congrArg (fun f => l.map f)
  funext b
  simp only [Function.comp_apply, enc, plus, Int.mul_add]
  omega

theorem pairs_map_enc_minus (M : Int) (l : List Pt) :
    pairs (·-·) (l.map (enc M)) = (pairs minus l).map (enc M) := by
  simp only [pairs, List.flatMap_map, List.map_flatMap, List.map_map]
  apply congrArg (fun f => l.flatMap f)
  funext a
  apply congrArg (fun f => l.map f)
  funext b
  simp only [Function.comp_apply, enc, minus, Int.mul_sub]
  omega

def bounded (B : Int) (l : List Pt) : Bool := l.all (fun p => decide (-B ≤ p.1 ∧ p.1 ≤ B))

theorem bounded_spec (B : Int) (l : List Pt) (h : bounded B l = true) :
    ∀ p ∈ l, -B ≤ p.1 ∧ p.1 ≤ B := by
  intro p hp
  exact of_decide_eq_true (List.all_eq_true.mp h p hp)

theorem transfer (M : Int) (l : List Pt) (hM : 40 < M)
    (h₁ : bounded 20 l = true) (h₂ : bounded 20 (pairs plus l) = true)
    (h₃ : bounded 20 (pairs minus l) = true) :
    card (l.map (enc M)) = card l ∧
    card (pairs (·+·) (l.map (enc M))) = card (pairs plus l) ∧
    card (pairs (·-·) (l.map (enc M))) = card (pairs minus l) := by
  exact ⟨card_enc M 20 l hM (by decide) (bounded_spec 20 l h₁),
    (pairs_map_enc_plus M l) ▸ card_enc M 20 (pairs plus l) hM (by decide) (bounded_spec 20 _ h₂),
    (pairs_map_enc_minus M l) ▸ card_enc M 20 (pairs minus l) hM (by decide) (bounded_spec 20 _ h₃)⟩

theorem integer11 (M : Int) (hM : 40 < M) :
    card (p11.map (enc M)) = 11 ∧
    card (pairs (·+·) (p11.map (enc M))) = 48 ∧
    card (pairs (·-·) (p11.map (enc M))) = 47 := by
  have h := transfer M p11 hM (by decide) (by decide) (by decide)
  exact ⟨h.1.trans witness11.1, h.2.1.trans witness11.2.1, h.2.2.trans witness11.2.2⟩

theorem integer12 (M : Int) (hM : 40 < M) :
    card (p12.map (enc M)) = 12 ∧
    card (pairs (·+·) (p12.map (enc M))) = 58 ∧
    card (pairs (·-·) (p12.map (enc M))) = 57 := by
  have h := transfer M p12 hM (by decide) (by decide) (by decide)
  exact ⟨h.1.trans witness12.1, h.2.1.trans witness12.2.1, h.2.2.trans witness12.2.2⟩

theorem integer13 (M : Int) (hM : 40 < M) :
    card (p13.map (enc M)) = 13 ∧
    card (pairs (·+·) (p13.map (enc M))) = 60 ∧
    card (pairs (·-·) (p13.map (enc M))) = 59 := by
  have h := transfer M p13 hM (by decide) (by decide) (by decide)
  exact ⟨h.1.trans witness13.1, h.2.1.trans witness13.2.1, h.2.2.trans witness13.2.2⟩

#print axioms dedup_map_local
#print axioms integer11
#print axioms integer12
#print axioms integer13

def H : List Int := [0,2,3,4,7,11,12,14]
def fringes : List (List Int × List Int) :=
  [([0,2,3],[11,12,14]), ([11,12,14],[0,2,3,4]),
   ([0,2,3,7],[7,11,12,14]), ([7,11,12,14],[0,2,3,4,7]),
   ([0,2,3,7,11],[3,7,11,12,14]), ([3,7,11,12,14],[0,2,3,4,7,11]),
   ([0,2,3,7,11,12],[2,3,7,11,12,14]), ([2,3,7,11,12,14],[0,2,3,4,7,11,12])]
def mixed (f : Int → Int → Int) (a b : List Int) : List Int :=
  a.flatMap (fun x => b.map (f x))
def correction (l r : List Int) : Int :=
  (card (mixed (·+·) l l) : Int) + card (mixed (·+·) l H) +
  card (mixed (·+·) H r) + card (mixed (·+·) r r) -
  2 * card (mixed (·-·) H l ++ mixed (·-·) r H) - 2 * card (mixed (·-·) r l)

theorem author_base : card H = 8 ∧ card (pairs (·+·) H) = 26 ∧ card (pairs (·-·) H) = 25 := by decide

theorem author_rows :
  fringes.map (fun p => (card p.1 + card p.2, correction p.1 p.2)) =
  [(6,0),(7,0),(8,0),(9,1),(10,0),(11,1),(12,0),(13,1)] := by decide

theorem author_all_rows_valid :
    fringes.all (fun p => decide (0 < card p.1 ∧ 0 < card p.2) &&
      p.1.all (fun x => H.contains x) && p.2.all (fun x => H.contains x)) = true := by decide

theorem cover_sizes (k : Nat) (hk : 14 ≤ k) :
    ∃ ell q : Nat, 1 ≤ ell ∧ 6 ≤ q ∧ q ≤ 13 ∧ k = 8*ell+q := by
  refine ⟨(k-6)/8, (k-6)%8+6, ?_, ?_, ?_, ?_⟩ <;> omega

#print axioms author_base
#print axioms author_rows
#print axioms author_all_rows_valid
#print axioms cover_sizes
