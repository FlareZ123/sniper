import Std

/-! Independent arithmetic and endpoint-alignment kernel checks for the
cactus dual leaf formula. The graph-theoretic gluing and block incidence
correspondence are proved in the accompanying manuscript, not assumed here.
-/
namespace CactusLeaf81

/-- q incident cycle labels, t terminal labels, b active bridge ports. -/
def forced (q t b : Nat) : Nat := t + 2 - (q+b)

def bare (q t : Nat) : Nat := 2 - (q-t)

/-- At least two distinct local leaf labels for q>=2; at most q-t are
nonterminal. A port can cover at most one of the resulting free endpoints. -/
theorem local_lower (q t b endCount nontermEnds termEnds covered : Nat)
    (ht : t ≤ q) (he : 2 ≤ endCount)
    (hparts : endCount = nontermEnds + termEnds)
    (hn : nontermEnds ≤ q-t) (hc : covered ≤ b) :
    forced q t b ≤ termEnds-covered := by
  unfold forced
  omega

/-- The two end positions of a local path may be filled with as many
nonterminal labels as possible; both category quotas are feasible. -/
theorem path_end_quotas (q t : Nat) (hq : 2 ≤ q) (ht : t ≤ q) :
    min 2 (q-t) + bare q t = 2 ∧
      min 2 (q-t) ≤ q-t ∧ bare q t ≤ t := by
  unfold bare
  omega

/-- First allocate distinct active ports to uncovered terminal end positions. -/
theorem path_attains (q t b : Nat) (ht : t ≤ q) :
    bare q t - min b (bare q t) = forced q t b := by
  unfold forced bare
  omega

/-- Single incident terminal cycle: both ends start free. -/
theorem one_cycle_terminal (b : Nat) : forced 1 1 b = 2-b := by
  unfold forced
  omega

/-- A nonterminal one-cycle piece has an active port (so no forced leaf). -/
theorem one_cycle_nonterminal (b : Nat) (hb : 1 ≤ b) : forced 1 0 b = 0 := by
  unfold forced
  omega

/-- The formula depends only on the number of continuing cycle/bridge ports. -/
theorem forced_continuing (q t b : Nat) (ht : t ≤ q) :
    forced q t b = 2 - ((q-t)+b) := by
  unfold forced
  omega

/-- At an active vertex with a continuing direction, at most one forced leaf. -/
theorem at_most_one (q t b : Nat) (ht : t ≤ q) (hc : 1 ≤ q-t+b) :
    forced q t b ≤ 1 := by
  rw [forced_continuing q t b ht]
  omega

/-- Support of one occurrence of an edge: two Boolean endpoint flags. -/
structure Support where
  left : Bool
  right : Bool
  deriving DecidableEq, Repr

def Support.flip (x : Support) (f : Bool) : Support :=
  if f then ⟨x.right,x.left⟩ else x

def Support.join (x y : Support) : Support :=
  ⟨x.left || y.left, x.right || y.right⟩

def Support.active (x : Support) : Prop := x.left = true ∨ x.right = true

def Support.full (x : Support) : Prop := x.left = true ∧ x.right = true

/-- Independent orientation of two active incidences can cover both
canonical endpoints, even when both local supports are singletons. -/
theorem align_two (x y : Support) (hx : x.active) (hy : y.active) :
    ∃ a b : Bool, ((x.flip a).join (y.flip b)).full := by
  rcases x with ⟨xl,xr⟩
  rcases y with ⟨yl,yr⟩
  cases xl <;> cases xr <;> cases yl <;> cases yr <;>
    simp_all [Support.active,Support.full,Support.flip,Support.join] <;> decide

/-- A terminal edge's single support has the same number of uncovered ends
under either orientation. -/
def Support.missing (x : Support) : Nat :=
  (if x.left then 0 else 1) + (if x.right then 0 else 1)

theorem flip_missing (x : Support) (f : Bool) : (x.flip f).missing = x.missing := by
  rcases x with ⟨a,b⟩
  cases f <;> cases a <;> cases b <;> decide

/-- Covering both endpoints is monotone under further pieces. -/
theorem full_join (x y : Support) (hx : x.full) : (x.join y).full := by
  simp_all [Support.full, Support.join]

/-- The weighted greedy placement used in a cycle-parent piece has q-1
fresh bins. The chosen bin has load no larger than their average. -/
theorem cycle_parent_load (q B lo w : Nat) (hq : 2 ≤ q) (hw : w ≤ B)
    (hlo : (q-1)*lo ≤ (q+1)*B) : lo+w ≤ 4*B := by
  have hr : q+1 ≤ 3*(q-1) := by omega
  have h := Nat.mul_le_mul_right B hr
  have hrew : 3*(q-1)*B = (q-1)*(3*B) := by ac_rfl
  rw [hrew] at h
  have hpos : 0 < q-1 := by omega
  have hle : lo ≤ 3*B := Nat.le_of_mul_le_mul_left (Nat.le_trans hlo h) hpos
  omega

/-- A bridge-parent piece has q fresh bins, so the bound is 3B. -/
theorem bridge_parent_load (q B lo w : Nat) (hq : 1 ≤ q) (hw : w ≤ B)
    (hlo : q*lo ≤ (q+1)*B) : lo+w ≤ 3*B := by
  have hr : q+1 ≤ 2*q := by omega
  have h := Nat.mul_le_mul_right B hr
  have hrew : 2*q*B = q*(2*B) := by ac_rfl
  rw [hrew] at h
  have hpos : 0 < q := by omega
  have hle : lo ≤ 2*B := Nat.le_of_mul_le_mul_left (Nat.le_trans hlo h) hpos
  omega

/-- Two local load sources at a global vertex: its introducing piece and
all continuing-cycle short arms/one-cycle bridge attachments. -/
theorem global_load (B localLoad cycleLoad : Nat)
    (h1 : localLoad ≤ 4*B) (h2 : cycleLoad ≤ 2*B) :
    localLoad+cycleLoad ≤ 6*B := by omega

/-- The construction converts the structural lower bound K into a
6-factor bound on the tree approximation's palette parameter. -/
theorem palette_parameter (K B c l b : Nat)
    (_hK : 1 ≤ K) (hB : B+1 ≤ K) (hc : c ≤ K) (hl : l ≤ K)
    (hb : b ≤ 6*B) : max c (max l (b+2)) ≤ 6*K := by omega

#print axioms cycle_parent_load
#print axioms bridge_parent_load
#print axioms global_load
#print axioms palette_parameter
#print axioms local_lower
#print axioms path_end_quotas
#print axioms path_attains
#print axioms one_cycle_terminal
#print axioms one_cycle_nonterminal
#print axioms forced_continuing
#print axioms at_most_one
#print axioms align_two
#print axioms flip_missing
#print axioms full_join
end CactusLeaf81
