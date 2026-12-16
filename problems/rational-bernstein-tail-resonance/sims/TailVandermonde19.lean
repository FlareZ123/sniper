import Std

namespace TailVandermonde
open Lean.Grind

variable {F : Type} [Field F]

def moment (ws : List (F × F)) (m : Nat) : F :=
  match ws with
  | [] => 0
  | (c,a) :: ws => c * a ^ m + moment ws m

def reweight (a : F) (ws : List (F × F)) : List (F × F) :=
  ws.map (fun (c,b) => (c * (b-a), b))

 theorem reweight_moment (a : F) (ws : List (F × F)) (m : Nat) :
    moment (reweight a ws) m = moment ws (m+1) - a * moment ws m := by
  induction ws with
  | nil => simp [moment, reweight, Semiring.mul_zero, AddCommGroup.sub_self]
  | cons w ws ih =>
    rcases w with ⟨c,b⟩
    simp only [reweight, List.map_cons, moment] at *
    rw [ih, Semiring.pow_succ]
    grind

 theorem moment_all_zero (ws : List (F × F)) (m : Nat)
    (hz : ∀ w ∈ ws, w.1 = 0) : moment ws m = 0 := by
  induction ws with
  | nil => rfl
  | cons w ws ih =>
    rcases w with ⟨c,b⟩
    have hc : c = 0 := hz (c,b) (by simp)
    have ht : moment ws m = 0 := ih (fun w hw => hz w (by simp [hw]))
    simp [moment, hc, ht, Semiring.zero_mul, Semiring.add_zero]

 theorem vandermonde_zero (ws : List (F × F))
    (hd : ws.Pairwise (fun a b => a.2 ≠ b.2))
    (hz : ∀ m < ws.length, moment ws m = 0) : ∀ w ∈ ws, w.1 = 0 := by
  cases ws with
  | nil => simp
  | cons w ws =>
    rcases w with ⟨c,a⟩
    have hdp := List.pairwise_cons.mp hd
    have hd' : (reweight a ws).Pairwise (fun a b => a.2 ≠ b.2) := by
      apply List.pairwise_map.mpr
      exact hdp.2
    have hzr : ∀ m < (reweight a ws).length, moment (reweight a ws) m = 0 := by
      intro m hm
      have hm' : m < ws.length := by simpa [reweight] using hm
      have h0 := hz m (by simp; omega)
      have h1 := hz (m+1) (by simp; omega)
      simp only [moment] at h0 h1
      rw [reweight_moment]
      rw [Semiring.pow_succ] at h1
      grind
    have hr := vandermonde_zero (reweight a ws) hd' hzr
    have ht : ∀ w ∈ ws, w.1 = 0 := by
      intro w hw
      rcases w with ⟨b,t⟩
      have hm : (b*(t-a),t) ∈ reweight a ws := by
        apply List.mem_map.mpr
        exact ⟨(b,t), hw, rfl⟩
      have h := hr (b*(t-a),t) hm
      change b*(t-a) = 0 at h
      have hne := hdp.1 (b,t) hw
      change a ≠ t at hne
      rcases Field.of_mul_eq_zero h with hb | hs
      · exact hb
      · exfalso
        apply hne
        grind
    have h0 := hz 0 (by simp)
    have htail := moment_all_zero ws 0 ht
    simp only [moment, Semiring.pow_zero, Semiring.mul_one, htail, Semiring.add_zero] at h0
    intro w hw
    rcases List.mem_cons.mp hw with hh | hh
    · subst w
      exact h0
    · exact ht w hh

termination_by ws.length
decreasing_by simp_all [reweight]

-- A group stores its distinct center projection and its (weight,width-square) pairs.
abbrev Group (F : Type) := F × List (F × F)

def groupWeights (gs : List (Group F)) (l : Nat) : List (F × F) :=
  gs.map (fun (z,ws) => (moment ws l,z))

def mixedMoment (gs : List (Group F)) (l k : Nat) : F :=
  moment (groupWeights gs l) k

theorem group_moment_zero (gs : List (Group F)) (l : Nat)
    (hd : gs.Pairwise (fun a b => a.1 ≠ b.1))
    (hz : ∀ k < gs.length, mixedMoment gs l k = 0) :
    ∀ g ∈ gs, moment g.2 l = 0 := by
  have hd' : (groupWeights gs l).Pairwise (fun a b => a.2 ≠ b.2) := by
    apply List.pairwise_map.mpr
    exact hd
  have hz' : ∀ k < (groupWeights gs l).length, moment (groupWeights gs l) k = 0 := by
    intro k hk
    have hk' : k < gs.length := by simpa [groupWeights] using hk
    exact hz k hk'
  have hv := vandermonde_zero (groupWeights gs l) hd' hz'
  intro g hg
  apply hv (moment g.2 l, g.1)
  exact List.mem_map.mpr ⟨g, hg, rfl⟩

-- The two nested Vandermonde arguments are independent of the analytic expansion.
theorem grouped_rigidity (gs : List (Group F)) (M : Nat)
    (hd : gs.Pairwise (fun a b => a.1 ≠ b.1))
    (hi : ∀ g ∈ gs, g.2.Pairwise (fun a b => a.2 ≠ b.2))
    (hsize : ∀ g ∈ gs, g.2.length ≤ M)
    (hz : ∀ l < M, ∀ k < gs.length, mixedMoment gs l k = 0) :
    ∀ g ∈ gs, ∀ w ∈ g.2, w.1 = 0 := by
  intro g hg
  apply vandermonde_zero g.2 (hi g hg)
  intro l hl
  exact group_moment_zero gs l hd (hz l (Nat.lt_of_lt_of_le hl (hsize g hg))) g hg

-- The weighted triangle m+2l <= 2(n-1) contains the necessary moment rectangle.
theorem grouped_total_bound (gs : List (Group F)) (M n : Nat)
    (hd : gs.Pairwise (fun a b => a.1 ≠ b.1))
    (hi : ∀ g ∈ gs, g.2.Pairwise (fun a b => a.2 ≠ b.2))
    (hsize : ∀ g ∈ gs, g.2.length ≤ M)
    (hbudget : M + gs.length ≤ n+1)
    (hz : ∀ l k, 2*l+k ≤ 2*(n-1) → mixedMoment gs l k = 0) :
    ∀ g ∈ gs, ∀ w ∈ g.2, w.1 = 0 := by
  apply grouped_rigidity gs M hd hi hsize
  intro l hl k hk
  apply hz
  omega

#print axioms grouped_total_bound
#print axioms vandermonde_zero

end TailVandermonde
