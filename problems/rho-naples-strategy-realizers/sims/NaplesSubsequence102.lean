import Std

namespace NaplesSubsequence102

/-- The literal left-first, then forward search. -/
def Fwd (H : Nat → Prop) (a p : Nat) : Prop :=
  H p ∧ a≤p ∧ ∀ z, H z → a≤z → p≤z

def Back (H : Nat → Prop) (a r p : Nat) : Prop :=
  H p ∧ p≤a ∧ a-p≤r ∧ ∀ z, H z → z≤a → a-z≤r → z≤p

def Naples (H : Nat → Prop) (a r p : Nat) : Prop :=
  Back H a r p ∨ ((∀ z, H z → z≤a → r<a-z) ∧ Fwd H a p)

/-- A spot left free is a barrier: the preference and chosen destination
    lie on the same side of it. -/
theorem free_barrier {H : Nat → Prop} {a r p h : Nat}
    (hp : Naples H a r p) (hh : H h) (hne : p≠h) :
    (a<h ↔ p<h) ∧ (h<a ↔ h<p) := by
  rcases hp with hb | hf
  · have hpa := hb.2.1
    have hdist := hb.2.2.1
    have hn : ¬ (p<h ∧ h≤a) := by
      intro hc
      have hh' := hb.2.2.2 h hh hc.2 (by omega)
      omega
    omega
  · have hap := hf.2.2.1
    have hn : ¬ (a≤h ∧ h<p) := by
      intro hc
      have hh' := hf.2.2.2 h hh hc.1
      omega
    omega

/-- With one free spot p, the last car chooses p iff a≤p+r. -/
theorem last_hole_choice (a r p : Nat) :
    Naples (fun z => z=p) a r p ↔ a≤p+r := by
  constructor
  · intro h
    rcases h with hb | hf
    · have h1 := hb.2.1
      have h2 := hb.2.2.1
      omega
    · have h1 := hf.2.2.1
      omega
  · intro h
    by_cases hpa : p≤a
    · left
      exact ⟨rfl,hpa,by omega,fun z hz _ _ => by omega⟩
    · right
      constructor
      · intro z hz hza
        omega
      · exact ⟨rfl,by omega,fun z hz _ => by omega⟩

/-- Count valid preferences in [1,m] for an upper-bound condition. -/
def prefCount (m b : Nat) : Nat := ((List.range m).filter (fun x => x+1≤b)).length

theorem prefCount_eq_min (m b : Nat) : prefCount m b = min m b := by
  induction m with
  | zero => simp [prefCount]
  | succ m ih =>
    simp only [prefCount,List.range_succ,List.filter_append,List.length_append] at *
    by_cases h : m+1≤b
    · simp [h,ih]; omega
    · simp [h,ih]; omega

/-- Index-subsequence weighted sum (duplicates of data values are retained,
    because each head inclusion/exclusion is a distinct index choice). -/
def subSum {α : Type} (f : List α → Nat) : List α → Nat → Nat
  | [],0 => f []
  | [],_+1 => 0
  | _::_,0 => f []
  | x::xs,k+1 => subSum f xs (k+1) + subSum (fun ys => f (x::ys)) xs k

def binom : Nat → Nat → Nat
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => binom n k + binom n (k+1)

theorem subSum_zero {α : Type} (f : List α → Nat) (xs : List α) :
    subSum f xs 0=f [] := by cases xs <;> rfl

theorem subSum_add {α : Type} (xs : List α) (k : Nat) (f g : List α → Nat) :
    subSum (fun ys => f ys+g ys) xs k = subSum f xs k+subSum g xs k := by
  induction xs generalizing k f g with
  | nil => cases k <;> simp [subSum]
  | cons x xs ih =>
    cases k with
    | zero => rfl
    | succ k => simp only [subSum,ih]; omega

theorem subSum_const {α : Type} (xs : List α) (k c : Nat) :
    subSum (fun _ => c) xs k = binom xs.length k*c := by
  induction xs generalizing k with
  | nil => cases k <;> simp [subSum,binom]
  | cons x xs ih => cases k <;> simp [subSum,binom,ih,Nat.add_mul,Nat.add_comm]

theorem subSum_too_long {α : Type} (xs : List α) (k : Nat) (f : List α → Nat)
    (h : xs.length<k) : subSum f xs k=0 := by
  induction xs generalizing k f with
  | nil => cases k <;> simp_all [subSum]
  | cons x xs ih =>
    cases k with
    | zero => simp at h
    | succ k =>
      have hk : xs.length<k := by simp at h; omega
      have hk' : xs.length<k+1 := by omega
      simp [subSum,ih (k+1) f hk',ih k (fun ys => f (x::ys)) hk]

theorem subSum_full {α : Type} (xs : List α) (f : List α → Nat) :
    subSum f xs xs.length=f xs := by
  induction xs generalizing f with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.length_cons,subSum]
    rw [subSum_too_long xs (xs.length+1) f (by omega),ih]
    simp

theorem subSum_congr {α : Type} (xs : List α) (k : Nat) (f g : List α → Nat)
    (h : ∀ ys, ys.length=k → f ys=g ys) : subSum f xs k=subSum g xs k := by
  induction xs generalizing k f g with
  | nil => cases k with
    | zero => exact h [] rfl
    | succ k => rfl
  | cons x xs ih =>
    cases k with
    | zero => exact h [] rfl
    | succ k =>
      simp only [subSum]
      rw [ih (k+1) f g h,ih k (fun ys => f (x::ys)) (fun ys => g (x::ys))]
      intro ys hy
      exact h (x::ys) (by simp [hy])

/-- Double counting nested index-subsets: choose k+q indices, then k of
    them, versus first choose the k weighted indices and q more from the
    complement.  This is the essential aggregation eliminating exponential
    subsequence enumeration. -/
theorem nested_subSum {α : Type} (xs : List α) (k q : Nat) (f : List α → Nat) :
    subSum (fun js => subSum f js k) xs (k+q) =
      binom (xs.length-k) q * subSum f xs k := by
  induction xs generalizing k q f with
  | nil =>
    cases k <;> cases q <;> simp [subSum,binom]
  | cons x xs ih =>
    cases k with
    | zero => simp [subSum_zero,subSum_const]
    | succ k =>
      cases q with
      | zero =>
        simp only [Nat.add_zero,binom,Nat.one_mul]
        apply subSum_congr
        intro ys hy
        rw [← hy]
        exact subSum_full ys f
      | succ q =>
        have e1 : k+1+(q+1)=(k+1+q)+1 := by omega
        rw [e1]
        simp only [subSum]
        -- Rewrite the nested sum on the include-head branch as a sum of
        -- excluding and including x within the inner selection.
        rw [subSum_add]
        have e2 : k+1+q=k+(q+1) := by omega
        have h1 := ih (k+1) (q+1) f
        rw [e1] at h1
        rw [h1]
        rw [ih (k+1) q f]
        rw [e2,ih k (q+1) (fun ys => f (x::ys))]
        simp only [List.length_cons]
        have en : xs.length+1-(k+1)=xs.length-k := by omega
        rw [en]
        by_cases h : xs.length<k+1
        · rw [subSum_too_long xs (k+1) f h]
          simp
        · have e : xs.length-k = (xs.length-(k+1))+1 := by omega
          have hB : binom (xs.length-k) (q+1) = binom (xs.length-(k+1)) q + binom (xs.length-(k+1)) (q+1) := by
            rw [e,binom]
          rw [Nat.mul_add,hB]
          simp only [Nat.add_mul]
          ac_rfl

/-- The append partition corresponds to excluding or including the new
    largest index in a fixed-size subsequence. -/
theorem subSum_append_one {α : Type} (xs : List α) (b : α) (j : Nat)
    (f : List α → Nat) :
    subSum f (xs++[b]) (j+1) = subSum f xs (j+1) + subSum (fun ys => f (ys++[b])) xs j := by
  induction xs generalizing j f with
  | nil => cases j <;> simp [subSum]
  | cons x xs ih =>
    cases j with
    | zero =>
      simp only [List.cons_append,subSum,subSum_zero]
      rw [ih 0 f]
      simp [subSum_zero]
      omega
    | succ j =>
      simp only [List.cons_append,subSum]
      rw [ih (j+1) f,ih j (fun ys => f (x::ys))]
      omega

theorem subSum_mul {α : Type} (xs : List α) (k c : Nat) (f : List α → Nat) :
    subSum (fun ys => c*f ys) xs k = c*subSum f xs k := by
  induction xs generalizing k f with
  | nil => cases k <;> simp [subSum]
  | cons x xs ih => cases k <;> simp [subSum,ih,Nat.mul_add]

def sumN (n : Nat) (f : Nat → Nat) : Nat := ((List.range n).map f).sum

theorem sumN_succ (n : Nat) (f : Nat → Nat) : sumN (n+1) f=sumN n f+f n := by
  simp [sumN,List.range_succ,List.map_append,List.sum_append]

theorem sumN_congr (n : Nat) (f g : Nat → Nat) (h : ∀ k, k<n → f k=g k) :
    sumN n f=sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumN_succ,sumN_succ,ih,h n (by omega)]
    intro k hk
    exact h k (by omega)

theorem subSum_sumN {α : Type} (xs : List α) (j n : Nat) (g : Nat → List α → Nat) :
    subSum (fun ys => sumN n (fun k => g k ys)) xs j =
      sumN n (fun k => subSum (g k) xs j) := by
  induction n with
  | zero => simp [sumN,subSum_const]
  | succ n ih =>
    simp only [sumN_succ]
    rw [subSum_add,ih]

/-- Universal cubic subsequence aggregation theorem, for any numerical
    last-element kernel W and function f satisfying the unaggregated
    last-element recurrence.  The parking decomposition supplies exactly
    this hypothesis, with W(j,k,b)=(min j (k+1+b))*C(j-k-1,j-k-1). -/
theorem aggregate_recurrence {α : Type} (xs : List α) (b : α) (j : Nat)
    (f : List α → Nat) (W : Nat → Nat → α → Nat)
    (hf : ∀ ys, f (ys++[b]) = sumN (ys.length+1) (fun k => W (ys.length+1) k b*subSum f ys k)) :
    subSum f (xs++[b]) (j+1) = subSum f xs (j+1) +
      sumN (j+1) (fun k => W (j+1) k b * binom (xs.length-k) (j-k) * subSum f xs k) := by
  rw [subSum_append_one]
  have he : subSum (fun ys => f (ys++[b])) xs j =
      subSum (fun ys => sumN (j+1) (fun k => W (j+1) k b*subSum f ys k)) xs j := by
    apply subSum_congr
    intro ys hy
    rw [hf,hy]
  rw [he,subSum_sumN]
  congr 1
  apply sumN_congr
  intro k hk
  rw [subSum_mul]
  have hj : k+(j-k)=j := by omega
  have hh := nested_subSum xs k (j-k) f
  rw [hj] at hh
  rw [hh,Nat.mul_assoc]

#print axioms free_barrier
#print axioms last_hole_choice
#print axioms prefCount_eq_min
#print axioms subSum_const
#print axioms subSum_full
#print axioms nested_subSum
#print axioms subSum_append_one
#print axioms aggregate_recurrence
end NaplesSubsequence102
