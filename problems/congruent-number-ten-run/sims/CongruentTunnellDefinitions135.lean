import Std

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CongruentTunnell135

abbrev Triple := Int × Int × Int

abbrev NatEquation (n c x y z : Nat) : Prop :=
  2*x*x+y*y+c*z*z=n

abbrev IntEquation (n c : Nat) (t : Triple) : Prop :=
  2*t.1*t.1+t.2.1*t.2.1+(c : Int)*t.2.2*t.2.2=(n : Int)

def signChoices (a : Nat) : List Int :=
  if a=0 then [0] else [(a : Int),-(a : Int)]

def signTriples (x y z : Nat) : List Triple :=
  (signChoices x).flatMap fun a =>
    (signChoices y).flatMap fun b =>
      (signChoices z).map fun d => (a,b,d)

/-- Structural fuel avoids reducing well-founded recursion proofs in the kernel.
The interval shrinks strictly on every recursive branch. -/
def fastSqrtAux (n : Nat) : Nat → Nat → Nat → Nat
  | 0, lo, _ => lo
  | fuel+1, lo, hi =>
    if hi ≤ lo+1 then lo else
      let mid := (lo+hi)/2
      if mid*mid ≤ n then fastSqrtAux n fuel mid hi
      else fastSqrtAux n fuel lo mid

def fastSqrt (n : Nat) : Nat := fastSqrtAux n (n+1) 0 (n+1)

/-- Necessary quadratic-residue tests. Each mask is formally checked below;
passing these tests is never treated as sufficient for being a square. -/
def possibleSquare (m : Nat) : Bool :=
  (19 : Nat).testBit (m%8) &&
  (3 : Nat).testBit (m%3) &&
  (19 : Nat).testBit (m%5) &&
  (23 : Nat).testBit (m%7) &&
  (571 : Nat).testBit (m%11) &&
  (5659 : Nat).testBit (m%13)

theorem residue_test_of_check (p mask : Nat) (positive : 0 < p)
    (checked : (List.range p).all (fun r => mask.testBit ((r*r)%p))=true)
    (y : Nat) : mask.testBit ((y*y)%p)=true := by
  have h := (List.all_eq_true.mp checked) (y%p)
    (List.mem_range.mpr (Nat.mod_lt y positive))
  simpa only [Nat.mul_mod, Nat.mod_mod] using h

theorem possibleSquare_square (y : Nat) : possibleSquare (y*y)=true := by
  have h8 := residue_test_of_check 8 19 (by decide) (by decide +kernel) y
  have h3 := residue_test_of_check 3 3 (by decide) (by decide +kernel) y
  have h5 := residue_test_of_check 5 19 (by decide) (by decide +kernel) y
  have h7 := residue_test_of_check 7 23 (by decide) (by decide +kernel) y
  have h11 := residue_test_of_check 11 571 (by decide) (by decide +kernel) y
  have h13 := residue_test_of_check 13 5659 (by decide) (by decide +kernel) y
  unfold possibleSquare
  rw [h8,h3,h5,h7,h11,h13]
  rfl

def rootY (n c z x : Nat) : Nat :=
  let remainder := n-(2*x*x+c*z*z)
  if possibleSquare remainder then Nat.sqrt remainder else 0

/-- The full equation guard prevents truncated Nat subtraction from admitting
any spurious tuple when the removed terms exceed n. -/
def atomSolutions (n c z x : Nat) : List Triple :=
  let y := rootY n c z x
  if NatEquation n c x y z then signTriples x y z else []

/-- A uniform x bound; extra x candidates are harmless because of the guard. -/
def rowSolutions (n c z : Nat) : List Triple :=
  (List.range (Nat.sqrt (n/2)+1)).flatMap (atomSolutions n c z)

def solutionPrefix (n c : Nat) : Nat → List Triple
  | 0 => []
  | k+1 => solutionPrefix n c k ++ rowSolutions n c k

def solutionList (n c : Nat) : List Triple :=
  solutionPrefix n c (Nat.sqrt (n/c)+1)

/-- Accumulate already proved row lengths without reducing either list. -/
theorem prefix_length_next (n c k a b : Nat)
    (hp : (solutionPrefix n c k).length=a)
    (hr : (rowSolutions n c k).length=b) :
    (solutionPrefix n c (k+1)).length=a+b := by
  change (solutionPrefix n c k ++ rowSolutions n c k).length=a+b
  rw [List.length_append, hp, hr]

/-- Transport a closed certified range bound without normalizing the list. -/
theorem solutionList_length_of_prefix (n c k total : Nat)
    (hbound : Nat.sqrt (n/c)+1=k)
    (hprefix : (solutionPrefix n c k).length=total) :
    (solutionList n c).length=total := by
  unfold solutionList
  rw [hbound]
  exact hprefix

theorem mem_signChoices (i : Int) (a : Nat) :
    i ∈ signChoices a ↔ i.natAbs=a := by
  by_cases ha : a=0
  · subst a
    simp [signChoices, Int.natAbs_eq_zero]
  · simp [signChoices, ha, Int.natAbs_eq_iff]

theorem mem_signTriples (t : Triple) (x y z : Nat) :
    t ∈ signTriples x y z ↔
      t.1.natAbs=x ∧ t.2.1.natAbs=y ∧ t.2.2.natAbs=z := by
  rcases t with ⟨a,b,d⟩
  simp only [signTriples, List.mem_flatMap, List.mem_map, mem_signChoices, Prod.mk.injEq]
  constructor
  · rintro ⟨a1,ha1,a2,ha2,a3,ha3,h1,h2,h3⟩
    subst a1
    subst a2
    subst a3
    exact ⟨ha1,ha2,ha3⟩
  · rintro ⟨ha,hb,hd⟩
    exact ⟨a,ha,b,hb,d,hd,rfl,rfl,rfl⟩

theorem signTriples_nodup (x y z : Nat) : (signTriples x y z).Nodup := by
  by_cases hx : x=0 <;> by_cases hy : y=0 <;> by_cases hz : z=0 <;>
    simp [signTriples, signChoices, hx, hy, hz, List.nodup_cons, Prod.mk.injEq] <;> omega

theorem mem_atomSolutions (n c z x : Nat) (t : Triple) :
    t ∈ atomSolutions n c z x ↔
      NatEquation n c x (rootY n c z x) z ∧
      t.1.natAbs=x ∧ t.2.1.natAbs=rootY n c z x ∧ t.2.2.natAbs=z := by
  unfold atomSolutions
  dsimp only
  by_cases h : NatEquation n c x (rootY n c z x) z
  · rw [ite_eq_left h, mem_signTriples]
    exact ⟨fun habs => ⟨h, habs⟩, fun hs => hs.2⟩
  · rw [ite_eq_right h]
    constructor
    · intro hm
      cases hm
    · intro hs
      exact (h hs.1).elim

theorem atomSolutions_nodup (n c z x : Nat) :
    (atomSolutions n c z x).Nodup := by
  unfold atomSolutions
  dsimp only
  split <;> simp_all [signTriples_nodup]

theorem mem_rowSolutions (n c z : Nat) (t : Triple) :
    t ∈ rowSolutions n c z ↔
      ∃ x, x < Nat.sqrt (n/2)+1 ∧
      NatEquation n c x (rootY n c z x) z ∧
      t.1.natAbs=x ∧ t.2.1.natAbs=rootY n c z x ∧ t.2.2.natAbs=z := by
  simp only [rowSolutions, List.mem_flatMap, List.mem_range, mem_atomSolutions]

theorem prefix_eq_flatMap (n c k : Nat) :
    solutionPrefix n c k = (List.range k).flatMap (rowSolutions n c) := by
  induction k with
  | zero => simp [solutionPrefix]
  | succ k ih =>
      simp [solutionPrefix, ih, List.range_succ, List.flatMap_append]

theorem mem_solutionPrefix (n c k : Nat) (t : Triple) :
    t ∈ solutionPrefix n c k ↔ ∃ z, z < k ∧ t ∈ rowSolutions n c z := by
  rw [prefix_eq_flatMap]
  simp only [List.mem_flatMap, List.mem_range]

universe u

theorem flatMap_nodup_of_tag {α : Type u}
    (l : List Nat) (f : Nat → List α) (tag : α → Nat)
    (hl : l.Nodup) (hf : ∀ i ∈ l, (f i).Nodup)
    (htag : ∀ i ∈ l, ∀ a ∈ f i, tag a=i) :
    (l.flatMap f).Nodup := by
  apply List.pairwise_flatMap.mpr
  refine ⟨hf, ?_⟩
  exact List.Pairwise.imp_of_mem
    (fun {i j} hi hj hij a ha b hb hab =>
      hij ((htag i hi a ha).symm.trans ((congrArg tag hab).trans (htag j hj b hb))))
    hl

theorem rowSolutions_nodup (n c z : Nat) :
    (rowSolutions n c z).Nodup := by
  apply flatMap_nodup_of_tag (List.range (Nat.sqrt (n/2)+1))
    (atomSolutions n c z) (fun t => t.1.natAbs) List.nodup_range
  · intro x _
    exact atomSolutions_nodup n c z x
  · intro x _ t ht
    exact (mem_atomSolutions n c z x t).mp ht |>.2.1

theorem solutionList_nodup (n c : Nat) : (solutionList n c).Nodup := by
  unfold solutionList
  rw [prefix_eq_flatMap]
  apply flatMap_nodup_of_tag (List.range (Nat.sqrt (n/c)+1))
    (rowSolutions n c) (fun t => t.2.2.natAbs) List.nodup_range
  · intro z _
    exact rowSolutions_nodup n c z
  · intro z _ t ht
    obtain ⟨x,hx,heq,ha,hb,hz⟩ := (mem_rowSolutions n c z t).mp ht
    exact hz

theorem le_sqrt_of_square_le (x n : Nat) (hsquare : x*x ≤ n) :
    x ≤ Nat.sqrt n := by
  by_cases h : x ≤ Nat.sqrt n
  · exact h
  · have hge : Nat.sqrt n+1 ≤ x := by omega
    have hmul := Nat.mul_le_mul hge hge
    have hsqrt : n < (Nat.sqrt n+1)*(Nat.sqrt n+1) := by
      simpa only [Nat.succ_eq_add_one] using Nat.lt_succ_sqrt n
    omega

theorem sqrt_of_square (x n : Nat) (heq : x*x=n) :
    Nat.sqrt n=x := by
  apply Nat.le_antisymm
  · by_cases h : Nat.sqrt n ≤ x
    · exact h
    · have hlt : x < Nat.sqrt n := by omega
      have hmul := Nat.mul_self_lt_mul_self hlt
      have hsqrt := Nat.sqrt_le n
      omega
  · exact le_sqrt_of_square_le x n (Nat.le_of_eq heq)

theorem fastSqrtAux_bounds (n fuel lo hi : Nat)
    (hlo : lo*lo ≤ n) (hhi : n < hi*hi) (hlt : lo < hi)
    (hwidth : hi-lo ≤ fuel+1) :
    let r := fastSqrtAux n fuel lo hi
    r*r ≤ n ∧ n < (r+1)*(r+1) := by
  dsimp only
  induction fuel generalizing lo hi with
  | zero =>
    have heq : hi=lo+1 := by omega
    change lo*lo ≤ n ∧ n < (lo+1)*(lo+1)
    exact ⟨hlo, by simpa only [heq] using hhi⟩
  | succ fuel ih =>
    by_cases hstop : hi ≤ lo+1
    · have heq : hi=lo+1 := by omega
      have hvalue : fastSqrtAux n (fuel+1) lo hi=lo := by
        rw [fastSqrtAux, ite_eq_left hstop]
      rw [hvalue]
      exact ⟨hlo, by simpa only [heq] using hhi⟩
    · let mid := (lo+hi)/2
      have hmidlo : lo < mid := by dsimp only [mid]; omega
      have hmidhi : mid < hi := by dsimp only [mid]; omega
      by_cases hmid : mid*mid ≤ n
      · have hvalue : fastSqrtAux n (fuel+1) lo hi=fastSqrtAux n fuel mid hi := by
          rw [fastSqrtAux, ite_eq_right hstop]
          dsimp only
          rw [ite_eq_left hmid]
        rw [hvalue]
        exact ih mid hi hmid hhi hmidhi (by omega)
      · have hvalue : fastSqrtAux n (fuel+1) lo hi=fastSqrtAux n fuel lo mid := by
          rw [fastSqrtAux, ite_eq_right hstop]
          dsimp only
          rw [ite_eq_right hmid]
        rw [hvalue]
        exact ih lo mid hlo (by omega) hmidlo (by omega)

/-- The fast implementation is equal to the standard floor square root for
every natural number, including zero; no bound or computational assumption. -/
theorem fastSqrt_eq_sqrt (n : Nat) : fastSqrt n=Nat.sqrt n := by
  have hhi : n < (n+1)*(n+1) := by
    have hmul := Nat.mul_le_mul_left (n+1) (show 1 ≤ n+1 by omega)
    simp only [Nat.mul_one] at hmul
    omega
  have h := fastSqrtAux_bounds n (n+1) 0 (n+1) (by omega) hhi (by omega) (by omega)
  change fastSqrt n*fastSqrt n ≤ n ∧ n < (fastSqrt n+1)*(fastSqrt n+1) at h
  apply Nat.le_antisymm
  · exact le_sqrt_of_square_le (fastSqrt n) n h.1
  · by_cases hle : Nat.sqrt n ≤ fastSqrt n
    · exact hle
    · have hge : fastSqrt n+1 ≤ Nat.sqrt n := by omega
      have hmul := Nat.mul_le_mul hge hge
      have hsqrt := Nat.sqrt_le n
      omega

theorem natural_solution_bounds (n c x y z : Nat) (positive : 0 < c)
    (heq : NatEquation n c x y z) :
    x < Nat.sqrt (n/2)+1 ∧ z < Nat.sqrt (n/c)+1 ∧ rootY n c z x=y := by
  unfold NatEquation at heq
  have heq' : 2*(x*x)+y*y+c*(z*z)=n := by simpa only [Nat.mul_assoc] using heq
  have hxraw : 2*(x*x) ≤ n := by omega
  have hzraw : c*(z*z) ≤ n := by omega
  have hxdiv : x*x ≤ n/2 :=
    (Nat.le_div_iff_mul_le (by decide : 0 < 2)).mpr (by simpa only [Nat.mul_comm] using hxraw)
  have hzdiv : z*z ≤ n/c :=
    (Nat.le_div_iff_mul_le positive).mpr (by simpa only [Nat.mul_comm] using hzraw)
  have hx := le_sqrt_of_square_le x (n/2) hxdiv
  have hz := le_sqrt_of_square_le z (n/c) hzdiv
  have hy : y*y=n-(2*x*x+c*z*z) := by omega
  refine ⟨by omega, by omega, ?_⟩
  have hres : possibleSquare (n-(2*x*x+c*z*z))=true := by
    rw [← hy]
    exact possibleSquare_square y
  change (if possibleSquare (n-(2*x*x+c*z*z)) then
    Nat.sqrt (n-(2*x*x+c*z*z)) else 0)=y
  rw [hres]
  exact sqrt_of_square y _ hy

theorem integer_equation_iff (n c : Nat) (t : Triple) :
    IntEquation n c t ↔ NatEquation n c t.1.natAbs t.2.1.natAbs t.2.2.natAbs := by
  rcases t with ⟨x,y,z⟩
  unfold IntEquation NatEquation
  dsimp
  have hcast :
      ((2*x.natAbs*x.natAbs+y.natAbs*y.natAbs+c*z.natAbs*z.natAbs : Nat) : Int) =
      2*x*x+y*y+(c : Int)*z*z := by
    simp only [Int.natCast_add, Int.natCast_mul, Int.mul_assoc, Int.natAbs_mul_self']
    rfl
  rw [← hcast]
  exact Int.ofNat_inj

/-- Completeness and soundness for every signed integer triple; positivity of
c is the hypothesis needed to obtain a finite z bound. -/
theorem mem_solutionList_iff (n c : Nat) (positive : 0 < c) (t : Triple) :
    t ∈ solutionList n c ↔ IntEquation n c t := by
  rw [integer_equation_iff]
  unfold solutionList
  constructor
  · intro ht
    obtain ⟨z,hz,hrow⟩ := (mem_solutionPrefix n c (Nat.sqrt (n/c)+1) t).mp ht
    obtain ⟨x,hx,heq,ha,hb,hzabs⟩ := (mem_rowSolutions n c z t).mp hrow
    simpa only [ha,hb,hzabs] using heq
  · intro heq
    have hbounds := natural_solution_bounds n c t.1.natAbs t.2.1.natAbs t.2.2.natAbs positive heq
    apply (mem_solutionPrefix n c (Nat.sqrt (n/c)+1) t).mpr
    refine ⟨t.2.2.natAbs, hbounds.2.1, ?_⟩
    apply (mem_rowSolutions n c t.2.2.natAbs t).mpr
    refine ⟨t.1.natAbs, hbounds.1, ?_, rfl, hbounds.2.2.symm, rfl⟩
    simpa only [hbounds.2.2] using heq

/-- Together with the length certificates, this records that each actual
integer solution is counted once and every other triple is counted zero times. -/
theorem solutionList_multiplicity (n c : Nat) (positive : 0 < c) (t : Triple) :
    (solutionList n c).count t = if IntEquation n c t then 1 else 0 := by
  rw [(solutionList_nodup n c).count]
  simp only [mem_solutionList_iff n c positive t]

#print axioms solutionList_nodup
#print axioms fastSqrt_eq_sqrt
#print axioms possibleSquare_square
#print axioms mem_solutionList_iff
#print axioms solutionList_multiplicity

end CongruentTunnell135
