import Std

set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192
namespace BinaryLayer49

-- All-order version of the binary-layer obstruction. The coset-cover idea
-- follows Agent42's finite proof; the irredundant-list argument removes the
-- dimension bound without an imported linear-algebra library.
variable {m : Nat}
abbrev Label (m : Nat) := BitVec m
abbrev Pairing (m : Nat) := Label m → Label m → Bool

def LinearLeft (B : Pairing m) : Prop :=
  ∀ x y t, B (x ^^^ y) t = (B x t ^^ B y t)
def Symmetric (B : Pairing m) : Prop := ∀ x y, B x y = B y x

def orth (B : Pairing m) (T : List (Label m)) (x : Label m) : Prop :=
  ∀ t ∈ T, B x t = false

def orthb (B : Pairing m) (T : List (Label m)) (x : Label m) : Bool :=
  T.all (fun t => !(B x t))

theorem orthb_spec (B : Pairing m) (T : List (Label m)) (x : Label m) :
    orthb B T x = true ↔ orth B T x := by
  simp [orthb, orth, List.all_eq_true]

theorem zero_left (B : Pairing m) (hB : LinearLeft B) (t : Label m) : B 0 t = false := by
  have h := hB 0 0 t
  have hz : (0 : Label m) ^^^ 0 = 0 := by simp
  rw [hz] at h
  cases he : B 0 t <;> simp_all

theorem zero_right (B : Pairing m) (hB : LinearLeft B) (hS : Symmetric B) (t : Label m) : B t 0 = false := by
  rw [hS t 0, zero_left B hB]

theorem linear_right (B : Pairing m) (hB : LinearLeft B) (hS : Symmetric B) (x y z : Label m) :
    B x (y ^^^ z) = (B x y ^^ B x z) := by
  rw [hS x, hB y z x, hS y x, hS z x]

def bits (n : Nat) : List (Label n) := (List.finRange (2^n)).map BitVec.ofFin

theorem bits_len (n : Nat) : (bits n).length = 2^n := by simp [bits]
theorem bits_mem (x : Label m) : x ∈ bits m := by
  apply List.mem_map.mpr
  exact ⟨x.toFin, List.mem_finRange _, BitVec.ofFin_toFin x⟩

theorem nodup_map_inj {α β : Type} (f : α → β) (l : List α) (h : l.Nodup)
    (inj : ∀ x y, f x = f y → x = y) : (l.map f).Nodup := by
  apply List.pairwise_map.mpr
  exact h.imp (fun ne eq => ne (inj _ _ eq))

theorem bits_nodup (n : Nat) : (bits n).Nodup := by
  apply nodup_map_inj _ _ (List.nodup_finRange _)
  intro x y h
  exact congrArg BitVec.toFin h

def words : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (words n).map (false :: ·) ++ (words n).map (true :: ·)

theorem words_len (n : Nat) : (words n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [words, ih, Nat.pow_succ]; omega

theorem words_mem (s : List Bool) : s ∈ words s.length := by
  induction s with
  | nil => simp [words]
  | cons b s ih => cases b <;> simp [words, List.mem_append, List.mem_map, ih]

def sig (B : Pairing m) (T : List (Label m)) (x : Label m) : List Bool := T.map (B x)
noncomputable def rep (B : Pairing m) (T : List (Label m)) (s : List Bool) : Label m := by
  classical
  exact if h : ∃ x, sig B T x = s then Classical.choose h else 0

theorem rep_correct (B : Pairing m) (T : List (Label m)) (x : Label m) :
    sig B T (rep B T (sig B T x)) = sig B T x := by
  classical
  unfold rep
  rw [dite_eq_left ⟨x, rfl⟩]
  exact Classical.choose_spec (show ∃ y, sig B T y = sig B T x from ⟨x, rfl⟩)

theorem flatMap_constant_length {α β : Type} (l : List α) (f : α → List β)
    (k : Nat) (h : ∀ a, (f a).length = k) : (l.flatMap f).length = l.length * k := by
  induction l with
  | nil => simp
  | cons a l ih => simp [List.flatMap_cons, h, ih, Nat.succ_mul, Nat.add_comm]

theorem xor_cancel (x y : Label m) : y ^^^ (x ^^^ y) = x := by
  rw [BitVec.xor_comm x y, ← BitVec.xor_assoc]; simp

theorem coset_bound (B : Pairing m) (hB : LinearLeft B) (T L : List (Label m))
    (hk : ∀ x, orth B T x → x ∈ L) : 2^m ≤ 2^T.length * L.length := by
  classical
  let C := (words T.length).flatMap (fun s => L.map (fun k => rep B T s ^^^ k))
  have sub : bits m ⊆ C := by
    intro x _
    let y := rep B T (sig B T x)
    have he : sig B T y = sig B T x := rep_correct B T x
    have hb : orth B T (x ^^^ y) := by
      intro t ht
      have hh := (List.map_inj_left.mp he) t ht
      rw [hB, hh]
      cases B x t <;> rfl
    have km := hk (x ^^^ y) hb
    apply List.mem_flatMap.mpr
    refine ⟨sig B T x, ?_, List.mem_map.mpr ⟨x ^^^ y, km, xor_cancel x y⟩⟩
    have hs := words_mem (sig B T x)
    simpa [sig] using hs
  have hc := (bits_nodup m).length_le_of_subset sub
  rw [bits_len] at hc
  have hlen : C.length = 2^T.length * L.length := by
    dsimp [C]
    rw [flatMap_constant_length _ _ L.length, words_len]
    intro a
    simp
  rw [hlen] at hc
  exact hc

def separates (B : Pairing m) (U : List (Label m)) : Prop :=
  ∀ u ∈ U, ∃ x, B x u = true ∧ ∀ v ∈ U, v ≠ u → B x v = false

-- Construct an irredundant signature list, using only the kernel predicate.
theorem signature_basis (B : Pairing m) (hB : LinearLeft B) (T : List (Label m)) :
    ∃ U : List (Label m), U ⊆ T ∧ U.Nodup ∧ separates B U ∧
      ∀ x, orth B U x ↔ orth B T x := by
  classical
  induction T with
  | nil => exact ⟨[], fun _ h => h, by simp, by simp [separates], fun _ => Iff.rfl⟩
  | cons t T ih =>
    obtain ⟨U, hsub, hnd, hsep, horth⟩ := ih
    by_cases h : ∃ x, orth B U x ∧ B x t = true
    · obtain ⟨x,hx,hxt⟩ := h
      have htU : t ∉ U := by intro ht; have := hx t ht; simp_all
      refine ⟨t::U, ?_, List.nodup_cons.mpr ⟨htU,hnd⟩, ?_, ?_⟩
      · intro v hv
        rcases List.mem_cons.mp hv with h | h
        · exact List.mem_cons.mpr (Or.inl h)
        · exact List.mem_cons.mpr (Or.inr (hsub h))
      · intro u hu
        rcases List.mem_cons.mp hu with he | hu
        · subst u
          refine ⟨x,hxt,?_⟩
          intro v hv hne
          exact hx v ((List.mem_cons.mp hv).resolve_left hne)
        · obtain ⟨y,hyu,hy⟩ := hsep u hu
          have hut : u ≠ t := fun he => htU (he ▸ hu)
          by_cases hyt : B y t = true
          · refine ⟨y ^^^ x, ?_, ?_⟩
            · rw [hB, hyu, hx u hu]; rfl
            · intro v hv hvu
              rcases List.mem_cons.mp hv with he | hv
              · subst v; rw [hB,hyt,hxt]; rfl
              · rw [hB,hy v hv hvu,hx v hv]; rfl
          · refine ⟨y,hyu,?_⟩
            intro v hv hvu
            rcases List.mem_cons.mp hv with he | hv
            · subst v; cases hq : B y t <;> simp_all
            · exact hy v hv hvu
      · intro v
        constructor
        · intro hv z hz
          rcases List.mem_cons.mp hz with he | hz
          · subst z; exact hv t (by simp)
          · exact (horth v).mp (fun y hy => hv y (List.mem_cons.mpr (Or.inr hy))) z hz
        · intro hv z hz
          rcases List.mem_cons.mp hz with he | hz
          · subst z; exact hv t (by simp)
          · exact hv z (List.mem_cons.mpr (Or.inr (hsub hz)))
    · refine ⟨U, ?_,hnd,hsep,?_⟩
      · intro v hv; exact List.mem_cons.mpr (Or.inr (hsub hv))
      · intro x
        constructor
        · intro hx v hv
          rcases List.mem_cons.mp hv with he | hv
          · subst v
            cases hb : B x t
            · rfl
            · exact False.elim (h ⟨x,hx,hb⟩)
          · exact (horth x).mp hx v hv
        · intro hx v hv
          exact hx v (List.mem_cons.mpr (Or.inr (hsub hv)))

def sums : List (Label m) → List (Label m)
  | [] => [0]
  | a::T => sums T ++ (sums T).map (a ^^^ ·)

theorem sums_len (T : List (Label m)) : (sums T).length = 2^T.length := by
  induction T with
  | nil => rfl
  | cons a T ih => simp [sums, ih, Nat.pow_succ]; omega

theorem sum_annihilated (B : Pairing m) (hB : LinearLeft B) (hS : Symmetric B)
    (T : List (Label m)) (x : Label m) (hx : orth B T x) :
    ∀ y ∈ sums T, B x y = false := by
  induction T with
  | nil => intro y hy; have : y = 0 := by simpa [sums] using hy
           subst y; exact zero_right B hB hS x
  | cons a T ih =>
    intro y hy
    have htail : orth B T x := fun t ht => hx t (List.mem_cons.mpr (Or.inr ht))
    simp only [sums, List.mem_append, List.mem_map] at hy
    rcases hy with hy | ⟨z,hz,he⟩
    · exact ih htail y hy
    · rw [← he, linear_right B hB hS, hx a (by simp), ih htail z hz]; rfl

theorem sums_nodup (B : Pairing m) (hB : LinearLeft B) (hS : Symmetric B)
    (T : List (Label m)) (hnd : T.Nodup) (hsep : separates B T) : (sums T).Nodup := by
  induction T with
  | nil => simp [sums]
  | cons a T ih =>
    obtain ⟨ha,hnd'⟩ := List.nodup_cons.mp hnd
    have hsep' : separates B T := by
      intro u hu
      obtain ⟨x,hxu,hx⟩ := hsep u (List.mem_cons.mpr (Or.inr hu))
      exact ⟨x,hxu,fun v hv hne => hx v (List.mem_cons.mpr (Or.inr hv)) hne⟩
    have hn := ih hnd' hsep'
    unfold sums
    apply List.nodup_append.mpr
    refine ⟨hn,nodup_map_inj _ _ hn (fun x y h => (BitVec.xor_right_inj a).mp h),?_⟩
    intro x hx y hy he
    obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hy
    obtain ⟨w,hw,hann⟩ := hsep a (by simp)
    have ht : orth B T w := by
      intro t ht
      exact hann t (List.mem_cons.mpr (Or.inr ht)) (fun he => ha (he ▸ ht))
    have h1 := sum_annihilated B hB hS T w ht x hx
    have h2 := sum_annihilated B hB hS T w ht z hz
    rw [he,linear_right B hB hS,hw,h2] at h1
    contradiction

theorem filter_nodup {α : Type} (p : α → Bool) (T : List α) (h : T.Nodup) :
    (T.filter p).Nodup := by
  induction T with
  | nil => simp
  | cons a T ih =>
    obtain ⟨ha,ht⟩ := List.nodup_cons.mp h
    by_cases hp : p a = true
    · simp [hp,List.nodup_cons,ih ht,ha]
    · cases hpa : p a <;> simp_all

theorem filter_lengths {α : Type} (p : α → Bool) (T : List α) :
    (T.filter p).length + (T.filter (fun x => !p x)).length = T.length := by
  induction T with
  | nil => rfl
  | cons a T ih => cases hp : p a <;> simp [hp] <;> omega

theorem two_pow_ge_twice (s : Nat) : 2*s ≤ 2^s := by
  induction s with
  | zero => decide
  | succ s ih =>
    cases s with
    | zero => decide
    | succ s => rw [Nat.pow_succ]; omega

-- Every binary label set that contains all nonzero orthogonal labels has
-- at least m-1 entries. No finite search and no assumed dimension formula.
theorem layer_lower (B : Pairing m) (hB : LinearLeft B) (hS : Symmetric B)
    (T : List (Label m)) (hcover : ∀ x, orth B T x → x = 0 ∨ x ∈ T) :
    m ≤ T.length + 1 := by
  classical
  obtain ⟨U,hsub,hnd,hsep,horth⟩ := signature_basis B hB T
  have hUT := hnd.length_le_of_subset hsub
  by_cases hm : m ≤ T.length + 1
  · exact hm
  · have hUm : U.length ≤ m := by omega
    let K := (bits m).filter (orthb B U)
    let A := U.filter (orthb B U)
    let N := U.filter (fun x => !(orthb B U x))
    have hKn : K.Nodup := filter_nodup _ _ (bits_nodup m)
    have hAn : A.Nodup := filter_nodup _ _ hnd
    have hNn : N.Nodup := filter_nodup _ _ hnd
    have hK : ∀ x : Label m, x ∈ K ↔ orth B U x := by
      intro x; simp [K,bits_mem,orthb_spec]
    have hAsub : A ⊆ U := fun _ h => (List.mem_filter.mp h).1
    have hNsub : N ⊆ U := fun _ h => (List.mem_filter.mp h).1
    have hAsep : separates B A := by
      intro u hu
      obtain ⟨x,hxu,hx⟩ := hsep u (hAsub hu)
      exact ⟨x,hxu,fun v hv hne => hx v (hAsub hv) hne⟩
    have hsumsub : sums A ⊆ K := by
      intro y hy
      apply (hK y).mpr
      intro u hu
      have huA : orth B A u := by
        intro a ha
        have ha' := (List.mem_filter.mp ha).2
        rw [hS u a]
        exact (orthb_spec B U a).mp ha' u hu
      exact hS y u ▸ sum_annihilated B hB hS A u huA y hy
    have hAlen := (sums_nodup B hB hS A hAn hAsep).length_le_of_subset hsumsub
    rw [sums_len] at hAlen
    have hKcos := coset_bound B hB U K (fun x hx => (hK x).mpr hx)
    have hKbig : 2^(m-U.length) ≤ K.length := by
      have he : m = U.length + (m-U.length) := by omega
      conv at hKcos => lhs; rw [he, Nat.pow_add]
      exact Nat.le_of_mul_le_mul_left hKcos (Nat.two_pow_pos _)
    have hKNnd : (K ++ N).Nodup := by
      apply List.nodup_append.mpr
      refine ⟨hKn,hNn,?_⟩
      intro a ha b hb he
      subst b
      have ha' := (orthb_spec B U a).mpr ((hK a).mp ha)
      have hb' := (List.mem_filter.mp hb).2
      simp [ha'] at hb'
    have hKNsub : K ++ N ⊆ 0 :: T := by
      intro x hx
      rcases List.mem_append.mp hx with hx | hx
      · exact List.mem_cons.mpr (hcover x ((horth x).mp ((hK x).mp hx)))
      · exact List.mem_cons.mpr (Or.inr (hsub (hNsub hx)))
    have hKNlen := hKNnd.length_le_of_subset hKNsub
    simp only [List.length_append,List.length_cons] at hKNlen
    have hpart : A.length + N.length = U.length := filter_lengths _ _
    have hA2 := two_pow_ge_twice A.length
    have hD2 := two_pow_ge_twice (m-U.length)
    omega

theorem escape_below_m_minus_one (B : Pairing m) (hB : LinearLeft B) (hS : Symmetric B)
    (T : List (Label m)) (ht : T.length+1 < m) :
    ∃ x, x ≠ 0 ∧ x ∉ T ∧ orth B T x := by
  classical
  apply Classical.byContradiction
  intro h
  have hc : ∀ x, orth B T x → x = 0 ∨ x ∈ T := by
    intro x hx
    by_cases h0 : x = 0
    · exact Or.inl h0
    by_cases hm : x ∈ T
    · exact Or.inr hm
    exact False.elim (h ⟨x,h0,hm,hx⟩)
  have := layer_lower B hB hS T hc
  omega

theorem nonzero_orthogonal (B : Pairing m) (hB : LinearLeft B)
    (T : List (Label m)) (ht : T.length < m) : ∃ x, x ≠ 0 ∧ orth B T x := by
  classical
  apply Classical.byContradiction
  intro h
  have hk : ∀ x, orth B T x → x ∈ ([0] : List (Label m)) := by
    intro x hx
    by_cases he : x = 0
    · simp [he]
    exact False.elim (h ⟨x,he,hx⟩)
  have hh := coset_bound B hB T [0] hk
  simp at hh
  have hp := Nat.pow_lt_pow_right (by decide : 1 < 2) ht
  omega

-- Minimal-length covered label lists contain no duplicates.
theorem minimal_layer_nodup (B : Pairing m) (hB : LinearLeft B) (hS : Symmetric B)
    (T : List (Label m)) (hc : ∀ x, orth B T x → x=0 ∨ x∈T)
    (hlen : T.length+1=m) : T.Nodup := by
  classical
  apply List.nodup_iff_count.mpr
  intro a
  apply Classical.byContradiction
  intro hn
  have ha : a ∈ T := List.count_pos_iff.mp (by omega)
  have he : a ∈ T.erase a := List.count_pos_iff.mp (by rw [List.count_erase_self]; omega)
  have hsub : T ⊆ T.erase a := by
    intro x hx
    by_cases h : x=a
    · subst x; exact he
    · exact (List.mem_erase_of_ne h).mpr hx
  have hc' : ∀ x, orth B (T.erase a) x → x=0 ∨ x∈T.erase a := by
    intro x hx
    rcases hc x (fun y hy => hx y (hsub hy)) with h | h
    · exact Or.inl h
    · exact Or.inr (hsub h)
  have hh := layer_lower B hB hS (T.erase a) hc'
  rw [List.length_erase_of_mem ha] at hh
  have hp : T.length>0 := by
    cases T with
    | nil => simp at ha
    | cons b l => simp
  omega

theorem unique_preimage {α β : Type} (f : α → β) (L : List α)
    (hn : (L.map f).Nodup) (x y : α) (hx : x∈L) (hy : y∈L) (he : f x=f y) : x=y := by
  induction L with
  | nil => simp at hx
  | cons a L ih =>
    rw [List.map_cons,List.nodup_cons] at hn
    rcases List.mem_cons.mp hx with hx | hx <;> rcases List.mem_cons.mp hy with hy | hy
    · rw [hx,hy]
    · subst x
      exfalso
      exact hn.1 (List.mem_map.mpr ⟨y,hy,he.symm⟩)
    · subst y
      exfalso
      exact hn.1 (List.mem_map.mpr ⟨x,hx,he⟩)
    · exact ih hn.2 hx hy

-- Literal coverage in a hard layer: a selected copy either covers its own
-- label by equality/J adjacency, or covers the target via B=1.
def CoversLayer {k : Nat} (B : Pairing m) (J : Fin k → Fin k → Bool)
    (A : List (Fin k × Label m)) (i : Fin k) : Prop :=
  ∀ x : Label m, x≠0 → ∃ a∈A,
    (a.2=x ∧ (a.1=i ∨ J a.1 i=true)) ∨ B x a.2=true

theorem coverage_orth {k : Nat} (B : Pairing m) (J : Fin k → Fin k → Bool)
    (A : List (Fin k × Label m)) (i : Fin k) (hc : CoversLayer B J A i) :
    ∀ x, orth B (A.map Prod.snd) x → x=0 ∨ x∈A.map Prod.snd := by
  intro x hx
  by_cases h0 : x=0
  · exact Or.inl h0
  · obtain ⟨a,ha,h⟩ := hc x h0
    rcases h with ⟨he,_⟩ | he
    · exact Or.inr (List.mem_map.mpr ⟨a,ha,he⟩)
    · rw [hx a.2 (List.mem_map.mpr ⟨a,ha,rfl⟩)] at he
      contradiction

theorem literal_layer_lower {k : Nat} (B : Pairing m) (hB : LinearLeft B) (hS : Symmetric B)
    (J : Fin k → Fin k → Bool) (A : List (Fin k × Label m)) (i : Fin k)
    (hc : CoversLayer B J A i) : m≤A.length+1 := by
  simpa using layer_lower B hB hS (A.map Prod.snd) (coverage_orth B J A i hc)

def closedLayers {k : Nat} (J : Fin k → Fin k → Bool) (i : Fin k) : List (Fin k) :=
  (List.finRange k).filter (fun j => (i==j) || J i j)

-- If the lower bound is attained in any retained layer, the same-label
-- capacity bounds the total number of retained layers. This is the new
-- rigidity used for exact outer-connected domination at even k.
theorem literal_layer_rigidity {k : Nat} (B : Pairing m) (hB : LinearLeft B) (hS : Symmetric B)
    (J : Fin k → Fin k → Bool) (A : List (Fin k × Label m)) (R : List (Fin k))
    (hR : R.Nodup) (hne : R≠[]) (hcover : ∀ i∈R, CoversLayer B J A i)
    (hlen : A.length+1=m) (cap : Nat) (hcap : ∀ i, (closedLayers J i).length≤cap) :
    R.length≤cap := by
  classical
  have hex : ∃ i, i∈R := by
    cases R with
    | nil => contradiction
    | cons i l => exact ⟨i,by simp⟩
  obtain ⟨i,hi⟩ := hex
  let T := A.map Prod.snd
  have hTlen : T.length+1=m := by simpa [T] using hlen
  have hTcover := coverage_orth B J A i (hcover i hi)
  have hTnd := minimal_layer_nodup B hB hS T hTcover hTlen
  obtain ⟨x,hx,horth⟩ := nonzero_orthogonal B hB T (by omega)
  have hxm : x∈T := (hTcover x horth).resolve_left hx
  obtain ⟨a,ha,hal⟩ := List.mem_map.mp hxm
  have hsub : R ⊆ closedLayers J a.1 := by
    intro j hj
    obtain ⟨b,hb,hbcover⟩ := hcover j hj x hx
    have hborth := horth b.2 (List.mem_map.mpr ⟨b,hb,rfl⟩)
    rcases hbcover with ⟨hbl,hbj⟩ | hc
    · have he : a=b := unique_preimage Prod.snd A hTnd a b ha hb (hal.trans hbl.symm)
      subst b
      apply List.mem_filter.mpr
      refine ⟨List.mem_finRange _,?_⟩
      rcases hbj with he | he <;> simp [he]
    · rw [hborth] at hc; contradiction
  exact Nat.le_trans (hR.length_le_of_subset hsub) (hcap a.1)

theorem sum_lower (L : List Nat) (a : Nat) (hl : ∀ x∈L, a≤x) : L.length*a≤L.sum := by
  induction L with
  | nil => simp
  | cons x L ih =>
    have hx := hl x (by simp)
    have ht := ih (fun y hy => hl y (List.mem_cons.mpr (Or.inr hy)))
    simp [Nat.succ_mul]
    omega

-- Exact even-case cut arithmetic, with the per-core rigidity separated out.
theorem even_cut_lower (h m ell c : Nat) (C : List Nat) (hm : 1≤m)
    (hC : C.length=h) (hc : c+ell=2*h) (hl : ∀ x∈C, m≤x+1)
    (hr : h≤ell → ∀ x∈C, m≤x) : h*m≤C.sum+c := by
  by_cases he : h≤ell
  · have hh := sum_lower C m (hr he)
    rw [hC] at hh
    omega
  · have hh := sum_lower C (m-1) (fun x hx => by have := hl x hx; omega)
    rw [hC] at hh
    have hsplit : h*m=h*(m-1)+h := by
      conv => lhs; rw [show m=(m-1)+1 by omega,Nat.mul_add,Nat.mul_one]
    omega

theorem odd_cut_lower (h m c : Nat) (C : List Nat) (hC : C.length=h)
    (hc : 2≤c) (hl : ∀ x∈C, m≤x+1) : h*(m-1)+2≤C.sum+c := by
  have hh := sum_lower C (m-1) (fun x hx => by have := hl x hx; omega)
  rw [hC] at hh
  omega

local instance : Std.Commutative (fun (x y : Bool) => x ^^ y) := ⟨Bool.xor_comm⟩
local instance : Std.Associative (fun (x y : Bool) => x ^^ y) := ⟨Bool.xor_assoc⟩

-- Literal alternating symplectic pairing on an arbitrary even dimension.
def sympAux (x y : Label m) : Nat → Bool
  | 0 => false
  | n+1 => sympAux x y n ^^
      ((x.getLsbD (2*n) && y.getLsbD (2*n+1)) ^^
       (x.getLsbD (2*n+1) && y.getLsbD (2*n)))

def symp (n : Nat) : Pairing (2*n) := fun x y => sympAux x y n

theorem sympAux_linear (x y z : Label m) (n : Nat) :
    sympAux (x ^^^ y) z n = (sympAux x z n ^^ sympAux y z n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sympAux,ih,BitVec.getLsbD_xor,Bool.and_xor_distrib_right]
    ac_rfl

theorem sympAux_symm (x y : Label m) (n : Nat) :
    sympAux x y n = sympAux y x n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sympAux,ih]; ac_rfl

theorem sympAux_diag (x : Label m) (n : Nat) : sympAux x x n = false := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sympAux,ih,Bool.and_comm]

theorem symp_linear (n : Nat) : LinearLeft (symp n) :=
  fun x y z => sympAux_linear x y z n

theorem symp_symmetric (n : Nat) : Symmetric (symp n) :=
  fun x y => sympAux_symm x y n

theorem symp_alternating (n : Nat) (x : Label (2*n)) : symp n x x = false :=
  sympAux_diag x n

def onehot (m j : Nat) : Label m := BitVec.ofNat m (2^j)

theorem onehot_bit (j i : Nat) (hj : j < m) :
    (onehot m j).getLsbD i = decide (j=i) := by
  rw [onehot,BitVec.getLsbD_ofNat,Nat.testBit_two_pow]
  by_cases he : j=i
  · subst i; simp [hj]
  · simp [he]

theorem sympAux_onehot (x : Label m) (j n : Nat) (hj : j < m) :
    sympAux x (onehot m j) n =
      if j < 2*n then x.getLsbD (if j%2=0 then j+1 else j-1) else false := by
  induction n with
  | zero => simp [sympAux]
  | succ n ih =>
    rw [sympAux,ih,onehot_bit _ _ hj,onehot_bit _ _ hj]
    by_cases h : j < 2*n
    · have h0 : j ≠ 2*n := by omega
      have h1 : j ≠ 2*n+1 := by omega
      have h2 : j < 2*(n+1) := by omega
      simp [h,h0,h1,h2]
    · by_cases h0 : j=2*n
      · subst j
        have h1 : 2*n ≠ 2*n+1 := by omega
        have h2 : 2*n < 2*(n+1) := by omega
        have hm : (2*n)%2 = 0 := by omega
        simp [h2,hm]
      · by_cases h1 : j=2*n+1
        · subst j
          have h2 : 2*n+1 < 2*(n+1) := by omega
          have hm : (2*n+1)%2 ≠ 0 := by omega
          simp [h,h2]
        · have h2 : ¬ j<2*(n+1) := by omega
          simp [h,h0,h1,h2]

theorem symp_nondegenerate (n : Nat) (x : Label (2*n)) (hx : x ≠ 0) :
    ∃ y, symp n x y = true := by
  classical
  apply Classical.byContradiction
  intro h
  apply hx
  apply BitVec.eq_of_getLsbD_eq_iff.mpr
  intro i hi
  have hz : (0 : Label (2*n)).getLsbD i = false := by simp
  rw [hz]
  let j := if i%2=0 then i+1 else i-1
  have hj : j < 2*n := by dsimp [j]; split <;> omega
  have hback : (if j%2=0 then j+1 else j-1) = i := by
    dsimp [j]
    split <;> split <;> omega
  have hq : symp n x (onehot (2*n) j) = false := by
    cases he : symp n x (onehot (2*n) j)
    · rfl
    · exact False.elim (h ⟨_,he⟩)
  unfold symp at hq
  rw [sympAux_onehot x j n hj,ite_eq_left hj,hback] at hq
  exact hq

theorem symplectic_layer_lower (n : Nat) (T : List (Label (2*n)))
    (hc : ∀ x, orth (symp n) T x → x=0 ∨ x∈T) : 2*n ≤ T.length+1 :=
  layer_lower (symp n) (symp_linear n) (symp_symmetric n) T hc

theorem symplectic_escape (n : Nat) (T : List (Label (2*n))) (ht : T.length+1 < 2*n) :
    ∃ x, x≠0 ∧ x∉T ∧ orth (symp n) T x :=
  escape_below_m_minus_one (symp n) (symp_linear n) (symp_symmetric n) T ht

#print axioms minimal_layer_nodup
#print axioms literal_layer_lower
#print axioms literal_layer_rigidity
#print axioms even_cut_lower
#print axioms odd_cut_lower
#print axioms symp_nondegenerate
#print axioms symplectic_layer_lower
#print axioms symplectic_escape
#print axioms layer_lower
#print axioms escape_below_m_minus_one
#print axioms nonzero_orthogonal
end BinaryLayer49
