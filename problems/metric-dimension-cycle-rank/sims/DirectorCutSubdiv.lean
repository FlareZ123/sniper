import Std

namespace DirectorCutSubdiv

-- Scaled distances from a thread interior, with two distinct endpoint types.
def edgeDist (L i a b : Int) : Int := min (a+i) (b+L-i)

theorem near_left (L i : Int) (_hL : 0 < L) (_hi : 0 < i) (_hiL : i < L) :
    edgeDist L i L (2*L) = L+i := by
  unfold edgeDist
  omega

theorem near_right (L i : Int) (_hL : 0 < L) (_hi : 0 < i) (_hiL : i < L) :
    edgeDist L i (2*L) L = 2*L-i := by
  unfold edgeDist
  omega

theorem far_lower (L i a b : Int) (ha : 2*L ≤ a) (hb : 2*L ≤ b) :
    2*L + min i (L-i) ≤ edgeDist L i a b := by
  unfold edgeDist
  omega

-- The endpoint-neighbor partition is recovered from the normalized code.
theorem signature_left (L i : Int) (hi : 0 < i) (hiL : i < L) :
    0 ≤ (L+i)-(L+min i (L-i)) ∧
    (L+i)-(L+min i (L-i)) < L := by omega

theorem signature_right (L i : Int) (hi : 0 < i) (hiL : i < L) :
    0 ≤ (2*L-i)-(L+min i (L-i)) ∧
    (2*L-i)-(L+min i (L-i)) < L := by omega

theorem signature_far (L i a b : Int) (ha : 2*L ≤ a) (hb : 2*L ≤ b) :
    L ≤ edgeDist L i a b - (L+min i (L-i)) := by
  have h := far_lower L i a b ha hb
  omega

theorem oriented_signature (L i j : Int) (_hi : 0 < i) (_hiL : 2*i < L)
    (_hj : 0 < j) (_hjL : 2*j < L) (h : L-2*i = L-2*j) : i=j := by omega

theorem midpoint_odd (L i k : Int) (hL : L = 2*k+1) : 2*i ≠ L := by omega

-- Exact geodetic support eliminates a common offset; the graph is not
-- assumed to have unique geodesics for this lemma.
theorem no_positive_offset {V : Type} (d : V → V → Int) (M : V → Prop)
    (tri : ∀ a b c, d a c ≤ d a b + d b c)
    (sym : ∀ a b, d a b = d b a)
    (x y : V) (j : Int)
    (support : ∃ r s, M r ∧ M s ∧ d r x + d s x ≤ d r s)
    (offset : ∀ r, M r → d r x = d r y + j) : j ≤ 0 := by
  obtain ⟨r,s,hr,hs,hsupp⟩ := support
  have h := tri r y s
  rw [sym y s] at h
  have h1 := offset r hr
  have h2 := offset s hs
  omega

theorem no_offset {V : Type} (d : V → V → Int) (M : V → Prop)
    (tri : ∀ a b c, d a c ≤ d a b + d b c)
    (sym : ∀ a b, d a b = d b a)
    (x y : V) (j : Int)
    (sx : ∃ r s, M r ∧ M s ∧ d r x + d s x ≤ d r s)
    (sy : ∃ r s, M r ∧ M s ∧ d r y + d s y ≤ d r s)
    (offset : ∀ r, M r → d r x = d r y + j) : j = 0 := by
  have h1 := no_positive_offset d M tri sym x y j sx offset
  have h2 := no_positive_offset d M tri sym y x (-j) sy (by
    intro r hr
    have h := offset r hr
    omega)
  omega

-- A 4-cycle-free core: two distinct marked common neighbors determine
-- an unmarked vertex uniquely.  The 5-cycle-free hypothesis forbids a
-- third unmarked vertex from joining the two endpoint neighborhoods.
variable {V : Type} (M : V → Prop) (adj : V → V → Prop)

def NoMarkedFour : Prop := ∀ u v r s : V,
  ¬ M u → ¬ M v → M r → M s → r ≠ s →
  adj u r → adj u s → adj v r → adj v s → u = v

def NoMarkedFive : Prop := ∀ u v w r s : V,
  ¬ M u → ¬ M v → ¬ M w → M r → M s → r ≠ s →
  u ≠ v → adj u v → adj u r → adj v s → adj w r → adj w s →
  w = u ∨ w = v

theorem midpoint_endpoint (four : NoMarkedFour M adj) (five : NoMarkedFive M adj)
    {u v w r s : V} (hu : ¬ M u) (hv : ¬ M v) (hw : ¬ M w)
    (huv : u ≠ v) (he : adj u v) (hr : M r) (hs : M s) (hrs : r ≠ s)
    (hwr : adj w r) (hws : adj w s)
    (hrmem : adj u r ∨ adj v r) (hsmem : adj u s ∨ adj v s) :
    w = u ∨ w = v := by
  rcases hrmem with hur | hvr <;> rcases hsmem with hus | hvs
  · exact Or.inl (four w u r s hw hu hr hs hrs hwr hws hur hus)
  · exact five u v w r s hu hv hw hr hs hrs huv he hur hvs hwr hws
  · exact five u v w s r hu hv hw hs hr (Ne.symm hrs) huv he hus hvr hws hwr
  · exact Or.inr (four w v r s hw hv hr hs hrs hwr hws hvr hvs)

theorem midpoint_edge (four : NoMarkedFour M adj) (five : NoMarkedFive M adj)
    {u v p q : V} (hu : ¬ M u) (hv : ¬ M v) (hp : ¬ M p) (hq : ¬ M q)
    (huv : u ≠ v) (hpq : p ≠ q) (he : adj u v)
    (two : ∀ w : V, ¬ M w → ∃ r s, M r ∧ M s ∧ r ≠ s ∧ adj w r ∧ adj w s)
    (unionEq : ∀ r, M r → ((adj p r ∨ adj q r) ↔ (adj u r ∨ adj v r))) :
    (p = u ∧ q = v) ∨ (p = v ∧ q = u) := by
  obtain ⟨r,s,hr,hs,hrs,hpr,hps⟩ := two p hp
  obtain ⟨a,b,ha,hb,hab,hqa,hqb⟩ := two q hq
  have h1 := midpoint_endpoint M adj four five hu hv hp huv he hr hs hrs hpr hps
    ((unionEq r hr).mp (Or.inl hpr)) ((unionEq s hs).mp (Or.inl hps))
  have h2 := midpoint_endpoint M adj four five hu hv hq huv he ha hb hab hqa hqb
    ((unionEq a ha).mp (Or.inr hqa)) ((unionEq b hb).mp (Or.inr hqb))
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
  · exact False.elim (hpq (h1.trans h2.symm))
  · exact Or.inl ⟨h1,h2⟩
  · exact Or.inr ⟨h1,h2⟩
  · exact False.elim (hpq (h1.trans h2.symm))

-- If 2m >= 3n (minimum degree three) and the smaller cut side has
-- 2s <= n, then the rank budget c=m-n+1 pays for it plus one spare.
theorem rank_budget (n m s c : Nat) (hd : 3*n ≤ 2*m) (hs : 2*s ≤ n)
    (hc : c+n = m+1) : s+1 ≤ c := by omega

#print axioms near_left
#print axioms near_right
#print axioms far_lower
#print axioms signature_left
#print axioms signature_right
#print axioms signature_far
#print axioms oriented_signature
#print axioms midpoint_odd
#print axioms no_offset
#print axioms midpoint_edge
#print axioms rank_budget
end DirectorCutSubdiv
