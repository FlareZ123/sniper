import Scalar39Bridge

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

/-- Integer raw moments of indexed subsets with an additive offset. -/
def jet : List Nat → Nat → Nat → Nat → Nat
  | [], k,h,a => if k=0 then a^h else 0
  | x::xs,k,h,a => jet xs k h a + if k=0 then 0 else jet xs (k-1) h (a+x)

def deletes : List Nat → List (Nat × List Nat)
  | [] => []
  | x::xs => (x,xs)::(deletes xs).map (fun (y,ys) => (y,x::ys))

def markSum (xs : List Nat) (k h a : Nat) : Nat := ((deletes xs).map fun (x,ys) => x*jet ys k h (a+x)).sum

theorem jet_zero (xs : List Nat) (h a : Nat) : jet xs 0 h a=a^h := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [jet,ih]

theorem sum_map_add_nat (xs : List α) (F G : α → Nat) :
    (xs.map (fun x => F x+G x)).sum=(xs.map F).sum+(xs.map G).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem sum_map_scale_nat (xs : List α) (F : α → Nat) (c : Nat) :
    (xs.map (fun x => c*F x)).sum=c*(xs.map F).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih,Nat.mul_add]

theorem sum_map_scale_right_nat (xs : List α) (F : α → Nat) (c : Nat) :
    (xs.map (fun x => F x*c)).sum=(xs.map F).sum*c := by
  simpa only [Nat.mul_comm] using sum_map_scale_nat xs F c

theorem markSum_cons (x : Nat) (xs : List Nat) (k h a : Nat) :
    markSum (x::xs) k h a=x*jet xs k h (a+x)+markSum xs k h a+(if k=0 then 0 else markSum xs (k-1) h (a+x)) := by
  unfold markSum
  simp only [deletes,List.map_cons,List.sum_cons,List.map_map]
  by_cases hk:k=0
  · simp only [hk,ite_true,Nat.add_zero,Function.comp_apply,jet]
    rfl
  · simp only [if_neg hk]
    have he : (List.map ((fun (x,ys) => x*jet ys k h (a+x)) ∘ (fun (y,ys) => (y,x::ys))) (deletes xs)) =
        (deletes xs).map (fun (y,ys) => y*jet ys k h (a+y) + y*jet ys (k-1) h (a+x+y)) := by
      apply List.map_congr_left
      intro p hp
      rcases p with ⟨y,ys⟩
      simp [Function.comp_apply,jet,hk,Nat.mul_add,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
    rw [he,sum_map_add_nat]
    omega

-- Mark one occurrence in each nonempty indexed subset. This identity is exact
-- over Nat, so no finite-field differentiation or division is assumed.
theorem marked_jet (xs : List Nat) (k h a : Nat) :
    jet xs k (h+1) a=a*jet xs k h a+(if k=0 then 0 else markSum xs (k-1) h a) := by
  induction xs generalizing k a with
  | nil => by_cases hk:k=0 <;> simp [jet,deletes,markSum,hk,Nat.pow_succ,Nat.mul_comm]
  | cons x xs ih =>
    by_cases hk:k=0
    · subst k; simp [jet_zero,Nat.pow_succ,Nat.mul_comm]
    · simp only [jet,if_neg hk,markSum_cons]
      rw [ih k a,ih (k-1) (a+x),if_neg hk]
      by_cases h0:k-1=0 <;> simp [h0,Nat.add_mul,Nat.mul_add,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]

theorem jet_perm {xs ys : List Nat} (h:xs.Perm ys) : ∀ k h a, jet xs k h a=jet ys k h a := by
  induction h with
  | nil => simp
  | cons x h ih => intro k j a; simp [jet,ih]
  | swap x y l =>
    intro k j a
    by_cases hk:k=0
    · simp [hk,jet_zero]
    · simp only [jet,if_neg hk]
      by_cases h0:k-1=0 <;> simp [h0,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
  | trans p q hp hq => intro k j a; exact (hp k j a).trans (hq k j a)

theorem deletes_perm (xs : List Nat) (x : Nat) (ys : List Nat) (h:(x,ys)∈deletes xs) : (x::ys).Perm xs := by
  induction xs generalizing x ys with
  | nil => simp [deletes] at h
  | cons z zs ih =>
    simp only [deletes,List.mem_cons] at h
    rcases h with h|h
    · cases h; exact List.Perm.refl _
    · obtain ⟨p,hp,he⟩ := List.mem_map.mp h
      rcases p with ⟨w,ws⟩
      cases he
      exact (List.Perm.swap z w ws).trans (List.Perm.cons z (ih w ws hp))

theorem deletes_fst (xs : List Nat) : (deletes xs).map Prod.fst=xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [deletes,List.map_cons,List.map_map]
    have he : Prod.fst ∘ (fun (y,ys) => (y,x::ys)) = (Prod.fst : Nat × List Nat → Nat) := by
      funext p; cases p; rfl
    rw [he,ih]

def fullMark (xs : List Nat) (k h j : Nat) : Nat := (xs.map fun x => x*jet xs k h (j*x)).sum

def exclMark (xs : List Nat) (k h j : Nat) : Nat := ((deletes xs).map fun (x,ys) => x*jet ys k h (j*x)).sum

theorem excl_full (xs : List Nat) (k h j : Nat) :
    fullMark xs k h j=exclMark xs k h j+(if k=0 then 0 else exclMark xs (k-1) h (j+1)) := by
  unfold fullMark exclMark
  have hmap := congrArg (fun l : List Nat => (l.map fun x => x*jet xs k h (j*x)).sum) (deletes_fst xs)
  simp only [List.map_map] at hmap
  rw [← hmap]
  have he : ((deletes xs).map ((fun x => x*jet xs k h (j*x)) ∘ Prod.fst)).sum =
      ((deletes xs).map (fun (x,ys) => x*jet ys k h (j*x) + (if k=0 then 0 else x*jet ys (k-1) h ((j+1)*x)))).sum := by
    congr 1
    apply List.map_congr_left
    intro p hp
    rcases p with ⟨x,ys⟩
    rw [Function.comp_apply]
    have hperm := jet_perm (deletes_perm xs x ys hp) k h (j*x)
    rw [← hperm]
    by_cases hk:k=0 <;> simp [jet,hk,Nat.mul_add,Nat.add_mul]
  rw [he,sum_map_add_nat]
  by_cases hk:k=0 <;> simp [hk,sum_map_zero]

def altMark (xs : List Nat) (h j : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => (fullMark xs k h j + 10*altMark xs h (j+1) k)%11

theorem altMark_eq (xs : List Nat) (h j k : Nat) : altMark xs h j (k+1)=exclMark xs k h j%11 := by
  induction k generalizing j with
  | zero => simp [altMark,excl_full]
  | succ k ih =>
    rw [altMark,ih,excl_full]
    simp only [Nat.succ_ne_zero,ite_false,Nat.add_sub_cancel]
    omega

theorem jet_altMark (xs : List Nat) (h k : Nat) (hk:k>0) : jet xs k (h+1) 0%11=altMark xs h 1 k := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show k≠0 by omega)
  rw [marked_jet,altMark_eq]
  simp [markSum,exclMark]

#print axioms marked_jet
#print axioms jet_perm
#print axioms excl_full
#print axioms jet_altMark
end Scalar39Agent50
