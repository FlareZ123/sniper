import Std

namespace CodeGauss112

/-! Arbitrary-dimensional exact integer Gauss-sum identity.  BitVec k
represents F_2^k, with xor as addition.  q is the Z/4 phase refinement;
B is a bilinear polar form (only left linearity is needed for the identity).
The theorem does not assume the dimension or enumerate sample forms. -/

def sumF (l : List α) (f : α → Int) : Int := (l.map f).sum

private theorem sf_perm (f : α → Int) {l m : List α} (p : l.Perm m) : sumF l f = sumF m f := by
  induction p with
  | nil => rfl
  | cons _ _ ih => simp [sumF] at *; omega
  | swap => simp [sumF]; omega
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

private theorem sf_congr (l : List α) (f g : α → Int) (h : ∀ a ∈ l, f a = g a) : sumF l f = sumF l g := by
  unfold sumF
  rw [List.map_congr_left h]

private theorem sf_add (l : List α) (f g : α → Int) :
    sumF l (fun a => f a + g a) = sumF l f + sumF l g := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [sumF] at *; omega

private theorem sf_mul (l : List α) (c : Int) (f : α → Int) :
    sumF l (fun a => c*f a) = c*sumF l f := by
  induction l with
  | nil => simp [sumF]
  | cons a l ih => simp [sumF, Int.mul_add] at *; rw [ih]

private theorem sf_const (l : List α) (c : Int) : sumF l (fun _ => c) = (l.length : Int)*c := by
  induction l with
  | nil => simp [sumF]
  | cons a l ih => simp [sumF, Int.add_mul] at *; omega

private theorem sf_swap (l : List α) (m : List β) (f : α → β → Int) :
    sumF l (fun a => sumF m (f a)) = sumF m (fun b => sumF l (fun a => f a b)) := by
  induction l with
  | nil =>
    change (0:Int) = sumF m (fun _ => 0)
    rw [sf_const]
    simp
  | cons a l ih =>
    change sumF m (f a) + sumF l (fun a => sumF m (f a)) =
      sumF m (fun b => f a b + sumF l (fun a => f a b))
    rw [sf_add, ih]

private theorem nodup_map_inj (f : α → β) (hf : ∀ a b, f a = f b → a=b) (l : List α) (hn : l.Nodup) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.nodup_cons, List.map_cons] at hn ⊢
    refine ⟨?_,ih hn.2⟩
    intro h
    obtain ⟨b,hb,he⟩ := List.mem_map.mp h
    have e := hf b a he
    exact hn.1 (e ▸ hb)

def messages (k : Nat) : List (BitVec k) := (List.finRange (2^k)).map BitVec.ofFin

theorem messages_length (k : Nat) : (messages k).length=2^k := by simp [messages]

theorem messages_mem (k : Nat) (x : BitVec k) : x ∈ messages k := by
  unfold messages
  exact List.mem_map.mpr ⟨x.toFin, by simp, by simp⟩

theorem messages_nodup (k : Nat) : (messages k).Nodup := by
  apply nodup_map_inj
  · intro a b h
    simpa using congrArg BitVec.toFin h
  · exact List.nodup_finRange _

theorem xor_translate_perm (k : Nat) (w : BitVec k) :
    ((messages k).map (fun x => x ^^^ w)).Perm (messages k) := by
  apply (List.perm_ext_iff_of_nodup (nodup_map_inj _ (fun a b h => (BitVec.xor_left_inj w).mp h) _ (messages_nodup k)) (messages_nodup k)).mpr
  intro x
  constructor
  · intro _; exact messages_mem k x
  · intro _
    exact List.mem_map.mpr ⟨x ^^^ w,messages_mem k _,by simp [BitVec.xor_assoc]⟩

theorem sum_translate (k : Nat) (w : BitVec k) (f : BitVec k → Int) :
    sumF (messages k) (fun x => f (x ^^^ w)) = sumF (messages k) f := by
  have h := sf_perm f (xor_translate_perm k w)
  simpa [sumF, List.map_map, Function.comp_def] using h

def sign (b : Bool) : Int := if b then -1 else 1

theorem sign_xor : ∀ a b : Bool, sign (Bool.xor a b)=sign a*sign b := by decide

theorem character_cancel (k : Nat) (f : BitVec k → Bool)
    (lin : ∀ x y, f (x ^^^ y)=Bool.xor (f x) (f y))
    (w : BitVec k) (hw : f w=true) : sumF (messages k) (fun x => sign (f x))=0 := by
  have ht := sum_translate k w (fun x => sign (f x))
  have he := sf_congr (messages k) (fun x => sign (f (x ^^^ w))) (fun x => (-1:Int)*sign (f x)) (by
    intro x _; rw [lin, sign_xor, hw]; simp [sign, Int.mul_comm])
  rw [sf_mul] at he
  omega

def radicalFlag (k : Nat) (B : BitVec k → BitVec k → Bool) (v : BitVec k) : Bool :=
    (messages k).all (fun u => !(B u v))

theorem radicalFlag_iff (k : Nat) (B : BitVec k → BitVec k → Bool) (v : BitVec k) :
    radicalFlag k B v=true ↔ ∀ u, B u v=false := by
  simp [radicalFlag, List.all_eq_true, messages_mem]

theorem polar_character_sum (k : Nat) (B : BitVec k → BitVec k → Bool)
    (lin : ∀ x y v, B (x ^^^ y) v=Bool.xor (B x v) (B y v)) (v : BitVec k) :
    sumF (messages k) (fun u => sign (B u v)) =
      if radicalFlag k B v then (2^k : Nat) else 0 := by
  classical
  by_cases h : radicalFlag k B v=true
  · rw [ite_eq_left h]
    have he := sf_congr (messages k) (fun u => sign (B u v)) (fun _ => 1) (by
      intro u _; rw [(radicalFlag_iff k B v).mp h u]; rfl)
    rw [sf_const, messages_length] at he
    simpa using he
  · rw [ite_eq_right h]
    have h' : ¬ ∀ u, B u v=false := fun h'' => h ((radicalFlag_iff k B v).mpr h'')
    obtain ⟨w,hw⟩ := Classical.not_forall.mp h'
    have ht : B w v=true := by cases hB : B w v <;> simp_all
    exact character_cancel k (fun u => B u v) (fun x y => lin x y v) w ht

-- The exact Gaussian-integer phases of i^q.
def re (q : Fin 4) : Int := if q.val=0 then 1 else if q.val=2 then -1 else 0
def im (q : Fin 4) : Int := if q.val=1 then 1 else if q.val=3 then -1 else 0

def phaseAdd (a b : Fin 4) (e : Bool) : Fin 4 := Fin.ofNat 4 (a.val+b.val+2*(if e then 1 else 0))

theorem phase_correlation : ∀ (a b : Fin 4) (e : Bool),
    re a*re (phaseAdd a b e)+im a*im (phaseAdd a b e)=re b*sign e := by decide

private theorem sum_filter (l : List α) (p : α → Bool) (f : α → Int) :
    sumF l (fun a => if p a then f a else 0) = sumF (l.filter p) f := by
  induction l with
  | nil => rfl
  | cons a l ih => cases ha : p a <;> simp [sumF, ha] at * <;> omega

-- Main statement: exact unnormalized squared Gauss-sum magnitude equals
-- 2^k times the real phase sum over the actual polar radical.
theorem gauss_norm_square (k : Nat) (q : BitVec k → Fin 4) (B : BitVec k → BitVec k → Bool)
    (refinePhase : ∀ x y, q (x ^^^ y)=phaseAdd (q x) (q y) (B x y))
    (lin : ∀ x y v, B (x ^^^ y) v=Bool.xor (B x v) (B y v)) :
    (sumF (messages k) (fun x => re (q x)))^2+(sumF (messages k) (fun x => im (q x)))^2 =
      (2^k : Nat)*sumF ((messages k).filter (radicalFlag k B)) (fun x => re (q x)) := by
  let l := messages k
  let r := fun x => re (q x)
  let j := fun x => im (q x)
  let C := fun x y => r x*r (x ^^^ y)+j x*j (x ^^^ y)
  have h1 : sumF l (fun x => sumF l (C x)) = (sumF l r)^2+(sumF l j)^2 := by
    have h : ∀ x ∈ l, sumF l (C x)=r x*sumF l r+j x*sumF l j := by
      intro x _
      simp only [C, sf_add, sf_mul]
      have hr : sumF l (fun a => r (x ^^^ a)) = sumF l r := by
        change sumF (messages k) (fun a => r (x ^^^ a)) = sumF (messages k) r
        simpa only [BitVec.xor_comm x] using sum_translate k x r
      have hj : sumF l (fun a => j (x ^^^ a)) = sumF l j := by
        change sumF (messages k) (fun a => j (x ^^^ a)) = sumF (messages k) j
        simpa only [BitVec.xor_comm x] using sum_translate k x j
      rw [hr,hj]
    rw [sf_congr l _ _ h, sf_add]
    have hr := sf_congr l (fun x => r x*sumF l r) (fun x => sumF l r*r x) (fun x _ => Int.mul_comm _ _)
    have hj := sf_congr l (fun x => j x*sumF l j) (fun x => sumF l j*j x) (fun x _ => Int.mul_comm _ _)
    rw [hr,hj,sf_mul,sf_mul]
    simp [Int.pow_succ]
  have h2 : sumF l (fun x => sumF l (C x)) = sumF l (fun y => r y*sumF l (fun x => sign (B x y))) := by
    rw [sf_swap]
    apply sf_congr
    intro y _
    rw [← sf_mul]
    apply sf_congr
    intro x _
    simp only [C, r, j, refinePhase]
    exact phase_correlation (q x) (q y) (B x y)
  have h3 : sumF l (fun y => r y*sumF l (fun x => sign (B x y))) =
      (2^k : Nat)*sumF (l.filter (radicalFlag k B)) r := by
    have h : ∀ y ∈ l, r y*sumF l (fun x => sign (B x y)) = (2^k : Nat)*(if radicalFlag k B y then r y else 0) := by
      intro y _
      rw [polar_character_sum k B lin]
      cases radicalFlag k B y <;> simp [Int.mul_comm]
    rw [sf_congr l _ _ h, sf_mul, sum_filter]
  exact h1.symm.trans (h2.trans h3)

-- A trivial radical phase gives the full cardinality factor.
theorem gauss_norm_trivial_radical (k : Nat) (q : BitVec k → Fin 4) (B : BitVec k → BitVec k → Bool)
    (refinePhase : ∀ x y, q (x ^^^ y)=phaseAdd (q x) (q y) (B x y))
    (lin : ∀ x y v, B (x ^^^ y) v=Bool.xor (B x v) (B y v))
    (triv : ∀ v, radicalFlag k B v=true → q v=0) :
    (sumF (messages k) (fun x => re (q x)))^2+(sumF (messages k) (fun x => im (q x)))^2 =
      (2^k : Nat)*(((messages k).filter (radicalFlag k B)).length : Int) := by
  rw [gauss_norm_square k q B refinePhase lin]
  have he := sf_congr ((messages k).filter (radicalFlag k B)) (fun v => re (q v)) (fun _ => 1) (by
    intro v hv; rw [triv v (List.mem_filter.mp hv).2]; rfl)
  rw [he,sf_const]; simp

private theorem radical_xor (k : Nat) (B : BitVec k → BitVec k → Bool)
    (linR : ∀ u v w, B u (v ^^^ w)=Bool.xor (B u v) (B u w))
    (v w : BitVec k) (hv : radicalFlag k B v=true) (hw : radicalFlag k B w=true) :
    radicalFlag k B (v ^^^ w)=true := by
  apply (radicalFlag_iff k B _).mpr
  intro u
  rw [linR, (radicalFlag_iff k B v).mp hv u, (radicalFlag_iff k B w).mp hw u]
  decide

theorem radical_translate_perm (k : Nat) (B : BitVec k → BitVec k → Bool)
    (linR : ∀ u v w, B u (v ^^^ w)=Bool.xor (B u v) (B u w))
    (w : BitVec k) (hw : radicalFlag k B w=true) :
    (((messages k).filter (radicalFlag k B)).map (fun v => v ^^^ w)).Perm
      ((messages k).filter (radicalFlag k B)) := by
  let l := (messages k).filter (radicalFlag k B)
  have hn : l.Nodup := (messages_nodup k).filter _
  apply (List.perm_ext_iff_of_nodup (nodup_map_inj _ (fun a b h => (BitVec.xor_left_inj w).mp h) _ hn) hn).mpr
  intro v
  constructor
  · intro h
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp h
    have hx' := (List.mem_filter.mp hx).2
    exact List.mem_filter.mpr ⟨messages_mem k _,radical_xor k B linR x w hx' hw⟩
  · intro h
    exact List.mem_map.mpr ⟨v ^^^ w,List.mem_filter.mpr ⟨messages_mem k _,radical_xor k B linR v w (List.mem_filter.mp h).2 hw⟩,by simp [BitVec.xor_assoc]⟩

theorem phase_neg : ∀ a : Fin 4, re (phaseAdd a 2 false)= -re a := by decide

-- A radical element of phase -1 forces the entire Gauss sum to vanish.
theorem gauss_norm_nontrivial_radical (k : Nat) (q : BitVec k → Fin 4) (B : BitVec k → BitVec k → Bool)
    (refinePhase : ∀ x y, q (x ^^^ y)=phaseAdd (q x) (q y) (B x y))
    (lin : ∀ x y v, B (x ^^^ y) v=Bool.xor (B x v) (B y v))
    (linR : ∀ u v w, B u (v ^^^ w)=Bool.xor (B u v) (B u w))
    (w : BitVec k) (hw : radicalFlag k B w=true) (hq : q w=2) :
    (sumF (messages k) (fun x => re (q x)))^2+(sumF (messages k) (fun x => im (q x)))^2 = 0 := by
  rw [gauss_norm_square k q B refinePhase lin]
  let l := (messages k).filter (radicalFlag k B)
  let r := fun v => re (q v)
  have ht : sumF l (fun v => r (v ^^^ w)) = sumF l r := by
    have h := sf_perm r (radical_translate_perm k B linR w hw)
    simpa [sumF, List.map_map, Function.comp_def, l] using h
  have he := sf_congr l (fun v => r (v ^^^ w)) (fun v => (-1:Int)*r v) (by
    intro v _
    simp only [r, refinePhase, hq, (radicalFlag_iff k B w).mp hw v, phase_neg]
    omega)
  rw [sf_mul] at he
  have hz : sumF l r=0 := by omega
  change (↑(2^k : Nat) : Int)*sumF l r = 0
  rw [hz]; simp

private theorem phase_zero_or_two : ∀ a : Fin 4,
    phaseAdd a a false=0 → a=0 ∨ a=2 := by decide

-- The hypotheses of a quadratic refinement with q(0)=0 imply that
-- the preceding two cases exhaust every possible radical phase.
theorem gauss_norm_dichotomy (k : Nat) (q : BitVec k → Fin 4) (B : BitVec k → BitVec k → Bool)
    (q0 : q 0=0)
    (refinePhase : ∀ x y, q (x ^^^ y)=phaseAdd (q x) (q y) (B x y))
    (lin : ∀ x y v, B (x ^^^ y) v=Bool.xor (B x v) (B y v))
    (linR : ∀ u v w, B u (v ^^^ w)=Bool.xor (B u v) (B u w)) :
    let N := (sumF (messages k) (fun x => re (q x)))^2+(sumF (messages k) (fun x => im (q x)))^2
    (∀ v, radicalFlag k B v=true → q v=0) ∧ N=(2^k : Nat)*(((messages k).filter (radicalFlag k B)).length : Int)
      ∨ (∃ w, radicalFlag k B w=true ∧ q w=2) ∧ N=0 := by
  classical
  dsimp only
  by_cases h : ∀ v, radicalFlag k B v=true → q v=0
  · exact Or.inl ⟨h,gauss_norm_trivial_radical k q B refinePhase lin h⟩
  · have hh : ∃ v, radicalFlag k B v=true ∧ q v≠0 := by
      obtain ⟨v,hv⟩ := Classical.not_forall.mp h
      have hr : radicalFlag k B v=true := Classical.byContradiction (fun hn => hv (fun hr => False.elim (hn hr)))
      exact ⟨v,hr,fun hq => hv (fun _ => hq)⟩
    obtain ⟨w,hw,hq⟩ := hh
    have he := refinePhase w w
    rw [BitVec.xor_self,(radicalFlag_iff k B w).mp hw w] at he
    change q (0 : BitVec k) = _ at he
    rw [q0] at he
    have h2 := (phase_zero_or_two (q w) he.symm).resolve_left hq
    exact Or.inr ⟨⟨w,hw,h2⟩,gauss_norm_nontrivial_radical k q B refinePhase lin linR w hw h2⟩

end CodeGauss112

#print axioms CodeGauss112.messages_length
#print axioms CodeGauss112.messages_mem
#print axioms CodeGauss112.messages_nodup
#print axioms CodeGauss112.xor_translate_perm
#print axioms CodeGauss112.sum_translate
#print axioms CodeGauss112.sign_xor
#print axioms CodeGauss112.character_cancel
#print axioms CodeGauss112.radicalFlag_iff
#print axioms CodeGauss112.polar_character_sum
#print axioms CodeGauss112.phase_correlation
#print axioms CodeGauss112.gauss_norm_square
#print axioms CodeGauss112.gauss_norm_trivial_radical
#print axioms CodeGauss112.radical_translate_perm
#print axioms CodeGauss112.phase_neg
#print axioms CodeGauss112.gauss_norm_nontrivial_radical
#print axioms CodeGauss112.gauss_norm_dichotomy
