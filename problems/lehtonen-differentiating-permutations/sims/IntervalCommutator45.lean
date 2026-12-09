import Std

/-! Literal interval commutator identities, all finite sizes. The operations
    act on natural ranks and fix every rank outside their interval. -/
namespace IntervalCommutator45

def up (a b x : Nat) : Nat :=
  if x = b then a else if a ≤ x ∧ x < b then x+1 else x

def down (a b x : Nat) : Nat :=
  if x = a then b else if a < x ∧ x ≤ b then x-1 else x

def comm (a b c d x : Nat) : Nat :=
  up a b (up c d (down a b (down c d x)))

-- A smaller interval within a larger one, with distinct right endpoints.
theorem nested (a c d x : Nat) (hc : c < d) (hd : d+1 < a) :
    comm 0 (a-1) c d x =
      (if x = c then d+1 else if x = c+1 then c else if x = d+1 then c+1 else x) := by
  unfold comm up down
  repeat' first | omega | split

-- Crossing intervals with exactly one common rank.
theorem crossing_one (a m x : Nat) (ha : 2 ≤ a) (hm : a < m) :
    comm 0 (a-1) (a-1) (m-1) x =
      (if x = 0 then a else if x = a-1 then 0 else if x = a then a-1 else x) := by
  unfold comm up down
  repeat' first | omega | split

-- Crossing intervals with at least two common ranks.  The disjoint double
-- transposition is explicit for arbitrary a,s,m, not a bounded audit.
theorem crossing_many (a s m x : Nat) (hs : 1 ≤ s) (hsa : s+1 < a) (hm : a < m) :
    comm 0 (a-1) s (m-1) x =
      (if x = 0 then a else if x = a then 0 else if x = s then s+1 else if x = s+1 then s else x) := by
  unfold comm up down
  repeat' first | omega | split

-- Four disjoint two-cycles with just one common support point.
def swap (a b x : Nat) : Nat := if x=a then b else if x=b then a else x

def double (a b c d x : Nat) : Nat := swap a b (swap c d x)

theorem double_overlap (a b c d e f g x : Nat)
    (h : [a,b,c,d,e,f,g].Nodup) :
    double a b c d (double a e f g (double a b c d (double a e f g x))) =
      (if x=a then b else if x=b then e else if x=e then a else x) := by
  simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false,
    not_or, and_true, List.nodup_nil] at h
  obtain ⟨⟨hab,hac,had,hae,haf,hag⟩,⟨hbc,hbd,hbe,hbf,hbg⟩,
    ⟨hcd,hce,hcf,hcg⟩,⟨hde,hdf,hdg⟩,⟨hef,heg⟩,hfg,_⟩ := h
  have hba := Ne.symm hab
  have hca := Ne.symm hac
  have hda := Ne.symm had
  have hea := Ne.symm hae
  have hfa := Ne.symm haf
  have hga := Ne.symm hag
  have hcb := Ne.symm hbc
  have hdb := Ne.symm hbd
  have heb := Ne.symm hbe
  have hfb := Ne.symm hbf
  have hgb := Ne.symm hbg
  have hdc := Ne.symm hcd
  have hec := Ne.symm hce
  have hfc := Ne.symm hcf
  have hgc := Ne.symm hcg
  have hed := Ne.symm hde
  have hfd := Ne.symm hdf
  have hgd := Ne.symm hdg
  have hfe := Ne.symm hef
  have hge := Ne.symm heg
  have hgf := Ne.symm hfg
  by_cases hxa : x=a
  · subst x; simp [double, swap, *]
  by_cases hxb : x=b
  · subst x; simp [double, swap, *]
  by_cases hxc : x=c
  · subst x; simp [double, swap, *]
  by_cases hxd : x=d
  · subst x; simp [double, swap, *]
  by_cases hxe : x=e
  · subst x; simp [double, swap, *]
  by_cases hxf : x=f
  · subst x; simp [double, swap, *]
  by_cases hxg : x=g
  · subst x; simp [double, swap, *]
  simp [double, swap, *]

-- Three overlapping length-four intervals: the seed is an explicit 3-cycle.
theorem exceptional_chain_seed (x : Nat) :
    let d := comm 0 3 2 5
    let e := fun y => up 4 7 (d (down 4 7 y))
    d (e (d (e x))) = (if x=0 then 4 else if x=4 then 5 else if x=5 then 0 else x) := by
  have hh : comm 0 3 2 5 = fun x =>
      (if x = 0 then 4 else if x = 4 then 0 else if x = 2 then 3 else if x = 3 then 2 else x) := by
    funext y
    exact crossing_many 4 2 6 y (by decide) (by decide) (by decide)
  dsimp only
  rw [hh]
  by_cases h : x < 8
  · have hx : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 ∨ x=5 ∨ x=6 ∨ x=7 := by omega
    rcases hx with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide
  · have h' : x > 7 := by omega
    have h0 : x ≠ 0 := by omega
    have h2 : x ≠ 2 := by omega
    have h3 : x ≠ 3 := by omega
    have h4 : x ≠ 4 := by omega
    have h5 : x ≠ 5 := by omega
    have h7 : x ≠ 7 := by omega
    have hlt : ¬ (4 ≤ x ∧ x < 7) := by omega
    have hle : ¬ (4 < x ∧ x ≤ 7) := by omega
    simp [up,down,h0,h2,h3,h4,h5,h7,hlt,hle]

#print axioms double_overlap
#print axioms exceptional_chain_seed

#print axioms nested
#print axioms crossing_one
#print axioms crossing_many
end IntervalCommutator45
