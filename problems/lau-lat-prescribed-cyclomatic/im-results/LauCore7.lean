import Std

namespace LauCore7

/-- The two incident low labels of each subdivided core edge. -/
def chain : Nat → List Nat → List (Nat × Nat)
  | _, [] => []
  | z, x :: xs => (z,x) :: chain (z+x) xs

def terminal : Nat → List Nat → Nat
  | z, [] => z
  | z, x :: xs => terminal (z+x) xs

def ends (rs : List (Nat × Nat)) : List Nat :=
  rs.flatMap fun p => [p.1,p.2]

def outputs (rs : List (Nat × Nat)) : List Nat :=
  rs.map fun p => p.1+p.2

/-- Low hub label plus edge labels account for initial labels and merge sums. -/
theorem chain_perm (z : Nat) (xs : List Nat) :
    (terminal z xs :: ends (chain z xs)).Perm
      (z :: xs ++ outputs (chain z xs)) := by
  induction xs generalizing z with
  | nil => simp [terminal, chain, ends, outputs]
  | cons x xs ih =>
    simp only [terminal, chain, ends, outputs, List.flatMap_cons, List.map_cons,
      List.cons_append, List.nil_append]
    have hp : (terminal (z+x) xs :: z :: x :: ends (chain (z+x) xs)).Perm
        (z :: x :: terminal (z+x) xs :: ends (chain (z+x) xs)) :=
      (List.Perm.swap z (terminal (z+x) xs) _).trans
        (List.Perm.cons z (List.Perm.swap x (terminal (z+x) xs) _))
    have hq := List.Perm.cons z (List.Perm.cons x (ih (z+x)))
    have hr : ((z+x) :: xs ++ outputs (chain (z+x) xs)).Perm
        (xs ++ (z+x) :: outputs (chain (z+x) xs)) :=
      by simpa [List.append_assoc] using (List.perm_append_singleton (z+x) xs).symm.append_right (outputs (chain (z+x) xs))
    exact hp.trans (hq.trans (List.Perm.cons z (List.Perm.cons x hr)))

theorem chain_length (z : Nat) (xs : List Nat) :
    (chain z xs).length = xs.length := by
  induction xs generalizing z with
  | nil => simp [chain]
  | cons x xs ih => simp [chain, ih]

theorem chain_above (z : Nat) (xs : List Nat)
    (hpos : ∀ x ∈ xs, 0 < x) :
    ∀ y ∈ outputs (chain z xs), z < y := by
  induction xs generalizing z with
  | nil => simp [chain, outputs]
  | cons x xs ih =>
    intro y hy
    simp only [chain, outputs, List.map_cons, List.mem_cons] at hy
    rcases hy with rfl | hy
    · have := hpos x (by simp); omega
    · have hx := hpos x (by simp)
      have h := ih (z+x) (fun u hu => hpos u (by simp [hu])) y hy
      omega

theorem chain_sorted (z : Nat) (xs : List Nat)
    (hpos : ∀ x ∈ xs, 0 < x) :
    (outputs (chain z xs)).Pairwise (· < ·) := by
  induction xs generalizing z with
  | nil => simp [chain, outputs]
  | cons x xs ih =>
    simp only [chain, outputs, List.map_cons, List.pairwise_cons]
    have htail : ∀ u ∈ xs, 0 < u := fun u hu => hpos u (by simp [hu])
    exact ⟨chain_above (z+x) xs htail, ih (z+x) htail⟩

theorem chain_nodup (z : Nat) (xs : List Nat)
    (hpos : ∀ x ∈ xs, 0 < x) :
    (outputs (chain z xs)).Nodup := by
  exact (chain_sorted z xs hpos).imp (fun h => Nat.ne_of_lt h)

/-- For distinct lists, identical membership suffices for an exact permutation. -/
theorem perm_of_nodup_mem {xs ys : List Nat}
    (hx : xs.Nodup) (hy : ys.Nodup) (hm : ∀ x, x ∈ xs ↔ x ∈ ys) :
    xs.Perm ys := (List.perm_ext_iff_of_nodup hx hy).2 hm

/-- Complement of a nodup list in a consecutive interval. -/
theorem interval_partition (s n : Nat) (zs : List Nat)
    (hz : zs.Nodup) (hsub : ∀ z ∈ zs, z ∈ List.range' s n) :
    (zs ++ (List.range' s n).filter (fun x => !zs.contains x)).Perm
      (List.range' s n) := by
  apply perm_of_nodup_mem
  · apply List.nodup_append.mpr
    refine ⟨hz, ?_, ?_⟩
    · exact (List.nodup_range' (s:=s) (n:=n)).sublist List.filter_sublist
    · intro a ha b hb heq
      subst b
      simp [ha] at hb
  · exact List.nodup_range'
  · intro x
    simp only [List.mem_append, List.mem_filter, Bool.not_eq_true', List.contains_eq_mem]
    constructor
    · intro h
      rcases h with hz' | hh
      · exact hsub x hz'
      · exact hh.1
    · intro h
      by_cases hh : x ∈ zs
      · exact Or.inl hh
      · exact Or.inr ⟨h, by simpa using hh⟩


theorem terminal_ge (z : Nat) (xs : List Nat) : z ≤ terminal z xs := by
  induction xs generalizing z with
  | nil => simp [terminal]
  | cons x xs ih =>
    simp only [terminal]
    have := ih (z+x)
    omega

theorem output_le_terminal (z : Nat) (xs : List Nat) :
    ∀ y ∈ outputs (chain z xs), y ≤ terminal z xs := by
  induction xs generalizing z with
  | nil => simp [chain, outputs]
  | cons x xs ih =>
    intro y hy
    simp only [chain, outputs, List.map_cons, List.mem_cons] at hy
    rcases hy with rfl | hy
    · exact terminal_ge (z+x) xs
    · exact ih (z+x) y hy

def inputs (H D : Nat) := (List.range' H D).reverse

def coreRows (H D : Nat) := chain (H+D) (inputs H D)
def coreSums (H D : Nat) := outputs (coreRows H D)
def endLabel (H D : Nat) := terminal (H+D) (inputs H D)
def spare (H D M : Nat) :=
  (List.range' (H+D+1) (M-(H+D))).filter fun x => !(coreSums H D).contains x

def coreLow (H D : Nat) : List Nat :=
  List.range' 1 (H-1) ++ (endLabel H D :: ends (coreRows H D))

theorem inputs_positive (H D : Nat) (hH : 0 < H) :
    ∀ x ∈ inputs H D, 0 < x := by
  intro x hx
  simp only [inputs, List.mem_reverse, List.mem_range'] at hx
  obtain ⟨i, hi, rfl⟩ := hx
  omega

theorem core_length (H D : Nat) : (coreRows H D).length = D := by
  simp [coreRows, chain_length, inputs]

theorem core_nodup_sums (H D : Nat) (hH : 0 < H) : (coreSums H D).Nodup :=
  chain_nodup _ _ (inputs_positive H D hH)

theorem initial_perm (H D : Nat) (hH : 0 < H) :
    (List.range' 1 (H-1) ++ ((H+D) :: inputs H D)).Perm (List.range' 1 (H+D)) := by
  have p := (List.reverse_perm (List.range' H D)).cons (H+D)
  have q := (List.perm_append_singleton (H+D) (List.range' H D)).symm
  have hpart : List.range' H D ++ [H+D] = List.range' H (D+1) := by
    have he := List.range'_append (s:=H) (m:=D) (n:=1) (step:=1)
    simpa [List.range'_succ] using he
  have hr : List.range' 1 (H-1) ++ List.range' H (D+1) = List.range' 1 (H+D) := by
    have he := List.range'_append (s:=1) (m:=H-1) (n:=D+1) (step:=1)
    have ha : 1 + 1 * (H-1) = H := by omega
    have hb : H-1+(D+1)=H+D := by omega
    rw [ha,hb] at he
    exact he
  change (List.range' 1 (H-1) ++ ((H+D) :: (List.range' H D).reverse)).Perm _
  have hp := (p.trans q).append_left (List.range' 1 (H-1))
  rw [hpart,hr] at hp
  exact hp

theorem core_low_perm (H D : Nat) (hH : 0 < H) :
    (coreLow H D).Perm (List.range' 1 (H+D) ++ coreSums H D) := by
  have p := (chain_perm (H+D) (inputs H D)).append_left (List.range' 1 (H-1))
  have q := (initial_perm H D hH).append_right (coreSums H D)
  unfold coreLow endLabel coreRows coreSums at *
  rw [List.append_assoc] at q
  exact p.trans q

theorem seed_sums_perm (H D M : Nat) (hH : 0 < H) (hM : endLabel H D ≤ M) :
    (coreSums H D ++ spare H D M).Perm (List.range' (H+D+1) (M-(H+D))) := by
  unfold spare
  apply interval_partition
  · exact core_nodup_sums H D hH
  · intro y hy
    have hl := chain_above (H+D) (inputs H D) (inputs_positive H D hH) y hy
    have hu := output_le_terminal (H+D) (inputs H D) y hy
    have hb := terminal_ge (H+D) (inputs H D)
    change terminal (H+D) (inputs H D) ≤ M at hM
    apply List.mem_range'.mpr
    exact ⟨y-(H+D+1), by omega, by omega⟩

theorem seed_low_perm (H D M : Nat) (hH : 0 < H) (hM : endLabel H D ≤ M) :
    (coreLow H D ++ spare H D M).Perm (List.range' 1 M) := by
  have hp := (core_low_perm H D hH).append_right (spare H D M)
  rw [List.append_assoc] at hp
  have hq := (seed_sums_perm H D M hH hM).append_left (List.range' 1 (H+D))
  have hb := terminal_ge (H+D) (inputs H D)
  change terminal (H+D) (inputs H D) ≤ M at hM
  have hr := List.range'_append (s:=1) (m:=H+D) (n:=M-(H+D)) (step:=1)
  have ha : 1+1*(H+D)=H+D+1 := by omega
  have ht : H+D+(M-(H+D))=M := by omega
  rw [ha,ht] at hr
  rw [hr] at hq
  exact hp.trans hq

def complement (M z : Nat) := 2*M+1-z

theorem complement_range_perm (B M : Nat) (h : B ≤ M) :
    ((List.range' (B+1) (M-B)).map (complement M)).Perm
      (List.range' (M+1) (M-B)) := by
  apply perm_of_nodup_mem
  · apply List.pairwise_map.mpr
    have hn : (List.range' (B+1) (M-B)).Nodup := List.nodup_range'
    apply List.Pairwise.imp_of_mem (l:=List.range' (B+1) (M-B)) (R:=fun x y : Nat => x ≠ y) (S:=fun x y => complement M x ≠ complement M y) _ hn
    intro x y hx hy hne heq
    obtain ⟨i,hi,ex⟩ := List.mem_range'.mp hx
    obtain ⟨j,hj,ey⟩ := List.mem_range'.mp hy
    unfold complement at heq
    simp only [Nat.one_mul] at ex ey
    omega
  · exact List.nodup_range'
  · intro x
    rw [List.mem_map]
    constructor
    · rintro ⟨z,hz,rfl⟩
      obtain ⟨i,hi,ez⟩ := List.mem_range'.mp hz
      apply List.mem_range'.mpr
      unfold complement
      simp only [Nat.one_mul] at ez
      exact ⟨M-z, by omega, by omega⟩
    · intro hx
      obtain ⟨i,hi,ex⟩ := List.mem_range'.mp hx
      simp only [Nat.one_mul] at ex
      refine ⟨M-i, ?_, ?_⟩
      · apply List.mem_range'.mpr
        exact ⟨M-i-(B+1), by omega, by omega⟩
      · unfold complement; omega

/-- The actual labels, including the peripheral vertex complements, form [1,N]. -/
theorem total_label_perm (H D M : Nat) (hH : 0 < H) (hM : endLabel H D ≤ M) :
    ((coreLow H D ++ spare H D M) ++
      (coreSums H D ++ spare H D M).map (complement M)).Perm
      (List.range' 1 (2*M-(H+D))) := by
  have hb := terminal_ge (H+D) (inputs H D)
  change terminal (H+D) (inputs H D) ≤ M at hM
  have hBM : H+D ≤ M := by omega
  have p := seed_low_perm H D M hH hM
  have q := (seed_sums_perm H D M hH hM).map (complement M)
  have r := complement_range_perm (H+D) M hBM
  have u := p.append (q.trans r)
  have hr := List.range'_append (s:=1) (m:=M) (n:=M-(H+D)) (step:=1)
  have ha : 1+1*M=M+1 := by omega
  have ht : M+(M-(H+D))=2*M-(H+D) := by omega
  rw [ha,ht] at hr
  rw [hr] at u
  exact u

theorem peripheral_weight (M z : Nat) (hz : z ≤ 2*M+1) :
    z+complement M z = 2*M+1 := by
  unfold complement; omega


/-- Opposite-end pairs in a block of 2q consecutive low labels. -/
def pairBlock : Nat → Nat → List (Nat × Nat)
  | _, 0 => []
  | K, q+1 => (K+1,K+2*(q+1)) :: pairBlock (K+1) q

def common (K q : Nat) := 2*K+2*q+1

theorem pairBlock_length (K q : Nat) : (pairBlock K q).length = q := by
  induction q generalizing K with
  | zero => simp [pairBlock]
  | succ q ih => simp [pairBlock, ih]

theorem pairBlock_sum (K q : Nat) :
    ∀ p ∈ pairBlock K q, p.1+p.2=common K q := by
  induction q generalizing K with
  | zero => simp [pairBlock]
  | succ q ih =>
    intro p hp
    simp only [pairBlock, List.mem_cons] at hp
    rcases hp with rfl | hp
    · unfold common; omega
    · have h := ih (K+1) p hp
      unfold common at *; omega

theorem pairBlock_perm (K q : Nat) :
    (ends (pairBlock K q)).Perm (List.range' (K+1) (2*q)) := by
  induction q generalizing K with
  | zero => simp [pairBlock, ends]
  | succ q ih =>
    change ((K+1) :: (K+2*(q+1)) :: ends (pairBlock (K+1) q)).Perm _
    have hp := (ih (K+1)).cons (K+2*(q+1))
    have hm := (List.perm_append_singleton (K+2*(q+1)) (List.range' (K+1+1) (2*q))).symm
    have he := List.range'_append (s:=K+1+1) (m:=2*q) (n:=1) (step:=1)
    have ha : K+1+1+1*(2*q)=K+2*(q+1) := by omega
    rw [ha] at he
    have hsingle : List.range' (K+2*(q+1)) 1 = [K+2*(q+1)] := by simp
    rw [hsingle] at he
    have hr : (K+1) :: List.range' (K+1+1) (2*q+1) = List.range' (K+1) (2*(q+1)) := by
      have hx : 2*(q+1)=(2*q+1)+1 := by omega
      have hs := (List.range'_succ (s:=K+1) (n:=2*q+1) (step:=1)).symm
      rw [← hx] at hs
      exact hs
    have hq := (hp.trans hm).cons (K+1)
    rw [he,hr] at hq
    exact hq

/-- First pair receives +1, second receives -1, all others unchanged. -/
def transferBlock (K q : Nat) : List (Nat × Nat) :=
    (K+2,K+2*(q+2)) :: (K+1,K+2*(q+2)-1) :: pairBlock (K+2) q

theorem transferBlock_length (K q : Nat) : (transferBlock K q).length=q+2 := by
  simp [transferBlock,pairBlock_length]

theorem transferBlock_perm (K q : Nat) :
    (ends (transferBlock K q)).Perm (List.range' (K+1) (2*(q+2))) := by
  have p := pairBlock_perm K (q+2)
  have he : K+1+2*(q+1)=K+2*(q+2)-1 := by omega
  have hh : K+1+1=K+2 := by omega
  change ((K+1)::(K+2*(q+2))::(K+1+1)::(K+1+2*(q+1))::ends (pairBlock (K+1+1) q)).Perm _ at p
  rw [he,hh] at p
  change ((K+2)::(K+2*(q+2))::(K+1)::(K+2*(q+2)-1)::ends (pairBlock (K+2) q)).Perm _
  have a := List.Perm.swap (K+2*(q+2)) (K+2) ((K+1)::(K+2*(q+2)-1)::ends (pairBlock (K+2) q))
  have b := (List.Perm.swap (K+1) (K+2) ((K+2*(q+2)-1)::ends (pairBlock (K+2) q))).cons (K+2*(q+2))
  have c := List.Perm.swap (K+1) (K+2*(q+2)) ((K+2)::(K+2*(q+2)-1)::ends (pairBlock (K+2) q))
  exact (a.trans (b.trans c)).trans p

theorem transferBlock_sums (K q : Nat) :
    (outputs (transferBlock K q)) =
      (common K (q+2)+1) :: (common K (q+2)-1) ::
      List.replicate q (common K (q+2)) := by
  have hrep : ∀ K q, outputs (pairBlock K q)=List.replicate q (common K q) := by
    intro K q
    induction q generalizing K with
    | zero => simp [outputs,pairBlock]
    | succ q ih =>
      simp only [outputs,pairBlock,List.map_cons,List.replicate_succ]
      have hp : K+1+(K+2*(q+1))=common K (q+1) := by unfold common; omega
      have hq : common (K+1) q=common K (q+1) := by unfold common; omega
      rw [hp, ← outputs, ih (K+1), hq]
  simp only [transferBlock,outputs,List.map_cons]
  have hp : K+2+(K+2*(q+2))=common K (q+2)+1 := by unfold common; omega
  have hq : K+1+(K+2*(q+2)-1)=common K (q+2)-1 := by unfold common; omega
  have hr : common (K+2) q=common K (q+2) := by unfold common; omega
  rw [hp,hq,← outputs,hrep,hr]


/-- Integer deviations from the common average, after adding the common block sum. -/
def mass (xs : List Int) : Nat := (xs.map Int.toNat).sum

theorem int_sum_perm {xs ys : List Int} (hp : xs.Perm ys) : xs.sum = ys.sum := by
  induction hp with
  | nil => rfl
  | cons _ _ ih => simp only [List.sum_cons]; rw [ih]
  | swap _ _ _ => simp only [List.sum_cons]; omega
  | trans _ _ h1 h2 => exact h1.trans h2

theorem nat_sum_perm {xs ys : List Nat} (hp : xs.Perm ys) : xs.sum = ys.sum := by
  induction hp with
  | nil => rfl
  | cons _ _ ih => simp only [List.sum_cons]; rw [ih]
  | swap _ _ _ => simp only [List.sum_cons]; omega
  | trans _ _ h1 h2 => exact h1.trans h2

theorem mass_perm {xs ys : List Int} (hp : xs.Perm ys) : mass xs = mass ys :=
  nat_sum_perm (hp.map Int.toNat)

theorem sum_nonneg_of_members (xs : List Int) (h : ∀ a ∈ xs, 0 ≤ a) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun a ha => h a (by simp [ha]))
    simp only [List.sum_cons]; omega

theorem all_zero_of_no_neg (xs : List Int) (hs : xs.sum = 0)
    (h : ∀ a ∈ xs, 0 ≤ a) : ∀ a ∈ xs, a = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ a ∈ xs, 0 ≤ a := fun a ha => h a (by simp [ha])
    have hn := sum_nonneg_of_members xs ht
    simp only [List.sum_cons] at hs
    have hx0 : x=0 := by omega
    have hsum : xs.sum=0 := by omega
    intro a ha
    simp only [List.mem_cons] at ha
    rcases ha with rfl | ha
    · exact hx0
    · exact ih hsum ht a ha

theorem sum_nonpos_of_members (xs : List Int) (h : ∀ a ∈ xs, a ≤ 0) : xs.sum ≤ 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun a ha => h a (by simp [ha]))
    simp only [List.sum_cons]; omega

theorem all_zero_of_no_pos (xs : List Int) (hs : xs.sum = 0)
    (h : ∀ a ∈ xs, a ≤ 0) : ∀ a ∈ xs, a = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ a ∈ xs, a ≤ 0 := fun a ha => h a (by simp [ha])
    have hn := sum_nonpos_of_members xs ht
    simp only [List.sum_cons] at hs
    have hx0 : x=0 := by omega
    have hsum : xs.sum=0 := by omega
    intro a ha
    simp only [List.mem_cons] at ha
    rcases ha with rfl | ha
    · exact hx0
    · exact ih hsum ht a ha

/-- One transfer, preceded by choosing the recipient and donor. -/
inductive BalanceStep : List Int → List Int → Prop where
  | step {xs tail : List Int} {a b : Int} (hp : xs.Perm (a::b::tail))
      (ha : a < 0) (hb : 0 < b) : BalanceStep xs ((a+1)::(b-1)::tail)

theorem balance_step_sum {xs ys : List Int} (h : BalanceStep xs ys) : xs.sum=ys.sum := by
  cases h with
  | step hp ha hb =>
    rw [int_sum_perm hp]
    simp only [List.sum_cons]; omega

theorem balance_step_length {xs ys : List Int} (h : BalanceStep xs ys) : xs.length=ys.length := by
  cases h with
  | step hp ha hb =>
    rw [hp.length_eq]; simp

theorem balance_step_mass {xs ys : List Int} (h : BalanceStep xs ys) : mass xs=mass ys+1 := by
  cases h with
  | step hp ha hb =>
    rw [mass_perm hp]
    unfold mass
    simp only [List.map_cons,List.sum_cons]
    omega

theorem balance_step_exists (xs : List Int) (hs : xs.sum=0)
    (hnz : ∃ a ∈ xs, a ≠ 0) : ∃ ys, BalanceStep xs ys := by
  have hneg : ∃ a ∈ xs, a<0 := by
    apply Classical.byContradiction
    intro h
    have hnn : ∀ a ∈ xs, 0≤a := by
      intro a ha
      apply Classical.byContradiction
      intro hn
      exact h ⟨a,ha,by omega⟩
    obtain ⟨a,ha,hne⟩ := hnz
    exact hne (all_zero_of_no_neg xs hs hnn a ha)
  have hpos : ∃ b ∈ xs, 0<b := by
    apply Classical.byContradiction
    intro h
    have hnp : ∀ b ∈ xs, b≤0 := by
      intro b hb
      apply Classical.byContradiction
      intro hn
      exact h ⟨b,hb,by omega⟩
    obtain ⟨a,ha,hne⟩ := hnz
    exact hne (all_zero_of_no_pos xs hs hnp a ha)
  obtain ⟨a,ha,han⟩ := hneg
  obtain ⟨b,hb,hbp⟩ := hpos
  have hne : b≠a := by omega
  have hbe : b∈xs.erase a := (List.mem_erase_of_ne hne).2 hb
  have hp := (List.perm_cons_erase ha).trans ((List.perm_cons_erase hbe).cons a)
  exact ⟨_, BalanceStep.step hp han hbp⟩

inductive BalanceSteps : Nat → List Int → List Int → Prop where
  | zero (xs) : BalanceSteps 0 xs xs
  | succ {n xs ys zs} : BalanceStep xs ys → BalanceSteps n ys zs → BalanceSteps (n+1) xs zs

theorem balance_steps_length {n xs ys} (h : BalanceSteps n xs ys) : xs.length=ys.length := by
  induction h with
  | zero => rfl
  | succ h _ ih => exact (balance_step_length h).trans ih

theorem balance_steps_mass {n xs ys} (h : BalanceSteps n xs ys) : mass xs=mass ys+n := by
  induction h with
  | zero => simp
  | succ h _ ih => rw [balance_step_mass h,ih]; omega

theorem mass_zero (xs : List Int) (h : ∀ a ∈ xs, a=0) : mass xs=0 := by
  induction xs with
  | nil => simp [mass]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [mass,List.map_cons,List.sum_cons,ha,Int.toNat_zero,Nat.zero_add]
    exact ht

/-- Exactly the initial positive-deviation mass many transfers suffice. -/
theorem balance_terminates (xs : List Int) (hs : xs.sum=0) :
    ∃ ys, BalanceSteps (mass xs) xs ys ∧ (∀ a ∈ ys, a=0) := by
  have aux : ∀ n : Nat, ∀ xs : List Int, mass xs=n → xs.sum=0 →
      ∃ ys, BalanceSteps n xs ys ∧ (∀ a ∈ ys, a=0) := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro xs hm hs
      by_cases hz : ∀ a ∈ xs, a=0
      · have hn : n=0 := hm.symm.trans (mass_zero xs hz)
        rw [hn]
        exact ⟨xs,BalanceSteps.zero xs,hz⟩
      · have hnz : ∃ a ∈ xs, a≠0 := by
          apply Classical.byContradiction
          intro h
          apply hz
          intro a ha
          apply Classical.byContradiction
          intro hne
          exact h ⟨a,ha,hne⟩
        obtain ⟨ys,hstep⟩ := balance_step_exists xs hs hnz
        have hmy := balance_step_mass hstep
        have hsy := (balance_step_sum hstep).symm.trans hs
        have hlt : mass ys<n := by omega
        obtain ⟨zs,steps,hzero⟩ := ih (mass ys) hlt ys rfl hsy
        have he : mass ys+1=n := by omega
        exact ⟨zs,he ▸ BalanceSteps.succ hstep steps,hzero⟩
  exact aux (mass xs) xs rfl hs


/-- The sum of a strictly increasing list with initial lower bound s. -/
theorem sorted_sum_lower (xs : List Nat) (s : Nat)
    (hp : xs.Pairwise (· < ·)) (hs : ∀ a ∈ xs, s ≤ a) :
    xs.length * (2*s+xs.length) ≤ 2*xs.sum+xs.length := by
  induction xs generalizing s with
  | nil => simp
  | cons a xs ih =>
    have hp' := List.pairwise_cons.mp hp
    have ha := hs a (by simp)
    have htail : ∀ b ∈ xs, s+1 ≤ b := by
      intro b hb
      have hab := hp'.1 b hb
      omega
    have h := ih (s+1) hp'.2 htail
    simp only [List.length_cons,List.sum_cons]
    have he : (xs.length+1)*(2*s+(xs.length+1)) =
        xs.length*(2*(s+1)+xs.length)+2*s+1 := by
      simp only [Nat.mul_add,Nat.add_mul]
      omega
    rw [he]
    omega

theorem distinct_sum_lower (xs : List Nat) (hn : xs.Nodup)
    (hs : ∀ a ∈ xs, 0 < a) : xs.length*(xs.length+1) ≤ 2*xs.sum := by
  let ys := xs.mergeSort (fun a b => decide (a≤b))
  have hp : ys.Perm xs := List.mergeSort_perm _ _
  have hle : ys.Pairwise (· ≤ ·) := by
    have h := List.pairwise_mergeSort (le:=fun (a b : Nat) => decide (a≤b))
      (by intro a b c hab hbc; simp at *; omega)
      (by intro a b; simp; omega) xs
    simpa [ys] using h
  have hne := List.nodup_iff_pairwise_ne.mp (hp.nodup_iff.mpr hn)
  have hlt : ys.Pairwise (· < ·) := (hle.and hne).imp (by intro a b h; omega)
  have h := sorted_sum_lower ys 1 hlt (by
    intro a ha
    have h0 := hs a (hp.mem_iff.mp ha)
    omega)
  rw [hp.length_eq,nat_sum_perm hp] at h
  have he : xs.length*(2+xs.length)=xs.length*(xs.length+1)+xs.length := by
    simp only [Nat.mul_add]
    omega
  rw [he] at h
  omega

theorem sum_upper (xs : List Nat) (N : Nat) (h : ∀ a ∈ xs, a≤N) :
    xs.sum≤xs.length*N := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun a ha => h a (by simp [ha]))
    simp only [List.sum_cons,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

/-- Universal degree-dependent bounds in any total bijective labeling. -/
theorem vertex_weight_bounds (xs : List Nat) (N d : Nat) (hn : xs.Nodup)
    (hlen : xs.length=d+1) (h : ∀ a ∈ xs, 0<a ∧ a≤N) :
    (d+1)*(d+2)≤2*xs.sum ∧ xs.sum≤(d+1)*N := by
  have hlo := distinct_sum_lower xs hn (fun a ha => (h a ha).1)
  have hhi := sum_upper xs N (fun a ha => (h a ha).2)
  rw [hlen] at hlo hhi
  exact ⟨hlo,hhi⟩

/-- Separated weight intervals for consecutive degree classes. -/
theorem weight_separation (n C U L a b N d e u v : Nat)
    (hn : 2*C*U<n) (hN : N≤C*n^L) (hd : d+1≤U*n^a)
    (he : n^b≤e+1) (hgap : L+a+1≤2*b)
    (hu : u≤(d+1)*N) (hv : (e+1)*(e+2)≤2*v) : u<v := by
  have hn0 : 0<n := by omega
  have hpow : 0<n^(L+a) := Nat.pow_pos hn0
  have hprod := Nat.mul_le_mul hd hN
  have hupper : 2*u≤(2*C*U)*n^(L+a) := by
    have hx : 2*((U*n^a)*(C*n^L))=(2*C*U)*n^(L+a) := by
      rw [Nat.pow_add]
      simp only [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm]
    rw [← hx]
    exact Nat.mul_le_mul_left 2 (Nat.le_trans hu hprod)
  have hstrict : (2*C*U)*n^(L+a)<n^(L+a+1) := by
    rw [Nat.pow_succ,Nat.mul_comm (n^(L+a)) n]
    exact Nat.mul_lt_mul_of_pos_right hn hpow
  have hexp := Nat.pow_le_pow_right hn0 hgap
  have hsquare : n^(2*b)≤(e+1)*(e+2) := by
    have h2 : b+b=2*b := by omega
    rw [← h2,Nat.pow_add]
    exact Nat.mul_le_mul he (Nat.le_trans he (by omega))
  have hfin := Nat.lt_of_le_of_lt hupper hstrict
  have hlast := Nat.le_trans hexp (Nat.le_trans hsquare hv)
  omega

/-- Zero-indexed exponents of the explicit hierarchy in the manuscript. -/
def exponent (k j : Nat) : Nat :=
    if j+1=k then 3^(k-1) else 3^(k-1)-3^(k-2-j)

theorem exponent_le (k j : Nat) : exponent k j≤3^(k-1) := by
  unfold exponent
  split
  · exact Nat.le_refl _
  · exact Nat.sub_le _ _

theorem exponent_first (k : Nat) (hk : 0<k) :
    3^(k-1)+1≤2*exponent k 0 := by
  by_cases h : k=1
  · subst k; decide
  · have hk2 : 2≤k := by omega
    have hpow : k-1=(k-2)+1 := by omega
    have h3 : 3^(k-1)=3^(k-2)*3 := by rw [hpow,Nat.pow_succ]
    have hp : 0<3^(k-2) := Nat.pow_pos (by decide)
    unfold exponent
    simp only [Nat.zero_add,Nat.sub_zero,ite_eq_right (Ne.symm h)]
    omega

theorem exponent_step (k j : Nat) (hj : j+2≤k) :
    3^(k-1)+exponent k j+1≤2*exponent k (j+1) := by
  by_cases hlast : j+2=k
  · have hnot : j+1≠k := by omega
    have hzero : k-2-j=0 := by omega
    unfold exponent
    rw [ite_eq_right hnot, ite_eq_left (by omega : j+1+1=k), hzero]
    simp only [Nat.pow_zero]
    have hpos : 0<3^(k-1) := Nat.pow_pos (by decide)
    omega
  · have hnot : j+1≠k := by omega
    have hnot2 : j+1+1≠k := by omega
    have hstep : k-2-j=(k-2-(j+1))+1 := by omega
    have hgap : 3^(k-2-j)=3^(k-2-(j+1))*3 := by rw [hstep,Nat.pow_succ]
    have hpos : 0<3^(k-2-(j+1)) := Nat.pow_pos (by decide)
    have hbase : 3^(k-2-j)≤3^(k-1) := Nat.pow_le_pow_right (by decide) (by omega)
    unfold exponent
    rw [ite_eq_right hnot,ite_eq_right hnot2]
    omega

end LauCore7
