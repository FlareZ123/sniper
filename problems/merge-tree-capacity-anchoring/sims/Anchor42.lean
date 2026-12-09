import Lean
set_option maxHeartbeats 10000000
set_option maxRecDepth 4000

namespace Anchor42

abbrev X := Fin 4
abbrev Y := Fin 3
abbrev Label := Fin 7

def M (i j : X) : Rat :=
  if i = j then
    if i = 0 then 6 else if i = 3 then 0 else 1
  else if i = 3 ∨ j = 3 then 22
  else if i = 2 ∨ j = 2 then 18 else 11

def N (i j : Y) : Rat :=
  if i = j then if i = 1 then 2 else 1
  else if i = 1 ∨ j = 1 then 9 else 7

def a (i : X) := M i i
def b (j : Y) := N j j

def Good {n : Nat} (C : Fin n → Fin n → Rat) : Prop :=
  (∀ i j, C i j = C j i) ∧
  (∀ i j, i ≠ j → C i i < C i j) ∧
  (∀ i j k, C i j ≤ max (C i k) (C k j))

theorem M_good : Good M := by unfold Good; decide
theorem N_good : Good N := by unfold Good; decide

def Feasible (s : X → Y) (r : Y → X) (L : Rat) : Prop :=
  0 ≤ L ∧
  (∀ i i', N (s i) (s i') ≤ M i i' + L) ∧
  (∀ j j', M (r j) (r j') ≤ N j j' + L) ∧
  (∀ i, M i (r (s i)) ≤ a i + 2*L) ∧
  (∀ j, N j (s (r j)) ≤ b j + 2*L)

def mx (r : Y → X) (u : Label) : X :=
  if h : u.val < 4 then ⟨u.val,h⟩ else r ⟨u.val-4,by omega⟩
def ny (s : X → Y) (u : Label) : Y :=
  if h : u.val < 4 then s ⟨u.val,h⟩ else ⟨u.val-4,by omega⟩
def height (L t : Rat) (u : Label) : Rat :=
  if h : u.val < 4 then a ⟨u.val,h⟩ + t else b ⟨u.val-4,by omega⟩ + (L-t)
def Inc (s : X → Y) (r : Y → X) (L t : Rat) (u v : Label) : Prop :=
  (height L t u < M (mx r u) (mx r v)-t ∧
   height L t v < M (mx r u) (mx r v)-t) ∨
  (height L t u < N (ny s u) (ny s v)-(L-t) ∧
   height L t v < N (ny s u) (ny s v)-(L-t))
def Five (s : X → Y) (r : Y → X) (L t : Rat) : Prop :=
  ∃ f : Fin 5 → Label, ∀ i j, i ≠ j → Inc s r L t (f i) (f j)
def Cap (s : X → Y) (r : Y → X) (L : Rat) : Prop :=
  ∀ t, 0 ≤ t → t ≤ L → ¬ Five s r L t

def s0 : X → Y := fun _ => 0
def r3 : Y → X := fun _ => 3
def r002 : Y → X := fun j => if j = 2 then 2 else 0

theorem feasible_10_5 : Feasible s0 r3 (21/2) := by unfold Feasible; decide +kernel
theorem feasible_11 : Feasible s0 r002 11 := by unfold Feasible; decide +kernel
theorem feasible_11_5 : Feasible s0 r3 (23/2) := by unfold Feasible; decide +kernel

theorem N_le9 (j j' : Y) : N j j' ≤ 9 := by revert j j'; decide
theorem M3_other (i : X) (h : i ≠ 3) : M 3 i = 22 := by
  simp [M,h,Ne.symm h]
theorem M1_3 : M 1 3 = 22 := by decide
theorem a1 : a 1 = 1 := by decide
theorem a3 : a 3 = 0 := by decide

theorem forced (s : X → Y) (r : Y → X) (L : Rat)
    (h : Feasible s r L) (hl : L < 13) :
    (∀ j, r j = 3) ∨ (∀ j, r j ≠ 3) := by
  by_cases e : ∃ j, r j = 3
  · obtain ⟨j,hj⟩ := e
    left
    intro j'
    by_cases hn : r j' = 3
    · exact hn
    exfalso
    have hb := h.2.2.1 j j'
    rw [hj, M3_other _ hn] at hb
    have hc := N_le9 j j'
    grind
  · right
    intro j hj
    exact e ⟨j,hj⟩

theorem lower_constant (s : X → Y) (r : Y → X) (L : Rat)
    (h : Feasible s r L) (hr : ∀ j, r j = 3) : 21/2 ≤ L := by
  have hh := h.2.2.2.1 1
  rw [hr (s 1), M1_3,a1] at hh
  grind

theorem lower_no3 (s : X → Y) (r : Y → X) (L : Rat)
    (h : Feasible s r L) (hr : ∀ j, r j ≠ 3) : 11 ≤ L := by
  have hh := h.2.2.2.1 3
  rw [M3_other _ (hr (s 3)),a3] at hh
  grind

theorem lower_I (s : X → Y) (r : Y → X) (L : Rat) (h : Feasible s r L) : 21/2 ≤ L := by
  by_cases hl : L < 13
  · rcases forced s r L h hl with h1|h2
    · exact lower_constant s r L h h1
    · have := lower_no3 s r L h h2
      grind
  · grind

-- A five-antichain is certified by fixed distinct labels 1,2,4,5,6.
def f5 (i : Fin 5) : Label := if i.val < 2 then ⟨i.val+1,by omega⟩ else ⟨i.val+2,by omega⟩

theorem split5 (i : Fin 5) : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 := by omega

theorem obstruction (s : X → Y) (r : Y → X) (L : Rat)
    (hL : 21/2 ≤ L) (hU : L < 23/2) (hr : ∀ j, r j = 3) : ¬ Cap s r L := by
  intro hc
  let t := (L - 3 + 17/2)/2
  have ht0 : 0 ≤ t := by dsimp [t]; grind
  have htL : t ≤ L := by dsimp [t]; grind
  have ht1 : L - 3 < t := by dsimp [t]; grind
  have ht2 : t < 17/2 := by dsimp [t]; grind
  apply hc t ht0 htL
  refine ⟨f5,?_⟩
  intro i j hij
  rcases split5 i with rfl|rfl|rfl|rfl|rfl <;>
    rcases split5 j with rfl|rfl|rfl|rfl|rfl <;>
    simp_all [f5, Inc, height, mx, ny, a, b, hr, M, N] <;> grind

theorem lower_cap4 (s : X → Y) (r : Y → X) (L : Rat)
    (h : Feasible s r L) (hc : Cap s r L) : 11 ≤ L := by
  by_cases hn : 11 ≤ L
  · exact hn
  exfalso
  have hL := lower_I s r L h
  have h13 : L < 13 := by grind
  rcases forced s r L h h13 with h1|h2
  · exact obstruction s r L hL (by grind) h1 hc
  · exact hn (lower_no3 s r L h h2)

theorem lower_anchored (s : X → Y) (r : Y → X) (L : Rat)
    (h : Feasible s r L) (hc : Cap s r L) (ha : r (s 3) = 3) : 23/2 ≤ L := by
  by_cases hn : 23/2 ≤ L
  · exact hn
  exfalso
  have hL := lower_I s r L h
  have h13 : L < 13 := by grind
  rcases forced s r L h h13 with h1|h2
  · exact obstruction s r L hL (by grind) h1 hc
  · exact h2 (s 3) ha


theorem pigeonhole4 : ∀ a b c d e : Fin 4,
    a=b ∨ a=c ∨ a=d ∨ a=e ∨ b=c ∨ b=d ∨ b=e ∨ c=d ∨ c=e ∨ d=e := by decide

theorem noFive_of_cover (s : X → Y) (r : Y → X) (L t : Rat)
    (color : Label → Fin 4)
    (h : ∀ u v, color u = color v → ¬ Inc s r L t u v) : ¬ Five s r L t := by
  intro ⟨f,hf⟩
  rcases pigeonhole4 (color (f 0)) (color (f 1)) (color (f 2)) (color (f 3)) (color (f 4)) with
    h01|h02|h03|h04|h12|h13|h14|h23|h24|h34
  · exact h _ _ h01 (hf 0 1 (by decide))
  · exact h _ _ h02 (hf 0 2 (by decide))
  · exact h _ _ h03 (hf 0 3 (by decide))
  · exact h _ _ h04 (hf 0 4 (by decide))
  · exact h _ _ h12 (hf 1 2 (by decide))
  · exact h _ _ h13 (hf 1 3 (by decide))
  · exact h _ _ h14 (hf 1 4 (by decide))
  · exact h _ _ h23 (hf 2 3 (by decide))
  · exact h _ _ h24 (hf 2 4 (by decide))
  · exact h _ _ h34 (hf 3 4 (by decide))


def col11a (u : Label) : Fin 4 :=
  match u.val with
  | 0 | 4 | 5 => 0
  | 1 => 1
  | 2 | 6 => 2
  | _ => 3

def col11b (u : Label) : Fin 4 :=
  match u.val with
  | 0 | 1 | 4 => 0
  | 5 => 1
  | 2 | 6 => 2
  | _ => 3

def col115a (u : Label) : Fin 4 :=
  match u.val with
  | 0 => 0
  | 1 => 1
  | 2 => 2
  | _ => 3

def col115b (u : Label) : Fin 4 :=
  match u.val with
  | 0 | 1 => 0
  | 2 => 1
  | 3 | 4 | 6 => 2
  | _ => 3

def col115c (u : Label) : Fin 4 :=
  match u.val with
  | 0 | 1 | 2 => 0
  | 3 | 4 => 1
  | 5 => 2
  | _ => 3

-- At each phase, a fixed endpoint label dominates each matrix term.
-- Both affine inequalities imply the entire interval, without time sampling.
def EndCover (s : X → Y) (r : Y → X) (L lo hi : Rat) (color : Label → Fin 4) : Prop :=
  ∀ u v, color u = color v →
    (((M (mx r u) (mx r v)-lo ≤ height L lo u) ∧
      (M (mx r u) (mx r v)-hi ≤ height L hi u)) ∨
     ((M (mx r u) (mx r v)-lo ≤ height L lo v) ∧
      (M (mx r u) (mx r v)-hi ≤ height L hi v))) ∧
    (((N (ny s u) (ny s v)-(L-lo) ≤ height L lo u) ∧
      (N (ny s u) (ny s v)-(L-hi) ≤ height L hi u)) ∨
     ((N (ny s u) (ny s v)-(L-lo) ≤ height L lo v) ∧
      (N (ny s u) (ny s v)-(L-hi) ≤ height L hi v)))

theorem M_affine (L lo hi t c : Rat) (u : Label) (hl : lo ≤ t) (hh : t ≤ hi)
    (h1 : c-lo ≤ height L lo u) (h2 : c-hi ≤ height L hi u) :
    c-t ≤ height L t u := by
  by_cases hu : u.val < 4 <;> simp only [height, dif_pos, dif_neg, hu] at * <;> grind

theorem N_affine (L lo hi t c : Rat) (u : Label) (hl : lo ≤ t) (hh : t ≤ hi)
    (h1 : c-(L-lo) ≤ height L lo u) (h2 : c-(L-hi) ≤ height L hi u) :
    c-(L-t) ≤ height L t u := by
  by_cases hu : u.val < 4 <;> simp only [height, dif_pos, dif_neg, hu] at * <;> grind

theorem cover_of_endCover (s : X → Y) (r : Y → X) (L lo hi t : Rat)
    (color : Label → Fin 4) (h : EndCover s r L lo hi color) (hl : lo ≤ t) (hh : t ≤ hi) :
    ¬ Five s r L t := by
  apply noFive_of_cover s r L t color
  intro u v huv hi'
  obtain ⟨hm,hn⟩ := h u v huv
  rcases hi' with hM|hN
  · rcases hm with h1|h2
    · have h3 := M_affine L lo hi t _ u hl hh h1.1 h1.2
      grind
    · have h3 := M_affine L lo hi t _ v hl hh h2.1 h2.2
      grind
  · rcases hn with h1|h2
    · have h3 := N_affine L lo hi t _ u hl hh h1.1 h1.2
      grind
    · have h3 := N_affine L lo hi t _ v hl hh h2.1 h2.2
      grind

theorem end11a : EndCover s0 r002 11 0 (5/2) col11a := by unfold EndCover; decide +kernel
theorem end11b : EndCover s0 r002 11 (5/2) 11 col11b := by unfold EndCover; decide +kernel
theorem end115a : EndCover s0 r3 (23/2) 0 (5/2) col115a := by unfold EndCover; decide +kernel
theorem end115b : EndCover s0 r3 (23/2) (5/2) (17/2) col115b := by unfold EndCover; decide +kernel
theorem end115c : EndCover s0 r3 (23/2) (17/2) (23/2) col115c := by unfold EndCover; decide +kernel

theorem cap_11 : Cap s0 r002 11 := by
  intro t h0 hL
  by_cases ht : t ≤ 5/2
  · exact cover_of_endCover s0 r002 11 0 (5/2) t col11a end11a h0 ht
  · exact cover_of_endCover s0 r002 11 (5/2) 11 t col11b end11b (by grind) hL

theorem cap_11_5 : Cap s0 r3 (23/2) := by
  intro t h0 hL
  by_cases ht : t ≤ 5/2
  · exact cover_of_endCover s0 r3 (23/2) 0 (5/2) t col115a end115a h0 ht
  · by_cases ht' : t ≤ 17/2
    · exact cover_of_endCover s0 r3 (23/2) (5/2) (17/2) t col115b end115b (by grind) ht'
    · exact cover_of_endCover s0 r3 (23/2) (17/2) (23/2) t col115c end115c (by grind) hL

theorem exact_I : (∃ s r, Feasible s r (21/2)) ∧ ∀ s r L, Feasible s r L → 21/2 ≤ L :=
  ⟨⟨s0,r3,feasible_10_5⟩,lower_I⟩
theorem exact_cap4 : (∃ s r, Feasible s r 11 ∧ Cap s r 11) ∧
    ∀ s r L, Feasible s r L → Cap s r L → 11 ≤ L :=
  ⟨⟨s0,r002,feasible_11,cap_11⟩,lower_cap4⟩
theorem exact_anchored : (∃ s r, Feasible s r (23/2) ∧ Cap s r (23/2) ∧ r (s 3) = 3) ∧
    ∀ s r L, Feasible s r L → Cap s r L → r (s 3) = 3 → 23/2 ≤ L :=
  ⟨⟨s0,r3,feasible_11_5,cap_11_5,rfl⟩,lower_anchored⟩

#print axioms M_good
#print axioms N_good
#print axioms exact_I
#print axioms exact_cap4
#print axioms exact_anchored
end Anchor42
