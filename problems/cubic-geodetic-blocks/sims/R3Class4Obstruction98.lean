import Std.Tactic

/-! Discrete components of the all-r class-4-free exclusion.
The graph-theoretic overlap bijections, saturation-to-state correspondence,
and convex-cycle/geodesic interpretation are proved in the manuscript.
No graph-theoretic conclusion is introduced as a Lean axiom. -/
namespace R3Class4Obstruction98

/-- Iterated equal splitting implies the exact power-of-two divisor. -/
theorem iteratedSplit (N : Nat → Nat) (k : Nat)
    (h : ∀ j, j < k → N j = 2 * N (j+1)) :
    N 0 = 2^k * N k := by
  have aux : ∀ i, i ≤ k → N 0 = 2^i * N i := by
    intro i hi
    induction i with
    | zero => simp
    | succ i ih =>
      have hi' : i ≤ k := by omega
      have hs := h i (by omega)
      calc
        N 0 = 2^i * N i := ih hi'
        _ = 2^i * (2 * N (i+1)) := by rw [← hs]
        _ = 2^(i+1) * N (i+1) := by rw [Nat.pow_succ, Nat.mul_assoc]
  exact aux k (Nat.le_refl k)

/-- Write a=2^(r-5), q0=a*t. Packing gives t≤2, and the 5-divisibility
of the all-unmarked cycle count eliminates t=1. -/
theorem saturate (a t q0 n : Nat) (ha : 0 < a) (hq : q0=a*t)
    (hpos : 0 < q0) (hbound : q0 ≤ 2*a)
    (hn : n+2+12*q0=192*a) (h5 : n%5=0) :
    q0=2*a := by
  have htm : t ≤ 2 := by
    by_cases ht : t ≤ 2
    · exact ht
    · have ht' : 3 ≤ t := by omega
      have hb : 3*a ≤ q0 := by
        calc
          3*a = a*3 := Nat.mul_comm 3 a
          _ ≤ a*t := Nat.mul_le_mul_left a ht'
          _ = q0 := hq.symm
      omega
  have htpos : 0 < t := by
    by_cases ht : t=0
    · simp [ht] at hq
      omega
    · omega
  have ht2 : t=2 := by
    by_cases ht : t=1
    · simp [ht] at hq
      omega
    · omega
  rw [hq, ht2, Nat.mul_comm]

/-- The arithmetic consequence of the cyclic all-active class-3 law:
three consecutive half-step H1 bits sum to one. In ordinary coordinates
(ordinary step = 2 half-steps), a one is followed by two zeros. -/
theorem girthTSS (z : Int → Nat) (t g i : Int)
    (hp : ∀ j, z (j+g)=z j) (ht : 2*t=g+1)
    (h : ∀ j, z j + z (j+t) + z (j+2*t)=1)
    (hi : z i=1) : z (i+1)=0 ∧ z (i+2)=0 := by
  have h1 := h i
  have h2 := h (i+t)
  have h3 := h (i+2*t)
  have e1 : i+t+t=i+2*t := by omega
  have e2 : i+t+2*t=i+3*t := by omega
  have e3 : i+2*t+t=i+3*t := by omega
  have e4 : i+2*t+2*t=i+4*t := by omega
  rw [e1,e2] at h2
  rw [e3,e4] at h3
  have z2 : z (i+2*t)=0 := by omega
  have z4 : z (i+4*t)=0 := by omega
  have p1 := hp (i+1)
  have e5 : i+1+g=i+2*t := by omega
  rw [e5] at p1
  have p2 := hp (i+2)
  have p3 := hp (i+2+g)
  have e6 : i+2+g+g=i+4*t := by omega
  rw [e6] at p3
  omega

/-- With one track through every length-(r-2) state, an r-window is
unmarked exactly when both transitions are T (encoded as 1).
The ordinary mixed-Q mark word 00111 repeated forces TTTSS. -/
theorem q2TTTSS (b c : Int → Nat) (i : Int)
    (bit : ∀ j, b j ≤ 1)
    (mark : ∀ j, c j=0 ↔ b j + b (j+1)=2)
    (h0 : c i=0) (h1 : c (i+1)=0)
    (h2 : c (i+2)=1) (h4 : c (i+4)=1) (h5 : c (i+5)=0) :
    b i=1 ∧ b (i+1)=1 ∧ b (i+2)=1 ∧ b (i+3)=0 ∧ b (i+4)=0 := by
  have p0 := (mark i).mp h0
  have p1 := (mark (i+1)).mp h1
  have p5 := (mark (i+5)).mp h5
  have e1 : i+1+1=i+2 := by omega
  have e2 : i+2+1=i+3 := by omega
  have e4 : i+4+1=i+5 := by omega
  have e5 : i+5+1=i+6 := by omega
  rw [e1] at p1
  rw [e5] at p5
  have n2 : b (i+2)+b (i+3) ≠ 2 := by
    intro H
    have H' := (mark (i+2)).mpr (by rwa [e2])
    omega
  have n4 : b (i+4)+b (i+5) ≠ 2 := by
    intro H
    have H' := (mark (i+4)).mpr (by rwa [e4])
    omega
  have b0 := bit i
  have b1 := bit (i+1)
  have b2 := bit (i+2)
  have b3 := bit (i+3)
  have b4 := bit (i+4)
  have b5 := bit (i+5)
  have b6 := bit (i+6)
  omega

/-- The deterministic transition obstruction at the graph-to-word
interface. Here Active x a b means the r-window starting at state x
with two transitions a,b lies on a (g+2)-cycle. GeoTSS x is the
(r+1)-window starting at x with transitions T,S,S being geodesic.
The F2 word TTTSS gives SS active at T^3 x and TSS geodesic at T^2 x.
Mixed windows are active by the H1 rule. Surjectivity of T makes every
marked window active. The all-active class-3 girth law above makes TSS
nongedetic, because the T extension has a unique girth cycle and S is
the only H2 extension. The last implication is the explicit analytic
bridge, rather than a claimed formalization of arbitrary cubic graphs. -/
theorem transitionObstruction {State : Type} (T : State → State)
    (Active : State → Nat → Nat → Prop) (GeoTSS : State → Prop)
    (x0 : State)
    (surj : ∀ y, ∃ x, T x=y)
    (mixed : ∀ x, Active x 1 0 ∧ Active x 0 1)
    (q2 : ∀ x, Active (T (T (T x))) 0 0 ∧ GeoTSS (T (T x)))
    (girth : (∀ x a b, a+b≤1 → Active x a b) → ∀ x, ¬GeoTSS x) : False := by
  have allSS : ∀ y, Active y 0 0 := by
    intro y
    obtain ⟨x1,h1⟩ := surj y
    obtain ⟨x2,h2⟩ := surj x1
    obtain ⟨x3,h3⟩ := surj x2
    have H := (q2 x3).1
    rw [h3,h2,h1] at H
    exact H
  have allMarked : ∀ x a b, a+b≤1 → Active x a b := by
    intro x a b hab
    have h : (a=0 ∧ b=0) ∨ (a=1 ∧ b=0) ∨ (a=0 ∧ b=1) := by omega
    rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact allSS x
    · exact (mixed x).1
    · exact (mixed x).2
  exact girth allMarked (T (T x0)) (q2 x0).2

#print axioms iteratedSplit
#print axioms saturate
#print axioms girthTSS
#print axioms q2TTTSS
#print axioms transitionObstruction
end R3Class4Obstruction98
