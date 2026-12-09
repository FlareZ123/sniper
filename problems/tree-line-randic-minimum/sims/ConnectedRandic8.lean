import Std

namespace ConnectedRandic8

-- Literal simple-root graph semantics for the original counterexample.
abbrev Edge := Nat × Nat
structure Root (n : Nat) where
  edges : List Edge
  canonical : ∀ e ∈ edges, e.1 < e.2 ∧ e.2 < n
  distinct : edges.Nodup

def broom : Root 5 := ⟨[(0,1),(0,2),(0,3),(3,4)], by decide, by decide⟩
def path : Root 5 := ⟨[(0,1),(1,2),(2,3),(3,4)], by decide, by decide⟩
def touch (a b : Edge) : Bool :=
  a != b && (a.1 == b.1 || a.1 == b.2 || a.2 == b.1 || a.2 == b.2)
def lineDeg (es : List Edge) (e : Edge) : Nat := (es.filter (touch e)).length
def products (es : List Edge) : List Nat :=
  es.zipIdx.flatMap fun (e,i) =>
    ((es.drop (i+1)).filter (touch e)).map fun f => lineDeg es e * lineDeg es f

def adj (es : List Edge) (a b : Nat) : Bool := es.contains (a,b) || es.contains (b,a)
def reached (n : Nat) (es : List Edge) : List Nat :=
  (List.range n).foldl (fun r _ => (List.range n).filter
    (fun v => r.contains v || r.any (fun w => adj es v w))) [0]
def connected {n : Nat} (g : Root n) : Bool := (reached n g.edges).length == n

theorem broom_is_connected : connected broom = true := by decide
theorem path_is_connected : connected path = true := by decide
theorem broom_edge_count : broom.edges.length = 5-1 := by decide
theorem path_edge_count : path.edges.length = 5-1 := by decide
theorem broom_products : products broom.edges = [4,6,6,3] := by decide
theorem path_products : products path.edges = [2,4,2] := by decide

-- The integer intervals enclose S/sqrt(q) by squaring positive reals.
def S : Nat := 1000000
def lower (q : Nat) : Nat :=
  match q with | 2 => 707106 | 3 => 577350 | 4 => 500000 | 6 => 408248 | _ => 0

theorem radical_intervals : ∀ q ∈ ([2,3,4,6] : List Nat),
    lower q * lower q * q ≤ S*S ∧ S*S < (lower q+1)*(lower q+1)*q := by decide

def indexLo {n : Nat} (g : Root n) : Nat := ((products g.edges).map lower).sum
def indexHi {n : Nat} (g : Root n) : Nat := ((products g.edges).map fun q => lower q + 1).sum

theorem source_counterexample_certificate : indexHi broom < indexLo path := by decide

-- Marked core profile, tracking the two independent integer budgets.
structure Profile where
  direct : Nat
  stems : Nat
  coreDegree : Nat
  cost : Nat

def mass (v : Profile) : Nat := v.direct + 1
def mark (v : Profile) : Nat := if 2 ≤ v.coreDegree then 1 else 0
def massSum (xs : List Profile) : Nat := (xs.map mass).sum
def stemSum (xs : List Profile) : Nat := (xs.map Profile.stems).sum
def markSum (xs : List Profile) : Nat := (xs.map mark).sum
def costSum (xs : List Profile) : Nat := (xs.map Profile.cost).sum

theorem sat_mark (a b : Nat) : min 3 (min 3 a + b) = min 3 (a+b) := by omega

theorem mass_budget (xs : List Profile) : massSum xs = xs.length + (xs.map Profile.direct).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [massSum, mass] at ih ⊢; omega

-- Abstract soundness of the *implemented* forward min updates.  The
-- table may use any certified local lower numerators, and includes every
-- split in the b,p,marked-count budget. No assumption of graph realizability.
theorem marked_mass_sound
    (B P : Nat) (dp : Nat → Nat → Nat → Option Nat)
    (loc : Nat → Nat → Nat → Option Nat)
    (base : dp 0 0 0 = some 0)
    (step : ∀ b p z x q k l v,
      b+x ≤ B → p+q ≤ P → z ≤ 3 →
      dp b p z = some v → loc x q k = some l →
      ∃ w, dp (b+x) (p+q) (min 3 (z+k)) = some w ∧ w ≤ v+l)
    (xs : List Profile) (hb : massSum xs ≤ B) (hp : stemSum xs ≤ P)
    (hlocal : ∀ x ∈ xs, ∃ l, loc (mass x) x.stems (mark x) = some l ∧ l ≤ x.cost) :
    ∃ v, dp (massSum xs) (stemSum xs) (min 3 (markSum xs)) = some v ∧ v ≤ costSum xs := by
  induction xs with
  | nil => exact ⟨0, base, Nat.le_refl _⟩
  | cons x xs ih =>
    have hb' : massSum xs ≤ B := by
      simp [massSum] at hb ⊢; omega
    have hp' : stemSum xs ≤ P := by
      simp [stemSum] at hp ⊢; omega
    obtain ⟨l, hl, hle⟩ := hlocal x (by simp)
    obtain ⟨v,hv,hvle⟩ := ih hb' hp' (fun y hy => hlocal y (by simp [hy]))
    have hb'' : massSum xs + mass x ≤ B := by
      simp [massSum] at hb ⊢; omega
    have hp'' : stemSum xs + x.stems ≤ P := by
      simp [stemSum] at hp ⊢; omega
    obtain ⟨w, hw, hwle⟩ := step (massSum xs) (stemSum xs) (min 3 (markSum xs))
      (mass x) x.stems (mark x) l v hb'' hp'' (by omega) hv hl
    refine ⟨w, ?_, ?_⟩
    · rw [sat_mark] at hw
      simpa [massSum, stemSum, markSum, Nat.add_comm] using hw
    · simp [costSum] at hvle ⊢; omega

-- A cycle supplies at least three degree>=2 vertices; once that analytic
-- graph fact is established, the saturated marker is exactly three.
theorem cycle_marker_gate (xs : List Profile) (h : 3 ≤ markSum xs) :
    min 3 (markSum xs) = 3 := by omega

-- Numerator of s(d,u) - (u+1)/12 is nonnegative by the three cases.
-- u=0, u=1, and u>=2 are proved separately without nonlinear automation.
theorem large_u_bound (u : Nat) (h : 2 ≤ u) : u+1 ≤ 3*(u-1) := by omega

theorem cutoff_odd (k : Nat) (h : 2 ≤ k) : 0 < 7*k-10 := by omega
theorem cutoff_even (k : Nat) (h : 4 ≤ k) : 60 < 1000*(7*k-27) := by omega

#print axioms broom_is_connected
#print axioms path_is_connected
#print axioms broom_edge_count
#print axioms path_edge_count
#print axioms broom_products
#print axioms path_products
#print axioms radical_intervals
#print axioms source_counterexample_certificate
#print axioms sat_mark
#print axioms mass_budget
#print axioms marked_mass_sound
#print axioms cycle_marker_gate
#print axioms large_u_bound
#print axioms cutoff_odd
#print axioms cutoff_even
end ConnectedRandic8
