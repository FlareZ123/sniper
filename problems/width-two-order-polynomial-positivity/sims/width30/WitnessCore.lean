import Grid
namespace Width30

def fact : Nat -> Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def norm (D t c : Nat) : Int := if t=0 then 0 else (D:Int)*(c:Int)/(t:Int)
def normCount (P : Spec) (D t : Nat) : Int := norm D t (count P t (P.m,P.n))
def testSeq (P : Spec) (d D : Nat) : List Int := (countSeq P d (initial P)).mapIdx (norm D)

theorem testSeq_values (P : Spec) (d D : Nat) : testSeq P d D = values (normCount P D) 0 (d+1) := by
  rw [testSeq,countSeq_correct]
  apply List.ext_getElem
  · simp [values]
  · intro j h1 h2
    simp [values,normCount,List.getElem_mapIdx]

def witness61 : Spec := ⟨28,33,23,1,27,7⟩
def witness43 : Spec := ⟨22,21,9,4,21,5⟩

theorem eval_factor (cs : List Nat) (h0 : eval cs 0=0) (x : Nat) : eval cs x=(x:Int)*eval cs.tail x := by
  cases cs with
  | nil => simp [eval]
  | cons c cs =>
    simp [eval] at h0
    simp [eval,h0]

-- If the finite certificate is negative at odd order, no polynomial with
-- nonnegative integer coefficients (even of unbounded degree) represents
-- the specified multiple of the literal weak-map count.
theorem negative_certificate (P : Spec) (d D : Nat) (hne : (P.m,P.n)≠(0,0))
    (hodd : (-1:Int)^d = -1) (hneg : (tableDiff d (testSeq P d D)).head! < 0) :
    ¬ ∃ cs : List Nat, forall t : Nat, eval cs t = (D:Int)*(count P t (P.m,P.n):Int) := by
  rintro ⟨cs,hcs⟩
  have h0 : eval cs 0=0 := by rw [hcs,count_zero,ite_eq_right hne]; simp
  have htail : forall t, 0<t -> normCount P D t=eval cs.tail t := by
    intro t ht
    simp only [normCount,norm,ite_eq_right (show t≠0 by omega)]
    rw [←hcs,eval_factor cs h0]
    exact Int.mul_ediv_cancel_left _ (by omega)
  have he := delta_at_zero (normCount P D) (eval cs.tail) htail d
  have hz : normCount P D 0=0 := by simp [normCount,norm]
  rw [hodd,hz] at he
  have hp := delta_eval_nonneg cs.tail d 0
  have hq := delta_eval_nonneg cs.tail 0 0
  change 0 <= eval cs.tail 0 at hq
  rw [testSeq_values,tableDiff_head] at hneg
  omega

theorem witness61_good : witness61.good := by unfold Spec.good witness61; decide
theorem witness43_good : witness43.good := by unfold Spec.good witness43; decide

theorem width61_at_least_two : ∃ a b : Vertex witness61, ¬ord witness61 a b ∧ ¬ord witness61 b a := by
  refine ⟨.inl ⟨0,by decide⟩,.inr ⟨32,by decide⟩,?_⟩
  simp [ord,witness61]

theorem width43_at_least_two : ∃ a b : Vertex witness43, ¬ord witness43 a b ∧ ¬ord witness43 b a := by
  refine ⟨.inl ⟨0,by decide⟩,.inr ⟨20,by decide⟩,?_⟩
  simp [ord,witness43]

#print axioms ord_refl
#print axioms ord_antisymm
#print axioms ord_trans
#print axioms two_chains
#print axioms valid_ideal
#print axioms ideal_valid
#print axioms map_inverse
#print axioms cut_inverse
#print axioms enumerate_nodup
#print axioms weak_code_mem
#print axioms weak_code_inj
#print axioms weak_code_surj
#print axioms table_correct
#print axioms terminal_table
#print axioms countSeq_correct
#print axioms delta_eval_nonneg
#print axioms negative_certificate
#print axioms witness61_good
#print axioms witness43_good
#print axioms width61_at_least_two
#print axioms width43_at_least_two

end Width30
