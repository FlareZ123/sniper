import Std

namespace AnchorLiveness31

structure Params where
  p : Nat → Nat
  lo : Nat → Nat
  hi : Nat → Nat
  lz : Nat → Nat
  uz : Nat → Nat
  parity : ∀ i, p i ≤ 1
  upperParity : ∀ i, uz i % 2 = (p i + p (i+1)) % 2

def Profile := Nat → Nat

def X (P : Params) (s : Profile) (i : Nat) : Nat := P.p i + 2*s i

def Feas (P : Params) (s : Profile) : Prop := ∀ i,
  P.lo i ≤ X P s i ∧ X P s i ≤ P.hi i ∧
  P.lz i ≤ P.uz i ∧ P.lz i ≤ X P s i + X P s (i+1) ∧
  X P s i ≤ X P s (i+1) + P.uz i ∧
  X P s (i+1) ≤ X P s i + P.uz i

def mid (s t : Profile) : Profile := fun i => (s i + t i + 1)/2

def z (P : Params) (s : Profile) (i : Nat) : Nat :=
  min (P.uz i) (X P s i + X P s (i+1))

def d (P : Params) (s : Profile) (i : Nat) : Nat :=
  (X P s i + z P s i - X P s (i+1))/2

def D (P : Params) (s : Profile) : Nat → Nat
  | 0 => 0
  | n+1 => D P s n + d P s n

def Z (P : Params) (s : Profile) : Nat → Nat
  | 0 => 0
  | n+1 => Z P s n + z P s n

theorem midpoint_x (P : Params) (s t : Profile) (i : Nat) :
  X P s i + X P t i ≤ 2*X P (mid s t) i ∧
  2*X P (mid s t) i ≤ X P s i + X P t i + 2 := by
  simp only [X, mid]; omega

theorem mid_feas (P : Params) (s t : Profile) (hs : Feas P s) (ht : Feas P t) :
    Feas P (mid s t) := by
  intro i
  obtain ⟨hl,hu,hlu,hls,hd1,hd2⟩ := hs i
  obtain ⟨hl',hu',_,hls',hd1',hd2'⟩ := ht i
  have hz := P.upperParity i
  have hp := P.parity i
  have hp' := P.parity (i+1)
  simp only [X, mid] at *
  omega

theorem z_bounds (P : Params) (s : Profile) (hs : Feas P s) (i : Nat) :
    P.lz i ≤ z P s i ∧ z P s i ≤ P.uz i ∧
    z P s i ≤ X P s i + X P s (i+1) ∧
    X P s i ≤ X P s (i+1)+z P s i ∧
    X P s (i+1) ≤ X P s i+z P s i := by
  have hi := hs i
  unfold z
  omega

theorem death_eq (P : Params) (s : Profile) (hs : Feas P s) (i : Nat) :
    2*d P s i + X P s (i+1) = X P s i + z P s i := by
  have h := (z_bounds P s hs i).2.2.2.2
  have hp := P.upperParity i
  unfold d z at *
  simp only [X] at *
  omega

theorem telescope (P : Params) (s : Profile) (hs : Feas P s) (n : Nat) :
    2*D P s n + X P s n = X P s 0 + Z P s n := by
  induction n with
  | zero => simp [D, Z]
  | succ n ih =>
    have he := death_eq P s hs n
    simp only [D, Z]
    omega

theorem midpoint_z (P : Params) (s t : Profile) (i : Nat) :
    z P s i + z P t i ≤ 2*z P (mid s t) i := by
  have ha := (midpoint_x P s t i).1
  have hb := (midpoint_x P s t (i+1)).1
  unfold z
  omega

theorem midpoint_Z (P : Params) (s t : Profile) (n : Nat) :
    Z P s n + Z P t n ≤ 2*Z P (mid s t) n := by
  induction n with
  | zero => simp [Z]
  | succ n ih =>
    have hz := midpoint_z P s t n
    simp only [Z]
    omega

theorem midpoint_death (P : Params) (s t : Profile) (hs : Feas P s) (ht : Feas P t)
    (n : Nat) : D P s n + D P t n ≤ 2*D P (mid s t) n + 1 := by
  have h1 := telescope P s hs n
  have h2 := telescope P t ht n
  have hm := telescope P (mid s t) (mid_feas P s t hs ht) n
  have hx0 := (midpoint_x P s t 0).1
  have hxn := (midpoint_x P s t n).2
  have hz := midpoint_Z P s t n
  omega

-- A bounded sequence of natural numbers on an unbounded subset has a
-- fibre which is itself unbounded. Used for countable diagonal selection.
def Unbounded (A : Nat → Prop) : Prop := ∀ k, ∃ n, k ≤ n ∧ A n

theorem infinite_fibre (A : Nat → Prop) (hA : Unbounded A) (f : Nat → Nat)
    (B : Nat) (hB : ∀ n, A n → f n ≤ B) :
    ∃ b, b ≤ B ∧ Unbounded (fun n => A n ∧ f n = b) := by
  classical
  induction B generalizing A with
  | zero =>
    refine ⟨0, by omega, ?_⟩
    intro k
    obtain ⟨n, hn, ha⟩ := hA k
    exact ⟨n, hn, ha, by have h := hB n ha; omega⟩
  | succ B ih =>
    by_cases h : Unbounded (fun n => A n ∧ f n = B+1)
    · exact ⟨B+1, by omega, h⟩
    · have hk : ∃ k, ∀ n, k ≤ n → A n → f n ≠ B+1 := by
        apply Classical.byContradiction
        intro hnot
        apply h
        intro k
        apply Classical.byContradiction
        intro hn
        apply hnot
        refine ⟨k, ?_⟩
        intro n hkn ha hb
        exact hn ⟨n, hkn, ha, hb⟩
      obtain ⟨k, hk⟩ := hk
      have hb : ∀ n, (A n ∧ f n ≠ B+1) → f n ≤ B := by
        intro n hn
        have hle := hB n hn.1
        have hne := hn.2
        omega
      have hAb : Unbounded (fun n => A n ∧ f n ≠ B+1) := by
        intro t
        obtain ⟨n, hn, ha⟩ := hA (max k t)
        exact ⟨n, by omega, ha, hk n (by omega) ha⟩
      -- IH needs arbitrary subsets, hence generalize A in induction.
      obtain ⟨b, hbnd, hbb⟩ := ih _ hAb hb
      refine ⟨b, by omega, ?_⟩
      intro t
      obtain ⟨n, hn, ha, he⟩ := hbb t
      exact ⟨n, hn, ha.1, he⟩


structure PrefixState (seq : Nat → Profile) (n : Nat) where
  vals : Profile
  inds : Nat → Prop
  inf : Unbounded inds
  agrees : ∀ j, inds j → ∀ i, i < n → seq j i = vals i

theorem extend_state (seq : Nat → Profile) (B : Profile)
    (bound : ∀ j i, seq j i ≤ B i) (n : Nat) (S : PrefixState seq n) :
    ∃ T : PrefixState seq (n+1), ∀ i, i < n → T.vals i = S.vals i := by
  obtain ⟨b, _, hb⟩ := infinite_fibre S.inds S.inf (fun j => seq j n) (B n)
    (fun j _ => bound j n)
  let T : PrefixState seq (n+1) := {
    vals := fun i => if i = n then b else S.vals i
    inds := fun j => S.inds j ∧ seq j n = b
    inf := hb
    agrees := by
      intro j hj i hi
      by_cases h : i = n
      · subst i; simpa using hj.2
      · simp [h]
        exact S.agrees j hj.1 i (by omega)
  }
  exact ⟨T, fun i hi => by simp [T, show i ≠ n by omega]⟩

noncomputable def states (seq : Nat → Profile) (B : Profile)
    (bound : ∀ j i, seq j i ≤ B i) : (n : Nat) → PrefixState seq n
  | 0 => {
      vals := fun _ => 0
      inds := fun _ => True
      inf := fun k => ⟨k, Nat.le_refl k, True.intro⟩
      agrees := fun _ _ _ h => False.elim (Nat.not_lt_zero _ h)
    }
  | n+1 => Classical.choose (extend_state seq B bound n (states seq B bound n))

theorem states_step (seq : Nat → Profile) (B : Profile)
    (bound : ∀ j i, seq j i ≤ B i) (n i : Nat) (hi : i < n) :
    (states seq B bound (n+1)).vals i = (states seq B bound n).vals i := by
  exact Classical.choose_spec (extend_state seq B bound n (states seq B bound n)) i hi

theorem states_agree (seq : Nat → Profile) (B : Profile)
    (bound : ∀ j i, seq j i ≤ B i) (n i : Nat) (hi : i < n) :
    (states seq B bound n).vals i = (states seq B bound (i+1)).vals i := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : i = n
    · subst i; rfl
    · rw [states_step seq B bound n i (by omega)]
      exact ih (by omega)

theorem bounded_diagonal (seq : Nat → Profile) (B : Profile)
    (bound : ∀ j i, seq j i ≤ B i) :
    ∃ s : Profile, ∀ N K, ∃ j, K ≤ j ∧ ∀ i, i < N → seq j i = s i := by
  refine ⟨fun i => (states seq B bound (i+1)).vals i, ?_⟩
  intro N K
  obtain ⟨j, hj, hj'⟩ := (states seq B bound N).inf K
  refine ⟨j, hj, ?_⟩
  intro i hi
  exact ((states seq B bound N).agrees j hj' i hi).trans
    (states_agree seq B bound N i hi)

theorem diag_feas (P : Params) (seq : Nat → Profile) (s : Profile)
    (hf : ∀ j, Feas P (seq j))
    (diag : ∀ N K, ∃ j, K ≤ j ∧ ∀ i, i < N → seq j i = s i) : Feas P s := by
  intro i
  obtain ⟨j, _, hj⟩ := diag (i+2) 0
  have h := hf j i
  simpa only [X, hj i (by omega), hj (i+1) (by omega)] using h

theorem prefix_D_eq (P : Params) (s t : Profile) (n : Nat)
    (agree : ∀ i, i ≤ n → s i = t i) : D P s n = D P t n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have he := ih (fun i hi => agree i (by omega))
    have h1 := agree n (by omega)
    have h2 := agree (n+1) (by omega)
    simp only [D, he, d, z, X, h1, h2]

def need : Nat → Nat → Nat
  | 0, m => m
  | k+1, m => need k (2*m+1)

def mixFrom (f : Nat → Profile) (base : Profile) : Nat → Nat → Profile
  | 0, _ => base
  | length+1, start => mid (f start) (mixFrom f base length (start+1))

theorem mix_feas (P : Params) (f : Nat → Profile) (base : Profile)
    (hf : ∀ k, Feas P (f k)) (hb : Feas P base) (length start : Nat) :
    Feas P (mixFrom f base length start) := by
  induction length generalizing start with
  | zero => exact hb
  | succ length ih => exact mid_feas P _ _ (hf start) (ih (start+1))

theorem mix_retain (P : Params) (f : Nat → Profile) (base : Profile)
    (hf : ∀ k, Feas P (f k)) (hb : Feas P base) (k length start m n : Nat)
    (hk : k < length) (hD : need (k+1) m ≤ D P (f (start+k)) n) :
    m ≤ D P (mixFrom f base length start) n := by
  induction k generalizing length start m with
  | zero =>
    cases length with
    | zero => omega
    | succ length =>
      have h := midpoint_death P (f start) (mixFrom f base length (start+1))
        (hf start) (mix_feas P f base hf hb length (start+1)) n
      simp only [need, Nat.add_zero] at hD
      simp only [mixFrom]
      omega
  | succ k ih =>
    cases length with
    | zero => omega
    | succ length =>
      have hD' : need (k+1) (2*m+1) ≤ D P (f ((start+1)+k)) n := by
        have he : start + (k+1) = start+1+k := by omega
        simpa only [need, he] using hD
      have ht := ih length (start+1) (2*m+1) (by omega) hD'
      have h := midpoint_death P (f start) (mixFrom f base length (start+1))
        (hf start) (mix_feas P f base hf hb length (start+1)) n
      simp only [mixFrom]
      omega

theorem unbounded_selection (P : Params)
    (h : ∀ m, ∃ s : Profile, Feas P s ∧ ∃ n, m ≤ D P s n) :
    ∃ s : Profile, Feas P s ∧ ∀ m, ∃ n, m ≤ D P s n := by
  classical
  let w := fun k => h (need (k+1) (k+1))
  let f : Nat → Profile := fun k => Classical.choose (w k)
  have hf : ∀ k, Feas P (f k) := fun k => (Classical.choose_spec (w k)).1
  let n : Nat → Nat := fun k => Classical.choose (Classical.choose_spec (w k)).2
  have hn : ∀ k, need (k+1) (k+1) ≤ D P (f k) (n k) :=
    fun k => Classical.choose_spec (Classical.choose_spec (w k)).2
  let seq : Nat → Profile := fun j => mixFrom f (f 0) j 0
  have hseq : ∀ j, Feas P (seq j) := fun j => mix_feas P f (f 0) hf (hf 0) j 0
  have hb : ∀ j i, seq j i ≤ P.hi i := by
    intro j i
    have hh := (hseq j i).2.1
    simp only [X] at hh
    omega
  obtain ⟨s, hs⟩ := bounded_diagonal seq P.hi hb
  refine ⟨s, diag_feas P seq s hseq hs, ?_⟩
  intro m
  obtain ⟨j, hj, haj⟩ := hs (n m+1) (m+1)
  have hn' : need (m+1) (m+1) ≤ D P (f (0+m)) (n m) := by simpa using hn m
  have hr := mix_retain P f (f 0) hf (hf 0) m j 0 (m+1) (n m) (by omega) hn'
  have he := prefix_D_eq P (seq j) s (n m) (fun i hi => haj i (by omega))
  change m+1 ≤ D P (seq j) (n m) at hr
  exact ⟨n m, by omega⟩

theorem bounded_prefix_selection (P : Params) (M : Nat)
    (h : ∀ n, ∃ s : Profile, Feas P s ∧ ∀ i, i ≤ n → X P s i ≤ M) :
    ∃ s : Profile, Feas P s ∧ ∀ i, X P s i ≤ M := by
  classical
  let seq : Nat → Profile := fun n => Classical.choose (h n)
  have hf : ∀ n, Feas P (seq n) := fun n => (Classical.choose_spec (h n)).1
  have hb : ∀ n i, seq n i ≤ P.hi i := by
    intro n i
    have hu := (hf n i).2.1
    simp only [X] at hu
    omega
  obtain ⟨s, hs⟩ := bounded_diagonal seq P.hi hb
  refine ⟨s, diag_feas P seq s hf hs, ?_⟩
  intro i
  obtain ⟨j, hj, he⟩ := hs (i+1) i
  have hu : X P (seq j) i ≤ M := (Classical.choose_spec (h j)).2 i hj
  simpa only [X, he i (by omega)] using hu

theorem step_mono (f : Nat → Nat) (h : ∀ n, f n ≤ f (n+1)) :
    ∀ a b, a ≤ b → f a ≤ f b := by
  intro a b hab
  induction b with
  | zero =>
    have he : a = 0 := by omega
    simp [he]
  | succ b ih =>
    by_cases he : a = b+1
    · simp [he]
    · exact Nat.le_trans (ih (by omega)) (h b)

theorem bounded_monotone_const (f : Nat → Nat) (h : ∀ n, f n ≤ f (n+1))
    (B : Nat) (hb : ∀ n, f n ≤ B) : ∃ N, ∀ n, N ≤ n → f n = f N := by
  classical
  induction B with
  | zero => exact ⟨0, fun n _ => by have h1 := hb n; have h0 := hb 0; omega⟩
  | succ B ih =>
    by_cases he : ∃ n, f n = B+1
    · obtain ⟨N, hN⟩ := he
      refine ⟨N, fun n hn => ?_⟩
      have h1 := step_mono f h N n hn
      have h2 := hb n
      omega
    · apply ih
      intro n
      have h1 := hb n
      have h2 : f n ≠ B+1 := fun hh => he ⟨n, hh⟩
      omega

theorem constant_tail (f : Nat → Nat) (N : Nat)
    (h : ∀ n, N ≤ n → f (n+1) = f n) : ∀ n, N ≤ n → f n = f N := by
  intro n hn
  induction n with
  | zero =>
    have he : N = 0 := by omega
    simp [he]
  | succ n ih =>
    by_cases he : N = n+1
    · simp [he]
    · exact (h n (by omega)).trans (ih (by omega))

theorem bounded_death_dichotomy (P : Params) (s : Profile) (hs : Feas P s)
    (M K : Nat) (hd : ∀ n, D P s n ≤ M) (hx : ∀ i, X P s i ≤ K) :
    (∃ N, ∀ i, N ≤ i → X P s i = 0) ∨
    (∃ N, ∀ i, N ≤ i → P.uz i = 0) := by
  have hz : ∀ n, Z P s n ≤ 2*M+K := by
    intro n
    have he := telescope P s hs n
    have h1 := hd n
    have h2 := hx n
    omega
  obtain ⟨N, hN⟩ := bounded_monotone_const (Z P s) (fun n => by simp [Z]) (2*M+K) hz
  have hz0 : ∀ i, N ≤ i → z P s i = 0 := by
    intro i hi
    have h1 := hN i hi
    have h2 := hN (i+1) (by omega)
    simp only [Z] at h2
    omega
  have hxstep : ∀ i, N ≤ i → X P s (i+1) = X P s i := by
    intro i hi
    have h1 := z_bounds P s hs i
    have h2 := hz0 i hi
    omega
  have hxc := constant_tail (X P s) N hxstep
  by_cases h0 : X P s N = 0
  · exact Or.inl ⟨N, fun i hi => (hxc i hi).trans h0⟩
  · apply Or.inr
    refine ⟨N, ?_⟩
    intro i hi
    have h1 := hxc i hi
    have h2 := hxc (i+1) (by omega)
    have h3 := hz0 i hi
    unfold z at h3
    omega

theorem zero_upper_tail (P : Params) (s : Profile) (hs : Feas P s) (N : Nat)
    (hu : ∀ i, N ≤ i → P.uz i = 0) (h0 : X P s N = 0) :
    ∀ i, N ≤ i → X P s i = 0 := by
  have hc := constant_tail (X P s) N (by
    intro i hi
    have h := hs i
    have h' := hu i hi
    omega)
  exact fun i hi => (hc i hi).trans h0

-- Exact scalar part of the unbounded anchor-chain safe-saturation theorem.
-- The two premises are consequences of graph safe patches, proved in the note.
theorem safe_scalar_liveness (P : Params)
    (safeBound : ∀ M, (∀ s : Profile, Feas P s → ∀ n, D P s n ≤ M) →
      ∀ n, ∃ s : Profile, Feas P s ∧ ∀ i, i ≤ n → X P s i ≤ M)
    (safeZero : ∀ N, (∀ i, N ≤ i → P.uz i = 0) →
      ∃ s : Profile, Feas P s ∧ X P s N = 0) :
    ∃ s : Profile, Feas P s ∧ ((∀ m, ∃ n, m ≤ D P s n) ∨
      (∃ N, ∀ i, N ≤ i → X P s i = 0)) := by
  classical
  by_cases h : ∀ m, ∃ s : Profile, Feas P s ∧ ∃ n, m ≤ D P s n
  · obtain ⟨s, hs, hd⟩ := unbounded_selection P h
    exact ⟨s, hs, Or.inl hd⟩
  · have hb : ∃ M, ∀ s : Profile, Feas P s → ∀ n, D P s n ≤ M := by
      apply Classical.byContradiction
      intro hnot
      apply h
      intro m
      apply Classical.byContradiction
      intro hm
      apply hnot
      refine ⟨m, ?_⟩
      intro s hs n
      by_cases he : m ≤ D P s n
      · exact False.elim (hm ⟨s, hs, n, he⟩)
      · omega
    obtain ⟨M, hM⟩ := hb
    obtain ⟨s, hs, hx⟩ := bounded_prefix_selection P M (safeBound M hM)
    rcases bounded_death_dichotomy P s hs M M (hM s hs) hx with h0 | hU
    · exact ⟨s, hs, Or.inr h0⟩
    · obtain ⟨N, hN⟩ := hU
      obtain ⟨t, ht, h0⟩ := safeZero N hN
      exact ⟨t, ht, Or.inr ⟨N, zero_upper_tail P t ht N hN h0⟩⟩

#print axioms mid_feas
#print axioms z_bounds
#print axioms death_eq
#print axioms telescope
#print axioms midpoint_death
#print axioms infinite_fibre
#print axioms bounded_diagonal
#print axioms unbounded_selection
#print axioms bounded_prefix_selection
#print axioms bounded_death_dichotomy
#print axioms safe_scalar_liveness

end AnchorLiveness31
