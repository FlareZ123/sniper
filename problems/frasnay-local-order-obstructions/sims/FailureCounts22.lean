import UniversalConstructive79

/-! Independent extension of the exact A79 local-rank model to an arbitrary
exceptional chart, and formal group-theoretic and factorial cores for the
failure-count theorem. -/
namespace FailureCounts22
open FrasnayConstructive79
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

section Partition
variable {α : Type} [DecidableEq α]

def Preserves (c : α → Bool) (f : α → α) : Prop :=
  (∀ x, c (f x) = c x) ∨ (∀ x, c (f x) = !(c x))

theorem preserves_iff_uniform {c : α → Bool} {f : α → α}
    (hs : Function.Surjective f) : Preserves c f ↔
    ∀ x y, c x = c y → c (f x) = c (f y) := by
  constructor
  · intro hp x y hxy
    rcases hp with h | h <;> rw [h x, h y, hxy]
  · intro h
    classical
    by_cases h0 : ∃ x, c x = false
    · obtain ⟨a,ha⟩ := h0
      by_cases h1 : ∃ x, c x = true
      · obtain ⟨b,hb⟩ := h1
        have hab : c (f a) ≠ c (f b) := by
          intro he
          have hall : ∀ x, c (f x) = c (f a) := by
            intro x
            cases hx : c x with
            | false => exact h x a (hx.trans ha.symm)
            | true => exact (h x b (hx.trans hb.symm)).trans he.symm
          obtain ⟨a',ha'⟩ := hs a
          obtain ⟨b',hb'⟩ := hs b
          have hfalse := hall a'
          have htrue := hall b'
          rw [ha',ha] at hfalse
          rw [hb',hb] at htrue
          have hh := hfalse.trans htrue.symm
          contradiction
        cases hfa : c (f a) with
        | false =>
          left
          have hfb : c (f b) = true := by cases hh : c (f b) <;> simp_all
          intro x
          cases hx : c x with
          | false => exact (h x a (hx.trans ha.symm)).trans hfa
          | true => exact (h x b (hx.trans hb.symm)).trans hfb
        | true =>
          right
          have hfb : c (f b) = false := by cases hh : c (f b) <;> simp_all
          intro x
          cases hx : c x with
          | false => exact (h x a (hx.trans ha.symm)).trans hfa
          | true => exact (h x b (hx.trans hb.symm)).trans hfb
      · left
        have hc : ∀ x, c x = false := by
          intro x
          cases hx : c x with
          | false => rfl
          | true => exact False.elim (h1 ⟨x,hx⟩)
        intro x; rw [hc (f x),hc x]
    · left
      have hc : ∀ x, c x = true := by
        intro x
        cases hx : c x with
        | false => exact False.elim (h0 ⟨x,hx⟩)
        | true => rfl
      intro x; rw [hc (f x),hc x]

theorem crossing_exists {c : α → Bool} {f : α → α}
    (hs : Function.Surjective f) (hn : ¬ Preserves c f) :
    ∃ x y, c x = c y ∧ c (f x) ≠ c (f y) := by
  classical
  apply Classical.byContradiction
  intro h
  apply hn
  apply (preserves_iff_uniform hs).2
  intro x y he
  exact Classical.byContradiction (fun hne => h ⟨x,y,he,hne⟩)

theorem all_links_of_cross (G : PermCarrier α) (c : α → Bool)
    (hside : ∀ x y, c x = c y → G.linked x y)
    {a b : α} (hc : c a ≠ c b) (hab : G.linked a b) :
    ∀ x y, G.linked x y := by
  intro x y
  by_cases hxy : c x = c y
  · exact hside x y hxy
  · by_cases hxa : c x = c a
    · have hyb : c y = c b := by
        cases ha : c a <;> cases hb : c b <;>
          cases hx : c x <;> cases hy : c y <;> simp_all
      exact G.linked_trans (hside x a hxa) (G.linked_trans hab (hside b y hyb.symm))
    · have hxb : c x = c b := by
        cases ha : c a <;> cases hb : c b <;>
          cases hx : c x <;> simp_all
      have hya : c y = c a := by
        cases ha : c a <;> cases hb : c b <;>
          cases hx : c x <;> cases hy : c y <;> simp_all
      exact G.linked_trans (hside x b hxb) (G.linked_trans (G.linked_symm hab) (hside a y hya.symm))

theorem breaking_forces_all (G : PermCarrier α) (c : α → Bool)
    (hside : ∀ x y, c x = c y → G.linked x y)
    (L : List α) (hcovers : ∀ x, x ∈ L) {f : α → α}
    (hf : G.mem f) (hi : Function.Injective f) (hs : Function.Surjective f)
    (hn : ¬ Preserves c f) : ∀ g, Function.Injective g → G.mem g := by
  obtain ⟨a,b,he,hne⟩ := crossing_exists hs hn
  have hlink := G.conjugate_swap hf hi (hside a b he)
  exact fun g hg => G.all_injective_of_swaps L
    (all_links_of_cross G c hside hne hlink) g hg
    (fun x hx => False.elim (hx (hcovers x)))

theorem preserves_mul {c : α → Bool} {f g : α → α}
    (hf : Preserves c f) (hg : Preserves c g) : Preserves c (f ∘ g) := by
  rcases hf with hf | hf <;> rcases hg with hg | hg
  · left; intro x; exact (hf (g x)).trans (hg x)
  · right; intro x; exact (hf (g x)).trans (hg x)
  · right; intro x; simp [Function.comp_def,hf,hg]
  · left; intro x; simp [Function.comp_def,hf,hg]

theorem preserves_quot {c : α → Bool} {f g : α → α}
    (hs : Function.Surjective g) (hf : Preserves c (f ∘ g))
    (hg : Preserves c g) : Preserves c f := by
  rcases hf with hf | hf <;> rcases hg with hg | hg
  · left; intro x; obtain ⟨y,rfl⟩ := hs x; exact (hf y).trans (hg y).symm
  · right; intro x; obtain ⟨y,rfl⟩ := hs x
    have he := hf y
    change c (f (g y)) = _ at he
    rw [hg y,he]
    simp
  · right; intro x; obtain ⟨y,rfl⟩ := hs x
    have he := hf y
    change c (f (g y)) = _ at he
    rw [hg y,he]
  · left; intro x; obtain ⟨y,rfl⟩ := hs x; exact (hf y).trans (hg y).symm

def partitionCarrier (c : α → Bool) : PermCarrier α where
  mem f := Function.Injective f ∧ Function.Surjective f ∧ Preserves c f
  one := ⟨fun _ _ h => h, fun x => ⟨x,rfl⟩, Or.inl (fun _ => rfl)⟩
  mul := by
    intro f g hf hg
    exact ⟨hf.1.comp hg.1,hf.2.1.comp hg.2.1,preserves_mul hf.2.2 hg.2.2⟩
  quot := by
    intro f g hfg hg
    refine ⟨?_,?_,preserves_quot hg.2.1 hfg.2.2 hg.2.2⟩
    · intro a b hab
      obtain ⟨a',rfl⟩ := hg.2.1 a
      obtain ⟨b',rfl⟩ := hg.2.1 b
      exact congrArg g (hfg.1 hab)
    · intro a
      obtain ⟨x,hx⟩ := hfg.2.1 a
      exact ⟨g x,hx⟩

theorem same_side_swap {c : α → Bool} {a b : α} (he : c a = c b) :
    (partitionCarrier c).linked a b := by
  refine ⟨swap_injective a b,fun x => ⟨swap a b x,swap_twice a b x⟩,Or.inl ?_⟩
  intro x
  by_cases ha : x = a
  · subst x; rw [swap_left,he]
  · by_cases hb : x = b
    · subst x; rw [swap_right,he]
    · rw [swap_other ha hb]

theorem cross_swap_breaks {c : α → Bool} {a b z : α} (hab : c a ≠ c b)
    (hza : z ≠ a) (hzb : z ≠ b) : ¬ Preserves c (swap a b) := by
  intro hp
  rcases hp with h | h
  · exact hab ((swap_left a b) ▸ (h a).symm)
  · have hh := h z
    rw [swap_other hza hzb] at hh
    cases hc : c z <;> simp_all

theorem cut_equiv {c d : α → Bool} {T : α → α}
    (ht : ∀ x, c (T x) = d x) :
    Preserves c T ↔ (∀ x, d x = c x) ∨ (∀ x, d x = !(c x)) := by
  unfold Preserves
  simp only [ht]

end Partition

section Factorials

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

theorem fac_pos (n : Nat) : 0 < fac n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos (Nat.succ_pos n) ih

theorem fac_shift (a b : Nat) (hab : a ≤ b) :
    fac (a+1)*fac b ≤ fac a*fac (b+1) := by
  simp only [fac]
  calc
    (a+1)*fac a*fac b = (a+1)*(fac a*fac b) := by ac_rfl
    _ ≤ (b+1)*(fac a*fac b) := Nat.mul_le_mul_right _ (by omega)
    _ = fac a*((b+1)*fac b) := by ac_rfl

theorem fac_shift_strict (a b : Nat) (hab : a < b) :
    fac (a+1)*fac b < fac a*fac (b+1) := by
  simp only [fac]
  calc
    (a+1)*fac a*fac b = (a+1)*(fac a*fac b) := by ac_rfl
    _ < (b+1)*(fac a*fac b) := Nat.mul_lt_mul_of_pos_right (by omega) (Nat.mul_pos (fac_pos a) (fac_pos b))
    _ = fac a*((b+1)*fac b) := by ac_rfl

theorem outward_mono (a b d : Nat) (hab : a ≤ b) (hd : d ≤ a) :
    fac a*fac b ≤ fac (a-d)*fac (b+d) := by
  induction d with
  | zero => simp
  | succ d ih =>
    have hp : a-d = (a-(d+1))+1 := by omega
    calc
      fac a*fac b ≤ fac (a-d)*fac (b+d) := ih (by omega)
      _ = fac (a-(d+1)+1)*fac (b+d) := by rw [← hp]
      _ ≤ fac (a-(d+1))*fac ((b+d)+1) := fac_shift _ _ (by omega)
      _ = fac (a-(d+1))*fac (b+(d+1)) := by congr 1

theorem balanced_even_min (m k l : Nat) (hs : k+l = 2*m) :
    fac m*fac m ≤ fac k*fac l := by
  by_cases hk : k ≤ m
  · have hh := outward_mono m m (m-k) (by omega) (by omega)
    have ha : m-(m-k) = k := by omega
    have hb : m+(m-k) = l := by omega
    rwa [ha,hb] at hh
  · have hh := outward_mono m m (m-l) (by omega) (by omega)
    have ha : m-(m-l) = l := by omega
    have hb : m+(m-l) = k := by omega
    rw [ha,hb] at hh
    simpa only [Nat.mul_comm (fac l) (fac k)] using hh

theorem balanced_odd_min (m k l : Nat) (hs : k+l = 2*m+1) :
    fac m*fac (m+1) ≤ fac k*fac l := by
  by_cases hk : k ≤ m
  · have hh := outward_mono m (m+1) (m-k) (by omega) (by omega)
    have ha : m-(m-k) = k := by omega
    have hb : m+1+(m-k) = l := by omega
    rwa [ha,hb] at hh
  · have hh := outward_mono m (m+1) (m-l) (by omega) (by omega)
    have ha : m-(m-l) = l := by omega
    have hb : m+1+(m-l) = k := by omega
    rw [ha,hb] at hh
    simpa only [Nat.mul_comm (fac l) (fac k)] using hh

theorem noncentral_even_min (m k l : Nat) (hm : 1 ≤ m)
    (hs : k+l = 2*m) (hk : k ≠ m) :
    fac (m-1)*fac (m+1) ≤ fac k*fac l := by
  by_cases hkm : k < m
  · have hh := outward_mono (m-1) (m+1) (m-1-k) (by omega) (by omega)
    have ha : m-1-(m-1-k) = k := by omega
    have hb : m+1+(m-1-k) = l := by omega
    rwa [ha,hb] at hh
  · have hh := outward_mono (m-1) (m+1) (m-1-l) (by omega) (by omega)
    have ha : m-1-(m-1-l) = l := by omega
    have hb : m+1+(m-1-l) = k := by omega
    rw [ha,hb] at hh
    simpa only [Nat.mul_comm (fac l) (fac k)] using hh

theorem midpoint_penalty (m : Nat) (hm : 2 ≤ m) :
    fac (m-1)*fac (m+1) < 2*(fac m*fac m) := by
  have he : fac m = m*fac (m-1) := by
    cases m with
    | zero => omega
    | succ m => simp [fac]
  change fac (m-1)*((m+1)*fac m) < 2*(fac m*fac m)
  calc
    fac (m-1)*((m+1)*fac m) = (m+1)*(fac (m-1)*fac m) := by ac_rfl
    _ < (2*m)*(fac (m-1)*fac m) := Nat.mul_lt_mul_of_pos_right (by omega) (Nat.mul_pos (fac_pos _) (fac_pos _))
    _ = 2*(fac m*fac m) := by
      rw [he]
      ac_rfl

end Factorials

#print axioms preserves_iff_uniform
#print axioms crossing_exists
#print axioms all_links_of_cross
#print axioms breaking_forces_all
#print axioms partitionCarrier
#print axioms same_side_swap
#print axioms cross_swap_breaks
#print axioms cut_equiv
#print axioms fac_shift_strict
#print axioms outward_mono
#print axioms balanced_even_min
#print axioms balanced_odd_min
#print axioms noncentral_even_min
#print axioms midpoint_penalty
section Literal
variable {α : Type}

/-- A predicate propagates backward along a list from its last entry. -/
theorem path_from_last (M : α → Prop) (L : List α)
    (hend : ∀ a, L.getLast? = some a → M a)
    (hstep : ∀ P a b Q, L = P ++ a :: b :: Q → M b → M a) :
    ∀ x, x ∈ L → M x := by
  induction L with
  | nil => simp
  | cons a L ih =>
    cases L with
    | nil =>
      intro x hx
      have hx' : x = a := by simpa using hx
      subst x; exact hend a rfl
    | cons b Q =>
      have ht : ∀ x, x ∈ b::Q → M x := ih
        (fun z hz => hend z (by simpa using hz))
        (fun P u v R h hm => hstep (a::P) u v R (by simpa using congrArg (List.cons a) h) hm)
      intro x hx
      rcases List.mem_cons.mp hx with he | he
      · subst x; exact hstep [] a b Q rfl (ht b (by simp))
      · exact ht x he

/-- A predicate propagates forward along a list from its first entry. -/
theorem path_from_first (M : α → Prop) (L : List α)
    (hend : ∀ a, L.head? = some a → M a)
    (hstep : ∀ P a b Q, L = P ++ a :: b :: Q → M a → M b) :
    ∀ x, x ∈ L → M x := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ha := hend a rfl
    cases L with
    | nil =>
      intro x hx
      have hx' : x = a := by simpa using hx
      subst x; exact ha
    | cons b Q =>
      have hb := hstep [] a b Q rfl ha
      intro x hx
      rcases List.mem_cons.mp hx with he | he
      · subst x; exact ha
      · apply ih (fun z hz => by
            have hzb : z = b := by simpa using hz.symm
            exact hzb.symm ▸ hb)
          (fun P u v R h hm => hstep (a::P) u v R (by simpa using congrArg (List.cons a) h) hm) x he

namespace GlobalOrder
variable {n : Nat} (θ : FrasnayConstructive79.GlobalOrder n)

/-- Arbitrary exceptional inverse-rank permutation, positive charts unchanged. -/
def relativeAny (h : Fin (n+1) → Fin (n+1)) (i : Label n) : Fin (n+1) → Fin (n+1) :=
  match i with
  | none => h ∘ θ.natural
  | some a => θ.relative (some a)

theorem natural_surj : Function.Surjective θ.natural := by
  intro x
  obtain ⟨y,hy⟩ := θ.relative_surj none (endSwap n x)
  rw [θ.relative_zero] at hy
  exact ⟨y,swap_injective _ _ hy⟩

noncomputable def invNatural : Fin (n+1) → Fin (n+1) :=
  fun x => Classical.choose (natural_surj θ x)

theorem natural_inv (x : Fin (n+1)) : θ.natural (invNatural θ x) = x :=
  Classical.choose_spec (natural_surj θ x)

theorem inv_natural (x : Fin (n+1)) : invNatural θ (θ.natural x) = x :=
  θ.natural_inj (natural_inv θ (θ.natural x))

noncomputable def normalized (h : Fin (n+1) → Fin (n+1)) (i : Label n) : Fin (n+1) → Fin (n+1) :=
  relativeAny θ h i ∘ invNatural θ

theorem normalized_zero (h : Fin (n+1) → Fin (n+1)) : normalized θ h none = h := by
  funext x; simp [normalized,relativeAny,natural_inv]

theorem normalized_mul (h : Fin (n+1) → Fin (n+1)) (i : Label n) :
    normalized θ h i ∘ θ.natural = relativeAny θ h i := by
  funext x; simp [normalized,inv_natural]

theorem normalized_adjacent (h : Fin (n+1) → Fin (n+1))
    {L R : List (Label n)} {a b : Fin (n+1)}
    (hw : θ.word = L ++ some a :: some b :: R) :
    normalized θ h (some a) = swap a b ∘ normalized θ h (some b) := by
  change θ.relative (some a) ∘ invNatural θ = swap a b ∘ (θ.relative (some b) ∘ invNatural θ)
  rw [θ.adjacent_positive hw]
  rfl

theorem normalized_zero_before (h : Fin (n+1) → Fin (n+1))
    {L R : List (Label n)} {a : Fin (n+1)}
    (hw : θ.word = L ++ none :: some a :: R) : normalized θ h (some a) = id := by
  change θ.relative (some a) ∘ invNatural θ = id
  rw [← θ.zero_before hw]
  funext x; exact natural_inv θ x

theorem normalized_zero_after (h : Fin (n+1) → Fin (n+1))
    {L R : List (Label n)} {a : Fin (n+1)}
    (hw : θ.word = L ++ some a :: none :: R) : normalized θ h (some a) = id := by
  change θ.relative (some a) ∘ invNatural θ = id
  rw [θ.zero_after hw]
  funext x; exact natural_inv θ x

/-- Exact generators of the normalized (pairwise-quotient) group. -/
theorem normalized_iff (G : PermCarrier (Fin (n+1)))
    (h : Fin (n+1) → Fin (n+1)) {A B : List (Fin (n+1))}
    (hw : θ.word = A.map some ++ none :: B.map some) :
    (∀ i, G.mem (normalized θ h i)) ↔
    G.mem h ∧ (∀ x y, x ∈ A → y ∈ A → G.linked x y) ∧
      (∀ x y, x ∈ B → y ∈ B → G.linked x y) := by
  constructor
  · intro hn
    refine ⟨?_,?_,?_⟩
    · rw [← normalized_zero θ h]; exact hn none
    · apply G.linked_list
      intro P a b Q hA
      have he : θ.word = P.map some ++ some a :: some b :: (Q.map some ++ none :: B.map some) := by
        simpa [hA,List.map_append,List.append_assoc] using hw
      apply G.quot (g := normalized θ h (some b))
      · rw [← normalized_adjacent θ h he]; exact hn (some a)
      · exact hn (some b)
    · apply G.linked_list
      intro P a b Q hB
      have he : θ.word = (A.map some ++ none :: P.map some) ++ some a :: some b :: Q.map some := by
        simpa [hB,List.map_append,List.append_assoc] using hw
      apply G.quot (g := normalized θ h (some b))
      · rw [← normalized_adjacent θ h he]; exact hn (some a)
      · exact hn (some b)
  · rintro ⟨hh,hA,hB⟩ i
    cases i with
    | none => rwa [normalized_zero]
    | some a =>
      rcases θ.split_covers hw a with ha | hb
      · apply path_from_last (fun x => G.mem (normalized θ h (some x))) A ?_ ?_ a ha
        · intro z hz
          obtain ⟨P,hP⟩ := List.getLast?_eq_some_iff.mp hz
          have he : θ.word = P.map some ++ some z :: none :: B.map some := by
            simpa [hP,List.map_append,List.append_assoc] using hw
          rw [normalized_zero_after θ h he]; exact G.one
        · intro P x y Q hP hy
          have he : θ.word = P.map some ++ some x :: some y :: (Q.map some ++ none :: B.map some) := by
            simpa [hP,List.map_append,List.append_assoc] using hw
          rw [normalized_adjacent θ h he]
          exact G.mul (hA x y (by simp [hP]) (by simp [hP])) hy
      · apply path_from_first (fun x => G.mem (normalized θ h (some x))) B ?_ ?_ a hb
        · intro z hz
          cases B with
          | nil => simp at hz
          | cons b Q =>
            have hz' : z = b := by simpa using hz.symm
            subst z
            have he : θ.word = A.map some ++ none :: some b :: Q.map some := by simpa using hw
            rw [normalized_zero_before θ h he]; exact G.one
        · intro P x y Q hP hx
          have he : θ.word = (A.map some ++ none :: P.map some) ++ some x :: some y :: Q.map some := by
            simpa [hP,List.map_append,List.append_assoc] using hw
          have heq := normalized_adjacent θ h he
          have heq' : normalized θ h (some y) = swap x y ∘ normalized θ h (some x) := by
            rw [heq]
            funext z; exact (swap_twice _ _ _).symm
          rw [heq']
          exact G.mul (hB x y (by simp [hP]) (by simp [hP])) hx

/-- The natural word is one of the positive relative permutations. -/
theorem some_relative_natural (h : Fin (n+1) → Fin (n+1))
    {A B : List (Fin (n+1))} (hw : θ.word = A.map some ++ none :: B.map some) :
    ∃ a : Fin (n+1), relativeAny θ h (some a) = θ.natural := by
  cases B with
  | cons b Q =>
    refine ⟨b,?_⟩
    exact (θ.zero_before (L := A.map some) (R := Q.map some) (a := b) (by simpa using hw)).symm
  | nil =>
    rcases List.eq_nil_or_concat A with hA | ⟨P,a,hA⟩
    · have hlen := θ.split_len hw
      simp [hA] at hlen
    · have he : θ.word = P.map some ++ some a :: none :: [] := by
        simpa [hA,List.concat_eq_append,List.map_append,List.append_assoc] using hw
      exact ⟨a,θ.zero_after he⟩

/-- Exact generators of the original Frasnay group (not only a sufficient family). -/
theorem relativeAny_iff (G : PermCarrier (Fin (n+1)))
    (h : Fin (n+1) → Fin (n+1)) {A B : List (Fin (n+1))}
    (hw : θ.word = A.map some ++ none :: B.map some) :
    (∀ i, G.mem (relativeAny θ h i)) ↔
    G.mem θ.natural ∧ G.mem h ∧ (∀ x y, x ∈ A → y ∈ A → G.linked x y) ∧
      (∀ x y, x ∈ B → y ∈ B → G.linked x y) := by
  constructor
  · intro hr
    obtain ⟨a,ha⟩ := some_relative_natural θ h hw
    have ht : G.mem θ.natural := by rw [← ha]; exact hr (some a)
    refine ⟨ht,(normalized_iff θ G h hw).1 ?_⟩
    intro i
    apply G.quot (g := θ.natural)
    · rw [normalized_mul]; exact hr i
    · exact ht
  · rintro ⟨ht,hh⟩ i
    rw [← normalized_mul θ h i]
    exact G.mul ((normalized_iff θ G h hw).2 hh i) ht

/-- The left side of the distinguished label is one color. -/
def side (A : List (Fin (n+1))) (x : Fin (n+1)) : Bool := decide (x ∈ A)

theorem split_disjoint {A B : List (Fin (n+1))}
    (hw : θ.word = A.map some ++ none :: B.map some) {x : Fin (n+1)}
    (ha : x ∈ A) (hb : x ∈ B) : False := by
  have hd := θ.nodup
  rw [hw] at hd
  obtain ⟨_,_,hdis⟩ := List.nodup_append.mp hd
  exact hdis (some x) (by simp [ha]) (some x) (by simp [hb]) rfl

theorem sameSide_links (G : PermCarrier (Fin (n+1))) {A B : List (Fin (n+1))}
    (hw : θ.word = A.map some ++ none :: B.map some)
    (hA : ∀ x y, x ∈ A → y ∈ A → G.linked x y)
    (hB : ∀ x y, x ∈ B → y ∈ B → G.linked x y) :
    ∀ x y, side A x = side A y → G.linked x y := by
  intro x y he
  by_cases hx : x ∈ A
  · have hy : y ∈ A := by simpa [side,hx] using he.symm
    exact hA x y hx hy
  · have hy : y ∉ A := by simpa [side,hx] using he.symm
    exact hB x y ((θ.split_covers hw x).resolve_left hx) ((θ.split_covers hw y).resolve_left hy)

theorem natural_cut_color {A B : List (Fin (n+1))}
    (hw : θ.word = A.map some ++ none :: B.map some) (x : Fin (n+1)) :
    side A (θ.natural x) = decide (x.val < A.length) := by
  rw [θ.split_natural hw]
  by_cases hx : x.val < A.length
  · have ha : atPos (A ++ B) (θ.split_len hw) x ∈ A := by
      change (A ++ B)[x.val]'(by rw [θ.split_len hw]; exact x.isLt) ∈ A
      rw [List.getElem_append_left hx]
      exact List.getElem_mem hx
    simp [side,ha,hx]
  · have hb : atPos (A ++ B) (θ.split_len hw) x ∈ B := by
      change (A ++ B)[x.val]'(by rw [θ.split_len hw]; exact x.isLt) ∈ B
      rw [List.getElem_append_right (by omega : A.length ≤ x.val)]
      exact List.getElem_mem _
    have ha : atPos (A ++ B) (θ.split_len hw) x ∉ A := fun ha => split_disjoint θ hw ha hb
    simp [side,ha,hx]

theorem third_point (hn : 2 ≤ n) (a b : Fin (n+1)) :
    ∃ z : Fin (n+1), z ≠ a ∧ z ≠ b := by
  by_cases h0 : a.val ≠ 0 ∧ b.val ≠ 0
  · exact ⟨⟨0,by omega⟩,fun h => h0.1 (congrArg Fin.val h.symm),fun h => h0.2 (congrArg Fin.val h.symm)⟩
  · by_cases h1 : a.val ≠ 1 ∧ b.val ≠ 1
    · exact ⟨⟨1,by omega⟩,fun h => h1.1 (congrArg Fin.val h.symm),fun h => h1.2 (congrArg Fin.val h.symm)⟩
    · refine ⟨⟨2,by omega⟩,?_,?_⟩ <;> intro he <;> have he' := congrArg Fin.val he <;> simp at he' <;> omega

theorem partition_not_full (hn : 2 ≤ n) {A B : List (Fin (n+1))}
    (hw : θ.word = A.map some ++ none :: B.map some) (ha : A ≠ []) (hb : B ≠ []) :
    ∃ f : Fin (n+1) → Fin (n+1), Function.Injective f ∧ ¬ (partitionCarrier (side A)).mem f := by
  obtain ⟨a,ha'⟩ := List.exists_mem_of_ne_nil A ha
  obtain ⟨b,hb'⟩ := List.exists_mem_of_ne_nil B hb
  have hbA : b ∉ A := fun he => split_disjoint θ hw he hb'
  have he : side A a ≠ side A b := by simp [side,ha',hbA]
  obtain ⟨z,hza,hzb⟩ := third_point hn a b
  exact ⟨swap a b,swap_injective a b,fun h => cross_swap_breaks he hza hzb h.2.2⟩

/-- Universal quantification over all containing permutation carriers is the
statement that the generated subgroup is the full symmetric group. -/
def FullD (h : Fin (n+1) → Fin (n+1)) : Prop :=
    ∀ G : PermCarrier (Fin (n+1)), (∀ i, G.mem (normalized θ h i)) →
      ∀ f, Function.Injective f → G.mem f

def FullH (h : Fin (n+1) → Fin (n+1)) : Prop :=
    ∀ G : PermCarrier (Fin (n+1)), (∀ i, G.mem (relativeAny θ h i)) →
      ∀ f, Function.Injective f → G.mem f

/-- Exact quotient-group failure criterion for any nontrivial split, r>=3. -/
theorem fullD_iff (hn : 2 ≤ n) (h : Fin (n+1) → Fin (n+1))
    (hi : Function.Injective h) (hs : Function.Surjective h)
    {A B : List (Fin (n+1))} (hw : θ.word = A.map some ++ none :: B.map some)
    (ha : A ≠ []) (hb : B ≠ []) : FullD θ h ↔ ¬ Preserves (side A) h := by
  constructor
  · intro hf hp
    let G := partitionCarrier (side A)
    have hg : ∀ i, G.mem (normalized θ h i) := (normalized_iff θ G h hw).2
      ⟨⟨hi,hs,hp⟩,
        fun x y hx hy => same_side_swap (by simp [side,hx,hy]),
        fun x y hx hy => same_side_swap (by
          have hx' : x ∉ A := fun he => split_disjoint θ hw he hx
          have hy' : y ∉ A := fun he => split_disjoint θ hw he hy
          simp [side,hx',hy'])⟩
    obtain ⟨f,hfi,hfn⟩ := partition_not_full θ hn hw ha hb
    exact hfn (hf G hg f hfi)
  · intro hp G hg
    obtain ⟨hh,hA,hB⟩ := (normalized_iff θ G h hw).1 hg
    exact breaking_forces_all G (side A) (sameSide_links θ G hw hA hB)
      (List.finRange (n+1)) List.mem_finRange hh hi hs hp

/-- Exact original-group failure criterion, including the natural word. -/
theorem fullH_iff (hn : 2 ≤ n) (h : Fin (n+1) → Fin (n+1))
    (hi : Function.Injective h) (hs : Function.Surjective h)
    {A B : List (Fin (n+1))} (hw : θ.word = A.map some ++ none :: B.map some)
    (ha : A ≠ []) (hb : B ≠ []) : FullH θ h ↔
    ¬ (Preserves (side A) θ.natural ∧ Preserves (side A) h) := by
  constructor
  · rintro hf ⟨ht,hp⟩
    let G := partitionCarrier (side A)
    have hg : ∀ i, G.mem (relativeAny θ h i) := (relativeAny_iff θ G h hw).2
      ⟨⟨θ.natural_inj,natural_surj θ,ht⟩,⟨hi,hs,hp⟩,
        fun x y hx hy => same_side_swap (by simp [side,hx,hy]),
        fun x y hx hy => same_side_swap (by
          have hx' : x ∉ A := fun he => split_disjoint θ hw he hx
          have hy' : y ∉ A := fun he => split_disjoint θ hw he hy
          simp [side,hx',hy'])⟩
    obtain ⟨f,hfi,hfn⟩ := partition_not_full θ hn hw ha hb
    exact hfn (hf G hg f hfi)
  · intro hp G hg
    obtain ⟨ht,hh,hA,hB⟩ := (relativeAny_iff θ G h hw).1 hg
    have hl := sameSide_links θ G hw hA hB
    by_cases hpres : Preserves (side A) θ.natural
    · have hnot : ¬ Preserves (side A) h := fun he => hp ⟨hpres,he⟩
      exact breaking_forces_all G (side A) hl (List.finRange (n+1)) List.mem_finRange hh hi hs hnot
    · exact breaking_forces_all G (side A) hl (List.finRange (n+1)) List.mem_finRange ht θ.natural_inj (natural_surj θ) hpres

/-- A trivial split already provides all transpositions for either group. -/
theorem trivial_split_full (h : Fin (n+1) → Fin (n+1))
    {A B : List (Fin (n+1))} (hw : θ.word = A.map some ++ none :: B.map some)
    (he : A = [] ∨ B = []) : FullD θ h ∧ FullH θ h := by
  have hd : FullD θ h := by
    intro G hg f hf
    obtain ⟨_,hA,hB⟩ := (normalized_iff θ G h hw).1 hg
    have hall : ∀ x y, G.linked x y := by
      intro x y
      rcases he with he | he
      · have hx : x ∈ B := by simpa [he] using θ.split_covers hw x
        have hy : y ∈ B := by simpa [he] using θ.split_covers hw y
        exact hB x y hx hy
      · have hx : x ∈ A := by simpa [he] using θ.split_covers hw x
        have hy : y ∈ A := by simpa [he] using θ.split_covers hw y
        exact hA x y hx hy
    exact G.all_injective_of_swaps (List.finRange (n+1)) hall f hf (fun x hx => False.elim (hx (List.mem_finRange x)))
  refine ⟨hd,?_⟩
  intro G hg f hf
  exact hd G ((normalized_iff θ G h hw).2 ((relativeAny_iff θ G h hw).1 hg).2) f hf

end GlobalOrder
end Literal

#print axioms GlobalOrder.normalized_iff
#print axioms GlobalOrder.relativeAny_iff
#print axioms GlobalOrder.natural_cut_color
#print axioms GlobalOrder.fullD_iff
#print axioms GlobalOrder.fullH_iff
#print axioms GlobalOrder.trivial_split_full

end FailureCounts22
