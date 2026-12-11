import Std

/-! Graph-metric and integer cores for the paired-endpoint diameter certificate.
    No external axioms; finite C++ census and path-count factorization are
    justified separately in the accompanying manuscript. -/
namespace GeodesicEndpoint105

inductive Walk {V : Type} (E : V → V → Prop) : V → V → Nat → Prop where
  | nil (u) : Walk E u u 0
  | cons {u v z k} : E u v → Walk E v z k → Walk E u z (k+1)

namespace Walk

theorem append {V : Type} {E : V → V → Prop} {u v z m n}
    (p : Walk E u v m) (q : Walk E v z n) : Walk E u z (m+n) := by
  induction p with
  | nil => simpa using q
  | cons e p ih =>
    have h := Walk.cons e (ih q)
    simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using h

theorem map {V : Type} {E F : V → V → Prop} {u v n}
    (h : ∀ a b, E a b → F a b) (p : Walk E u v n) : Walk F u v n := by
  induction p with
  | nil u => exact Walk.nil u
  | cons e _ ih => exact Walk.cons (h _ _ e) ih

end Walk

def Up {V : Type} (E : V → V → Prop) (d : V → Nat) (u v : V) : Prop :=
  E u v ∧ d v = d u + 1

/-- A monotone walk crossing a level has a literal suffix beginning there. -/
theorem hit_level {V : Type} {E : V → V → Prop} (d : V → Nat)
    {u v k} (p : Walk (Up E d) u v k) (T : Nat)
    (lo : d u ≤ T) (hi : T ≤ d v) :
    ∃ z m, d z = T ∧ Walk (Up E d) z v m := by
  induction p with
  | nil u => exact ⟨u, 0, by omega, Walk.nil u⟩
  | @cons a b z k e p ih =>
    by_cases h : d a = T
    · exact ⟨a, k+1, h, Walk.cons e p⟩
    · have hstep := e.2
      exact ih (by omega) hi

/-- Once an increasing y-walk reaches the left side at y-depth D-t,
    it cannot return to the right if the x-boundary at t+1 is fully
    corridor. This is a path statement, not just a scalar triangle bound. -/
theorem suffix_stays_left {V : Type} {E : V → V → Prop}
    (dx dy : V → Nat) (D t : Nat) (ht : t < D)
    (step : ∀ u v, E u v → dx v ≤ dx u+1)
    (fullB : ∀ v, dx v = t+1 → dy v = D-(t+1))
    {u v k} (p : Walk (Up E dy) u v k)
    (hx : dx u ≤ t) (hy : D-t ≤ dy u) : dx v ≤ t := by
  induction p with
  | nil => exact hx
  | @cons a b z k e p ih =>
    have ex := step a b e.1
    have ey := e.2
    have hb : dx b ≤ t := by
      by_cases h : dx b ≤ t
      · exact h
      · have he : dx b = t+1 := by omega
        have hbad := fullB b he
        omega
    exact ih hb (by omega)

/-- Coincidence of the two opposite BFS cuts when both boundary slices
    are fully corridor. The hypotheses are actual distance and walk
    properties; no assumptions about other layers being corridor. -/
theorem shared_cut {V : Type} {E : V → V → Prop}
    (dx dy : V → Nat) (D t : Nat) (ht : t < D) (y : V)
    (hy : dy y = 0) (tri : ∀ v, D ≤ dx v + dy v)
    (step : ∀ u v, E u v → dx v ≤ dx u+1)
    (fullA : ∀ v, dy v = D-t → dx v = t)
    (fullB : ∀ v, dx v = t+1 → dy v = D-(t+1))
    (paths : ∀ v, ∃ k, Walk (Up E dy) y v k) (v : V) :
    dx v ≤ t ↔ D-t ≤ dy v := by
  constructor
  · intro h
    have := tri v
    omega
  · intro h
    obtain ⟨k,p⟩ := paths v
    obtain ⟨z,m,hz,q⟩ := hit_level dy p (D-t) (by omega) h
    exact suffix_stays_left dx dy D t ht step fullB q (by rw [fullA z hz]; omega) (by omega)

/-- A shortest path through two diameter endpoints has no nontrivial
    extension on either side. The three lengths are literal subpaths. -/
theorem diameter_path_endpoints (D a b length : Nat)
    (hmid : length = a+D+b) (hmax : length ≤ D) : a = 0 ∧ b = 0 := by omega

def count (p : α → Bool) : List α → Nat
  | [] => 0
  | a::as => (if p a then 1 else 0) + count p as

theorem union_count (p q : α → Bool) (xs : List α) :
    count p xs + count q xs =
      count (fun x => p x || q x) xs + count (fun x => p x && q x) xs := by
  induction xs with
  | nil => simp [count]
  | cons x xs ih =>
    cases hp : p x <;> cases hq : q x <;> simp [count, hp, hq] <;> omega

theorem complement_count (p : α → Bool) (xs : List α) :
    count p xs + count (fun x => !p x) xs = xs.length := by
  induction xs with
  | nil => simp [count]
  | cons x xs ih => cases hp : p x <;> simp [count, hp] <;> omega

/-- Actual list-count form of two-vertex deletion. The list consists of
    the old paths, p and q test vertex membership. The cap bounds old
    paths avoiding both vertices, which survive the induced deletion. -/
theorem pair_deletion (p q : α → Bool) (xs : List α) (K : Nat)
    (h : count (fun x => !(p x || q x)) xs ≤ K) :
    xs.length + count (fun x => p x && q x) xs ≤
      K + count p xs + count q xs := by
  have hu := union_count p q xs
  have hc := complement_count (fun x => p x || q x) xs
  omega

/-- The two exclusive-successor sets are disjoint, and each of their
    vertices uses a missing cross edge. These are counts of the literal
    adjacency booleans, not independent pair estimates. -/
theorem exclusive_deficit (p q : α → Bool) (xs : List α) :
    count (fun x => p x && !q x) xs + count (fun x => !p x && q x) xs ≤ xs.length ∧
    count (fun x => p x && !q x) xs + count (fun x => !p x && q x) xs ≤
      count (fun x => !p x) xs + count (fun x => !q x) xs := by
  induction xs with
  | nil => simp [count]
  | cons x xs ih =>
    cases hp : p x <;> cases hq : q x <;> simp [count, hp, hq] <;> omega

/-- The affine transfer remains valid with negative edge-price coefficients.
    This justifies support-clique compression for every supporting line of
    the upper concave envelope of score versus first-cut edge count. -/
theorem priced_transfer (c a b x y : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    c+a*x+b*y ≤ max (c+a*(x+y)) (c+b*(x+y)) := by
  rcases Int.le_total a b with h | h
  · have hm := Int.mul_le_mul_of_nonneg_right h hx
    have h' : c+a*x+b*y ≤ c+b*(x+y) := by rw [Int.mul_add]; omega
    exact Int.le_trans h' (Int.le_max_right _ _)
  · have hm := Int.mul_le_mul_of_nonneg_right h hy
    have h' : c+a*x+b*y ≤ c+a*(x+y) := by rw [Int.mul_add]; omega
    exact Int.le_trans h' (Int.le_max_left _ _)

/-- A positively sloped supporting line through (x0,y0) gives the
    exact integer cross-multiplied lower bound on edge count at score gap. -/
theorem hull_lower (dx dy x0 y0 x y gap : Int)
    (hdx : 0 ≤ dx) (hy : gap ≤ y)
    (hline : dx*y-dy*x ≤ dx*y0-dy*x0) :
    dx*(gap-y0) ≤ dy*(x-x0) := by
  have hm := Int.mul_le_mul_of_nonneg_left hy hdx
  rw [Int.mul_sub, Int.mul_sub]
  omega

-- Literal graph metric for safe missing-edge surgery.
def Added {V : Type} (E : V → V → Prop) (x y u v : V) : Prop :=
  E u v ∨ (u=x ∧ v=y) ∨ (u=y ∧ v=x)

def Safe {V : Type} (E : V → V → Prop) (x y : V) : Prop :=
  (∀ u, E u x → ∃ z, E u z ∧ E z y) ∧
  (∀ u, E u y → ∃ z, E u z ∧ E z x)

def Shortest {V : Type} (E : V → V → Prop) (u v : V) (n : Nat) : Prop :=
  Walk E u v n ∧ ∀ m, Walk E u v m → n ≤ m

theorem pair_replacement {V : Type} {E : V → V → Prop} {x y : V}
    (hxy : x ≠ y) (sym : ∀ a b, E a b → E b a) (safe : Safe E x y)
    {a b c} (ab : Added E x y a b) (bc : Added E x y b c) :
    ∃ k, k ≤ 2 ∧ Walk E a c k := by
  rcases ab with e | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · rcases bc with f | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact ⟨2, by decide, Walk.cons e (Walk.cons f (Walk.nil c))⟩
    · obtain ⟨z,h1,h2⟩ := safe.1 a e
      exact ⟨2, by decide, Walk.cons h1 (Walk.cons h2 (Walk.nil _))⟩
    · obtain ⟨z,h1,h2⟩ := safe.2 a e
      exact ⟨2, by decide, Walk.cons h1 (Walk.cons h2 (Walk.nil _))⟩
  · rcases bc with f | ⟨he,_⟩ | ⟨_,rfl⟩
    · obtain ⟨z,h1,h2⟩ := safe.2 c (sym _ _ f)
      exact ⟨2, by decide, Walk.cons (sym _ _ h2) (Walk.cons (sym _ _ h1) (Walk.nil c))⟩
    · exact False.elim (hxy he.symm)
    · exact ⟨0, by decide, Walk.nil _⟩
  · rcases bc with f | ⟨_,rfl⟩ | ⟨he,_⟩
    · obtain ⟨z,h1,h2⟩ := safe.1 c (sym _ _ f)
      exact ⟨2, by decide, Walk.cons (sym _ _ h2) (Walk.cons (sym _ _ h1) (Walk.nil c))⟩
    · exact ⟨0, by decide, Walk.nil _⟩
    · exact False.elim (hxy he)

/-- A safe hole with one old neighbor has an actual old three-edge walk. -/
theorem old_three {V : Type} {E : V → V → Prop} {x y : V}
    (sym : ∀ a b, E a b → E b a) (safe : Safe E x y)
    (neighbor : ∃ u, E x u) : Walk E x y 3 := by
  obtain ⟨u,hu⟩ := neighbor
  obtain ⟨z,h1,h2⟩ := safe.1 u (sym _ _ hu)
  exact Walk.cons hu (Walk.cons h1 (Walk.cons h2 (Walk.nil y)))

theorem Walk.reverse {V : Type} {E : V → V → Prop}
    (sym : ∀ a b, E a b → E b a) {u v n} (p : Walk E u v n) : Walk E v u n := by
  induction p with
  | nil u => exact Walk.nil u
  | cons e _ ih => exact Walk.append ih (Walk.cons (sym _ _ e) (Walk.nil _))

/-- Three added-graph edges can be replaced by at most three old edges.
    If both outside edges are new, the middle old edge would be a loop
    or the missing edge, hence all three must be new. -/
theorem triple_replacement {V : Type} {E : V → V → Prop} {x y : V}
    (hxy : x ≠ y) (sym : ∀ a b, E a b → E b a)
    (irr : ∀ a, ¬ E a a) (hole : ¬ E x y) (safe : Safe E x y)
    (neighbor : ∃ u, E x u)
    {a b c d} (ab : Added E x y a b) (bc : Added E x y b c) (cd : Added E x y c d) :
    ∃ k, k ≤ 3 ∧ Walk E a d k := by
  by_cases hab : E a b
  · obtain ⟨k,hk,p⟩ := pair_replacement hxy sym safe bc cd
    exact ⟨k+1, by omega, Walk.cons hab p⟩
  by_cases hcd : E c d
  · obtain ⟨k,hk,p⟩ := pair_replacement hxy sym safe ab bc
    exact ⟨k+1, by omega, Walk.append p (Walk.cons hcd (Walk.nil d))⟩
  rcases ab with h | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact False.elim (hab h)
  · rcases cd with h | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact False.elim (hcd h)
    · exact ⟨3, by decide, old_three sym safe neighbor⟩
    · rcases bc with h | ⟨he,_⟩ | ⟨_,he⟩
      · exact False.elim (irr _ h)
      · exact False.elim (hxy he.symm)
      · exact False.elim (hxy he.symm)
  · rcases cd with h | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact False.elim (hcd h)
    · rcases bc with h | ⟨_,he⟩ | ⟨he,_⟩
      · exact False.elim (irr _ h)
      · exact False.elim (hxy he)
      · exact False.elim (hxy he)
    · exact ⟨3, by decide, Walk.reverse sym (old_three sym safe neighbor)⟩

/-- Every new walk of length at least two has an old walk of no greater
    length. Peel two edges until the final pair or triple. -/
theorem replace_long {V : Type} {E : V → V → Prop} {x y : V}
    (hxy : x ≠ y) (sym : ∀ a b, E a b → E b a)
    (irr : ∀ a, ¬ E a a) (hole : ¬ E x y) (safe : Safe E x y)
    (neighbor : ∃ u, E x u)
    {a b n} (p : Walk (Added E x y) a b n) (hn : 2 ≤ n) :
    ∃ k, k ≤ n ∧ Walk E a b k := by
  induction n using Nat.strongRecOn generalizing a b with
  | ind n ih =>
    cases n with
    | zero => omega
    | succ n =>
      cases n with
      | zero => omega
      | succ n =>
        cases p with
        | @cons a c b k e p =>
          cases p with
          | @cons c d b k f p =>
            cases n with
            | zero =>
              cases p
              exact pair_replacement hxy sym safe e f
            | succ n =>
              cases n with
              | zero =>
                cases p with
                | @cons d z b k g p =>
                  cases p
                  exact triple_replacement hxy sym irr hole safe neighbor e f g
              | succ n =>
                obtain ⟨k,hk,q⟩ := pair_replacement hxy sym safe e f
                obtain ⟨l,hl,r⟩ := ih (n+2) (by omega) p (by omega)
                exact ⟨k+l, by omega, Walk.append q r⟩

/-- Safe missing-edge surgery preserves every other endpoint distance.
    Shortest is defined by actual walks and universal minimality. -/
theorem safe_distance_preserved {V : Type} {E : V → V → Prop} {x y : V}
    (hxy : x ≠ y) (sym : ∀ a b, E a b → E b a)
    (irr : ∀ a, ¬ E a a) (hole : ¬ E x y) (safe : Safe E x y)
    (neighbor : ∃ u, E x u) {a b n m}
    (other : ¬ (a=x ∧ b=y) ∧ ¬ (a=y ∧ b=x))
    (old : Shortest E a b n) (new : Shortest (Added E x y) a b m) : n=m := by
  have h₁ : m ≤ n := new.2 n (Walk.map (fun _ _ h => Or.inl h) old.1)
  have h₂ : n ≤ m := by
    rcases Nat.lt_or_ge m 2 with hm | hm
    · cases m with
      | zero =>
        cases new.1
        exact old.2 0 (Walk.nil _)
      | succ m =>
        have h0 : m = 0 := by omega
        subst m
        cases new.1 with
        | cons e p =>
          cases p
          rcases e with h | h | h
          · exact old.2 1 (Walk.cons h (Walk.nil _))
          · exact False.elim (other.1 h)
          · exact False.elim (other.2 h)
    · obtain ⟨k,hk,p⟩ := replace_long hxy sym irr hole safe neighbor new.1 hm
      exact Nat.le_trans (old.2 k p) hk
  omega

#print axioms shared_cut
#print axioms diameter_path_endpoints
#print axioms pair_deletion
#print axioms exclusive_deficit
#print axioms priced_transfer
#print axioms hull_lower
#print axioms safe_distance_preserved
end GeodesicEndpoint105
