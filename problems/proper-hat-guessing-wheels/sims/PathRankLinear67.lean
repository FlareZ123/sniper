import Std

namespace PathRankLinear67

set_option maxHeartbeats 1000000

abbrev Vec (n : Nat) := Fin n → Rat
abbrev Mat (n : Nat) := Fin n → Vec n

/-- Finite sum, with no imported linear-algebra axioms. -/
def fs : {n : Nat} → (Fin n → Rat) → Rat
  | 0, _ => 0
  | n+1, f => f 0 + fs (fun i : Fin n => f i.succ)

@[simp] theorem fs_zero (f : Fin 0 → Rat) : fs f = 0 := rfl
@[simp] theorem fs_succ {n : Nat} (f : Fin (n+1) → Rat) :
    fs f = f 0 + fs (fun i : Fin n => f i.succ) := rfl

theorem fs_congr {f g : Fin n → Rat} (h : ∀ i, f i = g i) : fs f = fs g := by
  rw [show f = g from funext h]

@[simp] theorem fs_const (n : Nat) (c : Rat) : fs (fun _ : Fin n => c) = (n : Rat)*c := by
  induction n with
  | zero => simp [fs]
  | succ n ih =>
    rw [fs_succ, ih, Rat.natCast_add]
    grind

theorem fs_add {n : Nat} (f g : Fin n → Rat) :
    fs (fun i => f i + g i) = fs f + fs g := by
  induction n with
  | zero => simp [fs] <;> grind
  | succ n ih =>
    rw [fs_succ, fs_succ f, fs_succ g, ih]
    grind

theorem fs_sub {n : Nat} (f g : Fin n → Rat) :
    fs (fun i => f i - g i) = fs f - fs g := by
  induction n with
  | zero => simp [fs] <;> grind
  | succ n ih =>
    rw [fs_succ, fs_succ f, fs_succ g, ih]
    grind

theorem fs_mul_left {n : Nat} (c : Rat) (f : Fin n → Rat) :
    fs (fun i => c * f i) = c * fs f := by
  induction n with
  | zero => simp [fs]
  | succ n ih =>
    rw [fs_succ, fs_succ f, ih]
    grind

theorem fs_mul_right {n : Nat} (c : Rat) (f : Fin n → Rat) :
    fs (fun i => f i * c) = fs f * c := by
  induction n with
  | zero => simp [fs]
  | succ n ih =>
    rw [fs_succ, fs_succ f, ih]
    grind

theorem fs_swap {n m : Nat} (f : Fin n → Fin m → Rat) :
    fs (fun i => fs (f i)) = fs (fun j => fs (fun i => f i j)) := by
  induction n with
  | zero => simp [fs, fs_const]
  | succ n ih =>
    rw [fs_succ]
    have h : (fun j => fs (fun i => f i j)) =
        (fun j => f 0 j + fs (fun i : Fin n => f i.succ j)) := rfl
    rw [h, fs_add, ih]

theorem fs_delta {n : Nat} (j : Fin n) (f : Fin n → Rat) :
    fs (fun i => if i = j then f i else 0) = f j := by
  induction n with
  | zero => exact Fin.elim0 j
  | succ n ih =>
    refine Fin.cases ?_ (fun j => ?_) j
    · rw [fs_succ]
      have h : ∀ i : Fin n, i.succ ≠ 0 := Fin.succ_ne_zero
      simp [h,fs_const,Rat.add_zero]
    · rw [fs_succ]
      have hh : (0 : Fin (n+1)) ≠ j.succ := Ne.symm (Fin.succ_ne_zero j)
      simp only [hh, if_false, Rat.zero_add, Fin.succ_inj]
      exact ih j (fun i => f i.succ)

def delta {n : Nat} (j : Fin n) (i : Fin n) : Rat := if i=j then 1 else 0

theorem fs_delta_mul {n : Nat} (j : Fin n) (f : Vec n) :
    fs (fun i => delta j i * f i) = f j := by
  calc
    _ = fs (fun i => if i = j then f i else 0) := by
      apply fs_congr
      intro i
      by_cases h : i=j <;> simp [delta,h]
    _ = _ := fs_delta j f

/-- A family is independent if only zero coefficients give the zero vector. -/
def Indep {k n : Nat} (v : Fin k → Vec n) : Prop :=
  ∀ c : Vec k, (∀ j, fs (fun i => c i * v i j) = 0) → ∀ i, c i = 0

def Span {k n : Nat} (v : Fin k → Vec n) (w : Vec n) : Prop :=
  ∃ c : Vec k, ∀ j, fs (fun i => c i * v i j) = w j

theorem coeff_unique {k n : Nat} {v : Fin k → Vec n} (h : Indep v)
    (c d : Vec k) (he : ∀ j, fs (fun i => c i * v i j) = fs (fun i => d i * v i j)) : c=d := by
  have hz : ∀ j, fs (fun i => (c i-d i)*v i j) = 0 := by
    intro j
    calc
      _ = fs (fun i => c i*v i j-d i*v i j) := by
        apply fs_congr; intro i; grind
      _ = _ := by rw [fs_sub,he]; grind
  funext i
  have hi := h (fun i => c i-d i) hz i
  grind

def consVec {k n : Nat} (w : Vec n) (v : Fin k → Vec n) : Fin (k+1) → Vec n := Fin.cases w v

theorem indep_cons {k n : Nat} {v : Fin k → Vec n} {w : Vec n}
    (hv : Indep v) (hw : ¬ Span v w) : Indep (consVec w v) := by
  intro c hc i
  have h0 : c 0 = 0 := by
    by_cases hz : c 0=0
    · exact hz
    · exfalso
      apply hw
      refine ⟨fun i => (-1 / c 0) * c i.succ, ?_⟩
      intro j
      have hj := hc j
      change c 0*w j + fs (fun i : Fin k => c i.succ*v i j) = 0 at hj
      calc
        _ = fs (fun i : Fin k => (-1/c 0)*(c i.succ*v i j)) := by
          apply fs_congr; intro i; grind
        _ = (-1/c 0)*fs (fun i : Fin k => c i.succ*v i j) := fs_mul_left _ _
        _ = w j := by grind
  have ht : ∀ j, fs (fun i : Fin k => c i.succ*v i j) = 0 := by
    intro j
    have hj := hc j
    change c 0*w j + fs (fun i : Fin k => c i.succ*v i j) = 0 at hj
    grind
  refine Fin.cases h0 (fun j => ?_) i
  exact hv (fun i => c i.succ) ht j

def swap {n : Nat} (a b x : Fin n) : Fin n := if x=a then b else if x=b then a else x

theorem swap_inv {n : Nat} (a b x : Fin n) : swap a b (swap a b x) = x := by
  by_cases hab : a=b
  · subst b; by_cases h : x=a <;> simp [swap,h]
  · by_cases hxa : x=a
    · subst x; simp [swap,hab,Ne.symm hab]
    · by_cases hxb : x=b
      · subst x; simp [swap,hab,Ne.symm hab]
      · simp [swap,hxa,hxb]

theorem indep_nonzero {k n : Nat} {v : Fin k → Vec n} (hv : Indep v) (i : Fin k) :
    ∃ j, v i j ≠ 0 := by
  classical
  by_cases h : ∃ j, v i j ≠ 0
  · exact h
  · exfalso
    have hz : ∀ j, fs (fun l => delta i l * v l j) = 0 := by
      intro j
      rw [fs_delta_mul]
      by_cases hj : v i j = 0
      · exact hj
      · exact False.elim (h ⟨j,hj⟩)
    have hh := hv (delta i) hz i
    simp [delta] at hh

/-- Elementary pivot elimination: no independent family is larger than
    the ambient coordinate dimension. -/
theorem indep_dim {k n : Nat} (v : Fin k → Vec n) (hv : Indep v) : k ≤ n := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => omega
    | succ k =>
      obtain ⟨j,_⟩ := indep_nonzero hv 0
      exact Fin.elim0 j
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k =>
      obtain ⟨p,hp⟩ := indep_nonzero hv 0
      let u : Fin (k+1) → Vec (n+1) := fun i j => v i (swap 0 p j)
      have hu : Indep u := by
        intro c hc i
        apply hv c _ i
        intro j
        have hj := hc (swap 0 p j)
        simpa [u,swap_inv] using hj
      have hU : u 0 0 ≠ 0 := by simpa [u,swap] using hp
      let w : Fin k → Vec n := fun i j => u i.succ j.succ - (u i.succ 0 / u 0 0)*u 0 j.succ
      have hw : Indep w := by
        intro c hc i
        let g : Fin k → Rat := fun l => c l * (u l.succ 0 / u 0 0)
        let d : Vec (k+1) := Fin.cases (-fs g) c
        have hd : ∀ j, fs (fun l => d l*u l j) = 0 := by
          intro j
          have hform : fs (fun l => d l*u l j) =
              -(fs g)*u 0 j + fs (fun l : Fin k => c l*u l.succ j) := rfl
          rw [hform]
          refine Fin.cases ?_ (fun j => ?_) j
          · have he : fs (fun l : Fin k => c l*u l.succ 0) = fs g*u 0 0 := by
              rw [← fs_mul_right]
              apply fs_congr
              intro l
              dsimp [g]
              have h := Rat.div_mul_cancel (a := u l.succ 0) hU
              grind
            rw [he]
            grind
          · have he : fs (fun l : Fin k => c l*w l j) =
                fs (fun l : Fin k => c l*u l.succ j.succ) - fs g*u 0 j.succ := by
              rw [← fs_mul_right, ← fs_sub]
              apply fs_congr
              intro l
              dsimp [w,g]
              grind
            have hj := hc j
            rw [he] at hj
            grind
        exact hu d hd i.succ
      have hk := ih w hw
      omega


def rowMul (v : Vec n) (P : Mat n) : Vec n := fun j => fs (fun i => v i * P i j)
def matMul (A B : Mat n) : Mat n := fun i => rowMul (A i) B
def tr (P : Mat n) : Rat := fs (fun i => P i i)

theorem rowMul_assoc (v : Vec n) (A B : Mat n) :
    rowMul (rowMul v A) B = rowMul v (matMul A B) := by
  funext j
  unfold rowMul matMul
  calc
    _ = fs (fun k => fs (fun i => (v i*A i k)*B k j)) := by
      apply fs_congr; intro k; rw [fs_mul_right]
    _ = fs (fun i => fs (fun k => (v i*A i k)*B k j)) := fs_swap _
    _ = _ := by
      apply fs_congr; intro i; unfold rowMul; rw [←fs_mul_left]
      apply fs_congr; intro k; grind

theorem rowMul_delta (P : Mat n) (i : Fin n) : rowMul (delta i) P = P i := by
  funext j
  exact fs_delta_mul i (fun k => P k j)

def RowImage (P : Mat n) (v : Vec n) : Prop := ∃ w : Vec n, rowMul w P = v

/-- If an independent fixed family spans every row, trace is its size.
    This proves the trace/rank step directly, without a rank library. -/
theorem trace_of_span_fixed {k n : Nat} (P : Mat n) (v : Fin k → Vec n)
    (hi : Indep v) (hf : ∀ i, rowMul (v i) P = v i)
    (hs : ∀ j, Span v (P j)) : tr P = (k : Rat) := by
  classical
  let C : Fin n → Vec k := fun j => Classical.choose (hs j)
  have hC : ∀ j z, fs (fun l => C j l*v l z) = P j z :=
    fun j => Classical.choose_spec (hs j)
  have hd : ∀ i l, fs (fun j => v i j*C j l) = delta i l := by
    intro i l
    have he : (fun l => fs (fun j => v i j*C j l)) = delta i := by
      apply coeff_unique hi
      intro z
      calc
        _ = fs (fun l => fs (fun j => (v i j*C j l)*v l z)) := by
          apply fs_congr; intro l; rw [fs_mul_right]
        _ = fs (fun j => fs (fun l => (v i j*C j l)*v l z)) := fs_swap _
        _ = fs (fun j => v i j * fs (fun l => C j l*v l z)) := by
          apply fs_congr; intro j; rw [←fs_mul_left]
          apply fs_congr; intro l; grind
        _ = fs (fun j => v i j*P j z) := by
          apply fs_congr; intro j; rw [hC]
        _ = v i z := congrFun (hf i) z
        _ = _ := (fs_delta_mul i (fun l => v l z)).symm
    exact congrFun he l
  unfold tr
  calc
    _ = fs (fun j => fs (fun l => C j l*v l j)) := by
      apply fs_congr; intro j; exact (hC j j).symm
    _ = fs (fun l => fs (fun j => C j l*v l j)) := fs_swap _
    _ = fs (fun l : Fin k => 1) := by
      apply fs_congr; intro l
      calc
        _ = fs (fun j => v l j*C j l) := by
          apply fs_congr; intro j; grind
        _ = delta l l := hd l l
        _ = 1 := by simp [delta]
    _ = _ := by rw [fs_const]; simp

/-- When the trace differs from the size of a fixed independent family,
    some row is outside its span and extends it by one. -/
theorem extend_indep {k n : Nat} (P : Mat n) (v : Fin k → Vec n)
    (hi : Indep v) (hf : ∀ i, rowMul (v i) P = v i)
    (ht : tr P ≠ (k : Rat)) :
    ∃ w : Fin (k+1) → Vec n, Indep w ∧ ∀ i, RowImage P (w i) := by
  classical
  have h : ∃ j, ¬ Span v (P j) := by
    apply Classical.byContradiction
    intro hn
    apply ht
    apply trace_of_span_fixed P v hi hf
    intro j
    apply Classical.byContradiction
    intro hnj
    exact hn ⟨j,hnj⟩
  obtain ⟨j,hj⟩ := h
  refine ⟨consVec (P j) v, indep_cons hi hj, ?_⟩
  intro i
  refine Fin.cases ?_ (fun l => ?_) i
  · exact ⟨delta j,rowMul_delta P j⟩
  · exact ⟨v l,hf l⟩

/-- Fully general finite-dimensional obstruction: a chain of n+1
    matrices whose successive products equal the preceding matrix cannot
    have trace different from the step index at every step. -/
theorem trace_chain_impossible {n : Nat} (P : Nat → Mat n)
    (hm : ∀ i, i<n → matMul (P i) (P (i+1)) = P i)
    (ht : ∀ i, i≤n → tr (P i) ≠ (i : Rat)) : False := by
  have h : ∀ i, i≤n → ∃ v : Fin (i+1) → Vec n, Indep v ∧ ∀ j, RowImage (P i) (v j) := by
    intro i
    induction i with
    | zero =>
      intro hi
      let v : Fin 0 → Vec n := Fin.elim0
      exact extend_indep (P 0) v (fun _ _ j => Fin.elim0 j) (fun j => Fin.elim0 j) (ht 0 hi)
    | succ i ih =>
      intro hi
      obtain ⟨v,hv,hrow⟩ := ih (by omega)
      have hf : ∀ j, rowMul (v j) (P (i+1)) = v j := by
        intro j
        obtain ⟨u,hu⟩ := hrow j
        rw [←hu, rowMul_assoc, hm i (by omega)]
      exact extend_indep (P (i+1)) v hv hf (ht (i+1) hi)
  obtain ⟨v,hv,_⟩ := h n (by omega)
  have := indep_dim v hv
  omega

#print axioms indep_dim
#print axioms trace_of_span_fixed
#print axioms trace_chain_impossible

end PathRankLinear67
