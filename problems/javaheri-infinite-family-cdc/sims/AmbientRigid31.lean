import Std

namespace AmbientRigid31

-- Finite candidate profiles: a descending family has a persistent member.
theorem persistent_candidate {α : Type} (L : List α) (P : Nat → α → Prop)
    (mono : ∀ n m x, n ≤ m → P m x → P n x)
    (hne : ∀ n, ∃ x ∈ L, P n x) :
    ∃ x ∈ L, ∀ n, P n x := by
  classical
  induction L with
  | nil => obtain ⟨x, hx, _⟩ := hne 0; simp at hx
  | cons a L ih =>
    by_cases ha : ∀ n, P n a
    · exact ⟨a, by simp, ha⟩
    · have hnot : ∃ k, ¬ P k a := by
        apply Classical.byContradiction
        intro h
        apply ha
        intro k
        apply Classical.byContradiction
        intro hk
        exact h ⟨k, hk⟩
      obtain ⟨k, hk⟩ := hnot
      have ht : ∀ n, ∃ x ∈ L, P n x := by
        intro n
        obtain ⟨x, hx, hp⟩ := hne (max n k)
        have hka : x ≠ a := by
          intro hxa
          subst x
          exact hk (mono k (max n k) a (Nat.le_max_right ..) hp)
        exact ⟨x, (List.mem_cons.mp hx).resolve_left hka, mono n (max n k) x (Nat.le_max_left ..) hp⟩
      obtain ⟨x, hx, hp⟩ := ih ht
      exact ⟨x, by simp [hx], hp⟩

-- If exactly one persistent profile exists, a single finite stage forces it.
theorem finite_stage_unique {α : Type} (L : List α) (P : Nat → α → Prop)
    (mono : ∀ n m x, n ≤ m → P m x → P n x) (q : α)
    (_hq : q ∈ L) (hp : ∀ n, P n q)
    (uniq : ∀ x ∈ L, (∀ n, P n x) → x = q) :
    ∃ n, ∀ x ∈ L, P n x ↔ x = q := by
  classical
  apply Classical.byContradiction
  intro h
  have hne : ∀ n, ∃ x ∈ L.filter (· ≠ q), P n x := by
    intro n
    apply Classical.byContradiction
    intro hn
    apply h
    refine ⟨n, ?_⟩
    intro x hx
    constructor
    · intro hpx
      apply Classical.byContradiction
      intro hxq
      apply hn
      exact ⟨x, by simp [hx, hxq], hpx⟩
    · intro hxq
      simpa [hxq] using hp n
  obtain ⟨x, hx, hall⟩ := persistent_candidate (L.filter (· ≠ q)) P mono hne
  have hx' : x ∈ L ∧ x ≠ q := by simpa using hx
  exact hx'.2 (uniq x hx'.1 hall)

-- Every possible profile of a safe split is forced if their sums are forced.
theorem split_profile_unique {ι : Type} (A R : (ι → Nat) → Prop)
    (q a₀ r₀ : ι → Nat) (ha₀ : A a₀) (hr₀ : R r₀)
    (add : ∀ a r, A a → R r → ∀ i, a i + r i = q i) :
    (∀ a, A a → a = a₀) ∧ (∀ r, R r → r = r₀) ∧
      (∀ i, a₀ i + r₀ i = q i) := by
  refine ⟨?_, ?_, add a₀ r₀ ha₀ hr₀⟩
  · intro a ha
    funext i
    have h1 := add a r₀ ha hr₀ i
    have h2 := add a₀ r₀ ha₀ hr₀ i
    omega
  · intro r hr
    funext i
    have h1 := add a₀ r ha₀ hr i
    have h2 := add a₀ r₀ ha₀ hr₀ i
    omega

-- Tight paths: each coordinate counts crossings along an actual binary walk.
def dist (x y : Bool) : Nat := if x = y then 0 else 1

def walkCount (x : Bool) : List Bool → Nat
  | [] => 0
  | y :: ys => dist x y + walkCount y ys

def endpoint (x : Bool) : List Bool → Bool
  | [] => x
  | y :: ys => endpoint y ys

theorem dist_triangle (x y z : Bool) : dist x z ≤ dist x y + dist y z := by
  cases x <;> cases y <;> cases z <;> decide

theorem walk_ge_endpoint (x : Bool) (ys : List Bool) :
    dist x (endpoint x ys) ≤ walkCount x ys := by
  induction ys generalizing x with
  | nil => simp [endpoint, walkCount, dist]
  | cons y ys ih =>
    have h1 := dist_triangle x y (endpoint y ys)
    have h2 := ih y
    simp only [endpoint, walkCount]
    omega

theorem dist_le_one (x y : Bool) : dist x y ≤ 1 := by
  cases x <;> cases y <;> decide

theorem sum_mono {α : Type} (L : List α) (f g : α → Nat)
    (hle : ∀ x ∈ L, f x ≤ g x) : (L.map f).sum ≤ (L.map g).sum := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ha := hle a (by simp)
    have ht := ih (fun x hx => hle x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons]
    omega

-- If finite nonnegative termwise lower bounds sum to equality, all are exact.
theorem sum_tight_forces {α : Type} (L : List α) (f g : α → Nat)
    (hle : ∀ x ∈ L, f x ≤ g x)
    (heq : (L.map f).sum = (L.map g).sum) : ∀ x ∈ L, f x = g x := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ha := hle a (by simp)
    have ht : ∀ x ∈ L, f x ≤ g x := fun x hx => hle x (by simp [hx])
    have hs := sum_mono L f g ht
    simp only [List.map_cons, List.sum_cons] at heq
    have htail : (L.map f).sum = (L.map g).sum := by omega
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · omega
    · exact ih ht htail x hx

theorem tight_cycle_coordinate {α : Type} (L : List α) (first : α → Bool)
    (tail : α → List Bool)
    (tight : (L.map (fun x => dist (first x) (endpoint (first x) (tail x)))).sum =
             (L.map (fun x => walkCount (first x) (tail x))).sum) :
    ∀ x ∈ L, walkCount (first x) (tail x) ≤ 1 := by
  intro x hx
  have h := sum_tight_forces L
    (fun x => dist (first x) (endpoint (first x) (tail x)))
    (fun x => walkCount (first x) (tail x))
    (fun x _ => walk_ge_endpoint (first x) (tail x)) tight x hx
  have hb := dist_le_one (first x) (endpoint (first x) (tail x))
  omega

-- The two-edge path is not rigid even at demand (1,1).
def pathProfile (a b c : Nat) : Nat × Nat := (a+c,b+c)
theorem path_nonrigid : pathProfile 1 1 0 = pathProfile 0 0 1 ∧
    (1,1,0) ≠ (0,0,1) := by decide

-- Ambient tightness excludes the third type, recovering a unique profile.
theorem path_ambient_unique (a b c u v : Nat) (h : pathProfile a b c = (u,v))
    (hc : c = 0) : a = u ∧ b = v := by
  simp [pathProfile, hc] at h
  exact h

#print axioms persistent_candidate
#print axioms finite_stage_unique
#print axioms split_profile_unique
#print axioms walk_ge_endpoint
#print axioms sum_tight_forces
#print axioms tight_cycle_coordinate
#print axioms path_nonrigid
#print axioms path_ambient_unique

end AmbientRigid31
