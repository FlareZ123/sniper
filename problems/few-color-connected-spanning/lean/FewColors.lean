import Std

namespace FewColors

abbrev Coloring (n k : Nat) := Fin n → Fin n → Fin k
abbrev Colors (k : Nat) := List (Fin k)

/-- Undirected connectivity using only the selected colors; loops irrelevant. -/
inductive Reach (col : Coloring n k) (S : Colors k) : Fin n → Fin n → Prop
  | refl (x) : Reach col S x x
  | edge {x y} : col x y ∈ S → Reach col S x y
  | symm {x y} : Reach col S x y → Reach col S y x
  | trans {x y z} : Reach col S x y → Reach col S y z → Reach col S x z

def Connected (col : Coloring n k) (S : Colors k) : Prop := ∀ x y, Reach col S x y

theorem reach_mono (col : Coloring n k) {S T : Colors k} (h : S ⊆ T) {x y : Fin n} (r : Reach col S x y) : Reach col T x y := by
  induction r with
  | refl x => exact .refl x
  | edge hm => exact .edge (h hm)
  | symm _ ih => exact .symm ih
  | trans _ _ i j => exact .trans i j

theorem list_min {α : Type} (f : α → Nat) (l : List α) (h : l ≠ []) : ∃ a ∈ l, ∀ b ∈ l, f a ≤ f b := by
  induction l with
  | nil => contradiction
  | cons a l ih =>
    by_cases hn : l=[]
    · subst l
      exact ⟨a,by simp,by simp⟩
    · obtain ⟨b,hb,hmin⟩ := ih hn
      by_cases hab : f a ≤ f b
      · refine ⟨a,by simp,?_⟩
        intro x hx
        rcases List.mem_cons.mp hx with rfl | hx
        · exact Nat.le_refl _
        · exact Nat.le_trans hab (hmin x hx)
      · refine ⟨b,by simp [hb],?_⟩
        intro x hx
        rcases List.mem_cons.mp hx with rfl | hx
        · omega
        · exact hmin x hx

theorem list_max {α : Type} (f : α → Nat) (l : List α) (h : l ≠ []) : ∃ a ∈ l, ∀ b ∈ l, f b ≤ f a := by
  induction l with
  | nil => contradiction
  | cons a l ih =>
    by_cases hn : l=[]
    · subst l
      exact ⟨a,by simp,by simp⟩
    · obtain ⟨b,hb,hmax⟩ := ih hn
      by_cases hab : f b ≤ f a
      · refine ⟨a,by simp,?_⟩
        intro x hx
        rcases List.mem_cons.mp hx with rfl | hx
        · exact Nat.le_refl _
        · exact Nat.le_trans (hmax x hx) hab
      · refine ⟨b,by simp [hb],?_⟩
        intro x hx
        rcases List.mem_cons.mp hx with rfl | hx
        · omega
        · exact hmax x hx

theorem exists_root (col : Coloring n k) (S : Colors k) (x : Fin n) :
    ∃ r : Fin n, Reach col S x r ∧ ∀ y, Reach col S x y → r.val ≤ y.val := by
  classical
  let l := (List.finRange n).filter (fun y => decide (Reach col S x y))
  have hx : x ∈ l := List.mem_filter.mpr ⟨List.mem_finRange x,decide_eq_true (.refl x)⟩
  obtain ⟨r,hr,hmin⟩ := list_min Fin.val l (by intro h; rw [h] at hx; contradiction)
  refine ⟨r,of_decide_eq_true (List.mem_filter.mp hr).2,?_⟩
  intro y hy
  exact hmin y (List.mem_filter.mpr ⟨List.mem_finRange y,decide_eq_true hy⟩)

noncomputable def root (col : Coloring n k) (S : Colors k) (x : Fin n) : Fin n := Classical.choose (exists_root col S x)

theorem root_reach (col : Coloring n k) (S : Colors k) (x : Fin n) : Reach col S x (root col S x) :=
  (Classical.choose_spec (exists_root col S x)).1

theorem root_min (col : Coloring n k) (S : Colors k) (x y : Fin n) (h : Reach col S x y) : (root col S x).val ≤ y.val :=
  (Classical.choose_spec (exists_root col S x)).2 y h

theorem root_eq (col : Coloring n k) (S : Colors k) {x y : Fin n} (h : Reach col S x y) : root col S x = root col S y := by
  apply Fin.ext
  have h1 := root_min col S x _ (.trans h (root_reach col S y))
  have h2 := root_min col S y _ (.trans (.symm h) (root_reach col S x))
  omega

theorem reach_iff_root (col : Coloring n k) (S : Colors k) (x y : Fin n) : Reach col S x y ↔ root col S x = root col S y := by
  constructor
  · exact root_eq col S
  · intro h
    apply Reach.trans (root_reach col S x)
    rw [h]
    exact .symm (root_reach col S y)

theorem root_idem (col : Coloring n k) (S : Colors k) (x : Fin n) : root col S (root col S x) = root col S x := (root_eq col S (root_reach col S x)).symm

noncomputable def reps (col : Coloring n k) (S : Colors k) : List (Fin n) := (List.finRange n).filter (fun x => root col S x == x)

theorem mem_reps (col : Coloring n k) (S : Colors k) (x : Fin n) : x ∈ reps col S ↔ root col S x = x := by
  simp [reps]

theorem reps_nodup (col : Coloring n k) (S : Colors k) : (reps col S).Nodup := List.Nodup.sublist List.filter_sublist (List.nodup_finRange n)

theorem root_mem (col : Coloring n k) (S : Colors k) (x : Fin n) : root col S x ∈ reps col S := (mem_reps col S _).mpr (root_idem col S x)

theorem reps_antitone (col : Coloring n k) {S T : Colors k} (h : S ⊆ T) : reps col T ⊆ reps col S := by
  intro x hx
  have ht := (mem_reps col T x).mp hx
  have h1 := root_min col T x _ (reach_mono col h (root_reach col S x))
  have h2 := root_min col S x x (.refl x)
  rw [ht] at h1
  exact (mem_reps col S x).mpr (Fin.ext (by omega))

theorem not_connected_two (col : Coloring n k) (S : Colors k) (h : ¬ Connected col S) : 2 ≤ (reps col S).length := by
  classical
  have hx : ∃ x y, ¬ Reach col S x y := by
    apply Classical.byContradiction; intro hn
    apply h
    intro x y
    apply Classical.byContradiction; intro he
    exact hn ⟨x,y,he⟩
  obtain ⟨x,y,hxy⟩ := hx
  have hne : root col S x ≠ root col S y := fun he => hxy ((reach_iff_root col S x y).mpr he)
  have hs : [root col S x,root col S y] ⊆ reps col S := by
    intro z hz
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hz
    rcases hz with rfl | rfl <;> apply root_mem
  have hn : [root col S x,root col S y].Nodup := by simp [hne]
  have := List.Nodup.length_le_of_subset hn hs
  simpa using this

/-- Colors crossing the cut given by one current component. -/
def Incident (col : Coloring n k) (S : Colors k) (x : Fin n) (c : Fin k) : Prop :=
  ∃ u v, root col S u = x ∧ root col S v ≠ x ∧ col u v = c

noncomputable def incColors (col : Coloring n k) (S : Colors k) (x : Fin n) : Colors k := by
  classical
  exact (List.finRange k).filter (fun c => decide (Incident col S x c))

theorem mem_incColors (col : Coloring n k) (S : Colors k) (x : Fin n) (c : Fin k) : c ∈ incColors col S x ↔ Incident col S x c := by
  classical
  simp [incColors]

theorem cut_connects (col : Coloring n k) (S : Colors k) (x y : Fin n) (hx : x ∈ reps col S) (hy : y ∈ reps col S) (hne : x ≠ y) :
    Connected col (incColors col S x) := by
  classical
  have hx' := (mem_reps col S x).mp hx
  have hy' := (mem_reps col S y).mp hy
  have cross (u v : Fin n) (hu : root col S u=x) (hv : root col S v≠x) : Reach col (incColors col S x) u v :=
    .edge ((mem_incColors col S x _).mpr ⟨u,v,hu,hv,rfl⟩)
  have outside : root col S y ≠ x := by rw [hy']; exact Ne.symm hne
  intro u v
  by_cases hu : root col S u=x <;> by_cases hv : root col S v=x
  · exact .trans (cross u y hu outside) (.symm (cross v y hv outside))
  · exact cross u v hu hv
  · exact .symm (cross v u hv hu)
  · exact .trans (.symm (cross x u hx' hu)) (cross x v hx' hv)

theorem inc_lower (col : Coloring n k) (S : Colors k) (x : Fin n) (hx : x ∈ reps col S)
    (hr : 2 ≤ (reps col S).length) (m : Nat) (bad : ∀ T : Colors k, T.length ≤ m → ¬ Connected col T) :
    m+1 ≤ (incColors col S x).length := by
  classical
  have hy : ∃ y ∈ reps col S, y≠x := by
    apply Classical.byContradiction; intro hn
    have hs : reps col S ⊆ [x] := by
      intro y hy
      apply Classical.byContradiction; intro h
      apply hn
      exact ⟨y,hy,by simpa using h⟩
    have hb := List.Nodup.length_le_of_subset (reps_nodup col S) hs
    simp at hb
    omega
  obtain ⟨y,hy,hne⟩ := hy
  apply Classical.byContradiction; intro h
  have ht : (incColors col S x).length ≤ m := by omega
  exact bad _ ht (cut_connects col S x y hx hy (Ne.symm hne))

noncomputable def incReps (col : Coloring n k) (S : Colors k) (c : Fin k) : List (Fin n) := by
  classical
  exact (reps col S).filter (fun x => decide (Incident col S x c))

theorem mem_incReps (col : Coloring n k) (S : Colors k) (c : Fin k) (x : Fin n) :
    x ∈ incReps col S c ↔ x ∈ reps col S ∧ Incident col S x c := by
  classical
  simp [incReps]

def sumOn (l : List α) (f : α → Nat) : Nat := (l.map f).sum

theorem sum_add (l : List α) (f g : α → Nat) : sumOn l (fun x => f x + g x) = sumOn l f + sumOn l g := by
  induction l with
  | nil => rfl
  | cons x l ih => simp only [sumOn,List.map_cons,List.sum_cons] at *; omega

theorem sum_swap (l : List α) (q : List β) (f : α → β → Nat) :
    sumOn l (fun x => sumOn q (f x)) = sumOn q (fun y => sumOn l (fun x => f x y)) := by
  induction l with
  | nil =>
    change 0 = (q.map (fun _ => 0)).sum
    induction q with
    | nil => rfl
    | cons x q ih => simp only [List.map_cons,List.sum_cons,Nat.zero_add]; exact ih
  | cons x l ih =>
    change sumOn q (f x) + sumOn l (fun a => sumOn q (f a)) = sumOn q (fun y => f x y + sumOn l (fun a => f a y))
    rw [ih,sum_add]

theorem filter_sum (l : List α) (p : α → Bool) : (l.filter p).length = sumOn l (fun x => if p x then 1 else 0) := by
  induction l with
  | nil => rfl
  | cons x l ih => cases h : p x <;> simp [h,sumOn] at * <;> omega

theorem double_count (col : Coloring n k) (S : Colors k) :
    sumOn (reps col S) (fun x => (incColors col S x).length) = sumOn (List.finRange k) (fun c => (incReps col S c).length) := by
  classical
  simp only [incColors, incReps, filter_sum]
  exact sum_swap _ _ _

theorem sum_lower (l : List α) (f : α → Nat) (b : Nat) (h : ∀ x ∈ l, b ≤ f x) : l.length*b ≤ sumOn l f := by
  induction l with
  | nil => simp [sumOn]
  | cons x l ih =>
    have hx := h x (by simp)
    have hl := ih (fun y hy => h y (by simp [hy]))
    simp only [sumOn,List.map_cons,List.sum_cons,List.length_cons,Nat.succ_mul] at *
    omega

theorem sum_upper (l : List α) (f : α → Nat) (b : Nat) (h : ∀ x ∈ l, f x ≤ b) : sumOn l f ≤ l.length*b := by
  induction l with
  | nil => simp [sumOn]
  | cons x l ih =>
    have hx := h x (by simp)
    have hl := ih (fun y hy => h y (by simp [hy]))
    simp only [sumOn,List.map_cons,List.sum_cons,List.length_cons,Nat.succ_mul] at *
    omega

theorem choose_color (col : Coloring n (2*m+1)) (S : Colors (2*m+1))
    (hr : 2 ≤ (reps col S).length) (bad : ∀ T : Colors (2*m+1), T.length ≤ m → ¬ Connected col T) :
    ∃ c : Fin (2*m+1), (reps col S).length ≤ 2*(incReps col S c).length := by
  obtain ⟨c,_,hc⟩ := list_max (fun c => (incReps col S c).length) (List.finRange (2*m+1)) (by intro h; have hl := congrArg List.length h; simp at hl)
  refine ⟨c,?_⟩
  have h1 := sum_lower (reps col S) (fun x => (incColors col S x).length) (m+1) (fun x hx => inc_lower col S x hx hr m bad)
  have h2 := sum_upper (List.finRange (2*m+1)) (fun d => (incReps col S d).length) (incReps col S c).length hc
  rw [double_count] at h1
  have h3 := Nat.le_trans h1 h2
  simp only [List.length_finRange] at h3
  have h4 : (2*m+1)*(incReps col S c).length ≤ (2*(m+1))*(incReps col S c).length := Nat.mul_le_mul_right _ (by omega)
  have h5 := Nat.le_trans h3 h4
  rw [show (2*(m+1))*(incReps col S c).length = (2*(incReps col S c).length)*(m+1) by ac_rfl] at h5
  exact Nat.le_of_mul_le_mul_right h5 (by omega)

noncomputable def moved (col : Coloring n k) (S T : Colors k) : List (Fin n) :=
  (reps col S).filter (fun x => !(root col T x == x))

theorem mem_moved (col : Coloring n k) (S T : Colors k) (x : Fin n) :
    x ∈ moved col S T ↔ x ∈ reps col S ∧ root col T x ≠ x := by simp [moved]

theorem partition_length (l : List α) (p : α → Bool) :
    (l.filter p).length+(l.filter (fun x => !p x)).length=l.length := by
  induction l with
  | nil => rfl
  | cons x l ih => cases h : p x <;> simp [h] at * <;> omega

theorem moved_count (col : Coloring n k) {S T : Colors k} (h : S ⊆ T) :
    (reps col T).length+(moved col S T).length=(reps col S).length := by
  let fixed := (reps col S).filter (fun x => root col T x == x)
  have hf : fixed.Nodup := List.Nodup.sublist List.filter_sublist (reps_nodup col S)
  have hp : (reps col T).Perm fixed := (List.perm_ext_iff_of_nodup (reps_nodup col T) hf).mpr (by
    intro x
    simp only [fixed,List.mem_filter,beq_iff_eq]
    constructor
    · intro hx; exact ⟨reps_antitone col h hx,(mem_reps col T x).mp hx⟩
    · intro hx; exact (mem_reps col T x).mpr hx.2)
  rw [hp.length_eq]
  exact partition_length _ _

theorem incident_moved (col : Coloring n k) (S : Colors k) (c : Fin k) :
    incReps col S c ⊆ moved col S (c::S) ++ (moved col S (c::S)).map (root col (c::S)) := by
  intro x hx
  obtain ⟨hr, u,v,hu,hv,hc⟩ := (mem_incReps col S c x).mp hx
  by_cases he : root col (c::S) x = x
  · let y := root col S v
    have hy : y ∈ reps col S := root_mem col S v
    have hne : y ≠ x := hv
    have hsub : S ⊆ c::S := by intro z hz; simp [hz]
    have hux : Reach col S u x := by rw [← hu]; exact root_reach col S u
    have huv : Reach col (c::S) u v := .edge (by simp [hc])
    have hxy : Reach col (c::S) x y := .trans (.symm (reach_mono col hsub hux)) (.trans huv (reach_mono col hsub (root_reach col S v)))
    have hyx : root col (c::S) y = x := (root_eq col (c::S) hxy).symm.trans he
    have hm : y ∈ moved col S (c::S) := (mem_moved col S _ y).mpr ⟨hy,fun h => hne (h.symm.trans hyx)⟩
    exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨y,hm,hyx⟩))
  · exact List.mem_append.mpr (Or.inl ((mem_moved col S _ x).mpr ⟨hr,he⟩))

theorem shrink (col : Coloring n (2*m+1)) (S : Colors (2*m+1))
    (bad : ∀ T : Colors (2*m+1), T.length ≤ m → ¬ Connected col T) (h : S.length < m) :
    ∃ c : Fin (2*m+1), 4*(reps col (c::S)).length ≤ 3*(reps col S).length := by
  classical
  have hr := not_connected_two col S (bad S (by omega))
  obtain ⟨c,hc⟩ := choose_color col S hr bad
  refine ⟨c,?_⟩
  have hn : (incReps col S c).Nodup := List.Nodup.sublist List.filter_sublist (reps_nodup col S)
  have hi := List.Nodup.length_le_of_subset hn (incident_moved col S c)
  simp only [List.length_append,List.length_map] at hi
  have hp := moved_count col (S:=S) (T:=c::S) (by intro x hx; simp [hx])
  omega

theorem iterate (col : Coloring n (2*m+1)) (bad : ∀ T : Colors (2*m+1), T.length ≤ m → ¬ Connected col T)
    (S : Colors (2*m+1)) (t : Nat) (h : S.length+t≤m) :
    ∃ T : Colors (2*m+1), T.length≤S.length+t ∧ 4^t*(reps col T).length ≤ 3^t*(reps col S).length := by
  induction t generalizing S with
  | zero => exact ⟨S,by omega,by simp⟩
  | succ t ih =>
    obtain ⟨c,hc⟩ := shrink col S bad (by omega)
    obtain ⟨T,hT,hI⟩ := ih (c::S) (by simp; omega)
    refine ⟨T,by simp at hT; omega,?_⟩
    calc
      4^(t+1)*(reps col T).length = 4*(4^t*(reps col T).length) := by rw [Nat.pow_succ]; ac_rfl
      _ ≤ 4*(3^t*(reps col (c::S)).length) := Nat.mul_le_mul_left 4 hI
      _ = 3^t*(4*(reps col (c::S)).length) := by ac_rfl
      _ ≤ 3^t*(3*(reps col S).length) := Nat.mul_le_mul_left (3^t) hc
      _ = 3^(t+1)*(reps col S).length := by rw [Nat.pow_succ]; ac_rfl

theorem connected_few_colors (col : Coloring n (2*m+1)) (small : n*3^m < 2*4^m) :
    ∃ S : Colors (2*m+1), S.length ≤ m ∧ Connected col S := by
  classical
  apply Classical.byContradiction
  intro h
  have bad : ∀ T : Colors (2*m+1), T.length ≤ m → ¬ Connected col T := fun T ht hc => h ⟨T,ht,hc⟩
  obtain ⟨T,hT,hI⟩ := iterate col bad [] m (by simp)
  simp only [List.length_nil,Nat.zero_add] at hT
  have htwo := not_connected_two col T (bad T hT)
  have hn : (reps col []).length ≤ n := by
    have hsub := List.Sublist.length_le (List.filter_sublist (p:=fun x => root col [] x == x) (l:=List.finRange n))
    simpa [reps] using hsub
  have h1 := Nat.mul_le_mul_left (4^m) htwo
  have h2 := Nat.mul_le_mul_left (3^m) hn
  have h3 := Nat.le_trans (Nat.le_trans h1 hI) h2
  rw [Nat.mul_comm (4^m) 2,Nat.mul_comm (3^m) n] at h3
  omega

#print axioms connected_few_colors
end FewColors
