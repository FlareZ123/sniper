import Std

/-! Arithmetic and constructive allocation core of digit-profile varieties.
All declarations are kernel-checked; no field or algebra claims are assumed here. -/
namespace DigitProfile

-- A list of bins is decomposed into allocated and remaining slots.
inductive Allocation : List Nat → List Nat → List Nat → Prop where
  | nil : Allocation [] [] []
  | cons {c t r : Nat} {cs ts rs : List Nat} :
      t + r = c → Allocation cs ts rs → Allocation (c::cs) (t::ts) (r::rs)

theorem allocation_lengths {cs ts rs : List Nat} (h : Allocation cs ts rs) :
    ts.length = cs.length ∧ rs.length = cs.length := by
  induction h with
  | nil => simp
  | cons _ _ ih => simp [ih.1, ih.2]

theorem allocation_sum {cs ts rs : List Nat} (h : Allocation cs ts rs) :
    ts.sum + rs.sum = cs.sum := by
  induction h with
  | nil => simp
  | cons hc _ ih => simp only [List.sum_cons]; omega

-- Constructively fill any number of equal-sized slots up to total capacity.
theorem allocate (cs : List Nat) (n : Nat) (h : n ≤ cs.sum) :
    ∃ ts rs, Allocation cs ts rs ∧ ts.sum = n := by
  induction cs generalizing n with
  | nil =>
    have : n=0 := by simpa using h
    subst n
    exact ⟨[], [], .nil, rfl⟩
  | cons c cs ih =>
    let t := min c n
    have ht : t ≤ c := Nat.min_le_left _ _
    have ht' : t ≤ n := Nat.min_le_right _ _
    have hn : n - t ≤ cs.sum := by
      simp only [List.sum_cons] at h
      dsimp [t]
      omega
    obtain ⟨ts, rs, ha, hs⟩ := ih (n-t) hn
    exact ⟨t::ts, (c-t)::rs, .cons (by omega) ha, by simp only [List.sum_cons]; omega⟩

-- Columns are processed high to low. Old unused slots are split into p new
-- slots; the next column adds its own slots, independently for every bin.
def expand (p : Nat) (spare column : List Nat) : List Nat :=
  List.zipWith (fun s d => p*s+d) spare column

theorem expand_length (p : Nat) (s d : List Nat) (h : s.length=d.length) :
    (expand p s d).length=s.length := by
  induction s generalizing d with
  | nil => simp [expand]
  | cons a s ih =>
    cases d with
    | nil => simp at h
    | cons b d =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      simp [expand, h]

theorem expand_sum (p : Nat) (s d : List Nat) (h : s.length=d.length) :
    (expand p s d).sum=p*s.sum+d.sum := by
  induction s generalizing d with
  | nil =>
    have : d=[] := List.length_eq_zero_iff.mp (by simpa using h.symm)
    subst d
    simp [expand]
  | cons a s ih =>
    cases d with
    | nil => simp at h
    | cons b d =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      simp only [expand, List.zipWith_cons_cons, List.sum_cons]
      change p*a+b+(expand p s d).sum=p*(a+s.sum)+(b+d.sum)
      rw [ih d h, Nat.mul_add]
      omega

-- Actual per-bin digit allocation; no scalar count relaxation.
def Packed (p : Nat) : List (List Nat) → List Nat → List Nat → Prop
  | [], [], _ => True
  | d::ds, n::ns, spare =>
      ∃ t r, d.length=spare.length ∧ Allocation (expand p spare d) t r ∧
        t.sum=n ∧ Packed p ds ns r
  | _, _, _ => False

-- Scalar greedy recurrence (split unused larger tokens).
def SplitFeasible (p : Nat) : List Nat → List Nat → Nat → Prop
  | [], [], _ => True
  | d::ds, n::ns, s => n≤p*s+d ∧ SplitFeasible p ds ns (p*s+d-n)
  | _, _, _ => False

theorem packed_iff_split (p : Nat) (cols : List (List Nat)) (ns spare : List Nat)
    (h : ∀ d ∈ cols, d.length=spare.length) :
    Packed p cols ns spare ↔ SplitFeasible p (cols.map List.sum) ns spare.sum := by
  induction cols generalizing ns spare with
  | nil => cases ns <;> simp [Packed, SplitFeasible]
  | cons d ds ih =>
    cases ns with
    | nil => simp [Packed, SplitFeasible]
    | cons n ns =>
      have hd : d.length=spare.length := h d (by simp)
      have hds : ∀ e ∈ ds, e.length=spare.length := fun e he => h e (by simp [he])
      have hs := expand_sum p spare d hd.symm
      have hl := expand_length p spare d hd.symm
      constructor
      · intro hp
        obtain ⟨t,r,_,ha,ht,hr⟩ := hp
        have haSum := allocation_sum ha
        have haLen := (allocation_lengths ha).2
        have hrl : r.length=spare.length := haLen.trans hl
        have hrSum : r.sum=p*spare.sum+d.sum-n := by omega
        have hrem : ∀ e ∈ ds, e.length=r.length := fun e he => (hds e he).trans hrl.symm
        have hh := (ih ns r hrem).mp hr
        change n≤p*spare.sum+d.sum ∧ SplitFeasible p (ds.map List.sum) ns (p*spare.sum+d.sum-n)
        exact ⟨by omega, hrSum ▸ hh⟩
      · intro hp
        change n≤p*spare.sum+d.sum ∧ SplitFeasible p (ds.map List.sum) ns (p*spare.sum+d.sum-n) at hp
        obtain ⟨t,r,ha,ht⟩ := allocate (expand p spare d) n (by omega)
        have haSum := allocation_sum ha
        have hrl := (allocation_lengths ha).2.trans hl
        have hrSum : r.sum=p*spare.sum+d.sum-n := by omega
        have hrem : ∀ e ∈ ds, e.length=r.length := fun e he => (hds e he).trans hrl.symm
        refine ⟨t,r,hd,ha,ht,(ih ns r hrem).mpr ?_⟩
        rw [hrSum]
        exact hp.2

-- Prefix inequalities written in Horner form, equivalent to suffix-weight
-- inequalities in the low-to-high digit convention of the proof.
def PrefixOK (p : Nat) : List Nat → List Nat → Nat → Nat → Prop
  | [], [], _, _ => True
  | d::ds, n::ns, c, u => p*u+n≤p*c+d ∧ PrefixOK p ds ns (p*c+d) (p*u+n)
  | _, _, _, _ => False

theorem split_iff_prefix (p : Nat) (ds ns : List Nat) (s u : Nat) :
    SplitFeasible p ds ns s ↔ PrefixOK p ds ns (u+s) u := by
  induction ds generalizing ns s u with
  | nil => cases ns <;> simp [SplitFeasible, PrefixOK]
  | cons d ds ih =>
    cases ns with
    | nil => simp [SplitFeasible, PrefixOK]
    | cons n ns =>
      simp only [SplitFeasible, PrefixOK, Nat.mul_add]
      constructor
      · rintro ⟨hn,hrem⟩
        refine ⟨by omega, ?_⟩
        have he : p*u+p*s+d = (p*u+n)+(p*s+d-n) := by omega
        rw [he]
        exact (ih ns (p*s+d-n) (p*u+n)).mp hrem
      · rintro ⟨hn,hrem⟩
        have hc : n≤p*s+d := by omega
        refine ⟨hc, ?_⟩
        apply (ih ns (p*s+d-n) (p*u+n)).mpr
        have he : (p*u+n)+(p*s+d-n) = p*u+p*s+d := by omega
        rw [he]
        exact hrem

theorem exact_digit_packing (p : Nat) (cols : List (List Nat)) (ns spare : List Nat)
    (h : ∀ d ∈ cols, d.length=spare.length) :
    Packed p cols ns spare ↔ PrefixOK p (cols.map List.sum) ns spare.sum 0 := by
  rw [packed_iff_split p cols ns spare h, split_iff_prefix p (cols.map List.sum) ns spare.sum 0]
  simp

-- Lower-to-higher digits, entries not assumed < p.
def value (p : Nat) : List Nat → Nat
  | [] => 0
  | d::ds => d+p*value p ds

theorem value_append (p : Nat) (a b : List Nat) :
    value p (a++b)=value p a+p^a.length*value p b := by
  induction a with
  | nil => simp [value]
  | cons d ds ih =>
    simp only [List.cons_append, value, List.length_cons, Nat.pow_succ, ih, Nat.mul_add]
    rw [Nat.mul_comm (p^ds.length) p, Nat.mul_assoc]
    omega

theorem value_split (p : Nat) (a : List Nat) (j : Nat) (hj : j≤a.length) :
    value p a = value p (a.take j)+p^j*value p (a.drop j) := by
  have h := value_append p (a.take j) (a.drop j)
  rw [List.take_append_drop, List.length_take, Nat.min_eq_left hj] at h
  exact h

theorem floor_value (p : Nat) (hp : 0<p) (a : List Nat) (j : Nat) (hj : j≤a.length) :
    value p a / p^j = value p (a.take j)/p^j + value p (a.drop j) := by
  rw [value_split p a j hj, Nat.add_mul_div_left _ _ (Nat.pow_pos hp)]

theorem floor_ge_suffix (p : Nat) (hp : 0<p) (a : List Nat) (j : Nat) (hj : j≤a.length) :
    value p (a.drop j) ≤ value p a / p^j := by
  rw [floor_value p hp a j hj]
  exact Nat.le_add_left _ _

-- If the digit at position j is >=p, the contribution of the low j+1
-- digits is at least p^(j+1), hence the floor inequality is strict.
theorem digit_weight_le (p : Nat) (a : List Nat) (j : Nat) (hj : j<a.length) :
    p^j*a[j] ≤ value p (a.take (j+1)) := by
  induction a generalizing j with
  | nil => simp at hj
  | cons d ds ih =>
    cases j with
    | zero => simp [value]
    | succ j =>
      have hh : j<ds.length := by simpa using hj
      have h := ih j hh
      simp only [List.take_succ_cons, value, Nat.pow_succ, List.getElem_cons_succ]
      have h' := Nat.mul_le_mul_left p h
      rw [← Nat.mul_assoc, Nat.mul_comm p (p^j)] at h'
      omega

theorem carry_strict (p : Nat) (hp : 0<p) (a : List Nat) (j : Nat) (hj : j<a.length)
    (hc : p≤a[j]) : value p (a.drop (j+1)) < value p a / p^(j+1) := by
  have h1 := digit_weight_le p a j hj
  have h2 := Nat.mul_le_mul_left (p^j) hc
  have h3 : p^(j+1) ≤ value p (a.take (j+1)) := by rw [Nat.pow_succ]; exact Nat.le_trans h2 h1
  have h4 : 1≤ value p (a.take (j+1))/p^(j+1) := by
    apply (Nat.le_div_iff_mul_le (Nat.pow_pos hp)).mpr
    simpa using h3
  rw [floor_value p hp a (j+1) (by omega)]
  omega

-- Summing the nonnegative per-row carry corrections proves that saturated
-- suffix inequalities forbid every carry in every row.
theorem sum_map_le_of_each {α : Type} (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x≤g x) : (xs.map f).sum≤(xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem sum_strict_of_one {α : Type} (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x≤g x) {x : α} (hx : x∈xs) (hstrict : f x<g x) :
    (xs.map f).sum<(xs.map g).sum := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    have hy := h y (by simp)
    have ht : ∀ z ∈ ys, f z≤g z := fun z hz => h z (by simp [hz])
    simp only [List.mem_cons] at hx
    simp only [List.map_cons,List.sum_cons]
    rcases hx with rfl | hx
    · have hrest := sum_map_le_of_each ys f g ht
      omega
    · have hrest := ih ht hx
      omega

theorem saturated_no_carry (p : Nat) (hp : 0<p) (rows : List (List Nat)) (h : Nat)
    (hlen : ∀ a ∈ rows, a.length=h)
    (hsat : ∀ j≤h, (rows.map (fun a => value p a / p^j)).sum ≤
                      (rows.map (fun a => value p (a.drop j))).sum) :
    ∀ a ∈ rows, ∀ j (hj : j<a.length), a[j]<p := by
  intro a ha j hj
  apply Nat.lt_of_not_ge
  intro hcarry
  have hJ : j+1≤h := by have := hlen a ha; omega
  have hs := hsat (j+1) hJ
  have hle : ∀ b ∈ rows, value p (b.drop (j+1))≤value p b / p^(j+1) := by
    intro b hb
    apply floor_ge_suffix p hp b (j+1)
    rw [hlen b hb]
    exact hJ
  have hstrict := carry_strict p hp a j hj hcarry
  have hsum := sum_strict_of_one rows (fun b => value p (b.drop (j+1))) (fun b => value p b / p^(j+1)) hle ha hstrict
  omega

-- Literal witness profiles: columns agree for the two characteristic 2
-- boxes over F_8 and for the two characteristic 3 boxes over F_9.
def capProfile (p : Nat) (caps : List Nat) (j : Nat) : Nat :=
  (caps.map (fun a => a / p^j)).sum

def boxDim (caps : List Nat) : Nat := (caps.map (·+1)).prod-1

theorem F8_example : (∀ j : Fin 4, capProfile 2 [7,1] j = capProfile 2 [5,3] j) ∧
    capProfile 2 [7,1] 0 - 2*capProfile 2 [7,1] 1 = 2 ∧
    boxDim [7,1]=15 ∧ boxDim [5,3]=23 := by decide

theorem F9_example : (∀ j : Fin 3, capProfile 3 [5,1] j = capProfile 3 [4,2] j) ∧
    capProfile 3 [5,1] 0 - 3*capProfile 3 [5,1] 1 = 3 ∧
    boxDim [5,1]=11 ∧ boxDim [4,2]=14 := by decide

#print axioms allocate
#print axioms exact_digit_packing
#print axioms floor_value
#print axioms saturated_no_carry
#print axioms F8_example
#print axioms F9_example
end DigitProfile
