import Core
namespace SpiderEleven41
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- A9/A68 rearrangement: a list of r distinct positive integers sums to at least r(r+1)/2.
theorem perm_sum {xs ys : List Nat} (h : xs.Perm ys) : xs.sum = ys.sum := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [ih]
  | swap x y l => simp [Nat.add_left_comm]
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem lower_sorted (xs : List Nat) (low : Nat)
    (hs : xs.Pairwise (· < ·)) (hp : ∀ x ∈ xs, low ≤ x) :
    xs.length * (2*low + xs.length) ≤ 2*xs.sum + xs.length := by
  induction xs generalizing low with
  | nil => simp
  | cons x xs ih =>
    have hx := hp x (by simp)
    have ht := (List.pairwise_cons.mp hs).2
    have hb : ∀ y ∈ xs, low+1 ≤ y := by
      intro y hy
      have := (List.pairwise_cons.mp hs).1 y hy
      omega
    have hi := ih (low+1) ht hb
    simp only [List.length_cons, List.sum_cons, Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul] at hi ⊢
    omega

theorem lower_distinct (xs : List Nat) (hd : xs.Nodup) (hp : ∀ x ∈ xs, 0 < x) :
    xs.length * (xs.length+1) ≤ 2*xs.sum := by
  let ys := xs.mergeSort (fun a b => decide (a ≤ b))
  have hperm : ys.Perm xs := List.mergeSort_perm _ _
  have hn := hperm.nodup_iff.mpr hd
  have hle : ys.Pairwise (· ≤ ·) := by
    have h := List.pairwise_mergeSort (le := fun (a b : Nat) => decide (a ≤ b))
      (by intro a b c hab hbc; simp at *; omega)
      (by intro a b; simp; omega) xs
    simpa [ys] using h
  have hlt : ys.Pairwise (· < ·) := (hle.and hn).imp (by intro a b h; exact Nat.lt_of_le_of_ne h.1 h.2)
  have hpos : ∀ x ∈ ys, 1 ≤ x := fun x hx => hp x (hperm.mem_iff.mp hx)
  have h := lower_sorted ys 1 hlt hpos
  rw [hperm.length_eq, perm_sum hperm] at h
  simp only [Nat.mul_add, Nat.mul_one] at h ⊢
  omega

theorem reflected_sum (xs : List Nat) (N : Nat) (hb : ∀ x ∈ xs, x ≤ N) :
    (xs.map (fun x => N+1-x)).sum + xs.sum = xs.length*(N+1) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := hb x (by simp)
    have htail := ih (fun y hy => hb y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul] at htail ⊢
    omega

theorem upper_distinct (xs : List Nat) (N : Nat) (hd : xs.Nodup) (hb : ∀ x ∈ xs, x ≤ N) :
    xs.length*(xs.length+1) + 2*xs.sum ≤ 2*(xs.length*(N+1)) := by
  let ys := xs.map (fun x => N+1-x)
  have hn : ys.Nodup := by
    apply List.pairwise_map.mpr
    exact hd.imp_of_mem (by intro a b ha hb' hab; have ha' := hb a ha; have hb'' := hb b hb'; omega)
  have hpos : ∀ y ∈ ys, 0 < y := by
    intro y hy
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hy
    have := hb x hx
    omega
  have hlow := lower_distinct ys hn hpos
  have hsum := reflected_sum xs N hb
  change ys.sum + xs.sum = _ at hsum
  have hlen : ys.length = xs.length := List.length_map _
  rw [hlen] at hlow
  omega

def hubLabels (h : Nat) (rs : List (List Nat)) : List Nat := h :: rs.map (fun r => edge r 0)
def evenRow (r : List Nat) : List Nat :=
  [edge r 1,edge r 2,edge r 3,edge r 4,edge r 5,edge r 6,edge r 7,edge r 8,edge r 9,edge r 10,
   vertex r 1,vertex r 3,vertex r 5,vertex r 7,vertex r 9]
def evenLabels (rs : List (List Nat)) : List Nat := rs.flatMap evenRow
theorem row_shape (r : List Nat) (hr : r.length = 22) :
    ∃ a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 a15 a16 a17 a18 a19 a20 a21, r = [a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19,a20,a21] := by
  rcases r with _ | ⟨a0,r⟩
  · simp at hr
  rcases r with _ | ⟨a1,r⟩
  · simp at hr
  rcases r with _ | ⟨a2,r⟩
  · simp at hr
  rcases r with _ | ⟨a3,r⟩
  · simp at hr
  rcases r with _ | ⟨a4,r⟩
  · simp at hr
  rcases r with _ | ⟨a5,r⟩
  · simp at hr
  rcases r with _ | ⟨a6,r⟩
  · simp at hr
  rcases r with _ | ⟨a7,r⟩
  · simp at hr
  rcases r with _ | ⟨a8,r⟩
  · simp at hr
  rcases r with _ | ⟨a9,r⟩
  · simp at hr
  rcases r with _ | ⟨a10,r⟩
  · simp at hr
  rcases r with _ | ⟨a11,r⟩
  · simp at hr
  rcases r with _ | ⟨a12,r⟩
  · simp at hr
  rcases r with _ | ⟨a13,r⟩
  · simp at hr
  rcases r with _ | ⟨a14,r⟩
  · simp at hr
  rcases r with _ | ⟨a15,r⟩
  · simp at hr
  rcases r with _ | ⟨a16,r⟩
  · simp at hr
  rcases r with _ | ⟨a17,r⟩
  · simp at hr
  rcases r with _ | ⟨a18,r⟩
  · simp at hr
  rcases r with _ | ⟨a19,r⟩
  · simp at hr
  rcases r with _ | ⟨a20,r⟩
  · simp at hr
  rcases r with _ | ⟨a21,r⟩
  · simp at hr
  have hn : r = [] := List.length_eq_zero_iff.mp (by simp only [List.length_cons] at hr; omega)
  subst r
  exact ⟨a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19,a20,a21,rfl⟩

theorem row_hub_sub (r : List Nat) (hr : r.length = 22) : [edge r 0].Sublist r := by
  cases r with
  | nil => simp at hr
  | cons a r => exact List.Sublist.cons_cons a (List.nil_sublist r)

theorem row_even_sub (r : List Nat) (hr : r.length = 22) : (evenRow r).Sublist r := by
  obtain ⟨a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19,a20,a21,rfl⟩ := row_shape r hr
  change [a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a12,a14,a16,a18,a20].Sublist [a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,a10,a11,a12,a13,a14,a15,a16,a17,a18,a19,a20,a21]
  exact List.Sublist.cons a0 (List.Sublist.cons_cons a1 (List.Sublist.cons_cons a2 (List.Sublist.cons_cons a3 (List.Sublist.cons_cons a4 (List.Sublist.cons_cons a5 (List.Sublist.cons_cons a6 (List.Sublist.cons_cons a7 (List.Sublist.cons_cons a8 (List.Sublist.cons_cons a9 (List.Sublist.cons_cons a10 (List.Sublist.cons a11 (List.Sublist.cons_cons a12 (List.Sublist.cons a13 (List.Sublist.cons_cons a14 (List.Sublist.cons a15 (List.Sublist.cons_cons a16 (List.Sublist.cons a17 (List.Sublist.cons_cons a18 (List.Sublist.cons a19 (List.Sublist.cons_cons a20 (List.Sublist.cons a21 (List.Sublist.slnil))))))))))))))))))))))

theorem hub_rows_sub (rs : List (List Nat)) (hr : ∀ r ∈ rs, r.length = 22) :
    (rs.map (fun r => edge r 0)).Sublist rs.flatten := by
  induction rs with
  | nil => exact List.Sublist.slnil
  | cons r rs ih =>
    exact (row_hub_sub r (hr r (by simp))).append (ih (fun r h => hr r (by simp [h])))

theorem hub_sub (h : Nat) (rs : List (List Nat)) (hr : ∀ r ∈ rs, r.length = 22) :
    (hubLabels h rs).Sublist (flatLabels h rs) :=
  List.Sublist.cons_cons h (hub_rows_sub rs hr)

theorem even_rows_sub (rs : List (List Nat)) (hr : ∀ r ∈ rs, r.length = 22) :
    (evenLabels rs).Sublist rs.flatten := by
  induction rs with
  | nil => exact List.Sublist.slnil
  | cons r rs ih =>
    exact (row_even_sub r (hr r (by simp))).append (ih (fun r h => hr r (by simp [h])))

theorem even_sub (h : Nat) (rs : List (List Nat)) (hr : ∀ r ∈ rs, r.length = 22) :
    (evenLabels rs).Sublist (flatLabels h rs) :=
  List.Sublist.cons h (even_rows_sub rs hr)

theorem even_len (rs : List (List Nat)) : (evenLabels rs).length = 15*rs.length := by
  induction rs with
  | nil => rfl
  | cons r rs ih =>
    simp [evenLabels, evenRow] at ih ⊢
    omega

theorem even_row_sum (H O : Nat) (r : List Nat) (hw : ∀ j < 11, wt r j = parityWeight H O j) :
    (evenRow r).sum = 5*H := by
  have h1 := hw 1 (by decide)
  have h3 := hw 3 (by decide)
  have h5 := hw 5 (by decide)
  have h7 := hw 7 (by decide)
  have h9 := hw 9 (by decide)
  simp [wt,parityWeight] at h1 h3 h5 h7 h9
  simp only [evenRow,List.sum_cons,List.sum_nil,Nat.add_zero]
  omega

theorem even_sum (H O : Nat) (rs : List (List Nat)) (hw : ∀ r ∈ rs, ∀ j < 11, wt r j = parityWeight H O j) :
    (evenLabels rs).sum = rs.length*(5*H) := by
  induction rs with
  | nil => simp [evenLabels]
  | cons r rs ih =>
    have h := even_row_sum H O r (hw r (by simp))
    have ht := ih (fun r hr => hw r (by simp [hr]))
    simp only [evenLabels,List.flatMap_cons,List.sum_append,List.length_cons,Nat.add_mul,Nat.one_mul] at ht ⊢
    rw [h,ht]
    omega

theorem target_nodup (k : Nat) : (targetLabels k).Nodup := by
  apply List.pairwise_map.mpr
  exact List.nodup_range.imp (by intro a b hab; omega)

theorem target_bounds {k x : Nat} (hx : x ∈ targetLabels k) : 0 < x ∧ x ≤ 22*k+1 := by
  obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
  have := List.mem_range.mp ha
  omega

theorem no_two11 {k H O h : Nat} {rs : List (List Nat)} (hk : 85 ≤ k) :
    ¬ LiteralTwo k H O h rs := by
  intro ht
  obtain ⟨hl,_,hh,hp,hw⟩ := ht
  have hrow : ∀ r ∈ rs, r.length = 22 := fun r hm => (hw r hm).1
  have hs1 := hub_sub h rs hrow
  have hs2 := even_sub h rs hrow
  have hn := hp.nodup_iff.mpr (target_nodup k)
  have bounds : ∀ x ∈ flatLabels h rs, 0 < x ∧ x ≤ 22*k+1 := fun x hx => target_bounds (hp.mem_iff.mp hx)
  have hlo := lower_distinct (hubLabels h rs) (hs1.nodup hn) (fun x hx => (bounds x (hs1.subset hx)).1)
  have hup := upper_distinct (evenLabels rs) (22*k+1) (hs2.nodup hn) (fun x hx => (bounds x (hs2.subset hx)).2)
  have hlen : (hubLabels h rs).length = k+1 := by simp [hubLabels,hl]
  have hsum : (hubLabels h rs).sum = H := hh
  rw [hlen,hsum] at hlo
  have helen := even_len rs
  rw [hl] at helen
  have hesum := even_sum H O rs (fun r hm => (hw r hm).2)
  rw [hl] at hesum
  rw [helen,hesum] at hup
  have hm : (5*k)*(2*H) ≤ (5*k)*(87*k+9) := by grind
  have hH := Nat.le_of_mul_le_mul_left hm (by omega : 0 < 5*k)
  have hk2 := Nat.mul_le_mul_right k hk
  grind

-- General balanced odd-defect sum identity on the complete support partition.
-- Here all symbols are naturals, and the difference is stated without subtraction.
theorem balanced_sum_identity (T H O h V E U m k : Nat)
    (ht : T = (m*k+1)*H+U)
    (he : E+h+V = (m*k+1)*H)
    (ho : (m+1)*k*O = E+U) :
    (m+1)*k*O+h+V = T := by grind

theorem suffix_switch_sum (O a b c d : Int) :
    (O-a-b)+(O-c-d) = (O-a-d)+(O-c-b) := by omega

theorem paired_vertex_balance (s a b c d : Int) (h : a-b+c-d=0) :
    s+(a-b)+(c-d)=s := by omega

#print axioms no_two11
#print axioms balanced_sum_identity
#print axioms suffix_switch_sum
#print axioms paired_vertex_balance
end SpiderEleven41
