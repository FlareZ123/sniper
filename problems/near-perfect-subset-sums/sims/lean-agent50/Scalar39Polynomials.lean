import Scalar39MomentBridge

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

abbrev Monomial := List Nat
abbrev MomentPoly := List (Nat × Monomial)

def evalMon (M : Nat → Nat) : Monomial → Nat
  | [] => 1
  | i::is => M i*evalMon M is

def evalPoly (M : Nat → Nat) (p : MomentPoly) : Nat := (p.map fun (c,m) => c*evalMon M m).sum

def insertVar (v : Nat) : Monomial → Monomial
  | [] => [v]
  | i::is => if v≤i then v::i::is else i::insertVar v is

theorem eval_insertVar (M : Nat → Nat) (v : Nat) (m : Monomial) : evalMon M (insertVar v m)=M v*evalMon M m := by
  induction m with
  | nil => rfl
  | cons i is ih =>
    unfold insertVar
    split
    · rfl
    · simp [evalMon,ih,Nat.mul_assoc,Nat.mul_left_comm]

def addTerm (c : Nat) (m : Monomial) : MomentPoly → MomentPoly
  | [] => [(c%11,m)]
  | (d,n)::ps => if m=n then ((c+d)%11,n)::ps else (d,n)::addTerm c m ps

theorem eval_addTerm (M : Nat → Nat) (c : Nat) (m : Monomial) (p : MomentPoly) :
    evalPoly M (addTerm c m p)%11=(c*evalMon M m+evalPoly M p)%11 := by
  induction p with
  | nil =>
    simp [addTerm,evalPoly]
  | cons q qs ih =>
    rcases q with ⟨d,n⟩
    by_cases h:m=n
    · subst n
      simp only [addTerm,ite_true,evalPoly,List.map_cons,List.sum_cons]
      have he : ((c+d)%11 * evalMon M m)%11 = ((c+d)*evalMon M m)%11 := by
        rw [Nat.mul_mod ((c+d)%11),Nat.mod_mod,← Nat.mul_mod]
      rw [Nat.add_mod,he,← Nat.add_mod,Nat.add_mul]
      simp [Nat.add_assoc]
    · simp only [addTerm,if_neg h,evalPoly,List.map_cons,List.sum_cons]
      change (d*evalMon M n+evalPoly M (addTerm c m qs))%11=(c*evalMon M m+(d*evalMon M n+evalPoly M qs))%11
      rw [Nat.add_mod _ (evalPoly M (addTerm c m qs)),ih,← Nat.add_mod]
      simp [Nat.add_comm,Nat.add_left_comm]

def addPoly (p : MomentPoly) : MomentPoly → MomentPoly
  | [] => p
  | (c,m)::qs => addPoly (addTerm c m p) qs

theorem eval_addPoly (M : Nat → Nat) (p q : MomentPoly) :
    evalPoly M (addPoly p q)%11=(evalPoly M p+evalPoly M q)%11 := by
  induction q generalizing p with
  | nil => simp [addPoly,evalPoly]
  | cons t ts ih =>
    rcases t with ⟨c,m⟩
    rw [addPoly,ih,Nat.add_mod (evalPoly M (addTerm c m p)),eval_addTerm,← Nat.add_mod]
    simp [evalPoly,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]

def scalePoly (c : Nat) (p : MomentPoly) : MomentPoly := p.map fun (d,m) => ((c*d)%11,m)
def timesVar (v : Nat) (p : MomentPoly) : MomentPoly := p.map fun (d,m) => (d,insertVar v m)

theorem eval_scalePoly (M : Nat → Nat) (c : Nat) (p : MomentPoly) :
    evalPoly M (scalePoly c p)%11=(c*evalPoly M p)%11 := by
  unfold evalPoly scalePoly
  rw [← sum_map_scale_nat,List.map_map]
  apply sum_map_modEq
  intro t ht
  rcases t with ⟨d,m⟩
  change ((c*d)%11*evalMon M m)%11=(c*(d*evalMon M m))%11
  rw [Nat.mul_mod ((c*d)%11),Nat.mod_mod,← Nat.mul_mod,Nat.mul_assoc]

theorem eval_timesVar (M : Nat → Nat) (v : Nat) (p : MomentPoly) :
    evalPoly M (timesVar v p)=M v*evalPoly M p := by
  unfold evalPoly timesVar
  rw [← sum_map_scale_nat,List.map_map]
  congr 1
  apply List.map_congr_left
  intro t ht; rcases t with ⟨d,m⟩
  simp [Function.comp_apply,eval_insertVar,Nat.mul_left_comm]

def foldPoly (xs : List α) (F : α → MomentPoly) : MomentPoly := xs.foldl (fun p x => addPoly p (F x)) []

theorem eval_foldPoly_aux (M : Nat → Nat) (xs : List α) (F : α → MomentPoly) (p : MomentPoly) :
    evalPoly M (xs.foldl (fun p x => addPoly p (F x)) p)%11=(evalPoly M p+(xs.map fun x => evalPoly M (F x)).sum)%11 := by
  induction xs generalizing p with
  | nil => simp
  | cons x xs ih =>
    rw [List.foldl_cons,ih,Nat.add_mod (evalPoly M (addPoly p (F x))),eval_addPoly,← Nat.add_mod]
    simp [Nat.add_assoc]

theorem eval_foldPoly (M : Nat → Nat) (xs : List α) (F : α → MomentPoly) :
    evalPoly M (foldPoly xs F)%11=(xs.map fun x => evalPoly M (F x)).sum%11 := by
  simpa [foldPoly,evalPoly] using eval_foldPoly_aux M xs F []

-- Polynomial recurrence for the exact marked-subset identity. The table
-- argument contains the already computed rows for all lower moment orders.
abbrev PolyTable := Array (Array MomentPoly)

def fullMarkPoly (table : PolyTable) (k h j : Nat) : MomentPoly :=
  foldPoly (List.range (h+1)) (fun t => scalePoly (choose h t*j^t) (timesVar (t+1) table[h-t]![k]!))

def altMarkPoly (table : PolyTable) (h j : Nat) : Nat → MomentPoly
  | 0 => []
  | k+1 => addPoly (fullMarkPoly table k h j) (scalePoly 10 (altMarkPoly table h (j+1) k))

theorem fullMarkPoly_correct (xs : List Nat) (table : PolyTable) (h : Nat) (hh:h≤10)
    (H : ∀ t≤h,∀ k<40,evalPoly (labelMoment xs) table[t]![k]!%11=jet xs k t 0%11)
    (k j : Nat) (hk:k<40) : evalPoly (labelMoment xs) (fullMarkPoly table k h j)%11=fullMark xs k h j%11 := by
  rw [fullMarkPoly,eval_foldPoly,fullMark_poly _ _ _ _ hh]
  apply sum_map_modEq
  intro t ht
  rw [eval_scalePoly,eval_timesVar]
  have he := H (h-t) (by omega) k hk
  rw [← Nat.mul_assoc,Nat.mul_mod _ (evalPoly (labelMoment xs) table[h-t]![k]!),he,← Nat.mul_mod]

theorem altMarkPoly_correct (xs : List Nat) (table : PolyTable) (h : Nat) (hh:h≤10)
    (H : ∀ t≤h,∀ k<40,evalPoly (labelMoment xs) table[t]![k]!%11=jet xs k t 0%11)
    (k j : Nat) (hk:k≤40) : evalPoly (labelMoment xs) (altMarkPoly table h j k)%11=altMark xs h j k := by
  induction k generalizing j with
  | zero => rfl
  | succ k ih =>
    rw [altMarkPoly,eval_addPoly,altMark]
    rw [Nat.add_mod,fullMarkPoly_correct xs table h hh H k j (by omega),eval_scalePoly]
    have he := ih (j+1) (by omega)
    rw [Nat.mul_mod 10 (evalPoly (labelMoment xs) (altMarkPoly table h (j+1) k)),he]
    omega

theorem jetPoly_next (xs : List Nat) (table : PolyTable) (h : Nat) (hh:h≤10)
    (H : ∀ t≤h,∀ k<40,evalPoly (labelMoment xs) table[t]![k]!%11=jet xs k t 0%11)
    (k : Nat) (hk:k<40) : evalPoly (labelMoment xs) (altMarkPoly table h 1 k)%11=jet xs k (h+1) 0%11 := by
  rw [altMarkPoly_correct xs table h hh H k 1 (by omega)]
  by_cases hz:k=0
  · subst k; simp [altMark,jet_zero]
  · exact (jet_altMark xs h k (by omega)).symm

def pascalInitial : Array Nat := Array.ofFn fun i : Fin 40 => if i.val=0 then 1 else 0
def pascalStep (a : Array Nat) : Array Nat := Array.ofFn fun i : Fin 40 => (a[i.val]!+(if i.val=0 then 0 else a[i.val-1]!))%11
def pascalRow : Nat → Array Nat
  | 0 => pascalInitial
  | n+1 => pascalStep (pascalRow n)

theorem jet0_pascal (xs : List Nat) (a k : Nat) (hk:k<40) : jet xs k 0 a%11=(pascalRow xs.length)[k]! := by
  induction xs generalizing a k with
  | nil => by_cases h:k=0 <;> simp [jet,pascalRow,pascalInitial,h,hk]
  | cons x xs ih =>
    simp only [jet,List.length_cons,pascalRow]
    rw [show (pascalStep (pascalRow xs.length))[k]! = ((pascalRow xs.length)[k]! + (if k=0 then 0 else (pascalRow xs.length)[k-1]!))%11 by simp [pascalStep,hk]]
    by_cases h:k=0
    · simp only [h,ite_true,Nat.add_zero]
      rw [← ih a 0 (by decide),Nat.mod_mod]
    · rw [if_neg h,if_neg h,Nat.add_mod,ih a k hk,ih (a+x) (k-1) (by omega)]

def basePolyRow : Array MomentPoly := Array.ofFn fun i : Fin 40 => [((pascalRow 78)[i.val]!,[])]

theorem basePoly_correct (xs : List Nat) (hm:xs.length=78) (k : Nat) (hk:k<40) :
    evalPoly (labelMoment xs) basePolyRow[k]!%11=jet xs k 0 0%11 := by
  rw [jet0_pascal xs 0 k hk,hm]
  have hh : (pascalRow 78)[k]!<11 := by
    change (pascalStep (pascalRow 77))[k]!<11
    rw [show (pascalStep (pascalRow 77))[k]! = ((pascalRow 77)[k]! + (if k=0 then 0 else (pascalRow 77)[k-1]!))%11 by simp [pascalStep,hk]]
    exact Nat.mod_lt _ (by decide)
  rw [show basePolyRow[k]! = [((pascalRow 78)[k]!,[])] by simp [basePolyRow,hk]]
  simp [evalPoly,evalMon,Nat.mod_eq_of_lt hh]

#print axioms eval_addPoly
#print axioms fullMarkPoly_correct
#print axioms jetPoly_next
#print axioms basePoly_correct
end Scalar39Agent50
