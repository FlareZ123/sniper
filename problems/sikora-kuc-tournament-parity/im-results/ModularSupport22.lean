import Std
namespace ModularSupport22

def sumOver (l : List Nat) (f : Nat → Int) : Int := (l.map f).sum

def row (l : List Nat) (C : Nat → Nat → Int) (s : Nat → Int) (i : Nat) : Int :=
  sumOver l (fun j => C i j * s j)

def total (l : List Nat) (s : Nat → Int) := sumOver l s

def Afrom (B : Nat → Nat → Int) (i j : Nat) : Int :=
  if i=j then 0 else 1-2*B i j

def Cfrom (B : Nat → Nat → Int) (i j : Nat) : Int :=
  (if i=j then 1 else 0) + B i j

private theorem sum_congr (l : List Nat) (f g : Nat → Int)
    (h : ∀ i ∈ l, f i = g i) : sumOver l f = sumOver l g := by
  unfold sumOver
  rw [List.map_congr_left h]

private theorem sum_add (l : List Nat) (f g : Nat → Int) :
    sumOver l (fun i=>f i + g i) = sumOver l f + sumOver l g := by
  induction l with
  | nil => simp [sumOver]
  | cons a l ih =>
    simp only [sumOver,List.map_cons,List.sum_cons] at *
    omega

private theorem sum_mul (l : List Nat) (a : Int) (f : Nat → Int) :
    sumOver l (fun i=>a*f i) = a*sumOver l f := by
  induction l with
  | nil => simp [sumOver]
  | cons j l ih =>
    simp only [sumOver,List.map_cons,List.sum_cons,Int.mul_add] at *
    rw [ih]

private theorem sum_sub (l : List Nat) (f g : Nat → Int) :
    sumOver l (fun i=>f i-g i) = sumOver l f-sumOver l g := by
  induction l with
  | nil => simp [sumOver]
  | cons a l ih =>
    simp only [sumOver,List.map_cons,List.sum_cons] at *
    omega

private theorem sum_delta (l : List Nat) (i : Nat) (a : Int)
    (hn : l.Nodup) (hi : i∈l) : sumOver l (fun j=>if i=j then a else 0)=a := by
  induction l with
  | nil => simp at hi
  | cons j l ih =>
    have hnd := List.nodup_cons.mp hn
    rcases List.mem_cons.mp hi with rfl | hit
    · have hzero := sum_congr l (fun j=>if i=j then a else 0) (fun _=>0) (by
        intro k hk
        have hn : i≠k := by intro he; subst k; exact hnd.1 hk
        simp [hn])
      have hz : sumOver l (fun _=>0)=0 := by
        have hh := sum_mul l 0 (fun _=>0)
        simpa using hh
      simp [sumOver] at hzero hz ⊢
      omega
    · have hne : i≠j := by intro he; subst j; exact hnd.1 hit
      simpa [sumOver,hne] using ih hnd.2 hit

private theorem sum_mod2 (l : List Nat) (f g : Nat → Int)
    (h : ∀ i ∈ l, f i % 2 = g i % 2) : sumOver l f % 2 = sumOver l g % 2 := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have ha := h a (by simp)
    have ht := ih (fun i hi => h i (by simp [hi]))
    simp only [sumOver,List.map_cons,List.sum_cons] at *
    rw [Int.add_emod (f a), Int.add_emod (g a), ha, ht]

theorem sign_row (l : List Nat) (B : Nat → Nat → Int) (s : Nat → Int) (i : Nat)
    (hn : l.Nodup) (hi : i∈l) (hd : B i i=0) :
    row l (Afrom B) s i = total l s - s i - 2*row l B s i := by
  unfold row total
  rw [sum_congr l (fun j=>Afrom B i j*s j)
    (fun j=> (s j - (if i=j then s i else 0)) - 2*(B i j*s j))]
  · rw [sum_sub, sum_sub, sum_delta _ _ _ hn hi, sum_mul]
  · intro j hj
    by_cases h : i=j
    · subst j; simp [Afrom, hd]
    · simp [Afrom,h,Int.sub_mul,Int.mul_assoc]

theorem binary_row (l : List Nat) (B : Nat → Nat → Int) (s : Nat → Int) (i : Nat)
    (hn : l.Nodup) (hi : i∈l) : row l (Cfrom B) s i = s i + row l B s i := by
  unfold row Cfrom
  simp only [Int.add_mul]
  rw [sum_add]
  congr 1
  rw [sum_congr l (fun j=>(if i=j then 1 else 0)*s j) (fun j=>if i=j then s i else 0)]
  · exact sum_delta _ _ _ hn hi
  · intro j hj; by_cases h : i=j <;> simp [h]

-- The literal row congruences defining a modular support on an odd subset.
-- The assumption that s is a 0/1 indicator is only needed to interpret it as a subset.
theorem modular_iff_binary (l : List Nat) (B : Nat → Nat → Int) (s : Nat → Int)
    (hn : l.Nodup) (hd : ∀ i∈l, B i i=0) (hodd : total l s%2=1) :
    (∀ i∈l, row l (Afrom B) s i % 4 = (s i-1)%4) ↔
    (∀ i∈l, row l (Cfrom B) s i % 2 = ((total l s+1)/2)%2) := by
  constructor <;> intro h i hi
  · have hh := h i hi
    rw [sign_row l B s i hn hi (hd i hi)] at hh
    rw [binary_row l B s i hn hi]
    omega
  · have hh := h i hi
    rw [binary_row l B s i hn hi] at hh
    rw [sign_row l B s i hn hi (hd i hi)]
    omega

-- Adding integer row/column switching representatives gives the exact
-- affine map after reducing modulo two; the original diagonal is immaterial.
def switched (C : Nat → Nat → Int) (t : Nat → Int) (i j : Nat) := C i j+t i+t j

theorem switch_row (l : List Nat) (C : Nat → Nat → Int) (s t : Nat → Int) (i : Nat) :
    row l (switched C t) s i = row l C s i + t i*total l s + sumOver l (fun j=>t j*s j) := by
  unfold row switched total
  simp only [Int.add_mul]
  rw [sum_add, sum_add, sum_mul]

theorem switch_mod_odd (l : List Nat) (C : Nat → Nat → Int) (s t : Nat → Int) (i : Nat)
    (ho : total l s%2=1) :
    row l (switched C t) s i %2 =
      (row l C s i+t i+sumOver l (fun j=>t j*s j))%2 := by
  rw [switch_row]
  rw [Int.add_emod (row l C s i+t i*total l s), Int.add_emod (row l C s i+t i),
      Int.add_emod (row l C s i), Int.add_emod (row l C s i),Int.mul_emod,ho]
  simp

theorem switch_mod_even (l : List Nat) (C : Nat → Nat → Int) (s t : Nat → Int) (i : Nat)
    (he : total l s%2=0) :
    row l (switched C t) s i %2 =
      (row l C s i+sumOver l (fun j=>t j*s j))%2 := by
  rw [switch_row]
  rw [Int.add_emod (row l C s i+t i*total l s), Int.add_emod (row l C s i),
      Int.add_emod (row l C s i),Int.mul_emod,he]
  simp

private theorem sum_swap (l m : List Nat) (f : Nat → Nat → Int) :
    sumOver l (fun i=>sumOver m (fun j=>f i j)) =
      sumOver m (fun j=>sumOver l (fun i=>f i j)) := by
  induction l with
  | nil =>
    simp only [sumOver,List.map_nil,List.sum_nil]
    exact (by have h:=sum_mul m 0 (fun _=>0); simpa [sumOver] using h : ((m.map fun _=> (0:Int)).sum)=0).symm
  | cons a l ih =>
    have hh : sumOver (a::l) (fun i=>sumOver m (fun j=>f i j)) =
        sumOver m (fun j=>f a j)+sumOver l (fun i=>sumOver m (fun j=>f i j)) := rfl
    rw [hh,ih,←sum_add]
    rfl

def quad (l : List Nat) (C : Nat → Nat → Int) (s : Nat → Int) : Int :=
  sumOver l (fun i=>s i * row l C s i)

-- Literal tournament quadratic form. Both orientation directions must sum to 1;
-- diagonal is 1. This is the integer identity underlying the binary code.
theorem twice_quad (l : List Nat) (C : Nat → Nat → Int) (s : Nat → Int)
    (hn : l.Nodup) (hd : ∀ i∈l, C i i=1)
    (hs : ∀ i∈l, ∀ j∈l, i≠j → C i j+C j i=1)
    (hb : ∀ i∈l, s i=0 ∨ s i=1) :
    2*quad l C s = total l s * total l s + total l s := by
  have hq : quad l C s = sumOver l (fun i=>sumOver l (fun j=>s i*(C i j*s j))) := by
    unfold quad row
    apply sum_congr
    intro i hi
    exact (sum_mul l (s i) _).symm
  have htrans : quad l C s = sumOver l (fun i=>sumOver l (fun j=>s j*(C j i*s i))) := by
    rw [hq,sum_swap l l]
  have hadd : 2*quad l C s =
      sumOver l (fun i=>sumOver l (fun j=>s i*(C i j*s j)+s j*(C j i*s i))) := by
    conv => lhs; rw [show (2:Int)=1+1 from rfl, Int.add_mul,Int.one_mul]
    conv => lhs; lhs; rw [hq]
    conv => lhs; rhs; rw [htrans]
    rw [←sum_add]
    apply sum_congr
    intro i hi
    exact (sum_add l _ _).symm
  rw [hadd]
  have hr : ∀ i∈l, sumOver l (fun j=>s i*(C i j*s j)+s j*(C j i*s i)) =
      s i*total l s+s i := by
    intro i hi
    rw [sum_congr l _ (fun j=>s i*s j + (if i=j then s i else 0))]
    · rw [sum_add,sum_mul,sum_delta _ _ _ hn hi]
      rfl
    · intro j hj
      by_cases h : i=j
      · subst j
        rcases hb i hi with hz|ho
        · simp [hd i hi,hz]
        · simp [hd i hi,ho]
      · rw [if_neg h]
        have he : s i*(C i j*s j)+s j*(C j i*s i) = (C i j+C j i)*(s i*s j) := by
          rw [Int.add_mul]; ac_rfl
        rw [he,hs i hi j hj h]
        simp
  rw [sum_congr l _ _ hr,sum_add]
  unfold total
  rw [sum_congr l (fun i=>s i*sumOver l s) (fun i=>sumOver l s*s i) (by intro i hi; exact Int.mul_comm _ _), sum_mul]

-- An even binary vector with constant binary image has weight divisible by four.
theorem doubly_even (l : List Nat) (C : Nat → Nat → Int) (s : Nat → Int) (a : Int)
    (hn : l.Nodup) (hd : ∀ i∈l, C i i=1)
    (hs : ∀ i∈l, ∀ j∈l, i≠j → C i j+C j i=1)
    (hb : ∀ i∈l, s i=0 ∨ s i=1)
    (he : total l s%2=0) (hc : ∀ i∈l, row l C s i%2=a%2) : total l s%4=0 := by
  have hq := twice_quad l C s hn hd hs hb
  have hm := sum_mod2 l (fun i=>s i*row l C s i) (fun i=>a*s i) (by
    intro i hi
    rw [Int.mul_emod,Int.mul_emod a,hc i hi]
    ac_rfl)
  change quad l C s %2 = _ at hm
  rw [sum_mul] at hm
  change quad l C s%2=(a*total l s)%2 at hm
  rw [Int.mul_emod,he] at hm
  simp at hm
  have h4 : (2*quad l C s)%4=0 := by omega
  rw [hq] at h4
  rw [Int.add_emod,Int.mul_emod] at h4
  have hh : total l s%4=0 ∨ total l s%4=2 := by omega
  rcases hh with h|h <;> simp [h] at h4 ⊢

-- On an odd binary vector, the constant image determines its weight residue.
theorem odd_constant_residue (l : List Nat) (C : Nat → Nat → Int) (s : Nat → Int) (a : Int)
    (hn : l.Nodup) (hd : ∀ i∈l, C i i=1)
    (hs : ∀ i∈l, ∀ j∈l, i≠j → C i j+C j i=1)
    (hb : ∀ i∈l, s i=0 ∨ s i=1)
    (ho : total l s%2=1) (hc : ∀ i∈l, row l C s i%2=a%2) :
    a%2=((total l s+1)/2)%2 := by
  have hq := twice_quad l C s hn hd hs hb
  have hm := sum_mod2 l (fun i=>s i*row l C s i) (fun i=>a*s i) (by
    intro i hi
    rw [Int.mul_emod,Int.mul_emod a,hc i hi]
    ac_rfl)
  change quad l C s %2 = _ at hm
  rw [sum_mul] at hm
  change quad l C s%2=(a*total l s)%2 at hm
  rw [Int.mul_emod,ho] at hm
  simp at hm
  have h4 : (2*quad l C s)%4=(2*(a%2))%4 := by omega
  rw [hq,Int.add_emod,Int.mul_emod] at h4
  have hh : total l s%4=1 ∨ total l s%4=3 := by omega
  rcases hh with h|h <;> simp [h] at h4 <;> omega

#print axioms modular_iff_binary
#print axioms switch_mod_odd
#print axioms switch_mod_even
#print axioms twice_quad
#print axioms doubly_even
#print axioms odd_constant_residue
end ModularSupport22
