import HouseSemantic91

set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace House91

-- All finite reasoning is about colors or local cardinalities, not strategies.
def s6 (f : C → Nat) : Nat := f 0 + f 1 + f 2 + f 3 + f 4 + f 5

theorem colors_eq : colors = [0,1,2,3,4,5] := by decide

theorem six_cases (x : C) : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 ∨ x=5 := by
  have h : ∀ x : C, x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 ∨ x=5 := by decide
  exact h x

def ind (p : Prop) [Decidable p] : Nat := if p then 1 else 0

def cnt {α : Type} [DecidableEq α] (f : C → α) (a : α) : Nat :=
  (colors.filter (fun x => decide (f x = a))).length

theorem cnt_s6 {α : Type} [DecidableEq α] (f : C → α) (a : α) :
    cnt f a = s6 (fun x => ind (f x = a)) := by
  simp [cnt, colors_eq, s6, ind]
  split <;> split <;> split <;> split <;> split <;> split <;> simp_all <;> omega

theorem cnt_pos {α : Type} [DecidableEq α] (f : C → α) (a : α) :
    0 < cnt f a ↔ ∃ x, f x = a := by
  rw [cnt, ← List.countP_eq_length_filter, List.countP_pos_iff]
  simp [colors]

theorem cnt_nonzero {α : Type} [DecidableEq α] (f : C → α) (x : C) : 0 < cnt f (f x) :=
  (cnt_pos f (f x)).2 ⟨x,rfl⟩

theorem cnt_zero {α : Type} [DecidableEq α] (f : C → α) (a : α) :
    cnt f a = 0 ↔ ∀ x, f x ≠ a := by
  constructor
  · intro h x e
    have hp := (cnt_pos f a).2 ⟨x,e⟩
    omega
  · intro h
    by_cases hz : cnt f a = 0
    · exact hz
    · have hp : 0 < cnt f a := by omega
      obtain ⟨x,hx⟩ := (cnt_pos f a).1 hp
      exact False.elim (h x hx)

theorem cnt_two {α : Type} [DecidableEq α] (f : C → α) (a : α) (x y : C)
    (hxy : x ≠ y) (hx : f x = a) (hy : f y = a) : 2 ≤ cnt f a := by
  have h : ([x,y] : List C).Nodup := by simp [hxy]
  have sub : ([x,y] : List C) ⊆ colors.filter (fun x => decide (f x = a)) := by
    intro z hz
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hz
    rcases hz with rfl|rfl <;> simp [colors,hx,hy]
  exact h.length_le_of_subset sub

theorem cnt_three {α : Type} [DecidableEq α] (f : C → α) (a : α) (x y z : C)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hx : f x = a) (hy : f y = a) (hz : f z = a) : 3 ≤ cnt f a := by
  have h : ([x,y,z] : List C).Nodup := by simp [hxy,hxz,hyz]
  have sub : ([x,y,z] : List C) ⊆ colors.filter (fun x => decide (f x = a)) := by
    intro w hw
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hw
    rcases hw with rfl|rfl|rfl <;> simp [colors,hx,hy,hz]
  exact h.length_le_of_subset sub

theorem cnt_one_unique {α : Type} [DecidableEq α] (f : C → α) (a : α) (x y : C)
    (h : cnt f a = 1) (hx : f x = a) (hy : f y = a) : x = y := by
  by_cases hn : x = y
  · exact hn
  · have h2 := cnt_two f a x y hn hx hy
    omega

theorem s6_congr (f g : C → Nat) (h : ∀ x, f x = g x) : s6 f = s6 g := by
  simp [s6,h]

theorem s6_mono (f g : C → Nat) (h : ∀ x, f x ≤ g x) : s6 f ≤ s6 g := by
  unfold s6
  have h0 := h 0; have h1 := h 1; have h2 := h 2
  have h3 := h 3; have h4 := h 4; have h5 := h 5
  omega

theorem s6_swap (f : C → C → Nat) : s6 (fun x => s6 (f x)) = s6 (fun y => s6 (fun x => f x y)) := by
  simp only [s6]
  omega

theorem s6_single (x : C) : s6 (fun y => ind (y=x)) = 1 := by
  have h : ∀ x : C, s6 (fun y => ind (y=x)) = 1 := by decide
  exact h x

theorem hist_total (f : C → C) : s6 (cnt f) = 6 := by
  have h (x : C) : s6 (fun a => ind (f x = a)) = 1 := by
    simpa [eq_comm] using s6_single (f x)
  calc
    s6 (cnt f) = s6 (fun a => s6 (fun x => ind (f x = a))) := s6_congr _ _ (cnt_s6 f)
    _ = s6 (fun x => s6 (fun a => ind (f x = a))) := s6_swap _
    _ = s6 (fun _ => 1) := s6_congr _ _ h
    _ = 6 := rfl

theorem row_weight (f : C → Nat) (h : ∀ x, f x ≤ 4) :
    s6 f = cnt f 1 + 2 * cnt f 2 + 3 * cnt f 3 + 4 * cnt f 4 := by
  simp only [cnt_s6]
  have hx (x : C) : f x = ind (f x=1) + 2*ind (f x=2) + 3*ind (f x=3) + 4*ind (f x=4) := by
    have hb := h x
    have hh : f x=0 ∨ f x=1 ∨ f x=2 ∨ f x=3 ∨ f x=4 := by omega
    rcases hh with hh|hh|hh|hh|hh <;> simp [hh,ind]
  simp only [s6]
  have h0 := hx 0; have h1 := hx 1; have h2 := hx 2
  have h3 := hx 3; have h4 := hx 4; have h5 := hx 5
  omega

theorem row_middle (f : C → Nat) (s : C) (h : ∀ x, f x=2 ∨ f x=3 → x=s) :
    cnt f 2 + cnt f 3 ≤ 1 := by
  simp only [cnt_s6]
  have hi (x : C) : ind (f x=2) + ind (f x=3) ≤ ind (x=s) := by
    by_cases h2 : f x=2
    · have h3 : f x≠3 := by omega
      have he := h x (Or.inl h2)
      simp [ind,h2,h3,if_pos he]
    · by_cases h3 : f x=3
      · have he := h x (Or.inr h3)
        simp [ind,h2,h3,if_pos he]
      · simp [ind,h2,h3]
  have hm := s6_mono (fun x => ind (f x=2) + ind (f x=3)) (fun x => ind (x=s)) hi
  rw [s6_single] at hm
  simp only [s6] at *
  omega

theorem row_ones (f : C → Nat) (h : ∀ x, f x ≤ 4) (ht : s6 f = 6) (hm : cnt f 2 + cnt f 3 ≤ 1) :
    3 * cnt f 3 ≤ cnt f 1 := by
  have hw := row_weight f h
  omega

theorem row_two_four (f : C → Nat) (h : ∀ x, f x ≤ 4) (ht : s6 f = 6)
    (hm : cnt f 2 + cnt f 3 ≤ 1) (h1 : cnt f 1 = 0) (h3 : cnt f 3 = 0) :
    cnt f 2 = 1 ∧ cnt f 4 = 1 := by
  have hw := row_weight f h
  omega

-- Exact diagonal bound, sharpening the imported min-size rectangle bound.
theorem rectangle_intersection (X Y : List C) (F G : C → C)
    (hx : X.Nodup) (hy : Y.Nodup)
    (h : ∀ a ∈ X, ∀ b ∈ Y, a ≠ b → F b = a ∨ G a = b) :
    X.length * Y.length ≤ X.length + Y.length + (X.filter (fun a => Y.contains a)).length := by
  let f := Y.map (fun b => (F b,b))
  let g := X.map (fun a => (a,G a))
  let d := (X.filter (fun a => Y.contains a)).map (fun a => (a,a))
  have sub : rect X Y ⊆ f ++ g ++ d := by
    intro z hz
    obtain ⟨a,b⟩ := z
    have ⟨ha,hb⟩ := (rect_mem X Y a b).mp hz
    by_cases hab : a=b
    · subst b
      exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨a,by simp [ha,hb],rfl⟩))
    · rcases h a ha b hb hab with hf|hg
      · exact List.mem_append.mpr (Or.inl (List.mem_append.mpr (Or.inl (List.mem_map.mpr ⟨b,hb,by simp [hf]⟩))))
      · exact List.mem_append.mpr (Or.inl (List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨a,ha,by simp [hg]⟩))))
  have hh := (rect_nodup X Y hx hy).length_le_of_subset sub
  simp only [rect_len,List.length_append,List.length_map,f,g,d] at hh
  omega

theorem missU_mem (r : Rule 6) (u v a : C) : a ∈ missU r u v 0 ↔ a≠u ∧ r.U v 0 a ≠ u := by
  simp [missU,allowed,colors,and_comm]
theorem missT_mem (r : Rule 6) (u v b : C) : b ∈ missT r u v 0 ↔ b≠v ∧ r.T u 0 b ≠ v := by
  simp [missT,allowed,colors,and_comm]

def A (r : Rule 6) (u v : C) := if v=0 then 0 else cnt (r.U v 0) u

def B (r : Rule 6) (u v : C) := if u=0 then 0 else cnt (r.T u 0) v

theorem A_hit (r : Rule 6) (hl : Legal r) (u v : C) (hv : v≠0) :
    A r u v = (hitU r u v 0).length := by
  unfold A cnt hitU
  rw [if_neg hv]
  congr 1
  unfold allowed
  rw [List.filter_filter]
  apply List.filter_congr
  intro x hx
  have h := (hl.1 v 0 x hv).2.2
  by_cases e : r.U v 0 x = u
  · have hxu : x≠u := by intro he; exact h (e.trans he.symm)
    simp [e,hxu]
  · simp [e]

theorem B_hit (r : Rule 6) (hl : Legal r) (u v : C) (hu : u≠0) :
    B r u v = (hitT r u v 0).length := by
  unfold B cnt hitT
  rw [if_neg hu]
  congr 1
  unfold allowed
  rw [List.filter_filter]
  apply List.filter_congr
  intro x hx
  have h := (hl.2.1 u 0 x hu).2.2
  by_cases e : r.T u 0 x = v
  · have hxv : x≠v := by intro he; exact h (e.trans he.symm)
    simp [e,hxv]
  · simp [e]

-- Invalid positions carry zero counts, including both diagonal and roof color.
theorem invalid_zero (r : Rule 6) (hl : Legal r) (u v : C) (h : u=0 ∨ v=0 ∨ u=v) :
    A r u v = 0 ∧ B r u v = 0 := by
  by_cases hv : v=0
  · subst v
    simp [A,B]
    by_cases hu : u=0
    · simp [hu]
    · simp [hu]
      exact (cnt_zero _ _).mpr (fun x => (hl.2.1 u 0 x hu).2.1)
  · by_cases hu : u=0
    · subst u
      simp [A,B,hv]
      exact (cnt_zero _ _).mpr (fun x => (hl.1 v 0 x hv).2.1)
    · have e : u=v := by
        rcases h with h|h|h
        · exact False.elim (hu h)
        · exact False.elim (hv h)
        · exact h
      subst v
      simp [A,B,hu]
      exact ⟨(cnt_zero _ _).mpr (fun x => (hl.1 u 0 x hu).1), (cnt_zero _ _).mpr (fun x => (hl.2.1 u 0 x hu).1)⟩

theorem slice_sum (r : Rule 6) (hl : Legal r) (hw : Wins r) (u v : C) :
    A r u v + B r u v = 0 ∨ A r u v + B r u v = 4 := by
  by_cases h : u=0 ∨ v=0 ∨ u=v
  · have hz := invalid_zero r hl u v h
    simp [hz.1,hz.2]
  · have hu : u ≠ 0 := fun e => h (Or.inl e)
    have hv : v ≠ 0 := fun e => h (Or.inr (Or.inl e))
    have huv : u ≠ v := fun e => h (Or.inr (Or.inr e))
    rw [A_hit r hl u v hv, B_hit r hl u v hu]
    have hs := global_saturation r hl hw u v 0 huv hu hv
    change (hitU r u v 0).length + (hitT r u v 0).length = _ at hs
    split at hs <;> simp [hs]

theorem slice_cover (r : Rule 6) (hl : Legal r) (hw : Wins r) (u v : C)
    (huv : u≠v) (hu : u≠0) (hv : v≠0) (hp : A r u v + B r u v > 0) :
    ∀ a ∈ missU r u v 0, ∀ b ∈ missT r u v 0, a≠b → r.F u b = a ∨ r.G v a = b := by
  have hs := global_saturation r hl hw u v 0 huv hu hv
  have hR : r.R u v ≠ 0 := by
    intro e
    rw [if_pos e] at hs
    change (hitU r u v 0).length + (hitT r u v 0).length = 0 at hs
    rw [← A_hit r hl u v hv, ← B_hit r hl u v hu] at hs
    omega
  intro a ha b hb hab
  have hxa := (missU_mem r u v a).mp ha
  have hyb := (missT_mem r u v b).mp hb
  have hwin := hw u v 0 a b ⟨huv,hu,hv,Ne.symm hxa.1,hab,hyb.1⟩
  simpa [hxa.2,hyb.2,hR] using hwin

-- An interior count of 2 or 3 consumes the unique special context.
theorem middle_valid (r : Rule 6) (hl : Legal r) (u v : C)
    (hm : A r u v=2 ∨ A r u v=3) : u≠0 ∧ v≠0 ∧ u≠v := by
  refine ⟨?_,?_,?_⟩
  · intro e; have hz := invalid_zero r hl u v (Or.inl e); omega
  · intro e; have hz := invalid_zero r hl u v (Or.inr (Or.inl e)); omega
  · intro e; have hz := invalid_zero r hl u v (Or.inr (Or.inr e)); omega

theorem middle_subset (r : Rule 6) (hl : Legal r) (hw : Wins r) (u v : C)
    (hm : A r u v=2 ∨ A r u v=3) : missU r u v 0 ⊆ missT r u v 0 := by
  obtain ⟨hu,hv,huv⟩ := middle_valid r hl u v hm
  have hs := slice_sum r hl hw u v
  have hp : A r u v+B r u v>0 := by omega
  let X := missU r u v 0
  let Y := missT r u v 0
  have hX : X.length + A r u v = 5 := by rw [A_hit r hl u v hv]; exact u_split r u v 0
  have hY : Y.length + B r u v = 5 := by rw [B_hit r hl u v hu]; exact t_split r u v 0
  have hx : X.Nodup := List.Pairwise.filter _ (allowed_nodup u)
  have hy : Y.Nodup := List.Pairwise.filter _ (allowed_nodup v)
  have hrect := rectangle_intersection X Y (r.F u) (r.G v) hx hy (slice_cover r hl hw u v huv hu hv hp)
  have hle := List.length_filter_le (fun a => Y.contains a) X
  have hlen : (X.filter (fun a => Y.contains a)).length = X.length := by
    apply Nat.le_antisymm hle
    rcases hm with hm|hm
    · have hx' : X.length=3 := by omega
      have hy' : Y.length=3 := by omega
      rw [hx']
      have hineq : 9 ≤ 6 + (X.filter (fun a => Y.contains a)).length := by simpa only [hx',hy',Nat.reduceMul,Nat.reduceAdd] using hrect
      omega
    · have hx' : X.length=2 := by omega
      have hy' : Y.length=4 := by omega
      rw [hx']
      have hineq : 8 ≤ 6 + (X.filter (fun a => Y.contains a)).length := by simpa only [hx',hy',Nat.reduceMul,Nat.reduceAdd] using hrect
      omega
  have sub : X ⊆ Y := by
    intro a ha
    exact List.contains_iff_mem.mp ((List.length_filter_eq_length_iff.mp hlen) a ha)
  exact sub

theorem middle_U (r : Rule 6) (hl : Legal r) (hw : Wins r) (u v : C)
    (hm : A r u v=2 ∨ A r u v=3) : r.U v 0 v = u := by
  obtain ⟨hu,hv,huv⟩ := middle_valid r hl u v hm
  have sub := middle_subset r hl hw u v hm
  by_cases hn : r.U v 0 v = u
  · exact hn
  · have hxv : v ∈ missU r u v 0 := (missU_mem r u v v).mpr ⟨Ne.symm huv,hn⟩
    exact False.elim (((missT_mem r u v v).mp (sub hxv)).1 rfl)

-- Symmetric result follows from swapping the two sides of the house.
def reflect (r : Rule 6) : Rule 6 := ⟨r.T,r.U,fun u v => r.R v u,r.G,r.F⟩

theorem reflect_legal (r : Rule 6) (hl : Legal r) : Legal (reflect r) := by
  refine ⟨hl.2.1,hl.1,?_,hl.2.2.2.2,hl.2.2.2.1⟩
  intro u v huv
  have h := hl.2.2.1 v u (Ne.symm huv)
  exact ⟨h.2,h.1⟩

theorem reflect_wins (r : Rule 6) (hw : Wins r) : Wins (reflect r) := by
  intro u v w a b hp
  have h := hw v u w b a ⟨hp.1.symm,hp.2.2.1,hp.2.1,hp.2.2.2.2.2.symm,hp.2.2.2.2.1.symm,hp.2.2.2.1.symm⟩
  simpa [reflect,or_comm,or_left_comm,or_assoc] using h

theorem reflect_A (r : Rule 6) (u v : C) : A (reflect r) v u = B r u v := rfl

theorem reflect_B (r : Rule 6) (u v : C) : B (reflect r) v u = A r u v := rfl

theorem middle_T (r : Rule 6) (hl : Legal r) (hw : Wins r) (u v : C)
    (hm : B r u v=2 ∨ B r u v=3) : r.T u 0 u = v :=
  middle_U (reflect r) (reflect_legal r hl) (reflect_wins r hw) v u (by simpa only [reflect_A] using hm)


theorem s6_mul (k : Nat) (f : C → Nat) : s6 (fun x => k*f x) = k*s6 f := by
  simp only [s6, Nat.mul_add]

theorem s6_zero_each (f : C → Nat) (h : s6 f = 0) (x : C) : f x = 0 := by
  simp only [s6] at h
  rcases six_cases x with h0|h0|h0|h0|h0|h0 <;> rw [h0] <;> omega

theorem A_bound (r : Rule 6) (hl : Legal r) (hw : Wins r) (u v : C) : A r u v ≤ 4 := by
  have h := slice_sum r hl hw u v
  omega

theorem B_bound (r : Rule 6) (hl : Legal r) (hw : Wins r) (u v : C) : B r u v ≤ 4 := by
  have h := slice_sum r hl hw u v
  omega

theorem A_col (r : Rule 6) (v : C) (hv : v≠0) : s6 (fun u => A r u v) = 6 := by
  simpa only [A,if_neg hv] using hist_total (r.U v 0)

theorem B_row (r : Rule 6) (u : C) (hu : u≠0) : s6 (B r u) = 6 := by
  change s6 (fun v => B r u v) = 6
  simpa only [B,if_neg hu] using hist_total (r.T u 0)

theorem A_mid (r : Rule 6) (hl : Legal r) (hw : Wins r) (v : C) :
    cnt (fun u => A r u v) 2 + cnt (fun u => A r u v) 3 ≤ 1 :=
  row_middle _ (r.U v 0 v) (fun u h => (middle_U r hl hw u v h).symm)

theorem B_mid (r : Rule 6) (hl : Legal r) (hw : Wins r) (u : C) :
    cnt (B r u) 2 + cnt (B r u) 3 ≤ 1 :=
  row_middle _ (r.T u 0 u) (fun v h => (middle_T r hl hw u v h).symm)

theorem A_ones (r : Rule 6) (hl : Legal r) (hw : Wins r) (v : C) :
    3*cnt (fun u => A r u v) 3 ≤ cnt (fun u => A r u v) 1 := by
  by_cases hv : v=0
  · subst v; simp [A,cnt,colors_eq]
  · exact row_ones _ (fun u => A_bound r hl hw u v) (A_col r v hv) (A_mid r hl hw v)

theorem B_ones (r : Rule 6) (hl : Legal r) (hw : Wins r) (u : C) :
    3*cnt (B r u) 3 ≤ cnt (B r u) 1 := by
  by_cases hu : u=0
  · subst u; simp [B,cnt,colors_eq]
  · exact row_ones _ (fun v => B_bound r hl hw u v) (B_row r u hu) (B_mid r hl hw u)

def Atot (r : Rule 6) (k : Nat) := s6 (fun v => cnt (fun u => A r u v) k)
def Btot (r : Rule 6) (k : Nat) := s6 (fun u => cnt (B r u) k)

theorem cross_total (r : Rule 6) (i j : Nat) (h : ∀ u v, A r u v=i ↔ B r u v=j) : Atot r i = Btot r j := by
  calc
    Atot r i = s6 (fun v => s6 (fun u => ind (A r u v=i))) := s6_congr _ _ (fun v => cnt_s6 _ _)
    _ = s6 (fun u => s6 (fun v => ind (A r u v=i))) := s6_swap _
    _ = s6 (fun u => s6 (fun v => ind (B r u v=j))) := s6_congr _ _ (fun u => s6_congr _ _ (fun v => by
      by_cases ha : A r u v=i
      · have hb := (h u v).1 ha; simp [ind,ha,hb]
      · have hb : B r u v≠j := fun e => ha ((h u v).2 e); simp [ind,ha,hb]))
    _ = Btot r j := s6_congr _ _ (fun u => (cnt_s6 _ _).symm)

theorem totals_zero (r : Rule 6) (hl : Legal r) (hw : Wins r) :
    Atot r 1=0 ∧ Atot r 3=0 ∧ Btot r 1=0 ∧ Btot r 3=0 := by
  have ha := s6_mono _ _ (A_ones r hl hw)
  have hb := s6_mono _ _ (B_ones r hl hw)
  rw [s6_mul] at ha hb
  change 3*Atot r 3 ≤ Atot r 1 at ha
  change 3*Btot r 3 ≤ Btot r 1 at hb
  have h13 := cross_total r 1 3 (fun u v => by have h := slice_sum r hl hw u v; omega)
  have h31 := cross_total r 3 1 (fun u v => by have h := slice_sum r hl hw u v; omega)
  omega

theorem A_24 (r : Rule 6) (hl : Legal r) (hw : Wins r) (v : C) (hv : v≠0) :
    cnt (fun u => A r u v) 2 = 1 ∧ cnt (fun u => A r u v) 4 = 1 := by
  have hz := totals_zero r hl hw
  exact row_two_four _ (fun u => A_bound r hl hw u v) (A_col r v hv) (A_mid r hl hw v)
    (s6_zero_each _ hz.1 v) (s6_zero_each _ hz.2.1 v)

theorem B_24 (r : Rule 6) (hl : Legal r) (hw : Wins r) (u : C) (hu : u≠0) :
    cnt (B r u) 2 = 1 ∧ cnt (B r u) 4 = 1 := by
  have hz := totals_zero r hl hw
  exact row_two_four _ (fun v => B_bound r hl hw u v) (B_row r u hu) (B_mid r hl hw u)
    (s6_zero_each _ hz.2.2.1 u) (s6_zero_each _ hz.2.2.2 u)

theorem A_values (r : Rule 6) (hl : Legal r) (hw : Wins r) (u v : C) :
    A r u v=0 ∨ A r u v=2 ∨ A r u v=4 := by
  have hz := totals_zero r hl hw
  have h1 := (cnt_zero _ _).1 (s6_zero_each _ hz.1 v) u
  have h3 := (cnt_zero _ _).1 (s6_zero_each _ hz.2.1 v) u
  have h4 := A_bound r hl hw u v
  omega

theorem B_values (r : Rule 6) (hl : Legal r) (hw : Wins r) (u v : C) :
    B r u v=0 ∨ B r u v=2 ∨ B r u v=4 := by
  have hz := totals_zero r hl hw
  have h1 := (cnt_zero _ _).1 (s6_zero_each _ hz.2.2.1 u) v
  have h3 := (cnt_zero _ _).1 (s6_zero_each _ hz.2.2.2 u) v
  have h4 := B_bound r hl hw u v
  omega


-- Local profile: the minor color appears at precisely the two special inputs.
def minor (f : C → C) (v : C) := f v
def major (f : C → C) (v : C) := f (minor f v)

structure Profile (f : C → C) (v : C) : Prop where
  mnonzero : minor f v ≠ 0
  tnonzero : major f v ≠ 0
  mdiff : minor f v ≠ v
  tdiff : major f v ≠ v
  mt : minor f v ≠ major f v
  mcount : cnt f (minor f v) = 2
  tcount : cnt f (major f v) = 4
  output : ∀ x, f x=minor f v ∨ f x=major f v
  mwhere : ∀ x, f x=minor f v ↔ x=v ∨ x=major f v

theorem profile_of_counts (f : C → C) (v : C)
    (hl : ∀ x, f x≠v ∧ f x≠0 ∧ f x≠x)
    (hval : ∀ x, cnt f x=0 ∨ cnt f x=2 ∨ cnt f x=4)
    (hm : cnt (cnt f) 2=1) (ht : cnt (cnt f) 4=1)
    (hmiddle : ∀ x, cnt f x=2 → f v=x) : Profile f v := by
  obtain ⟨m,hm'⟩ := (cnt_pos (cnt f) 2).1 (by omega)
  have he : minor f v=m := hmiddle m hm'
  have hmc : cnt f (minor f v)=2 := he ▸ hm'
  have hmt : minor f v≠major f v := (hl (minor f v)).2.2.symm
  have htc : cnt f (major f v)=4 := by
    have hp := cnt_nonzero f (minor f v)
    change 0 < cnt f (major f v) at hp
    rcases hval (major f v) with h0|h2|h4
    · omega
    · have h := cnt_one_unique (cnt f) 2 (minor f v) (major f v) hm hmc h2
      exact False.elim (hmt h)
    · exact h4
  have hout (x : C) : f x=minor f v ∨ f x=major f v := by
    have hp := cnt_nonzero f x
    rcases hval (f x) with h0|h2|h4
    · omega
    · exact Or.inl (cnt_one_unique (cnt f) 2 (f x) (minor f v) hm h2 hmc)
    · exact Or.inr (cnt_one_unique (cnt f) 4 (f x) (major f v) ht h4 htc)
  have hfm : f (major f v)=minor f v := by
    rcases hout (major f v) with h|h
    · exact h
    · exact False.elim ((hl (major f v)).2.2 h)
  refine ⟨(hl v).2.1,(hl (minor f v)).2.1,(hl v).1,(hl (minor f v)).1,hmt,hmc,htc,hout,?_⟩
  intro x
  constructor
  · intro hx
    by_cases h1 : x=v
    · exact Or.inl h1
    · by_cases h2 : x=major f v
      · exact Or.inr h2
      · have hh := cnt_three f (minor f v) x v (major f v) h1 h2 (Ne.symm (hl (minor f v)).1) hx rfl hfm
        omega
  · rintro (rfl|rfl)
    · rfl
    · exact hfm

def M (r : Rule 6) (v : C) := minor (r.U v 0) v
def T (r : Rule 6) (v : C) := major (r.U v 0) v
def N (r : Rule 6) (u : C) := minor (r.T u 0) u
def V (r : Rule 6) (u : C) := major (r.T u 0) u

theorem profile_U (r : Rule 6) (hl : Legal r) (hw : Wins r) (v : C) (hv : v≠0) :
    Profile (r.U v 0) v := by
  have h24 := A_24 r hl hw v hv
  simp only [A,if_neg hv] at h24
  refine profile_of_counts _ _ (fun x => hl.1 v 0 x hv) ?_ h24.1 h24.2 ?_
  · intro u; simpa only [A,if_neg hv] using A_values r hl hw u v
  · intro u h; exact middle_U r hl hw u v (Or.inl (by simpa only [A,if_neg hv] using h))

theorem profile_T (r : Rule 6) (hl : Legal r) (hw : Wins r) (u : C) (hu : u≠0) :
    Profile (r.T u 0) u := by
  have h24 := B_24 r hl hw u hu
  change cnt (fun v => B r u v) 2 = 1 ∧ cnt (fun v => B r u v) 4 = 1 at h24
  simp only [B,if_neg hu] at h24
  refine profile_of_counts _ _ (fun x => hl.2.1 u 0 x hu) ?_ h24.1 h24.2 ?_
  · intro v; simpa only [B,if_neg hu] using B_values r hl hw u v
  · intro v h; exact middle_T r hl hw u v (Or.inl (by simpa only [B,if_neg hu] using h))

theorem M_nonzero (r : Rule 6) (hl : Legal r) (hw : Wins r) (v : C) (hv : v≠0) : M r v≠0 :=
  (profile_U r hl hw v hv).mnonzero
theorem T_nonzero (r : Rule 6) (hl : Legal r) (hw : Wins r) (v : C) (hv : v≠0) : T r v≠0 :=
  (profile_U r hl hw v hv).tnonzero
theorem N_nonzero (r : Rule 6) (hl : Legal r) (hw : Wins r) (u : C) (hu : u≠0) : N r u≠0 :=
  (profile_T r hl hw u hu).mnonzero
theorem V_nonzero (r : Rule 6) (hl : Legal r) (hw : Wins r) (u : C) (hu : u≠0) : V r u≠0 :=
  (profile_T r hl hw u hu).tnonzero

theorem A_minor (r : Rule 6) (hl : Legal r) (hw : Wins r) (v : C) (hv : v≠0) : A r (M r v) v=2 := by
  simpa only [A,if_neg hv,M] using (profile_U r hl hw v hv).mcount

theorem A_major (r : Rule 6) (hl : Legal r) (hw : Wins r) (v : C) (hv : v≠0) : A r (T r v) v=4 := by
  simpa only [A,if_neg hv,T] using (profile_U r hl hw v hv).tcount

theorem B_minor (r : Rule 6) (hl : Legal r) (hw : Wins r) (u : C) (hu : u≠0) : B r u (N r u)=2 := by
  simpa only [B,if_neg hu,N] using (profile_T r hl hw u hu).mcount

theorem B_major (r : Rule 6) (hl : Legal r) (hw : Wins r) (u : C) (hu : u≠0) : B r u (V r u)=4 := by
  simpa only [B,if_neg hu,V] using (profile_T r hl hw u hu).tcount

theorem NM (r : Rule 6) (hl : Legal r) (hw : Wins r) (v : C) (hv : v≠0) : N r (M r v)=v := by
  have ha := A_minor r hl hw v hv
  have hs := slice_sum r hl hw (M r v) v
  have hb : B r (M r v) v=2 := by omega
  exact middle_T r hl hw (M r v) v (Or.inl hb)

theorem MN (r : Rule 6) (hl : Legal r) (hw : Wins r) (u : C) (hu : u≠0) : M r (N r u)=u := by
  have hb := B_minor r hl hw u hu
  have hs := slice_sum r hl hw u (N r u)
  have ha : A r u (N r u)=2 := by omega
  exact middle_U r hl hw u (N r u) (Or.inl ha)

theorem M_inj (r : Rule 6) (hl : Legal r) (hw : Wins r) (v w : C) (hv : v≠0) (hw' : w≠0)
    (h : M r v=M r w) : v=w := by
  calc
    v = N r (M r v) := (NM r hl hw v hv).symm
    _ = N r (M r w) := congrArg (N r) h
    _ = w := NM r hl hw w hw'

def K (r : Rule 6) (v x : C) : Prop := x≠M r v ∧ x≠v ∧ x≠T r v

theorem miss_minor_U (r : Rule 6) (hl : Legal r) (hw : Wins r) (v x : C) (hv : v≠0) :
    x ∈ missU r (M r v) v 0 ↔ K r v x := by
  have p := profile_U r hl hw v hv
  rw [missU_mem]
  change x≠M r v ∧ r.U v 0 x≠M r v ↔ _
  have h : r.U v 0 x=M r v ↔ x=v ∨ x=T r v := p.mwhere x
  simp only [K,ne_eq,h,not_or]

theorem miss_minor_T' (r : Rule 6) (hl : Legal r) (hw : Wins r) (v x : C) (hv : v≠0) :
    x ∈ missT r (M r v) v 0 ↔ x≠v ∧ x≠M r v ∧ x≠V r (M r v) := by
  have hu := M_nonzero r hl hw v hv
  have p := profile_T r hl hw (M r v) hu
  have hn := NM r hl hw v hv
  have h : r.T (M r v) 0 x=N r (M r v) ↔ x=M r v ∨ x=V r (M r v) := p.mwhere x
  rw [hn] at h
  simp only [missT_mem,ne_eq,h,not_or]

theorem VM (r : Rule 6) (hl : Legal r) (hw : Wins r) (v : C) (hv : v≠0) : V r (M r v)=T r v := by
  let u := M r v
  let z := V r u
  have hu := M_nonzero r hl hw v hv
  have hN := NM r hl hw v hv
  have p := profile_T r hl hw u hu
  have hzu : z≠u := p.tdiff
  have hzv : z≠v := by
    have ht : N r u≠z := p.mt
    exact fun e => ht (hN.trans e.symm)
  by_cases he : z=T r v
  · exact he
  · have hx : z ∈ missU r u v 0 := (miss_minor_U r hl hw v z hv).2 ⟨hzu,hzv,he⟩
    have hy := middle_subset r hl hw u v (Or.inl (A_minor r hl hw v hv)) hx
    exact False.elim (((miss_minor_T' r hl hw v z hv).1 hy).2.2 rfl)

theorem miss_minor_T (r : Rule 6) (hl : Legal r) (hw : Wins r) (v x : C) (hv : v≠0) :
    x ∈ missT r (M r v) v 0 ↔ K r v x := by
  rw [miss_minor_T' r hl hw v x hv,VM r hl hw v hv]
  simp [K,and_comm,and_left_comm]


-- If two functions cover the six off-diagonal cells of a 3x3 rectangle,
-- both restrictions must be directed 3-cycles.
theorem rigid_triangle (F G : C → C) (x y z : C) (hxy : x≠y) (hxz : x≠z) (hyz : y≠z)
    (h : ∀ a b, (a=x ∨ a=y ∨ a=z) → (b=x ∨ b=y ∨ b=z) → a≠b → F b=a ∨ G a=b) :
    (F x=y ∧ F y=z ∧ F z=x ∧ G x=y ∧ G y=z ∧ G z=x) ∨
    (F x=z ∧ F z=y ∧ F y=x ∧ G x=z ∧ G z=y ∧ G y=x) := by
  have h1 := h x y (Or.inl rfl) (Or.inr (Or.inl rfl)) hxy
  have h2 := h x z (Or.inl rfl) (Or.inr (Or.inr rfl)) hxz
  have h3 := h y x (Or.inr (Or.inl rfl)) (Or.inl rfl) hxy.symm
  have h4 := h y z (Or.inr (Or.inl rfl)) (Or.inr (Or.inr rfl)) hyz
  have h5 := h z x (Or.inr (Or.inr rfl)) (Or.inl rfl) hxz.symm
  have h6 := h z y (Or.inr (Or.inr rfl)) (Or.inr (Or.inl rfl)) hyz.symm
  clear h
  grind

def others (u v t : C) := colors.filter (fun d => d != u && d != v && d != t)

theorem other_witness : ∀ u v t : C, u≠v → u≠t → v≠t →
    let x := (others u v t)[0]!
    let y := (others u v t)[1]!
    let z := (others u v t)[2]!
    x≠y ∧ x≠z ∧ y≠z ∧ ∀ d : C,
      (d≠u ∧ d≠v ∧ d≠t) ↔ d=x ∨ d=y ∨ d=z := by decide

theorem three_other (u v t : C) (h1 : u≠v) (h2 : u≠t) (h3 : v≠t) :
    ∃ x y z : C, x≠y ∧ x≠z ∧ y≠z ∧ ∀ d : C,
      (d≠u ∧ d≠v ∧ d≠t) ↔ d=x ∨ d=y ∨ d=z :=
  ⟨_,_,_,other_witness u v t h1 h2 h3⟩

structure Rigid (F : C → C) (P : C → Prop) : Prop where
  maps : ∀ x, P x → P (F x)
  inj : ∀ x y, P x → P y → F x=F y → x=y

theorem minor_rigid (r : Rule 6) (hl : Legal r) (hw : Wins r) (v : C) (hv : v≠0) :
    Rigid (r.F (M r v)) (K r v) ∧ Rigid (r.G v) (K r v) := by
  have p := profile_U r hl hw v hv
  obtain ⟨x,y,z,hxy,hxz,hyz,hK⟩ := three_other (M r v) v (T r v) p.mdiff p.mt p.tdiff.symm
  change ∀ d, K r v d ↔ d=x ∨ d=y ∨ d=z at hK
  have hcover := slice_cover r hl hw (M r v) v p.mdiff p.mnonzero hv (by have h := A_minor r hl hw v hv; omega)
  have htri := rigid_triangle (r.F (M r v)) (r.G v) x y z hxy hxz hyz (fun a b ha hb hab =>
    hcover a ((miss_minor_U r hl hw v a hv).2 ((hK a).2 ha)) b ((miss_minor_T r hl hw v b hv).2 ((hK b).2 hb)) hab)
  have mk (F : C → C) (hF : (F x=y ∧ F y=z ∧ F z=x) ∨ (F x=z ∧ F z=y ∧ F y=x)) : Rigid F (K r v) := by
    constructor
    · intro a ha
      rw [hK] at ha ⊢
      rcases hF with h|h <;> rcases ha with rfl|rfl|rfl <;> simp [h.1,h.2.1,h.2.2]
    · intro a b ha hb he
      rw [hK] at ha hb
      rcases hF with h|h <;> rcases ha with rfl|rfl|rfl <;> rcases hb with rfl|rfl|rfl <;> simp_all
  rcases htri with h|h
  · exact ⟨mk _ (Or.inl ⟨h.1,h.2.1,h.2.2.1⟩),mk _ (Or.inl ⟨h.2.2.2.1,h.2.2.2.2.1,h.2.2.2.2.2⟩)⟩
  · exact ⟨mk _ (Or.inr ⟨h.1,h.2.1,h.2.2.1⟩),mk _ (Or.inr ⟨h.2.2.2.1,h.2.2.2.2.1,h.2.2.2.2.2⟩)⟩

theorem major_U_force (r : Rule 6) (hl : Legal r) (hw : Wins r) (v x : C) (hv : v≠0)
    (hx : x≠v) (he : x≠r.G v v) : r.F (T r v) x=v := by
  have p := profile_U r hl hw v hv
  have ha := A_major r hl hw v hv
  have hs := slice_sum r hl hw (T r v) v
  have hb : B r (T r v) v=0 := by omega
  have htn : T r v≠0 := p.tnonzero
  have hz : cnt (r.T (T r v) 0) v=0 := by simpa only [B,if_neg htn] using hb
  have hmissU : v ∈ missU r (T r v) v 0 := (missU_mem r (T r v) v v).2 ⟨p.tdiff.symm,p.mt⟩
  have hmissT : x ∈ missT r (T r v) v 0 := (missT_mem r (T r v) v x).2 ⟨hx,(cnt_zero _ _).1 hz x⟩
  have h := slice_cover r hl hw (T r v) v p.tdiff p.tnonzero hv (by omega) v hmissU x hmissT hx.symm
  rcases h with h|h
  · exact h
  · exact False.elim (he h.symm)

theorem major_T_force (r : Rule 6) (hl : Legal r) (hw : Wins r) (u x : C) (hu : u≠0)
    (hx : x≠u) (he : x≠r.F u u) : r.G (V r u) x=u :=
  major_U_force (reflect r) (reflect_legal r hl) (reflect_wins r hw) u x hu hx he

theorem avoid_four : ∀ a b c d : C, ∃ x : C, x≠a ∧ x≠b ∧ x≠c ∧ x≠d := by decide

theorem T_inj (r : Rule 6) (hl : Legal r) (hw : Wins r) (v w : C) (hv : v≠0) (hw' : w≠0)
    (h : T r v=T r w) : v=w := by
  obtain ⟨x,hxv,hxw,hxg,hxg'⟩ := avoid_four v w (r.G v v) (r.G w w)
  have h1 := major_U_force r hl hw v x hv hxv hxg
  have h2 := major_U_force r hl hw w x hw' hxw hxg'
  exact h1.symm.trans ((congrArg (fun u => r.F u x) h).trans h2)

def nz : List C := [1,2,3,4,5]

theorem nz_mem : ∀ x : C, x ∈ nz ↔ x≠0 := by decide
theorem nz_nodup : nz.Nodup := by decide

theorem nz_surj (f : C → C) (hn : ∀ x, x≠0 → f x≠0)
    (hi : ∀ x y, x≠0 → y≠0 → f x=f y → x=y) (y : C) (hy : y≠0) : ∃ x, x≠0 ∧ f x=y := by
  have hnd : (nz.map f).Nodup := by
    apply List.pairwise_map.2
    apply List.Pairwise.imp_of_mem _ nz_nodup
    intro a b ha hb hne he
    exact hne (hi a b ((nz_mem a).1 ha) ((nz_mem b).1 hb) he)
  have hsub : nz.map f ⊆ nz := by
    intro x hx
    obtain ⟨w,hw,rfl⟩ := List.mem_map.1 hx
    exact (nz_mem _).2 (hn w ((nz_mem _).1 hw))
  have hlen : (nz.map f).length = nz.length := by simp
  have hmem : y ∈ nz.map f := by
    by_cases h : y ∈ nz.map f
    · exact h
    · have hnd' : (y::nz.map f).Nodup := List.nodup_cons.2 ⟨h,hnd⟩
      have hsub' : y::nz.map f ⊆ nz := by
        intro w hw
        rcases List.mem_cons.1 hw with rfl|hw
        · exact (nz_mem _).2 hy
        · exact hsub hw
      have hh := hnd'.length_le_of_subset hsub'
      simp only [List.length_cons,hlen] at hh
      omega
  obtain ⟨x,hx,he⟩ := List.mem_map.1 hmem
  exact ⟨x,(nz_mem _).1 hx,he⟩

theorem T_surj (r : Rule 6) (hl : Legal r) (hw : Wins r) (y : C) (hy : y≠0) : ∃ x, x≠0 ∧ T r x=y :=
  nz_surj _ (T_nonzero r hl hw) (T_inj r hl hw) y hy

-- A function which is injective on a three-element set cannot take a
-- constant value off two exceptions unless both exceptions are in the set.
theorem heavy_on_three (F : C → C) (P : C → Prop) (x y z s e : C)
    (hxy : x≠y) (hxz : x≠z) (hyz : y≠z) (hP : ∀ d, P d ↔ d=x ∨ d=y ∨ d=z)
    (hr : Rigid F P) (hforce : ∀ d, d≠s → d≠e → F d=s) :
    P s ∧ P e ∧ ∀ d, ¬ P d → F d=s := by
  have px := (hP x).2 (Or.inl rfl)
  have py := (hP y).2 (Or.inr (Or.inl rfl))
  have pz := (hP z).2 (Or.inr (Or.inr rfl))
  have hs : P s := by
    by_cases hs : P s
    · exact hs
    · have hxs : x≠s := fun h => hs (h ▸ px)
      have hys : y≠s := fun h => hs (h ▸ py)
      by_cases hxe : x=e
      · have hye : y≠e := fun h => hxy (hxe.trans h.symm)
        exact False.elim (hs ((hforce y hys hye) ▸ hr.maps y py))
      · exact False.elim (hs ((hforce x hxs hxe) ▸ hr.maps x px))
  have he : P e := by
    by_cases he : P e
    · exact he
    · have hxe : x≠e := fun h => he (h ▸ px)
      have hye : y≠e := fun h => he (h ▸ py)
      have hze : z≠e := fun h => he (h ▸ pz)
      have hsn := (hP s).1 hs
      rcases hsn with rfl|rfl|rfl
      · have hf := (hforce y hxy.symm hye).trans (hforce z hxz.symm hze).symm
        exact False.elim (hyz (hr.inj y z py pz hf))
      · have hf := (hforce x hxy hxe).trans (hforce z hyz.symm hze).symm
        exact False.elim (hxz (hr.inj x z px pz hf))
      · have hf := (hforce x hxz hxe).trans (hforce y hyz hye).symm
        exact False.elim (hxy (hr.inj x y px py hf))
  exact ⟨hs,he,fun d hd => hforce d (fun h => hd (h.symm ▸ hs)) (fun h => hd (h.symm ▸ he))⟩

theorem heavy_on_K (r : Rule 6) (hl : Legal r) (hw : Wins r) (v : C) (hv : v≠0)
    (F : C → C) (hr : Rigid F (K r v)) (s e : C) (hforce : ∀ d, d≠s → d≠e → F d=s) :
    K r v s ∧ K r v e ∧ ∀ d, ¬ K r v d → F d=s := by
  have p := profile_U r hl hw v hv
  obtain ⟨x,y,z,hxy,hxz,hyz,hK⟩ := three_other (M r v) v (T r v) p.mdiff p.mt p.tdiff.symm
  exact heavy_on_three F (K r v) x y z s e hxy hxz hyz hK hr hforce


-- The minor map avoids the first four points of each major orbit.
theorem M_avoids (r : Rule 6) (hl : Legal r) (hw : Wins r) (v : C) (hv : v≠0) :
    M r v≠v ∧ M r v≠T r v ∧ M r v≠T r (T r v) ∧ M r v≠T r (T r (T r v)) := by
  have p := profile_U r hl hw v hv
  obtain ⟨w,hw0,hwM⟩ := T_surj r hl hw (M r v) p.mnonzero
  have rigid := (minor_rigid r hl hw v hv).1
  have force (d : C) (hd : d≠w) (he : d≠r.G w w) : r.F (M r v) d=w := by
    rw [← hwM]
    exact major_U_force r hl hw w d hw0 hd he
  have heavy := heavy_on_K r hl hw v hv _ rigid w (r.G w w) force
  have hdiag : r.F (M r v) (M r v)=w := heavy.2.2 _ (fun h => h.1 rfl)
  have wK : K r v w := heavy.1
  have ht2 : M r v≠T r (T r v) := by
    intro h
    have he := T_inj r hl hw w (T r v) hw0 p.tnonzero (hwM.trans h)
    exact wK.2.2 he
  have rigid2 := (minor_rigid r hl hw (T r v) p.tnonzero).2
  have force2 (d : C) (hd : d≠M r v) (he : d≠r.F (M r v) (M r v)) : r.G (T r v) d=M r v := by
    rw [← VM r hl hw v hv]
    exact major_T_force r hl hw (M r v) d p.mnonzero hd he
  have heavy2 := heavy_on_K r hl hw (T r v) p.tnonzero _ rigid2 (M r v) (r.F (M r v) (M r v)) force2
  have wK2 : K r (T r v) w := hdiag ▸ heavy2.2.1
  have ht3 : M r v≠T r (T r (T r v)) := by
    intro h
    have he := T_inj r hl hw w (T r (T r v)) hw0 (T_nonzero r hl hw _ p.tnonzero) (hwM.trans h)
    exact wK2.2.2 he
  exact ⟨p.mdiff,p.mt,ht2,ht3⟩

-- A second pair of diagonal constraints gives the final obstruction.
theorem G_diag (r : Rule 6) (hl : Legal r) (hw : Wins r) (x v : C) (hx : x≠0) (hv : v≠0)
    (h : T r x=v) : r.G v v=M r x := by
  have rigid := (minor_rigid r hl hw v hv).2
  have force (d : C) (hd : d≠M r x) (he : d≠r.F (M r x) (M r x)) : r.G v d=M r x := by
    rw [← h, ← VM r hl hw x hx]
    exact major_T_force r hl hw (M r x) d (M_nonzero r hl hw x hx) hd he
  have hh := heavy_on_K r hl hw v hv _ rigid (M r x) (r.F (M r x) (M r x)) force
  exact hh.2.2 v (fun h => h.2.1 rfl)

theorem G_exception (r : Rule 6) (hl : Legal r) (hw : Wins r) (v k : C) (hv : v≠0) (hk : k≠0)
    (h : M r k=T r v) : K r k (r.G v v) := by
  have rigid := (minor_rigid r hl hw k hk).1
  have force (d : C) (hd : d≠v) (he : d≠r.G v v) : r.F (M r k) d=v := by
    rw [h]
    exact major_U_force r hl hw v d hv hd he
  exact (heavy_on_K r hl hw k hk _ rigid v (r.G v v) force).2.1

-- Capacity of the five nonzero colors.
theorem nz_capacity (l : List C) (hn : l.Nodup) (hz : ∀ x ∈ l, x≠0) : l.length ≤ 5 := by
  have h := hn.length_le_of_subset (show l ⊆ nz from fun x hx => (nz_mem x).2 (hz x hx))
  exact h

theorem T_no3 (r : Rule 6) (hl : Legal r) (hw : Wins r) (v : C) (hv : v≠0) :
    T r (T r (T r v))≠v := by
  intro h3
  let x := v
  let y := T r x
  let z := T r y
  have hx : x≠0 := hv
  have hy : y≠0 := T_nonzero r hl hw x hx
  have hz : z≠0 := T_nonzero r hl hw y hy
  have hxy : x≠y := (profile_U r hl hw x hx).tdiff.symm
  have hyz : y≠z := (profile_U r hl hw y hy).tdiff.symm
  have hzx : T r z=x := h3
  have hxz : x≠z := by
    intro h
    have h' : y=x := (congrArg (T r) h).trans hzx
    exact hxy h'.symm
  have ax := M_avoids r hl hw x hx
  have ay := M_avoids r hl hw y hy
  have az := M_avoids r hl hw z hz
  change M r x≠x ∧ M r x≠y ∧ M r x≠z ∧ M r x≠T r z at ax
  change M r y≠y ∧ M r y≠z ∧ M r y≠T r z ∧ M r y≠T r (T r z) at ay
  change M r z≠z ∧ M r z≠T r z ∧ M r z≠T r (T r z) ∧ M r z≠T r (T r (T r z)) at az
  rw [hzx] at ay az
  change M r z≠z ∧ M r z≠x ∧ M r z≠y ∧ M r z≠z at az
  have mxmy : M r x≠M r y := fun h => hxy (M_inj r hl hw x y hx hy h)
  have mxmz : M r x≠M r z := fun h => hxz (M_inj r hl hw x z hx hz h)
  have mymz : M r y≠M r z := fun h => hyz (M_inj r hl hw y z hy hz h)
  have hnd : ([x,y,z,M r x,M r y,M r z] : List C).Nodup := by
    simp only [List.nodup_cons,List.mem_cons,List.mem_nil_iff,or_false,not_or,List.nodup_nil,and_true]
    grind
  have hlen := nz_capacity [x,y,z,M r x,M r y,M r z] hnd (by
    intro d hd
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hd
    rcases hd with rfl|rfl|rfl|rfl|rfl|rfl
    · exact hx
    · exact hy
    · exact hz
    · exact M_nonzero r hl hw x hx
    · exact M_nonzero r hl hw y hy
    · exact M_nonzero r hl hw z hz)
  simp at hlen


def orbit5 (f : C → C) (x : C) : List C := [x,f x,f (f x),f (f (f x)),f (f (f (f x)))]
def power5 (f : C → C) (x : C) : C := f (f (f (f (f x))))

def OrbitGood (f : C → C) : Prop :=
  ∀ x : C, x≠0 → (orbit5 f x).Nodup ∧ power5 f x=x

def PermConditions (f : C → C) : Prop :=
  (∀ x : C, x≠0 → f x≠0 ∧ f x≠x ∧ f (f (f x))≠x) ∧
  (∀ x y : C, x≠0 → y≠0 → f x=f y → x=y)

theorem avoid_five : ∀ a b c d e : C, ∃ x : C, x≠a ∧ x≠b ∧ x≠c ∧ x≠d ∧ x≠e := by decide

-- A finite nonzero invariant set of four colors leaves a fixed point.
theorem no_closed_four (f : C → C) (h : PermConditions f) (a b c d : C)
    (hn : ([a,b,c,d] : List C).Nodup) (hz : a≠0 ∧ b≠0 ∧ c≠0 ∧ d≠0)
    (hs : ∀ x ∈ ([a,b,c,d] : List C), ∃ y ∈ ([a,b,c,d] : List C), f y=x) : False := by
  obtain ⟨e,he0,hea,heb,hec,hed⟩ := avoid_five 0 a b c d
  have hfe : f e ∉ ([a,b,c,d] : List C) := by
    intro hf
    obtain ⟨y,hy,hyf⟩ := hs (f e) hf
    have hy0 : y≠0 := by
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at hy
      rcases hy with rfl|rfl|rfl|rfl
      · exact hz.1
      · exact hz.2.1
      · exact hz.2.2.1
      · exact hz.2.2.2
    have hey := h.2 e y he0 hy0 hyf.symm
    subst y
    simp [hea,heb,hec,hed] at hy
  have hh : ([f e,e,a,b,c,d] : List C).Nodup := by
    rw [List.nodup_cons,List.nodup_cons]
    refine ⟨?_,?_,hn⟩
    · intro heq
      rcases List.mem_cons.1 heq with heq|heq
      · exact (h.1 e he0).2.1 heq
      · exact hfe heq
    · simp [hea,heb,hec,hed]
  have cap := nz_capacity [f e,e,a,b,c,d] hh (by
    intro x hx
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx
    rcases hx with rfl|rfl|rfl|rfl|rfl|rfl
    · exact (h.1 e he0).1
    · exact he0
    · exact hz.1
    · exact hz.2.1
    · exact hz.2.2.1
    · exact hz.2.2.2)
  simp at cap

theorem no_two_cycle (f : C → C) (h : PermConditions f) (a : C) (ha : a≠0) : f (f a)≠a := by
  intro h2
  let b := f a
  have hb : b≠0 := (h.1 a ha).1
  have hba : b≠a := (h.1 a ha).2.1
  have hfb : f b=a := h2
  obtain ⟨c,hc,hca,hcb,_⟩ := avoid_four 0 a b 0
  let d := f c
  let e := f d
  let g := f e
  have hd : d≠0 := (h.1 c hc).1
  have he : e≠0 := (h.1 d hd).1
  have hg : g≠0 := (h.1 e he).1
  have out (x : C) (hx : x≠0) (hxa : x≠a) (hxb : x≠b) : f x≠a ∧ f x≠b := by
    constructor
    · intro heq; exact hxb (h.2 x b hx hb (heq.trans hfb.symm))
    · intro heq; exact hxa (h.2 x a hx ha heq)
  have hdo := out c hc hca hcb
  change d≠a ∧ d≠b at hdo
  have heo := out d hd hdo.1 hdo.2
  change e≠a ∧ e≠b at heo
  have hgo := out e he heo.1 heo.2
  change g≠a ∧ g≠b at hgo
  have hdc : d≠c := (h.1 c hc).2.1
  have hed : e≠d := (h.1 d hd).2.1
  have hge : g≠e := (h.1 e he).2.1
  have hgc : g≠c := (h.1 c hc).2.2
  by_cases hec : e=c
  · have hn : ([a,b,c,d] : List C).Nodup := by
      simp only [List.nodup_cons,List.mem_cons,List.mem_nil_iff,or_false,not_or,List.nodup_nil,and_true]
      grind
    apply no_closed_four f h a b c d hn ⟨ha,hb,hc,hd⟩
    intro x hx
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx
    rcases hx with rfl|rfl|rfl|rfl
    · exact ⟨b,by simp,hfb⟩
    · exact ⟨a,by simp,rfl⟩
    · exact ⟨d,by simp,hec⟩
    · exact ⟨c,by simp,rfl⟩
  · have hgd : g≠d := by
      intro hh
      exact hec (h.2 e c he hc hh)
    have hn : ([a,b,c,d,e,g] : List C).Nodup := by
      simp only [List.nodup_cons,List.mem_cons,List.mem_nil_iff,or_false,not_or,List.nodup_nil,and_true]
      grind
    have cap := nz_capacity [a,b,c,d,e,g] hn (by
      intro x hx
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx
      rcases hx with rfl|rfl|rfl|rfl|rfl|rfl
      · exact ha
      · exact hb
      · exact hc
      · exact hd
      · exact he
      · exact hg)
    simp at cap

theorem orbit_good (f : C → C) (h : PermConditions f) : OrbitGood f := by
  intro a ha
  let b := f a
  let c := f b
  let d := f c
  let e := f d
  let g := f e
  have hb : b≠0 := (h.1 a ha).1
  have hc : c≠0 := (h.1 b hb).1
  have hd : d≠0 := (h.1 c hc).1
  have he : e≠0 := (h.1 d hd).1
  have hg : g≠0 := (h.1 e he).1
  have hba : b≠a := (h.1 a ha).2.1
  have hcb : c≠b := (h.1 b hb).2.1
  have hdc : d≠c := (h.1 c hc).2.1
  have hed : e≠d := (h.1 d hd).2.1
  have hca : c≠a := no_two_cycle f h a ha
  have hdb : d≠b := no_two_cycle f h b hb
  have hec : e≠c := no_two_cycle f h c hc
  have hda : d≠a := (h.1 a ha).2.2
  have heb : e≠b := (h.1 b hb).2.2
  have hea : e≠a := by
    intro hh
    have hn : ([a,b,c,d] : List C).Nodup := by
      simp only [List.nodup_cons,List.mem_cons,List.mem_nil_iff,or_false,not_or,List.nodup_nil,and_true]
      grind
    apply no_closed_four f h a b c d hn ⟨ha,hb,hc,hd⟩
    intro x hx
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx
    rcases hx with rfl|rfl|rfl|rfl
    · exact ⟨d,by simp,hh⟩
    · exact ⟨a,by simp,rfl⟩
    · exact ⟨b,by simp,rfl⟩
    · exact ⟨c,by simp,rfl⟩
  have hn : ([a,b,c,d,e] : List C).Nodup := by
    simp only [List.nodup_cons,List.mem_cons,List.mem_nil_iff,or_false,not_or,List.nodup_nil,and_true]
    grind
  refine ⟨hn,?_⟩
  change g=a
  by_cases hga : g=a
  · exact hga
  · have hgb : g≠b := fun hh => hea (h.2 e a he ha hh)
    have hgc : g≠c := fun hh => heb (h.2 e b he hb hh)
    have hgd : g≠d := fun hh => hec (h.2 e c he hc hh)
    have hge : g≠e := (h.1 e he).2.1
    have hn' : ([g,a,b,c,d,e] : List C).Nodup := by
      exact List.nodup_cons.2 ⟨by simp [hga,hgb,hgc,hgd,hge],hn⟩
    have cap := nz_capacity [g,a,b,c,d,e] hn' (by
      intro x hx
      simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx
      rcases hx with rfl|rfl|rfl|rfl|rfl|rfl
      · exact hg
      · exact ha
      · exact hb
      · exact hc
      · exact hd
      · exact he)
    simp at cap


theorem T_orbit (r : Rule 6) (hl : Legal r) (hw : Wins r) : OrbitGood (T r) :=
  orbit_good _ ⟨fun x hx => ⟨T_nonzero r hl hw x hx,(profile_U r hl hw x hx).tdiff,T_no3 r hl hw x hx⟩,
    T_inj r hl hw⟩

theorem M_fourth (r : Rule 6) (hl : Legal r) (hw : Wins r) (v : C) (hv : v≠0) :
    M r v=T r (T r (T r (T r v))) := by
  have hn := (T_orbit r hl hw v hv).1
  have av := M_avoids r hl hw v hv
  by_cases he : M r v=T r (T r (T r (T r v)))
  · exact he
  · have hn' : (M r v :: orbit5 (T r) v).Nodup := by
      refine List.nodup_cons.2 ⟨?_,hn⟩
      simp only [orbit5,List.mem_cons,List.mem_nil_iff,or_false,not_or]
      exact ⟨av.1,av.2.1,av.2.2.1,av.2.2.2,he⟩
    have cap := nz_capacity _ hn' (by
      intro x hx
      simp only [orbit5,List.mem_cons,List.mem_nil_iff,or_false] at hx
      rcases hx with rfl|rfl|rfl|rfl|rfl|rfl
      · exact M_nonzero r hl hw v hv
      · exact hv
      · exact T_nonzero r hl hw _ hv
      · exact T_nonzero r hl hw _ (T_nonzero r hl hw _ hv)
      · exact T_nonzero r hl hw _ (T_nonzero r hl hw _ (T_nonzero r hl hw _ hv))
      · exact T_nonzero r hl hw _ (T_nonzero r hl hw _ (T_nonzero r hl hw _ (T_nonzero r hl hw _ hv))))
    simp [orbit5] at cap

theorem noLegalSix (r : Rule 6) (hl : Legal r) : ¬ Wins r := by
  intro hw
  let v : C := 1
  let b := T r v
  let k := T r b
  let d := T r k
  let x := T r d
  have hv : v≠0 := by decide
  have hb : b≠0 := T_nonzero r hl hw v hv
  have hk : k≠0 := T_nonzero r hl hw b hb
  have hd : d≠0 := T_nonzero r hl hw k hk
  have hx : x≠0 := T_nonzero r hl hw d hd
  have hcycle : T r x=v := (T_orbit r hl hw v hv).2
  have hMx := M_fourth r hl hw x hx
  change M r x=T r (T r (T r (T r x))) at hMx
  rw [hcycle] at hMx
  change M r x=d at hMx
  have hMk := M_fourth r hl hw k hk
  change M r k=T r (T r x) at hMk
  rw [hcycle] at hMk
  change M r k=b at hMk
  have hdiag := G_diag r hl hw x v hx hv hcycle
  have hex := G_exception r hl hw v k hv hk hMk
  rw [hdiag,hMx] at hex
  exact hex.2.2 rfl

theorem noSixAnalytic (r : Rule 6) : ¬ Wins r := by
  intro hw
  exact noLegalSix (legalize r) (legalized r) (legalize_wins r hw)

-- Palette restriction, as in Agent 91's original formalization, with no CNF import.
def emb61 (q : Nat) (hq : 6 ≤ q) (c : C) : Color q := ⟨c.val, Nat.lt_of_lt_of_le c.isLt hq⟩
def ret61 {q : Nat} (c : Color q) : C := ⟨c.val % 6, Nat.mod_lt _ (by decide)⟩

theorem ret_emb61 (q : Nat) (hq : 6 ≤ q) (c : C) : ret61 (emb61 q hq c) = c := by
  apply Fin.ext
  exact Nat.mod_eq_of_lt c.isLt

theorem emb_ne61 (q : Nat) (hq : 6 ≤ q) (x y : C) (h : x ≠ y) : emb61 q hq x ≠ emb61 q hq y := by
  intro he
  exact h (Fin.ext (congrArg (fun c : Color q => c.val) he))

def restrict61 (q : Nat) (hq : 6 ≤ q) (r : Rule q) : Rule 6 where
  U v w a := ret61 (r.U (emb61 q hq v) (emb61 q hq w) (emb61 q hq a))
  T u w b := ret61 (r.T (emb61 q hq u) (emb61 q hq w) (emb61 q hq b))
  R u v := ret61 (r.R (emb61 q hq u) (emb61 q hq v))
  F u b := ret61 (r.F (emb61 q hq u) (emb61 q hq b))
  G v a := ret61 (r.G (emb61 q hq v) (emb61 q hq a))

theorem restrict_wins61 (q : Nat) (hq : 6 ≤ q) (r : Rule q) (hw : Wins r) : Wins (restrict61 q hq r) := by
  intro u v w a b hp
  rcases hp with ⟨huv,huw,hvw,hua,hab,hbv⟩
  let e := emb61 q hq
  have h := hw (e u) (e v) (e w) (e a) (e b)
    ⟨emb_ne61 q hq u v huv,emb_ne61 q hq u w huw,emb_ne61 q hq v w hvw,
      emb_ne61 q hq u a hua,emb_ne61 q hq a b hab,emb_ne61 q hq b v hbv⟩
  rcases h with h | h | h | h | h
  · left; simp [restrict61,e] at *; rw [h,ret_emb61]
  · right; left; simp [restrict61,e] at *; rw [h,ret_emb61]
  · right; right; left; simp [restrict61,e] at *; rw [h,ret_emb61]
  · right; right; right; left; simp [restrict61,e] at *; rw [h,ret_emb61]
  · right; right; right; right; simp [restrict61,e] at *; rw [h,ret_emb61]

/-- The proper hat guessing number of the standard five-vertex House is 5.
    No SAT certificate, native computation, or external axiom is required. -/
theorem exactFiveAnalytic : (∃ r : Rule 5, Wins r) ∧ ∀ q : Nat, 6 ≤ q → ∀ r : Rule q, ¬ Wins r := by
  refine ⟨⟨fiveRule,fiveWins⟩, ?_⟩
  intro q hq r hw
  exact noSixAnalytic (restrict61 q hq r) (restrict_wins61 q hq r hw)

#print axioms exactFiveAnalytic
#print axioms noSixAnalytic
#print axioms noLegalSix
#print axioms T_orbit
#print axioms M_fourth
#print axioms rigid_triangle
#print axioms global_saturation
end House91
