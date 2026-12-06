import Std

/-! Independent graph-level reconstruction of the repeated-radius spider theorem.
A spider is represented by a designated head and finitely many labelled arms.
Zero-length arms are allowed, so terminal peeling does not change the labels.
All inequalities and constructions are over Nat; no graph-library axioms.
-/
namespace SpiderAgent43

abbrev Arm := Nat × Nat
inductive Vertex where
  | head
  | arm (label depth : Nat)
  deriving DecidableEq, Repr

def valid (L : List Arm) : Vertex → Prop
  | .head => True
  | .arm a d => 0 < d ∧ ∃ len, (a,len) ∈ L ∧ d ≤ len

def dist : Vertex → Vertex → Nat
  | .head, .head => 0
  | .head, .arm _ d => d
  | .arm _ d, .head => d
  | .arm a d, .arm b e => if a = b then (d-e)+(e-d) else d+e

def mass : List Arm → Nat
  | [] => 0
  | a::L => a.2 + mass L

def order (L : List Arm) : Nat := 1 + mass L

def rad (W B k : Nat) : Nat := (B-1-k)/W

def capacity (W : Nat) : Nat → Nat
  | 0 => 0
  | b+1 => capacity W b + (2*(b/W)+1)

def Covered (L : List Arm) (W B : Nat) : Prop :=
  ∃ center : Nat → Vertex,
    (∀ k, k < B → valid L (center k)) ∧
    ∀ v, valid L v → ∃ k, k < B ∧ dist (center k) v ≤ rad W B k

@[simp] theorem mass_append (A L : List Arm) : mass (A++L) = mass A+mass L := by
  induction A with
  | nil => simp [mass]
  | cons a A ih => simp [mass, ih, Nat.add_assoc]

theorem mass_perm {A L : List Arm} (h : A.Perm L) : mass A = mass L := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [mass, ih]
  | swap a b l => simp [mass]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem valid_perm {A L : List Arm} (h : A.Perm L) (v : Vertex) : valid A v ↔ valid L v := by
  cases v with
  | head => simp [valid]
  | arm a d => simp only [valid]; constructor <;> rintro ⟨hd,len,hm,hl⟩
               · exact ⟨hd,len,h.mem_iff.mp hm,hl⟩
               · exact ⟨hd,len,h.mem_iff.mpr hm,hl⟩

theorem covered_perm {A L : List Arm} (h : A.Perm L) (W B : Nat) : Covered A W B ↔ Covered L W B := by
  constructor <;> rintro ⟨f,hf,hc⟩
  · exact ⟨f,fun k hk => (valid_perm h _).mp (hf k hk),fun v hv => hc v ((valid_perm h _).mpr hv)⟩
  · exact ⟨f,fun k hk => (valid_perm h _).mpr (hf k hk),fun v hv => hc v ((valid_perm h _).mp hv)⟩

theorem mass_filter_le (L : List Arm) (p : Arm → Bool) : mass (L.filter p) ≤ mass L := by
  induction L with
  | nil => simp [mass]
  | cons a L ih => simp only [List.filter_cons]; split <;> simp [mass] <;> omega

theorem mass_lower (L : List Arm) (m : Nat) (h : ∀ a ∈ L, m ≤ a.2) : m*L.length ≤ mass L := by
  induction L with
  | nil => simp [mass]
  | cons a L ih =>
    have ha := h a (by simp)
    have hl := ih (fun x hx => h x (by simp [hx]))
    simp [mass, Nat.mul_succ]
    omega

theorem mass_eq_lower (L : List Arm) (m : Nat) (h : ∀ a ∈ L, m ≤ a.2)
    (he : mass L ≤ m*L.length) : ∀ a ∈ L, a.2=m := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ha := h a (by simp)
    have hl := fun x (hx : x ∈ L) => h x (by simp [hx])
    have hm := mass_lower L m hl
    simp [mass, Nat.mul_succ] at he
    intro x hx
    simp at hx
    rcases hx with rfl | hx
    · omega
    · exact ih hl (by omega) x hx

theorem mass_eq_filter_pos (L : List Arm) (p : Arm → Bool)
    (h : mass L ≤ mass (L.filter p)) : ∀ a ∈ L, 0 < a.2 → p a = true := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have hm := mass_filter_le L p
    simp only [mass, List.filter_cons] at h
    by_cases hp : p a = true
    · rw [if_pos hp] at h
      simp only [mass] at h
      intro b hb hbpos
      simp at hb
      rcases hb with rfl | hb
      · exact hp
      · exact ih (by omega) b hb hbpos
    · have hfalse : p a = false := by cases hpa : p a <;> simp_all
      rw [hfalse] at h
      simp at h
      have ha : a.2 = 0 := by omega
      intro b hb hbpos
      simp at hb
      rcases hb with rfl | hb
      · omega
      · exact ih (by omega) b hb hbpos

theorem prefix_lower (L : List Arm) (m j : Nat) (hj : j < L.length)
    (hs : L.Pairwise (fun a b => b.2 ≤ a.2)) (hm : ∀ a ∈ L, m ≤ a.2) :
    (j+1)*L[j].2 + (L.length-(j+1))*m ≤ mass L := by
  have ht : ∀ a ∈ L.take (j+1), L[j].2 ≤ a.2 := by
    intro a ha
    obtain ⟨i,hi,he⟩ := List.mem_take_iff_getElem.mp ha
    have hil : i < L.length := Nat.lt_of_lt_of_le hi (Nat.min_le_right _ _)
    subst a
    by_cases hij : i=j
    · subst i; exact Nat.le_refl _
    · exact List.pairwise_iff_getElem.mp hs i j hil hj (by omega)
  have hd : ∀ a ∈ L.drop (j+1), m ≤ a.2 := by
    intro a ha
    exact hm a (List.mem_of_mem_drop ha)
  have h1 := mass_lower (L.take (j+1)) L[j].2 ht
  have h2 := mass_lower (L.drop (j+1)) m hd
  have h3 := mass_append (L.take (j+1)) (L.drop (j+1))
  rw [List.take_append_drop] at h3
  rw [List.length_take, Nat.min_eq_left (by omega)] at h1
  rw [List.length_drop] at h2
  rw [Nat.mul_comm L[j].2] at h1
  rw [Nat.mul_comm m] at h2
  omega

-- Capacity formula and basic envelope. Independent natural-number formulation.
theorem cap_block (W R s : Nat) (hW : 0 < W) (hs : s ≤ W) :
    capacity W (W*R+s) = capacity W (W*R)+s*(2*R+1) := by
  induction s with
  | zero => simp
  | succ s ih =>
    have hdiv : (W*R+s)/W = R := by
      rw [Nat.mul_add_div hW, Nat.div_eq_of_lt (by omega), Nat.add_zero]
    rw [show W*R+(s+1) = (W*R+s)+1 by omega, capacity, ih (by omega), hdiv]
    grind

theorem cap_blocks (W R : Nat) (hW : 0 < W) : capacity W (W*R) = W*R^2 := by
  induction R with
  | zero => simp [capacity]
  | succ R ih =>
    rw [show W*(R+1)=W*R+W by grind, cap_block W R W hW (by omega), ih]
    grind

theorem cap_formula (W R s : Nat) (hW : 0 < W) (hs : s ≤ W) :
    capacity W (W*R+s) = W*R^2+s*(2*R+1) := by
  rw [cap_block W R s hW hs, cap_blocks W R hW]

theorem budget_decomp (W b : Nat) (hW : 0 < W) :
    b+1 = W*(b/W)+(b%W+1) ∧ 1 ≤ b%W+1 ∧ b%W+1 ≤ W := by
  have hm := Nat.mod_add_div b W
  have hl := Nat.mod_lt b hW
  omega

theorem envelope (W R s : Nat) (hs : s ≤ W) :
    W*R^2+s*(2*R+1) ≤ (W*R+s)*(R+1) := by
  have h := Nat.sub_add_cancel hs
  have he : W*R^2+s*(2*R+1)+R*(W-s) = (W*R+s)*(R+1) := by grind
  omega

theorem square_envelope (W R s : Nat) (hs : s ≤ W) :
    (W*R+s)^2 ≤ W*(W*R^2+s*(2*R+1)) := by
  have h := Nat.sub_add_cancel hs
  have he : (W*R+s)^2 + s*(W-s) = W*(W*R^2+s*(2*R+1)) := by grind
  omega

theorem tail_count (W B R s t n : Nat) (hB : B=W*R+s) (hs : s≤W)
    (hn : 1+t*(R+1)≤n) (hC : n≤W*R^2+s*(2*R+1)) : t+1≤B := by
  have he := envelope W R s hs
  rw [← hB] at he
  by_cases hh : t+1 ≤ B
  · exact hh
  · have hm := Nat.mul_le_mul_right (R+1) (show B≤t by omega)
    omega

-- For 0-based tail index i, slot i+1, the radius is (B-2-i)/W.
-- If d is one more than that radius, J=B-W*d is no greater than i+1.
theorem index_bound (W B i : Nat) (hW : 0 < W) (hi : i+2 ≤ B) :
    B ≤ W*(rad W B (i+1)+1)+(i+1) := by
  have h := Nat.mod_add_div (B-1-(i+1)) W
  have hl := Nat.mod_lt (B-1-(i+1)) hW
  unfold rad
  rw [Nat.mul_succ]
  omega

-- Expansion for the first deficient tail. The subtraction is justified by 2d≤R.
theorem deficit_expansion (W R s d J : Nat) (hd : 1≤d) (hR : 2*d≤R)
    (hs : s≤W) (hJ : J+W*d=W*R+s) :
    J*(R+2*d)+s = W*R^2+s*(2*R+1)+(R-2*d)*(W*d-s) := by
  have hWd := Nat.mul_le_mul_left W hd
  have hsWd : s≤W*d := by simp at hWd; omega
  have h1 := Nat.sub_add_cancel hR
  have h2 := Nat.sub_add_cancel hsWd
  grind

theorem oversize_impossible (W R s d J j ell n : Nat) (hW : 1≤W) (hs : 1≤s)
    (hsW : s≤W) (hd : 1≤d) (hell : 2*d+1≤ell) (hR : ell≤R)
    (hJ : J+W*d=W*R+s) (hj : J≤j) (hn : 1+j*(R+ell)≤n)
    (hC : n≤W*R^2+s*(2*R+1)) : False := by
  have he := deficit_expansion W R s d J hd (by omega) hsW hJ
  have hmul := Nat.mul_le_mul_left W (show d≤R by omega)
  have hJs : s≤J := by omega
  have ha := Nat.mul_le_mul_right (R+ell) hj
  have hb := Nat.mul_le_mul_left J (show R+2*d+1≤R+ell by omega)
  rw [Nat.mul_add] at hb
  simp at hb
  omega

theorem extra_bound (W R s d J e a n : Nat) (hW : 1≤W) (hs : 1≤s) (hsW : s≤W)
    (hd : 1≤d) (hR : 2*d≤R) (hJ : J+W*d=W*R+s)
    (hn : 1+(J+e)*(R+2*d)+a*(R+1)≤n)
    (hC : n≤W*R^2+s*(2*R+1)) :
    e*(R+2*d)+a*(R+1)≤W-1 := by
  have he := deficit_expansion W R s d J hd hR hsW hJ
  rw [Nat.add_mul] at hn
  omega

theorem enough_slots (W R s d J e a n B : Nat) (hW : 1≤W) (hs : 1≤s) (hsW : s≤W)
    (hd : 1≤d) (hR : 2*d≤R) (hJ : J+W*d=B) (hB : B=W*R+s)
    (hn : 1+(J+e)*(R+2*d)+a*(R+1)≤n)
    (hC : n≤W*R^2+s*(2*R+1)) :
    J+e+2*a+2≤B ∨ (W=1 ∧ d=1 ∧ e=0 ∧ a=0) := by
  have hb := extra_bound W R s d J e a n hW hs hsW hd hR (hJ.trans hB) hn hC
  have h1 := Nat.mul_le_mul_left e (show 3≤R+2*d by omega)
  have h2 := Nat.mul_le_mul_left a (show 3≤R+1 by omega)
  rw [Nat.mul_comm e 3] at h1
  rw [Nat.mul_comm a 3] at h2
  have h3 : 3*(e+a) ≤ W-1 := by omega
  have hWd := Nat.mul_le_mul_left W hd
  simp at hWd
  by_cases hw : W=1
  · by_cases hdd : d=1
    · exact Or.inr ⟨hw,hdd,by omega,by omega⟩
    · subst W
      simp at hJ
      exact Or.inl (by omega)
  · have hh : e+2*a≤W-2 := by omega
    exact Or.inl (by omega)


-- Each assigned radius-r ball covers the first 2r+1 vertices of its tail,
-- or the whole tail if it is shorter. Any remaining last vertex gets a spare slot.
def tailCenter (a : Arm) (R r : Nat) : Vertex := .arm a.1 (min a.2 (R+1+r))
def tip (a : Arm) : Vertex := .arm a.1 a.2

theorem tail_valid {L : List Arm} {a : Arm} {R r : Nat} (ha : a ∈ L) (hl : R<a.2) :
    valid L (tailCenter a R r) := by
  rcases a with ⟨x,len⟩
  simp only [tailCenter, valid, Prod.fst, Prod.snd] at *
  exact ⟨by omega,len,ha,Nat.min_le_left _ _⟩

theorem tip_valid {L : List Arm} {a : Arm} (ha : a ∈ L) (hp : 0<a.2) : valid L (tip a) := by
  rcases a with ⟨x,len⟩
  exact ⟨hp,len,ha,Nat.le_refl _⟩

theorem tail_fits (a : Arm) (R r d : Nat) (hd : R<d) (hl : d≤a.2)
    (hc : d≤R+2*r+1) : dist (tailCenter a R r) (.arm a.1 d) ≤ r := by
  simp [tailCenter, dist]
  omega

theorem tip_self (a : Arm) : dist (tip a) (.arm a.1 a.2) = 0 := by
  simp [tip,dist]

def tailSlots (T : List Arm) (W B R j0 k : Nat) : Vertex :=
  if k=0 then .head
  else if h : k-1<T.length then tailCenter T[k-1] R (rad W B k)
  else if h : j0+(k-(T.length+1))<T.length then tip T[j0+(k-(T.length+1))]
  else .head

theorem tailSlots_valid (L T : List Arm) (W B R j0 : Nat)
    (hm : ∀ a ∈ T, a ∈ L ∧ R<a.2) (k : Nat) : valid L (tailSlots T W B R j0 k) := by
  unfold tailSlots
  split
  · trivial
  · split
    · rename_i h
      have ha := hm T[k-1] (List.getElem_mem h)
      exact tail_valid ha.1 ha.2
    · split
      · rename_i h
        have ha := hm T[j0+(k-(T.length+1))] (List.getElem_mem h)
        exact tip_valid ha.1 (by omega)
      · trivial

theorem tailSlots_head (T : List Arm) (W B R j0 : Nat) : tailSlots T W B R j0 0 = .head := by
  simp [tailSlots]

theorem tailSlots_main (T : List Arm) (W B R j0 i : Nat) (hi : i<T.length) :
    tailSlots T W B R j0 (i+1) = tailCenter T[i] R (rad W B (i+1)) := by
  simp [tailSlots,hi]

theorem tailSlots_spare (T : List Arm) (W B R j0 i : Nat) (hi : i<T.length) (hj : j0≤i) :
    tailSlots T W B R j0 (T.length+1+(i-j0)) = tip T[i] := by
  have h0 : T.length+1+(i-j0) ≠ 0 := by omega
  have h1 : ¬T.length+1+(i-j0)-1<T.length := by omega
  have h2 : j0+(T.length+1+(i-j0)-(T.length+1))=i := by omega
  unfold tailSlots
  rw [if_neg h0, dif_neg h1]
  simp only [h2, dif_pos hi]

theorem cover_tails (L T : List Arm) (W B R j0 : Nat)
    (hR : rad W B 0=R)
    (hm : ∀ a, a ∈ T ↔ a ∈ L ∧ R<a.2)
    (hj : j0≤T.length) (hslots : 1+T.length+(T.length-j0)≤B)
    (hcap : ∀ i (hi : i<T.length), T[i].2≤R+2*rad W B (i+1)+2)
    (hgood : ∀ i (hi : i<T.length), i<j0 → T[i].2≤R+2*rad W B (i+1)+1) : Covered L W B := by
  refine ⟨tailSlots T W B R j0, fun k _ => tailSlots_valid L T W B R j0 (fun a ha => (hm a).mp ha) k, ?_⟩
  intro v hv
  cases v with
  | head =>
    refine ⟨0,by omega,?_⟩
    simp [tailSlots_head,dist]
  | arm x d =>
    obtain ⟨hd,len,hmem,hl⟩ := hv
    by_cases hshort : d≤R
    · refine ⟨0,by omega,?_⟩
      simpa [tailSlots_head,dist,hR] using hshort
    · have htail : (x,len) ∈ T := (hm (x,len)).mpr ⟨hmem,by omega⟩
      obtain ⟨i,hi,he⟩ := List.getElem_of_mem htail
      have hlen : T[i].2=len := congrArg Prod.snd he
      have hx : T[i].1=x := congrArg Prod.fst he
      by_cases hfit : d≤R+2*rad W B (i+1)+1
      · refine ⟨i+1,by omega,?_⟩
        rw [tailSlots_main T W B R j0 i hi]
        simpa [he] using tail_fits T[i] R (rad W B (i+1)) d (by omega) (by omega) hfit
      · have hall := hcap i hi
        have hj0 : j0≤i := by
          by_cases hj0 : i<j0
          · have hg := hgood i hi hj0
            omega
          · omega
        have htip : d=len := by omega
        refine ⟨T.length+1+(i-j0),by omega,?_⟩
        rw [tailSlots_spare T W B R j0 i hi hj0]
        simp [he,tip,dist,htip]

-- Balanced exception: R arms of length R+2, and R+1 slots of radii R,...,0.
-- One center is moved to depth 1 on arm 0; its tip is covered by the final slot.
def exceptionalSlots (T : List Arm) (R k : Nat) : Vertex :=
  if k=0 then .arm (T.getD 0 (0,0)).1 1
  else if k=R then tip (T.getD 0 (0,0))
  else if h : k<T.length then .arm T[k].1 (R+1)
  else .head

theorem exceptional_cover (L T : List Arm) (R : Nat) (hR : 2≤R)
    (ht : T.length=R) (hm : ∀ a ∈ T, a ∈ L ∧ a.2=R+2)
    (hp : ∀ a ∈ L, 0<a.2 → a ∈ T) : Covered L 1 (R+1) := by
  have h0 : 0<T.length := by omega
  have hget : T.getD 0 (0,0)=T[0] := (List.getElem_eq_getD (0,0)).symm
  have ha0 := hm T[0] (List.getElem_mem h0)
  refine ⟨exceptionalSlots T R, ?_, ?_⟩
  · intro k hk
    unfold exceptionalSlots
    rw [hget]
    split
    · exact ⟨by omega,T[0].2,by simpa using ha0.1,by omega⟩
    · split
      · exact tip_valid ha0.1 (by omega)
      · split
        · rename_i h
          have ha := hm T[k] (List.getElem_mem h)
          exact ⟨by omega,T[k].2,by simpa using ha.1,by omega⟩
        · trivial
  · intro v hv
    cases v with
    | head =>
      refine ⟨0,by omega,?_⟩
      simp [exceptionalSlots,dist,rad]
      omega
    | arm x d =>
      obtain ⟨hd,len,hmem,hl⟩ := hv
      have htail := hp (x,len) hmem (by simp; omega)
      have hlen : len=R+2 := (hm (x,len) htail).2
      obtain ⟨i,hi,he⟩ := List.getElem_of_mem htail
      by_cases hlabel : x=T[0].1
      · by_cases hsmall : d≤R+1
        · refine ⟨0,by omega,?_⟩
          unfold exceptionalSlots
          rw [hget]
          simp [dist,hlabel,rad]
          omega
        · have htip : d=T[0].2 := by omega
          refine ⟨R,by omega,?_⟩
          unfold exceptionalSlots
          rw [hget]
          simp [show R≠0 by omega,tip,dist,hlabel,htip,rad]
      · by_cases hsmall : d<R
        · refine ⟨0,by omega,?_⟩
          have hne : T[0].1≠x := Ne.symm hlabel
          unfold exceptionalSlots
          rw [hget]
          simp [dist,hne,rad]
          omega
        · have hine : i≠0 := by
            intro hh
            subst i
            exact hlabel (congrArg Prod.fst he).symm
          have hir : i<R := by omega
          refine ⟨i,by omega,?_⟩
          simp [exceptionalSlots,hine,show i≠R by omega,hi,he,dist,rad]
          omega

theorem least_nat (P : Nat → Prop) (h : ∃ n, P n) : ∃ n, P n ∧ ∀ m, m<n → ¬P m := by
  classical
  obtain ⟨n,hn⟩ := h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hs : ∃ m, m<n ∧ P m
    · obtain ⟨m,hm,hp⟩ := hs
      exact ih m hm hp
    · refine ⟨n,hn,?_⟩
      intro m hm hp
      exact hs ⟨m,hm,hp⟩

-- Sorting preserves labelled arms, so no relabelling premise is needed.
def sortedTails (L : List Arm) (R : Nat) : List Arm :=
  (L.filter (fun a => decide (R<a.2))).mergeSort (fun a b => decide (b.2≤a.2))

theorem sortedTails_mem (L : List Arm) (R : Nat) (a : Arm) :
    a ∈ sortedTails L R ↔ a ∈ L ∧ R<a.2 := by
  simp [sortedTails]

theorem sortedTails_mass (L : List Arm) (R : Nat) : mass (sortedTails L R) ≤ mass L := by
  unfold sortedTails
  rw [mass_perm (List.mergeSort_perm _ _)]
  exact mass_filter_le _ _

theorem sortedTails_sorted (L : List Arm) (R : Nat) :
    (sortedTails L R).Pairwise (fun a b => b.2≤a.2) := by
  unfold sortedTails
  have h := List.pairwise_mergeSort
    (le := fun (a b : Arm) => decide (b.2≤a.2))
    (by intro a b c hab hbc; simp at *; omega)
    (by intro a b; simp; omega)
    (L.filter (fun a => decide (R<a.2)))
  exact h.imp (by intro a b hab; simpa using hab)


-- All arms short: the arithmetic and actual center assignment are combined.
theorem short_case (L : List Arm) (W B R s : Nat)
    (hW : 0<W) (hs : 1≤s) (hsW : s≤W) (hB : B=W*R+s)
    (hR : rad W B 0=R) (hn : order L≤W*R^2+s*(2*R+1))
    (hshort : ∀ a ∈ L, a.2≤2*R) : Covered L W B := by
  classical
  let T := sortedTails L R
  have hm : ∀ a, a ∈ T ↔ a ∈ L ∧ R<a.2 := sortedTails_mem L R
  have hmass : mass T≤mass L := sortedTails_mass L R
  have hsorted : T.Pairwise (fun a b => b.2≤a.2) := sortedTails_sorted L R
  have hmin : ∀ a ∈ T, R+1≤a.2 := fun a ha => (hm a).mp ha |>.2
  have hlower := mass_lower T (R+1) hmin
  have hcount : T.length+1≤B := by
    apply tail_count W B R s T.length (order L) hB hsW _ hn
    unfold order
    rw [Nat.mul_comm T.length]
    omega
  have hprefix : ∀ i (hi : i<T.length),
      1+(i+1)*T[i].2+(T.length-(i+1))*(R+1)≤order L := by
    intro i hi
    have hp := prefix_lower T (R+1) i hi hsorted hmin
    unfold order
    omega
  have hcap : ∀ i (hi : i<T.length), T[i].2≤R+2*rad W B (i+1)+2 := by
    intro i hi
    have hlong := hmin T[i] (List.getElem_mem hi)
    have hupper := hshort T[i] ((hm T[i]).mp (List.getElem_mem hi)).1
    by_cases h : T[i].2≤R+2*rad W B (i+1)+2
    · exact h
    · let d := rad W B (i+1)+1
      let ell := T[i].2-R
      let J := B-W*d
      have hd : 1≤d := by dsimp [d]; omega
      have hell : 2*d+1≤ell := by dsimp [d,ell]; omega
      have hRell : ell≤R := by dsimp [ell]; omega
      have hWd := Nat.mul_le_mul_left W (show d≤R by omega)
      have hJ : J+W*d=B := Nat.sub_add_cancel (by omega)
      have hj : J≤i+1 := by
        have hi0 := index_bound W B i hW (by omega)
        dsimp [J,d] at *
        omega
      have hlen : T[i].2=R+ell := by dsimp [ell]; omega
      have hp := hprefix i hi
      rw [hlen] at hp
      exact False.elim (oversize_impossible W R s d J (i+1) ell (order L)
        hW hs hsW hd hell hRell (hJ.trans hB) hj (by omega) hn)
  let Def (i : Nat) : Prop := ∃ hi : i<T.length, R+2*rad W B (i+1)+1<T[i].2
  by_cases hex : ∃ i, Def i
  · obtain ⟨i,hi,hleast⟩ := least_nat Def hex
    obtain ⟨hit,hdef⟩ := hi
    let d := rad W B (i+1)+1
    let J := B-W*d
    let e := i+1-J
    let a := T.length-(i+1)
    have hd : 1≤d := by dsimp [d]; omega
    have hlen : T[i].2=R+2*d := by
      have hc := hcap i hit
      dsimp [d]
      omega
    have hupper := hshort T[i] ((hm T[i]).mp (List.getElem_mem hit)).1
    have hRd : 2*d≤R := by omega
    have hWd := Nat.mul_le_mul_left W (show d≤R by omega)
    have hJ : J+W*d=B := Nat.sub_add_cancel (by omega)
    have hidx : J≤i+1 := by
      have hi0 := index_bound W B i hW (by omega)
      dsimp [J,d] at *
      omega
    have he : J+e=i+1 := by dsimp [e]; omega
    have ha : i+1+a=T.length := by dsimp [a]; omega
    have hp := hprefix i hit
    rw [hlen,← he] at hp
    have hpn : 1+(J+e)*(R+2*d)+a*(R+1)≤order L := by
      have hea : T.length-(J+e)=a := by dsimp [a]; omega
      simpa only [hea] using hp
    have enough := enough_slots W R s d J e a (order L) B hW hs hsW hd hRd hJ hB hpn hn
    rcases enough with hslots | hexc
    · refine cover_tails L T W B R i hR hm (by omega) ?_ hcap ?_
      · omega
      · intro j hj hji
        have hno := hleast j hji
        by_cases hf : T[j].2≤R+2*rad W B (j+1)+1
        · exact hf
        · exact False.elim (hno ⟨hj,by omega⟩)
    · obtain ⟨hw,hd1,he0,ha0⟩ := hexc
      have hs1 : s=1 := by omega
      have hB1 : B=R+1 := by rw [hw,hs1,Nat.one_mul] at hB; exact hB
      have hJ1 : J=R := by rw [hw,hd1] at hJ; simp at hJ; omega
      have ht : T.length=R := by omega
      have hlast : i+1=R := by omega
      have hlen1 : T[i].2=R+2 := by omega
      have hall : ∀ z ∈ T, R+2≤z.2 := by
        intro z hz
        obtain ⟨j,hj,hzj⟩ := List.getElem_of_mem hz
        rw [← hzj,← hlen1]
        by_cases hji : j=i
        · subst j; exact Nat.le_refl _
        · exact List.pairwise_iff_getElem.mp hsorted j i hj hit (by omega)
      have hlow := mass_lower T (R+2) hall
      have htotal : mass L≤(R+2)*R := by
        rw [hw,hs1] at hn
        unfold order at hn
        have hident : 1+(R+2)*R=1*R^2+1*(2*R+1) := by grind
        omega
      have hEq : mass L≤mass T := by rw [ht] at hlow; omega
      have hallEq := mass_eq_lower T (R+2) hall (by rw [ht]; omega)
      have hfilterEq : mass (L.filter (fun z => decide (R<z.2)))=mass T :=
        (mass_perm (List.mergeSort_perm _ _)).symm
      have hpall : ∀ z ∈ L, 0<z.2 → z ∈ T := by
        intro z hz hpos
        have h := mass_eq_filter_pos L (fun z => decide (R<z.2)) (by rw [hfilterEq]; exact hEq) z hz hpos
        exact (hm z).mpr ⟨hz,of_decide_eq_true h⟩
      rw [hw,hB1]
      exact exceptional_cover L T R (by omega) ht
        (fun z hz => ⟨((hm z).mp hz).1,hallEq z hz⟩) hpall
  · refine cover_tails L T W B R T.length hR hm (by omega) (by omega) hcap ?_
    intro i hi _
    by_cases hf : T[i].2≤R+2*rad W B (i+1)+1
    · exact hf
    · exact False.elim (hex ⟨i,hi,by omega⟩)

-- Terminal peeling extends a cover of the smaller spider by one new largest ball.
theorem peel_step (P Q : List Arm) (label len W b : Nat)
    (hlen : 2*(b/W)+1≤len)
    (hc : Covered (P++(label,len-(2*(b/W)+1))::Q) W b) :
    Covered (P++(label,len)::Q) W (b+1) := by
  classical
  let R := b/W
  let small := P++(label,len-(2*R+1))::Q
  let large := P++(label,len)::Q
  have hm : ∀ v, valid small v → valid large v := by
    intro v hv
    cases v with
    | head => trivial
    | arm x d =>
      obtain ⟨hd,l,hl,hle⟩ := hv
      simp only [small,List.mem_append,List.mem_cons] at hl
      rcases hl with hp | he | hq
      · exact ⟨hd,l,by simp [large,hp],hle⟩
      · have hx : x=label := congrArg Prod.fst he
        have hl' : l=len-(2*R+1) := congrArg Prod.snd he
        subst x
        exact ⟨hd,len,by simp [large],by omega⟩
      · exact ⟨hd,l,by simp [large,hq],hle⟩
  obtain ⟨f,hf,hcov⟩ := hc
  let g : Nat → Vertex := fun k => if k=0 then .arm label (len-R) else f (k-1)
  refine ⟨g,?_,?_⟩
  · intro k hk
    by_cases h0 : k=0
    · simp [g,h0]
      exact ⟨by dsimp [R]; omega,len,by simp [large],by omega⟩
    · simp [g,h0]
      exact hm _ (hf (k-1) (by omega))
  · intro v hv
    by_cases hsmall : valid small v
    · obtain ⟨k,hk,hcover⟩ := hcov v hsmall
      refine ⟨k+1,by omega,?_⟩
      have hr : rad W (b+1) (k+1)=rad W b k := by
        unfold rad
        congr 1 <;> omega
      simpa [g,hr] using hcover
    · cases v with
      | head => exact False.elim (hsmall trivial)
      | arm x d =>
        obtain ⟨hd,l,hl,hle⟩ := hv
        simp only [List.mem_append,List.mem_cons] at hl
        rcases hl with hp | he | hq
        · exact False.elim (hsmall ⟨hd,l,by simp [small,hp],hle⟩)
        · have hx : x=label := congrArg Prod.fst he
          have hl' : l=len := congrArg Prod.snd he
          subst x
          have htail : len-(2*R+1)<d := by
            by_cases h : d≤len-(2*R+1)
            · exact False.elim (hsmall ⟨hd,len-(2*R+1),by simp [small],h⟩)
            · omega
          refine ⟨0,by omega,?_⟩
          have hrad : rad W (b+1) 0=R := by simp [rad,R]
          simp [g,dist,hrad]
          dsimp [R] at *
          omega
        · exact False.elim (hsmall ⟨hd,l,by simp [small,hq],hle⟩)

-- Universal graph-level theorem, with literal radius budget and full cover.
theorem spider_cover (L : List Arm) (W B : Nat) (hW : 0<W)
    (hn : order L≤capacity W B) : Covered L W B := by
  classical
  induction B generalizing L with
  | zero => simp [order,capacity] at hn
  | succ b ih =>
    let R := b/W
    let s := b%W+1
    obtain ⟨hB,hs,hsW⟩ := budget_decomp W b hW
    have hcap : capacity W (b+1)=W*R^2+s*(2*R+1) := by
      rw [hB]
      exact cap_formula W R s hW hsW
    by_cases hex : ∃ a ∈ L, 2*R+1≤a.2
    · obtain ⟨⟨label,len⟩,hmem,hlen⟩ := hex
      obtain ⟨P,Q,rfl⟩ := List.mem_iff_append.mp hmem
      apply peel_step P Q label len W b hlen
      apply ih
      unfold order at *
      simp only [mass_append,mass,Prod.snd] at *
      rw [capacity] at hn
      dsimp [R] at hlen
      omega
    · apply short_case L W (b+1) R s hW hs hsW hB
      · simp [rad,R]
      · omega
      · intro a ha
        by_cases hh : a.2≤2*R
        · exact hh
        · exact False.elim (hex ⟨a,ha,by omega⟩)

-- The exact literal integer square bound; if B is the ceiling of sqrt(nW),
-- then B^2 >= nW, and this result supplies the cover.
theorem spider_square_cover (L : List Arm) (W B : Nat) (hW : 0<W)
    (h : W*order L≤B^2) : Covered L W B := by
  cases B with
  | zero =>
    have h' := Nat.mul_le_mul_left W (show 1≤order L by simp [order])
    simp at h' h
    omega
  | succ b =>
    have ⟨hB,hs,hsW⟩ := budget_decomp W b hW
    have hc := cap_formula W (b/W) (b%W+1) hW hsW
    have he := square_envelope W (b/W) (b%W+1) hsW
    rw [← hB] at hc he
    rw [← hc] at he
    apply spider_cover L W (b+1) hW
    exact Nat.le_of_mul_le_mul_left (Nat.le_trans h he) hW

#print axioms spider_cover
#print axioms spider_square_cover

-- The actual graph of the labelled spider, not an arbitrary metric space.
def Edge (L : List Arm) (u v : Vertex) : Prop := valid L u ∧ valid L v ∧ dist u v=1

theorem dist_symm (u v : Vertex) : dist u v=dist v u := by
  cases u <;> cases v <;> simp [dist, eq_comm, Nat.add_comm]

theorem edge_symm {L u v} (h : Edge L u v) : Edge L v u :=
  ⟨h.2.1,h.1,(dist_symm v u).trans h.2.2⟩

inductive Steps (L : List Arm) : Vertex → Vertex → Nat → Prop where
  | nil (u) (hv : valid L u) : Steps L u u 0
  | step {u v z k} : Steps L u v k → Edge L v z → Steps L u z (k+1)

theorem steps_concat {L u v z k m} (h : Steps L u v k) (g : Steps L v z m) : Steps L u z (k+m) := by
  induction g with
  | nil => simpa using h
  | step _ he ih => simpa [Nat.add_assoc] using Steps.step ih he

theorem steps_reverse {L u v k} (h : Steps L u v k) : Steps L v u k := by
  induction h with
  | nil hv => exact .nil _ hv
  | step _ he ih =>
    have h1 := Steps.step (Steps.nil _ he.2.1) (edge_symm he)
    simpa [Nat.add_comm] using steps_concat h1 ih

def atDepth (a d : Nat) : Vertex := if d=0 then .head else .arm a d

theorem valid_depth {L a len d} (hm : (a,len)∈L) (hd : d≤len) : valid L (atDepth a d) := by
  by_cases h : d=0
  · simp [atDepth,h,valid]
  · simp [atDepth,h,valid]
    exact ⟨by omega,len,hm,hd⟩

theorem depth_edge {L a len d} (hm : (a,len)∈L) (hd : d+1≤len) : Edge L (atDepth a d) (atDepth a (d+1)) := by
  refine ⟨valid_depth hm (by omega),valid_depth hm hd,?_⟩
  by_cases h : d=0 <;> simp [atDepth,h,dist] <;> omega

theorem steps_up {L a len p q} (hm : (a,len)∈L) (hpq : p≤q) (hql : q≤len) :
    Steps L (atDepth a p) (atDepth a q) (q-p) := by
  induction q with
  | zero =>
    have hp : p=0 := by omega
    subst p
    exact .nil _ (valid_depth hm (by omega))
  | succ q ih =>
    by_cases h : p=q+1
    · subst p; simpa using Steps.nil (atDepth a (q+1)) (valid_depth hm hql)
    · have hstep := Steps.step (ih (by omega) (by omega)) (depth_edge hm hql)
      rw [show q+1-p=q-p+1 by omega]
      exact hstep

theorem steps_dist {L u v} (hu : valid L u) (hv : valid L v) : Steps L u v (dist u v) := by
  cases u with
  | head =>
    cases v with
    | head => exact .nil _ hu
    | arm a d =>
      obtain ⟨hd,len,hm,hle⟩ := hv
      simpa [atDepth,show d≠0 by omega,dist] using steps_up hm (Nat.zero_le d) hle
  | arm a d =>
    obtain ⟨hd,len,hm,hle⟩ := hu
    have hdown := steps_reverse (steps_up hm (Nat.zero_le d) hle)
    have hdown' : Steps L (.arm a d) .head d := by simpa [atDepth,show d≠0 by omega] using hdown
    cases v with
    | head => exact hdown'
    | arm b e =>
      obtain ⟨he,len',hm',hle'⟩ := hv
      by_cases hab : a=b
      · subst b
        by_cases hde : d≤e
        · have hwalk := steps_up hm' hde hle'
          simpa [atDepth,show d≠0 by omega,show e≠0 by omega,dist,Nat.sub_eq_zero_of_le hde] using hwalk
        · have hwalk := steps_reverse (steps_up hm (show e≤d by omega) hle)
          simpa [atDepth,show d≠0 by omega,show e≠0 by omega,dist,Nat.sub_eq_zero_of_le (show e≤d by omega)] using hwalk
      · have hup : Steps L .head (.arm b e) e := by
          simpa [atDepth,show e≠0 by omega] using steps_up hm' (Nat.zero_le e) hle'
        simpa [dist,hab] using steps_concat hdown' hup

-- Time is zero-based: time i is source round i+1. Activation means active by time i.
-- A transmission uses the delay of the departing (already activated) vertex.
inductive Activated (L : List Arm) (w : Vertex → Nat) (sources : Nat → Option Vertex) : Nat → Vertex → Prop where
  | ignite {i v} : sources i = some v → valid L v → Activated L w sources i v
  | wait {i j v} : Activated L w sources i v → i≤j → Activated L w sources j v
  | transmit {i u v} : Activated L w sources i u → Edge L u v → Activated L w sources (i+w u) v

theorem active_mono {L w s t i v} (h : Activated L w s i v)
    (hm : ∀ j x, s j=some x → t j=some x) : Activated L w t i v := by
  induction h with
  | ignite hs hv => exact .ignite (hm _ _ hs) hv
  | wait _ hij ih => exact .wait ih hij
  | transmit _ he ih => exact .transmit ih he

theorem activate_steps {L w s i u v n W} (hw : ∀ x, valid L x → w x≤W)
    (h : Steps L u v n) (hu : Activated L w s i u) : Activated L w s (i+W*n) v := by
  induction h with
  | nil => simpa using hu
  | step _ he ih =>
    have hh := Activated.transmit ih he
    apply Activated.wait hh
    rw [Nat.mul_succ]
    have hx := hw _ he.1
    omega

def sourcePrefix (s : Nat → Option Vertex) (k : Nat) : Nat → Option Vertex :=
  fun j => if j<k then s j else none

def Legal (L : List Arm) (w : Vertex → Nat) (s : Nat → Option Vertex) (B : Nat) : Prop :=
  (∀ i, B≤i → s i=none) ∧
  ∀ i v, s i=some v → valid L v ∧ ¬ Activated L w (sourcePrefix s i) i v

def BurnsBy (L : List Arm) (w : Vertex → Nat) (B : Nat) : Prop :=
  0<B ∧ ∃ sources, Legal L w sources B ∧ ∀ v, valid L v → Activated L w sources (B-1) v

theorem legalize_centers (L : List Arm) (w : Vertex → Nat) (B : Nat) (f : Nat → Vertex)
    (hf : ∀ i, i<B → valid L (f i)) :
    ∃ s, Legal L w s B ∧ ∀ i, i<B → Activated L w s i (f i) := by
  classical
  induction B with
  | zero =>
    refine ⟨fun _ => none,⟨by simp,?_⟩,by omega⟩
    intro i v h; contradiction
  | succ k ih =>
    obtain ⟨s,hs,ha⟩ := ih (fun i hi => hf i (by omega))
    by_cases h : Activated L w s k (f k)
    · refine ⟨s,⟨fun i hi => hs.1 i (by omega),hs.2⟩,?_⟩
      intro i hi
      by_cases hei : i=k
      · simpa [hei] using h
      · exact ha i (by omega)
    · let t : Nat → Option Vertex := fun i => if i=k then some (f k) else s i
      have hm : ∀ i v, s i=some v → t i=some v := by
        intro i v hv
        by_cases hi : i=k
        · subst i; rw [hs.1 k (by omega)] at hv; contradiction
        · simp [t,hi,hv]
      refine ⟨t,⟨?_,?_⟩,?_⟩
      · intro i hi; have hsi := hs.1 i (by omega); simp [t,show i≠k by omega,hsi]
      · intro i v hv
        by_cases hi : i=k
        · subst i; have hfv : f k=v := by simpa [t] using hv
          subst v
          have hp : sourcePrefix t k=s := by
            funext j
            by_cases hj : j<k
            · simp [sourcePrefix,t,hj,show j≠k by omega]
            · simp [sourcePrefix,hj,hs.1 j (by omega)]
          exact ⟨hf k (by omega),by rw [hp]; exact h⟩
        · have hsv : s i=some v := by simpa [t,hi] using hv
          have hik : i<k := by
            by_cases hh : i<k
            · exact hh
            · rw [hs.1 i (by omega)] at hsv; contradiction
          have hp : sourcePrefix t i=sourcePrefix s i := by
            funext j
            by_cases hj : j<i
            · simp [sourcePrefix,t,hj,show j≠k by omega]
            · simp [sourcePrefix,hj]
          simpa [hp] using hs.2 i v hsv
      · intro i hi
        by_cases hei : i=k
        · subst i; exact .ignite (by simp [t]) (hf k (by omega))
        · exact active_mono (ha i (by omega)) hm

theorem cover_burns (L : List Arm) (W B : Nat) (w : Vertex → Nat) (hW : 0<W)
    (hw : ∀ v, valid L v → w v≤W) (hc : Covered L W B) : BurnsBy L w B := by
  obtain ⟨f,hf,hcov⟩ := hc
  obtain ⟨j,hj,_⟩ := hcov .head trivial
  obtain ⟨s,hs,ha⟩ := legalize_centers L w B f hf
  refine ⟨by omega,s,hs,?_⟩
  intro v hv
  obtain ⟨k,hk,hd⟩ := hcov v hv
  have hwlk := steps_dist (hf k hk) hv
  have hap := activate_steps hw hwlk (ha k hk)
  have hmul := (Nat.le_div_iff_mul_le hW).mp hd
  rw [Nat.mul_comm] at hmul
  exact .wait hap (by omega)

-- Complete, exact graph-level weighted burning results (positive delays may be assumed;
-- the by-time activation implication in fact also holds for zero delays).
theorem spider_weighted_burning (L : List Arm) (W B : Nat) (w : Vertex → Nat)
    (hW : 0<W) (hw : ∀ v, valid L v → 0<w v ∧ w v≤W)
    (hn : order L≤capacity W B) : BurnsBy L w B :=
  cover_burns L W B w hW (fun v hv => (hw v hv).2) (spider_cover L W B hW hn)

theorem spider_weighted_square (L : List Arm) (W B : Nat) (w : Vertex → Nat)
    (hW : 0<W) (hw : ∀ v, valid L v → 0<w v ∧ w v≤W)
    (hn : W*order L≤B^2) : BurnsBy L w B :=
  cover_burns L W B w hW (fun v hv => (hw v hv).2) (spider_square_cover L W B hW hn)

#print axioms spider_weighted_burning
#print axioms spider_weighted_square

-- The actual finite vertex enumeration. Distinct arm labels ensure each
-- positive depth occurs exactly once, and the length is the literal order.
def armVertices (a : Arm) : List Vertex :=
  (List.range a.2).map (fun d => .arm a.1 (d+1))
def vertices (L : List Arm) : List Vertex := .head :: L.flatMap armVertices

theorem armVertices_mem (a : Arm) (v : Vertex) :
    v ∈ armVertices a ↔ ∃ d, 0<d ∧ d≤a.2 ∧ v=.arm a.1 d := by
  simp only [armVertices,List.mem_map,List.mem_range]
  constructor
  · rintro ⟨i,hi,rfl⟩
    exact ⟨i+1,by omega,by omega,rfl⟩
  · rintro ⟨d,hd,hda,rfl⟩
    exact ⟨d-1,by omega,by congr 1 <;> omega⟩

theorem vertices_valid (L : List Arm) (v : Vertex) : v ∈ vertices L ↔ valid L v := by
  cases v with
  | head => simp [vertices,valid]
  | arm a d =>
    simp only [vertices,List.mem_cons,Vertex.arm.injEq,reduceCtorEq,false_or,List.mem_flatMap,armVertices_mem,valid]
    constructor
    · rintro ⟨⟨b,len⟩,hm,e,he,hel,hbe⟩
      obtain ⟨rfl,rfl⟩ := hbe
      exact ⟨he,len,hm,hel⟩
    · rintro ⟨hd,len,hm,hle⟩
      exact ⟨(a,len),hm,d,hd,hle,⟨rfl,rfl⟩⟩

theorem vertices_length (L : List Arm) : (vertices L).length=order L := by
  have h : (L.flatMap armVertices).length=mass L := by
    induction L with
    | nil => simp [mass]
    | cons a L ih => simp [armVertices,mass,ih]
  simp [vertices,order,h,Nat.add_comm]

-- A finite list of distinct labels gives a duplicate-free enumeration.
theorem armVertices_nodup (a : Arm) : (armVertices a).Nodup := by
  unfold armVertices
  unfold List.Nodup
  rw [List.pairwise_map]
  apply List.Pairwise.imp _ List.nodup_range
  intro x y hn he
  exact hn (by have hh := (Vertex.arm.inj he).2; omega)

theorem arm_disjoint {a b : Arm} (h : a.1≠b.1) : ∀ x, x ∈ armVertices a → x ∉ armVertices b := by
  intro x hx hy
  obtain ⟨d,_,_,hd⟩ := (armVertices_mem a x).mp hx
  obtain ⟨e,_,_,he⟩ := (armVertices_mem b x).mp hy
  rw [hd] at he
  exact h (Vertex.arm.inj he).1

theorem vertices_nodup (L : List Arm) (h : (L.map Prod.fst).Nodup) : (vertices L).Nodup := by
  have hflat : (L.flatMap armVertices).Nodup := by
    induction L with
    | nil => simp
    | cons a L ih =>
      simp only [List.map_cons,List.nodup_cons] at h
      simp only [List.flatMap_cons,List.nodup_append]
      refine ⟨armVertices_nodup a,ih h.2,?_⟩
      intro x hx y hy heq
      subst y
      obtain ⟨b,hb,hxb⟩ := List.mem_flatMap.mp hy
      have hn : a.1≠b.1 := by
        intro he
        exact h.1 (List.mem_map.mpr ⟨b,hb,he.symm⟩)
      exact arm_disjoint hn x hx hxb
  simp only [vertices,List.nodup_cons]
  refine ⟨?_,hflat⟩
  intro hh
  obtain ⟨a,_,ha⟩ := List.mem_flatMap.mp hh
  obtain ⟨d,_,_,hd⟩ := (armVertices_mem a .head).mp ha
  contradiction

#print axioms vertices_valid
#print axioms vertices_length
#print axioms vertices_nodup
end SpiderAgent43
