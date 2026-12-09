import Std
namespace PairExtras29

/-! Small exact pattern certificates and arithmetic of the unbounded
nonfull-vertex induction.  Ranks are zero-based in the finite certificate. -/

def rankpat (xs : List Nat) : List Nat := xs.map fun x => (xs.filter fun y => y < x).length

def patterns3 (xs : List Nat) : List (List Nat) := (List.range xs.length).map fun i => rankpat (xs.eraseIdx i)

def comp (p q : List Nat) : List Nat := q.map fun i => p[i]!

def inv3 (p : List Nat) : List Nat := (List.range 3).map fun i => p.idxOf i

def mono (p : List Nat) : Bool := p == [0,1,2] || p == [2,1,0]

def good4 (p : List Nat) : Bool :=
  let ps := patterns3 p
  ps.any fun a => ps.any fun b => ps.any fun c => mono (comp (comp a (inv3 b)) c)

-- The exact rank-domain hypothesis is all permutations, not only a selected list.
theorem four_pattern_all (p : List Nat) (hp : p.Perm [0,1,2,3]) : good4 p = true := by
  have hl := hp.length_eq
  rcases p with _ | ⟨a,p⟩
  · simp at hl
  rcases p with _ | ⟨b,p⟩
  · simp at hl
  rcases p with _ | ⟨c,p⟩
  · simp at hl
  rcases p with _ | ⟨d,p⟩
  · simp at hl
  have hp0 : p=[] := List.eq_nil_of_length_eq_zero (by have h := hp.length_eq; simp only [List.length_cons, List.length_nil] at h; omega)
  subst p
  have ha := hp.subset (show a ∈ [a,b,c,d] by simp)
  have hb := hp.subset (show b ∈ [a,b,c,d] by simp)
  have hc := hp.subset (show c ∈ [a,b,c,d] by simp)
  have hd := hp.subset (show d ∈ [a,b,c,d] by simp)
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at ha hb hc hd
  rcases ha with rfl|rfl|rfl|rfl <;>
    rcases hb with rfl|rfl|rfl|rfl <;>
    rcases hc with rfl|rfl|rfl|rfl <;>
    rcases hd with rfl|rfl|rfl|rfl <;>
    revert hp <;> decide

/-- The repeated-pair capacity bound, written on a list of positive counts. -/
def capacity (m : List Nat) : Nat := (m.map fun c => c/2).sum

theorem twice_capacity (m : List Nat) (hp : ∀ c ∈ m, 0<c) : m.sum ≤ 2*capacity m + m.length := by
  induction m with
  | nil => simp [capacity]
  | cons c m ih =>
    have h := ih (fun x hx => hp x (by simp [hx]))
    simp [capacity] at h ⊢
    omega

theorem surplus_capacity (m : List Nat) (t : Nat) (hp : ∀ c ∈ m, 0<c)
    (he : m.length + 2*t+1 ≤ m.sum) : t+1 ≤ capacity m := by
  have := twice_capacity m hp
  omega

/-- For a no-double/no-triple vertex, choosing the largest possible number
of a-mark pairs and the smallest possible ordinary a-count strictly decreases
that count.  The assumption other>=4 expresses the other repeated label. -/
theorem strict_decrease (c t w other : Nat) (hc : 4 ≤ c) (ht : 0<t) (hw : 0<w)
    (ho : 4 ≤ other) (hSum : c+other=3*t+w) :
    let u := min t (c/2)
    let b := c-2*u-w
    b < u ∧ 2 ≤ c-u+b ∧ c-u+b < c := by
  dsimp
  by_cases h : t ≤ c/2
  · rw [Nat.min_eq_left h]
    omega
  · have h' : c/2 ≤ t := by omega
    rw [Nat.min_eq_right h']
    omega

/-- The full-W exceptional residual support is one or less for t=2. -/
theorem full_W_two (n s w : Nat) (hn : n=6+w) (hs : s≥w) (he : n≥s+5) : s-w≤1 := by omega

/-- In a high-surplus profile with all Q slots singleton and at most t doubles,
a sole triple as the only heavy label is impossible. -/
theorem sole_triple_excluded (E d t : Nat) (ht : 2≤t) (hd : d≤t)
    (he : 2*t+1≤E) : E ≠ d+2 := by omega

/-- The small k=4,t=2 exceptional content profiles have only one possibility
with three singletons. -/
theorem three_singleton_eight (c : Nat) (h : c+1+1+1=8) : c=5 := by omega

/-- Literal rank coverage with exactly two deleted positions. -/
theorem rank_possible (N v i : Nat) (hN : 3≤N) (hv : 1≤v ∧ v≤N) (hi : 1≤i ∧ i≤N-2) :
    (∃ x z : Nat, x+z=2 ∧ x≤v-1 ∧ z≤N-v ∧ i=v-x) ↔ i≤v ∧ v≤i+2 := by
  constructor
  · rintro ⟨x,z,hxz,hx,hz,hi'⟩; omega
  · rintro ⟨hiv,hvi⟩
    exact ⟨v-i, 2-(v-i), by omega, by omega, by omega, by omega⟩

/-- The outside-Q transposition rank calculation in the colored lemma. -/
theorem above_endpoint_ranks (a b c : Nat) (h : a<c ∧ c<b) :
    a - (if b<a then 1 else 0) - (if c<a then 1 else 0) = a ∧
    (b+1) - (if b<b+1 then 1 else 0) - (if c<b+1 then 1 else 0) = b-1 := by
  have hb : b < b+1 := by omega
  have hcb : c < b+1 := by omega
  have hba : ¬b<a := by omega
  have hca : ¬c<a := by omega
  simp [hb,hcb,hba,hca]

theorem below_endpoint_ranks (a b c : Nat) (h : a<c ∧ c<b) (ha : 1≤a) :
    (a-1) - (if a<a-1 then 1 else 0) - (if c<a-1 then 1 else 0) = a-1 ∧
    b - (if a<b then 1 else 0) - (if c<b then 1 else 0) = b-2 := by
  have hab : a<b := by omega
  have hc : ¬c<a-1 := by omega
  have hna : ¬a<a-1 := by omega
  simp [hab,hc,hna,h.2]; omega

#print axioms four_pattern_all
#print axioms twice_capacity
#print axioms surplus_capacity
#print axioms strict_decrease
#print axioms full_W_two
#print axioms sole_triple_excluded
#print axioms three_singleton_eight
#print axioms rank_possible
#print axioms above_endpoint_ranks
#print axioms below_endpoint_ranks
end PairExtras29
