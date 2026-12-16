import Std

namespace CatenaryPulse40

/-- The arithmetic used by the period proof: starts of fixed-length high pulses. -/
def high (Q : Nat → Int) (H q : Int) : Prop :=
  ∃ n : Nat, Q n <= q ∧ q < Q n+H

def start (Q : Nat → Int) (H q : Int) : Prop := high Q H q ∧ ¬ high Q H (q-1)

theorem separated (Q : Nat → Int) (H : Int)
    (gap : ∀ i, Q i+H < Q (i+1)) (hH : 0 < H) :
    ∀ i j, i<j → Q i+H < Q j := by
  intro i j hij
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases he : i=j
    · subst j
      exact gap i
    · have h := ih (by omega)
      have g := gap j
      omega

theorem start_iff (Q : Nat → Int) (H q : Int)
    (gap : ∀ i, Q i+H < Q (i+1)) (hH : 0 < H) :
    start Q H q ↔ ∃ n : Nat, q=Q n := by
  constructor
  · rintro ⟨⟨n,h1,h2⟩,hn⟩
    refine ⟨n, ?_⟩
    by_cases he : q=Q n
    · exact he
    · exfalso
      exact hn ⟨n,by omega,by omega⟩
  · rintro ⟨n,hn⟩
    subst q
    refine ⟨⟨n,by omega,by omega⟩,?_⟩
    rintro ⟨m,hm1,hm2⟩
    have sm := separated Q H gap hH
    by_cases hmn : m<n
    · have hh := sm m n hmn
      omega
    · by_cases he : m=n
      · subst m
        omega
      · have hh := sm n m (by omega)
        omega

theorem starts_periodic (Q : Nat → Int) (H p N : Int)
    (gap : ∀ i, Q i+H < Q (i+1)) (hH : 0 < H)
    (per : ∀ q, N <= q → (high Q H q ↔ high Q H (q+p))) :
    ∀ q, N+1 <= q → ((∃ n : Nat, q=Q n) ↔ (∃ n : Nat, q+p=Q n)) := by
  intro q hq
  rw [← start_iff Q H q gap hH, ← start_iff Q H (q+p) gap hH]
  unfold start
  have h1 := per q (by omega)
  have h2 := per (q-1) (by omega)
  have he : q-1+p=q+p-1 := by omega
  rw [he] at h2
  exact and_congr h1 (not_congr h2)

/-- An eventual translation symmetry of the range of a strictly increasing
sequence has constant index offset. This is the order-theoretic step, not a
hypothesis that the q-layer starts themselves have the claimed period. -/
theorem range_period_gives_shift (Q : Nat → Int) (p N : Int) (i0 : Nat)
    (hp : 0 < p) (h0 : N <= Q i0)
    (inc : ∀ i j, i<j → Q i<Q j)
    (per : ∀ q, N <= q → ((∃ n : Nat, q=Q n) ↔ (∃ n : Nat, q+p=Q n))) :
    ∃ j : Nat, 0<j ∧ ∀ i, i0<=i → Q (i+j)=Q i+p := by
  have hle : ∀ i j, i<=j → Q i<=Q j := by
    intro i j h
    by_cases h' : i<j
    · have := inc i j h'
      omega
    · have : i=j := by omega
      subst j
      omega
  have href : ∀ i j, Q i<Q j → i<j := by
    intro i j h
    by_cases hij : i<j
    · exact hij
    · have := hle j i (by omega)
      omega
  obtain ⟨t,ht⟩ := (per (Q i0) h0).1 ⟨i0,rfl⟩
  have ht0 : i0<t := href i0 t (by omega)
  let j := t-i0
  refine ⟨j,by dsimp [j]; omega,?_⟩
  have base : Q (i0+j)=Q i0+p := by
    have he : i0+j=t := by dsimp [j]; omega
    rw [he]
    exact ht.symm
  have step : ∀ i, i0<=i → Q (i+j)=Q i+p → Q (i+1+j)=Q (i+1)+p := by
    intro i hi h
    have hN : N<=Q i := by have := hle i0 i hi; omega
    have hN1 : N<=Q (i+1) := by have := inc i (i+1) (by omega); omega
    obtain ⟨t',ht'⟩ := (per (Q (i+1)) hN1).1 ⟨i+1,rfl⟩
    have hlt : i+j<t' := by
      apply href
      have := inc i (i+1) (by omega)
      omega
    have heq : t'=i+j+1 := by
      by_cases he : t'=i+j+1
      · exact he
      · exfalso
        have ha := inc (i+j) (i+j+1) (by omega)
        have hb := inc (i+j+1) t' (by omega)
        let x := Q (i+j+1)-p
        have hN' : N<=x := by dsimp [x]; omega
        obtain ⟨u,hu⟩ := (per x hN').2 ⟨i+j+1,by dsimp [x]; omega⟩
        have hu1 : i<u := href i u (by dsimp [x] at hu; omega)
        have hu2 : u<i+1 := href u (i+1) (by dsimp [x] at hu; omega)
        omega
    have hh : i+1+j=t' := by omega
    rw [hh]
    exact ht'.symm
  intro i hi
  have H : ∀ b : Nat, Q (i0+b+j)=Q (i0+b)+p := by
    intro b
    induction b with
    | zero => simpa using base
    | succ b ih =>
      have hh := step (i0+b) (by omega) ih
      simpa [Nat.add_assoc] using hh
  have he : i=i0+(i-i0) := by omega
  rw [he]
  exact H _

theorem pulses_force_shift (Q : Nat → Int) (H p N : Int) (i0 : Nat)
    (hH : 0 < H) (hp : 0 < p) (h0 : N+1 <= Q i0)
    (gap : ∀ i, Q i+H<Q (i+1))
    (per : ∀ q, N<=q → (high Q H q ↔ high Q H (q+p))) :
    ∃ j : Nat, 0<j ∧ ∀ i, i0<=i → Q (i+j)=Q i+p := by
  have inc : ∀ i j, i<j → Q i<Q j := by
    intro i j hij
    have := separated Q H gap hH i j hij
    omega
  exact range_period_gives_shift Q p (N+1) i0 hp h0 inc
    (starts_periodic Q H p N gap hH per)

end CatenaryPulse40
#print axioms CatenaryPulse40.separated
#print axioms CatenaryPulse40.start_iff
#print axioms CatenaryPulse40.starts_periodic
#print axioms CatenaryPulse40.range_period_gives_shift
#print axioms CatenaryPulse40.pulses_force_shift
