import IncidenceReduction41

namespace IncidenceGap41
open IncidenceReduction41

-- m=k+1 represented pairs. The right side also contains all complements
-- of one left vertex. This is the exact no-uniform-gap family.
abbrev L (k : Nat) := Fin (k+1) × Bool
abbrev R (k : Nat) := Sum (Fin (k+1)) (L k)

def E (k : Nat) (x : L k) (y : R k) : Bool :=
  match y with
  | .inl j => x.1 == j
  | .inr z => x != z

variable {k : Nat}

theorem pair_forced (A : L k → Bool) (B : R k → Bool) (h : ID (E k) A B)
    (j : Fin (k+1)) : B (.inl j) = true ↔ A (j,false) = false ∧ A (j,true) = false := by
  constructor
  · intro hb
    constructor
    · cases ha : A (j,false)
      · rfl
      · have hh := h.1 (j,false) (.inl j) ha hb
        simp [E] at hh
    · cases ha : A (j,true)
      · rfl
      · have hh := h.1 (j,true) (.inl j) ha hb
        simp [E] at hh
  · rintro ⟨h0,h1⟩
    cases hb : B (.inl j)
    · obtain ⟨x,ha,he⟩ := h.2.2 (.inl j) hb
      have hx : x.1=j := by simpa [E] using he
      rcases x with ⟨i,b⟩
      change i=j at hx
      subst i
      cases b <;> simp_all
    · rfl

-- If any represented pair is split, its omitted endpoint is covered by a
-- complement-of-one neighborhood; independence then forces a singleton L.
theorem split_forces_singleton (A : L k → Bool) (B : R k → Bool) (h : ID (E k) A B)
    (j : Fin (k+1)) (b : Bool) (ha : A (j,b) = true) (hn : A (j,!b) = false) :
    ∀ x, A x = true ↔ x = (j,b) := by
  obtain ⟨y,hby,hey⟩ := h.2.1 (j,!b) hn
  cases y with
  | inl i =>
    have he : j=i := by simpa [E] using hey
    subst i
    have hh := h.1 (j,b) (.inl j) ha hby
    simp [E] at hh
  | inr z =>
    have hz : (j,b)=z := by
      have hh := h.1 (j,b) (.inr z) ha hby
      simpa [E] using hh
    subst z
    intro x
    constructor
    · intro hx
      have hh := h.1 x (.inr (j,b)) hx hby
      simpa [E] using hh
    · rintro rfl; exact ha

theorem IDS_dichotomy (A : L k → Bool) (B : R k → Bool) (h : ID (E k) A B) :
    (∀ j, A (j,false) = A (j,true)) ∨ ∃ z, ∀ x, A x = true ↔ x=z := by
  classical
  by_cases hh : ∀ j, A (j,false) = A (j,true)
  · exact Or.inl hh
  · right
    obtain ⟨j,hj⟩ := Classical.not_forall.mp hh
    cases h0 : A (j,false) <;> cases h1 : A (j,true)
    · simp_all
    · exact ⟨(j,true),split_forces_singleton A B h j true h1 h0⟩
    · exact ⟨(j,false),split_forces_singleton A B h j false h0 h1⟩
    · simp_all

abbrev W (l : List α) (f : α → Nat) : Nat := (l.map f).sum

def bit (b : Bool) : Nat := if b then 1 else 0

def indices (k : Nat) : List (Fin (k+1)) := List.finRange (k+1)

def pairWeight (k : Nat) (A : L k → Bool) (B : R k → Bool) (j : Fin (k+1)) : Nat :=
  k*(bit (A (j,false))+bit (A (j,true))) + (2*k+1)*bit (B (.inl j))

def totalWeight (k : Nat) (A : L k → Bool) (B : R k → Bool) : Nat :=
  W (indices k) (pairWeight k A B)

private theorem w_const (l : List α) (c : Nat) : W l (fun _ => c) = l.length*c := by
  induction l with
  | nil => simp [W]
  | cons a l ih => simp [W,ih,Nat.add_mul,Nat.add_comm]

private theorem w_mono (l : List α) (f g : α → Nat)
    (h : ∀ a ∈ l, f a ≤ g a) : W l f ≤ W l g := by
  induction l with
  | nil => simp [W]
  | cons a l ih =>
    have h1 := h a (by simp)
    have h2 := ih (fun b hb => h b (by simp [hb]))
    simp [W] at *
    omega

private theorem w_congr (l : List α) (f g : α → Nat)
    (h : ∀ a ∈ l, f a = g a) : W l f = W l g := by
  exact Nat.le_antisymm (w_mono l f g (fun a ha => (by rw [h a ha]; exact Nat.le_refl _)))
    (w_mono l g f (fun a ha => (by rw [h a ha]; exact Nat.le_refl _)))

private theorem w_add (l : List α) (f g : α → Nat) :
    W l (fun a => f a + g a) = W l f + W l g := by
  induction l with
  | nil => simp [W]
  | cons a l ih => simp [W] at *; omega

private theorem w_mul (l : List α) (f : α → Nat) (c : Nat) :
    W l (fun a => c*f a) = c*W l f := by
  induction l with
  | nil => simp [W]
  | cons a l ih => simp [W,ih,Nat.mul_add]

private theorem w_swap (l : List α) (r : List β) (f : α → β → Nat) :
    W l (fun a => W r (f a)) = W r (fun b => W l (fun a => f a b)) := by
  induction l with
  | nil => simp [W,w_const]
  | cons a l ih =>
    change W r (f a) + W l (fun c => W r (f c)) = W r (fun b => f a b + W l (fun c => f c b))
    rw [w_add,ih]

private theorem w_exception [DecidableEq α] (l : List α) (nd : l.Nodup)
    (x : α) (hx : x ∈ l) (a b : Nat) :
    W l (fun y => if y=x then a else b) = a+(l.length-1)*b := by
  induction l with
  | nil => simp at hx
  | cons y l ih =>
    have nd' := List.nodup_cons.mp nd
    by_cases he : y=x
    · subst y
      have h := w_congr l (fun y => if y=x then a else b) (fun _ => b) (by
        intro z hz
        have hn : z≠x := by intro eq; subst z; exact nd'.1 hz
        simp [hn])
      change (if x=x then a else b)+W l (fun y => if y=x then a else b) = _
      rw [h,w_const]
      simp
    · have hmem : x ∈ l := by simpa [he,Ne.symm he] using hx
      have hlen : 0<l.length := List.length_pos_of_mem hmem
      have ht := ih nd'.2 hmem
      change (if y=x then a else b)+W l (fun y => if y=x then a else b) = _
      rw [ite_eq_right he,ht]
      simp only [List.length_cons,Nat.add_sub_cancel]
      have hl : l.length = (l.length-1)+1 := by omega
      have hmul := congrArg (fun n => n*b) hl
      rw [Nat.add_mul, Nat.one_mul] at hmul
      omega

theorem no_split_weight (A : L k → Bool) (B : R k → Bool) (h : ID (E k) A B)
    (same : ∀ j, A (j,false)=A (j,true)) (j : Fin (k+1)) :
    2*k <= pairWeight k A B j := by
  cases h0 : A (j,false)
  · have h1 : A (j,true)=false := (same j).symm.trans h0
    have hp := (pair_forced A B h j).mpr ⟨h0,h1⟩
    simp [pairWeight,bit,h0,h1,hp]
  · have h1 : A (j,true)=true := (same j).symm.trans h0
    simp [pairWeight,bit,h0,h1,Nat.mul_comm]

theorem singleton_weight (A : L k → Bool) (B : R k → Bool) (h : ID (E k) A B)
    (z : L k) (hz : ∀ x, A x=true ↔ x=z) (j : Fin (k+1)) :
    pairWeight k A B j = if j=z.1 then k else 2*k+1 := by
  rcases z with ⟨i,b⟩
  by_cases hj : j=i
  · subst j
    have ha := (hz (i,b)).mpr rfl
    have hn : A (i,!b)=false := by
      cases hh : A (i,!b)
      · rfl
      · have ht := (hz (i,!b)).mp hh
        cases b <;> simp_all
    have hp : B (.inl i)=false := by
      cases hh : B (.inl i)
      · rfl
      · have ht := h.1 (i,b) (.inl i) ha hh
        simp [E] at ht
    cases b <;> simp_all [pairWeight,bit]
  · have h0 : A (j,false)=false := by
      cases h0 : A (j,false)
      · rfl
      · have ht := (hz (j,false)).mp h0
        exact False.elim (hj (congrArg Prod.fst ht))
    have h1 : A (j,true)=false := by
      cases h1 : A (j,true)
      · rfl
      · have ht := (hz (j,true)).mp h1
        exact False.elim (hj (congrArg Prod.fst ht))
    have hp := (pair_forced A B h j).mpr ⟨h0,h1⟩
    simp [pairWeight,bit,h0,h1,hp,hj]

theorem every_ID_weight (A : L k → Bool) (B : R k → Bool) (h : ID (E k) A B) :
    2*k*(k+1) <= totalWeight k A B := by
  rcases IDS_dichotomy A B h with same | ⟨z,hz⟩
  · have hh := w_mono (indices k) (fun _ => 2*k) (pairWeight k A B)
        (fun j _ => no_split_weight A B h same j)
    rw [w_const] at hh
    simpa [indices,totalWeight,Nat.mul_comm] using hh
  · unfold totalWeight
    rw [w_congr (indices k) (pairWeight k A B) (fun j => if j=z.1 then k else 2*k+1)
      (fun j _ => singleton_weight A B h z hz j)]
    rw [w_exception (indices k) (List.nodup_finRange _) z.1 (by simp [indices])]
    simp [indices,Nat.mul_add]
    rw [Nat.mul_comm (2*k) k]
    omega

-- Exact integer arithmetic certificate for the lower family and upper dual.
theorem lower_upper_constants (k : Nat) (hk : 1<=k) :
    (2*k-1)+2*(k+1)=4*k+1 ∧ (2*k-1)+1=2*k ∧
    2*(k+1)-2=2*k ∧ 1<=2*k := by omega

-- Explicit IDSs used by the lower family: all left vertices, and the
-- singleton left z plus all nonincident pair ports and complement port z.
def allLeft (k : Nat) : (L k → Bool) × (R k → Bool) := (fun _ => true, fun _ => false)
def single (k : Nat) (z : L k) : (L k → Bool) × (R k → Bool) :=
  (fun x => x==z, fun y => match y with | .inl j => j != z.1 | .inr w => w==z)

theorem allLeft_ID (k : Nat) : ID (E k) (allLeft k).1 (allLeft k).2 := by
  refine ⟨?_,?_,?_⟩
  · simp [allLeft]
  · simp [allLeft]
  · intro y _
    cases y with
    | inl j => exact ⟨(j,false),rfl,by simp [E]⟩
    | inr z =>
      refine ⟨(z.1,!z.2),rfl,?_⟩
      rcases z with ⟨i,b⟩
      cases b <;> simp [E]

theorem single_ID (k : Nat) (z : L k) : ID (E k) (single k z).1 (single k z).2 := by
  refine ⟨?_,?_,?_⟩
  · intro x y hx hy
    have hx' : x=z := by simpa [single] using hx
    subst x
    cases y with
    | inl j =>
      have hn : j ≠ z.1 := by simpa [single] using hy
      simp [E,Ne.symm hn]
    | inr w =>
      have he : w=z := by simpa [single] using hy
      subst w; simp [E]
  · intro x hx
    refine ⟨.inr z,by simp [single],?_⟩
    simpa [single,E] using hx
  · intro y hy
    refine ⟨z,by simp [single],?_⟩
    cases y with
    | inl j =>
      have he : j=z.1 := by simpa [single] using hy
      simp [E,he]
    | inr w =>
      have hn : w ≠ z := by simpa [single] using hy
      simp [E,Ne.symm hn]

private theorem w_bit (l : List α) (P : α → Bool) :
    W l (fun x => bit (P x)) = count l P := by
  induction l with
  | nil => rfl
  | cons a l ih => cases ha : P a <;> simp [W,count,bit,ha] at * <;> omega

-- Upper bound for an arbitrary actual multiset, not just a finite-size search.
theorem packing_upper (l : Family (L k) (R k)) (cap : Nat)
    (valid : ValidFamily (E k) l) (hc : Cap l cap) :
    (2*k*(k+1))*l.length <= ((k+1)*(4*k+1))*cap := by
  have hlo := w_mono l (fun _ => 2*k*(k+1)) (fun p => totalWeight k p.1 p.2)
    (fun p hp => every_ID_weight p.1 p.2 (valid p hp))
  rw [w_const] at hlo
  have swap : W l (fun p => totalWeight k p.1 p.2) =
      W (indices k) (fun j => W l (fun p => pairWeight k p.1 p.2 j)) :=
    w_swap l (indices k) _
  have rows : ∀ j : Fin (k+1), W l (fun p => pairWeight k p.1 p.2 j) <= (4*k+1)*cap := by
    intro j
    have h0 := hc.1 (j,false)
    have h1 := hc.1 (j,true)
    have hp := hc.2 (.inl j)
    unfold pairWeight
    rw [w_add,w_mul,w_add,w_mul,w_bit,w_bit,w_bit]
    calc
      _ <= k*(cap+cap)+(2*k+1)*cap :=
        Nat.add_le_add (Nat.mul_le_mul_left _ (Nat.add_le_add h0 h1)) (Nat.mul_le_mul_left _ hp)
      _ = (4*k+1)*cap := by
        have he : 4*k=k+k+2*k := by omega
        rw [he]
        simp [Nat.mul_add,Nat.add_mul,Nat.add_assoc]
  have hup := w_mono (indices k) (fun j => W l (fun p => pairWeight k p.1 p.2 j))
    (fun _ => (4*k+1)*cap) (fun j _ => rows j)
  rw [w_const] at hup
  rw [swap] at hlo
  have hh := Nat.le_trans hlo hup
  simpa [indices,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hh

private theorem w_append (l r : List α) (f : α → Nat) :
    W (l++r) f = W l f+W r f := by simp [W,List.sum_append]

private theorem w_flat (l : List α) (f : α → List β) (g : β → Nat) :
    W (l.flatMap f) g = W l (fun a => W (f a) g) := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [List.flatMap_cons,w_append]; rw [ih]; rfl

private theorem w_replicate (n : Nat) (a : α) (f : α → Nat) :
    W (List.replicate n a) f = n*f a := by
  induction n with
  | zero => simp [W]
  | succ n ih =>
    rw [List.replicate_succ]
    change f a+W (List.replicate n a) f = (n+1)*f a
    rw [ih,Nat.add_mul,Nat.one_mul]
    omega

def singletonFamily (k : Nat) : Family (L k) (R k) :=
  (indices k).flatMap fun j => [single k (j,false),single k (j,true)]

def lowerFamily (k : Nat) : Family (L k) (R k) :=
  List.replicate (2*k-1) (allLeft k) ++ singletonFamily k

theorem lower_valid (k : Nat) : ValidFamily (E k) (lowerFamily k) := by
  intro p hp
  rw [lowerFamily,List.mem_append] at hp
  rcases hp with h|h
  · have he := (List.mem_replicate.mp h).2
    subst p
    exact allLeft_ID k
  · rw [singletonFamily,List.mem_flatMap] at h
    obtain ⟨j,_,hj⟩ := h
    simp at hj
    rcases hj with hj|hj <;> subst p <;> apply single_ID

theorem lower_length (k : Nat) (hk : 1<=k) : (lowerFamily k).length=4*k+1 := by
  unfold lowerFamily singletonFamily
  rw [List.length_append,List.length_replicate,List.length_flatMap]
  change 2*k-1+W (indices k) (fun _ => 2)=4*k+1
  rw [w_const]
  simp [indices]
  omega

private theorem left_single_count (k : Nat) (x : L k) :
    count (singletonFamily k) (fun p => p.1 x)=1 := by
  rw [← w_bit,singletonFamily,w_flat]
  rw [w_congr (indices k) _ (fun j => if j=x.1 then 1 else 0) (by
    intro j _
    rcases x with ⟨i,b⟩
    by_cases hj : j=i
    · subst j; cases b <;> simp [W,single,bit]
    · cases b <;> simp [W,single,bit,hj,Ne.symm hj])]
  rw [w_exception (indices k) (List.nodup_finRange _) x.1 (by simp [indices])]
  simp

private theorem pair_single_count (k : Nat) (i : Fin (k+1)) :
    count (singletonFamily k) (fun p => p.2 (.inl i))=2*k := by
  rw [← w_bit,singletonFamily,w_flat]
  rw [w_congr (indices k) _ (fun j => if j=i then 0 else 2) (by
    intro j _
    by_cases hj : j=i
    · subst j; simp [W,single,bit]
    · simp [W,single,bit,hj,Ne.symm hj])]
  rw [w_exception (indices k) (List.nodup_finRange _) i (by simp [indices])]
  simp [indices,Nat.mul_comm]

private theorem complement_single_count (k : Nat) (x : L k) :
    count (singletonFamily k) (fun p => p.2 (.inr x))=1 := by
  rw [← w_bit,singletonFamily,w_flat]
  rw [w_congr (indices k) _ (fun j => if j=x.1 then 1 else 0) (by
    intro j _
    rcases x with ⟨i,b⟩
    by_cases hj : j=i
    · subst j; cases b <;> simp [W,single,bit]
    · cases b <;> simp [W,single,bit,hj,Ne.symm hj])]
  rw [w_exception (indices k) (List.nodup_finRange _) x.1 (by simp [indices])]
  simp

theorem lower_cap (k : Nat) (hk : 1<=k) : Cap (lowerFamily k) (2*k) := by
  constructor
  · intro x
    rw [← w_bit,lowerFamily,w_append,w_replicate,w_bit,left_single_count]
    simp [allLeft,bit]
    omega
  · intro y
    rw [← w_bit,lowerFamily,w_append,w_replicate,w_bit]
    cases y with
    | inl i => rw [pair_single_count]; simp [allLeft,bit]
    | inr x => rw [complement_single_count]; simp [allLeft,bit]; omega

#print axioms pair_forced
#print axioms split_forces_singleton
#print axioms IDS_dichotomy
#print axioms no_split_weight
#print axioms singleton_weight
#print axioms every_ID_weight
#print axioms lower_upper_constants
#print axioms allLeft_ID
#print axioms single_ID
#print axioms packing_upper
#print axioms lower_valid
#print axioms lower_length
#print axioms lower_cap
end IncidenceGap41
