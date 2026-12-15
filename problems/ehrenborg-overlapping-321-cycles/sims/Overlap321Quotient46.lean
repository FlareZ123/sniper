import Std

set_option autoImplicit false
namespace Overlap321Quotient46

def Good (v : Nat → Int) (n : Nat) : Prop :=
  ∀ a b c, a<b → b<c → c<n → ¬ (v b<v a ∧ v c<v b)
def Distinct (v : Nat → Int) (n : Nat) : Prop :=
  ∀ a b, a<b → b<n → v a≠v b
def Source (v : Nat → Int) (n a : Nat) : Prop :=
  ∃ b, a<b ∧ b<n ∧ v b<v a
def Sink (v : Nat → Int) (n b : Nat) : Prop :=
  b<n ∧ ∃ a, a<b ∧ v b<v a

theorem sourceIncreasing (v : Nat → Int) (n a b : Nat)
    (good : Good v n) (dist : Distinct v n) (hab : a<b)
    (_sa : Source v n a) (sb : Source v n b) : v a<v b := by
  obtain ⟨c,hbc,hcn,hcb⟩ := sb
  have hd := dist a b hab (by omega)
  have hn := good a b c hab hbc hcn
  omega

theorem sinkIncreasing (v : Nat → Int) (n a b : Nat)
    (good : Good v n) (dist : Distinct v n) (hab : a<b)
    (sa : Sink v n a) (sb : Sink v n b) : v a<v b := by
  obtain ⟨han,c,hca,hac⟩ := sa
  have hbn := sb.1
  have hd := dist a b hab hbn
  have hn := good c a b hca hab hbn
  omega

theorem sinkNotSource (v : Nat → Int) (n a : Nat)
    (good : Good v n) (si : Sink v n a) : ¬ Source v n a := by
  intro ⟨b,hab,hbn,hba⟩
  obtain ⟨_,c,hca,hac⟩ := si
  exact good c a b hca hab hbn ⟨hac,hba⟩

theorem highIncreasing (v : Nat → Int) (n t a b : Nat)
    (good : Good v n) (dist : Distinct v n) (st : Sink v n t)
    (last : ∀ i, Sink v n i → i≤t)
    (hab : a<b) (hbn : b<n) (_ha : v t<v a) (hb : v t<v b) : v a<v b := by
  have hd := dist a b hab hbn
  by_cases h : v b<v a
  · have sb : Sink v n b := ⟨hbn,a,hab,h⟩
    have hbnd := last b sb
    by_cases hbt : b<t
    · have hinc := sinkIncreasing v n b t good dist hbt sb st
      omega
    · have e : b=t := by omega
      subst b
      omega
  · omega

theorem highAfterSink (v : Nat → Int) (n t b : Nat)
    (good : Good v n) (dist : Distinct v n) (st : Sink v n t)
    (htb : t<b) (hbn : b<n) : v t<v b := by
  have hd := dist t b htb hbn
  have hn := sinkNotSource v n t good st
  by_cases h : v b<v t
  · exact False.elim (hn ⟨b,htb,hbn,h⟩)
  · omega

-- The last source of the final sink is also the last source of ANY inversion.
theorem lastSourceOfLastSink (v : Nat → Int) (n t a : Nat)
    (good : Good v n) (dist : Distinct v n) (st : Sink v n t)
    (lastSink : ∀ i, Sink v n i → i≤t)
    (hat : a<t) (hinv : v t<v a)
    (lastSource : ∀ i, i<t → v t<v i → i≤a) :
    ∀ b, Source v n b → b≤a := by
  intro b sb
  by_cases hbt : b<t
  · by_cases hab : a<b
    · have sa : Source v n a := ⟨t,hat,st.1,hinv⟩
      have hinc := sourceIncreasing v n a b good dist hab sa sb
      have hbnd := lastSource b hbt (by omega)
      omega
    · omega
  · obtain ⟨c,hbc,hcn,hcb⟩ := sb
    have sc : Sink v n c := ⟨hcn,b,hbc,hcb⟩
    have hc := lastSink c sc
    omega

-- If the final source has gone, every remaining pair increases.
theorem expiration (v : Nat → Int) (n a k : Nat)
    (dist : Distinct v n) (last : ∀ b, Source v n b → b≤a)
    (gone : a<k) : ∀ b c, k≤b → b<c → c<n → v b<v c := by
  intro b c hb hbc hcn
  have hd := dist b c hbc hcn
  by_cases h : v c<v b
  · have hbnd := last b ⟨c,hbc,hcn,h⟩
    omega
  · omega

-- The only rank insertion restriction is to be above all existing sinks.
theorem allowedAppend (v : Nat → Int) (n : Nat) (x : Int)
    (newDistinct : ∀ b, b<n → v b≠x) :
    (∀ a b, a<b → b<n → ¬ (v b<v a ∧ x<v b)) ↔
    (∀ b, Sink v n b → v b<x) := by
  constructor
  · intro h b sb
    obtain ⟨hbn,a,hab,hba⟩ := sb
    have hd := newDistinct b hbn
    have hn := h a b hab hbn
    omega
  · intro h a b hab hbn bad
    have := h b ⟨hbn,a,hab,bad.1⟩
    have := bad.2
    omega

-- A low-low suffix inversion forbids every earlier high entry.  This is the
-- obstruction used in the exact rank count, with maxSink represented by t.
theorem lowInversionForbidsHigh (v : Nat → Int) (n t a b c : Nat)
    (good : Good v n) (hab : a<b) (hbc : b<c) (hcn : c<n)
    (low : v b≤v t) (inv : v c<v b) : v a≤v t := by
  by_cases h : v t<v a
  · exact False.elim (good a b c hab hbc hcn ⟨by omega,inv⟩)
  · omega

-- In fact the relative order of the last three entries is already encoded
-- by the high mask: any low-low inversion requires four distinct positions
-- at or after its first endpoint (the inversion endpoints, a high source
-- of the last sink, and the last sink itself).
theorem lowInversionNeedsFour (v : Nat → Int) (n t a b c : Nat)
    (good : Good v n) (_dist : Distinct v n)
    (st : Sink v n t) (after : ∀ i, t<i → i<n → v t<v i)
    (hat : a<t) (high : v t<v a)
    (hbc : b<c) (hcn : c<n) (lb : v b≤v t) (lc : v c≤v t)
    (inv : v c<v b) : b+3<n := by
  have hct : c<t := by
    by_cases h : t<c
    · have := after c h hcn
      omega
    · by_cases e : c=t
      · subst c
        omega
      · omega
  have hba : b<a := by
    by_cases h : a<b
    · have hn := lowInversionForbidsHigh v n t a b c good h hbc hcn lb inv
      omega
    · by_cases e : a=b
      · subst a
        omega
      · omega
  have hac : a≠c := by
    intro e
    subst a
    omega
  have htn := st.1
  omega

-- Abstract unique closed lifting: an iterate of a fiber map which is constant
-- has exactly one fixed point, even when the path is shorter than memory.
def iter {α : Type} (f : α → α) (k : Nat) (x : α) : α :=
  Nat.rec x (fun _ z => f z) k

theorem iterComm {α : Type} (f : α → α) (k : Nat) (x : α) :
    iter f k (f x)=f (iter f k x) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change f (iter f k (f x)) = f (f (iter f k x))
    rw [ih]

theorem iterFixed {α : Type} (f : α → α) (k : Nat) (x : α)
    (fixed : f x=x) : iter f k x=x := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change f (iter f k x)=x
    rw [ih,fixed]

theorem uniqueClosedLift {α : Type} (f : α → α) (k : Nat) (c : α)
    (constant : ∀ x, iter f k x=c) :
    f c=c ∧ ∀ x, f x=x → x=c := by
  constructor
  · have h := iterComm f k c
    rw [constant (f c),constant c] at h
    exact h.symm
  · intro x fx
    exact (iterFixed f k x fx).symm.trans (constant x)

-- Literal mask quotient.  Suffixes are produced by taking progressively more
-- low bits; duplicate suffix masks are removed before edge multiplicities.
def excluded (n : Nat) : List Nat := (List.range n).map (fun j => 2^j-1)
def states (n : Nat) : List Nat := (List.range (2^n)).filter (fun m => !(excluded n).contains m)
def canon (n m : Nat) : Nat := if (excluded n).contains m then 2^n-1 else m
def row (n m : Nat) : List Nat :=
  let suffixes := (((List.range (n+1)).map (fun j => m%(2^j))).eraseDups).filter (fun u => u != 0)
  canon n ((2*m+1)%(2^n)) :: suffixes.map (fun u => canon n ((2*u)%(2^n)))

def init (n start : Nat) : List Nat := (List.range (2^n)).map (fun i => if i=start then 1 else 0)
def step (n : Nat) (v : List Nat) : List Nat :=
  (List.range (2^n)).map fun j =>
    if !(states n).contains j then 0 else
      (states n).foldl (fun z i => z+v[i]!*(row n i).count j) 0
def paths (n start k : Nat) : List Nat := Nat.rec (init n start) (fun _ v => step n v) k
def trace (n k : Nat) : Nat := (states n).foldl (fun z i => z+(paths n i k)[i]!) 0
def detCheck (n : Nat) (a : List Int) : Bool :=
  let N := (states n).length
  a.length==N+1 && a[0]! == 1 &&
  (List.range N).all fun k =>
    let j := k+1
    (j:Int)*a[j]! + (List.range j).foldl (fun z i => z+(trace n (i+1):Int)*a[j-i-1]!) 0 == 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem smallQuotientDeterminants :
    detCheck 1 [1,-2]=true ∧ detCheck 2 [1,-1,-4]=true ∧
    detCheck 3 [1,-1,-2,-11,0,8]=true := by decide

#print axioms sourceIncreasing
#print axioms sinkIncreasing
#print axioms sinkNotSource
#print axioms highIncreasing
#print axioms highAfterSink
#print axioms lastSourceOfLastSink
#print axioms expiration
#print axioms allowedAppend
#print axioms lowInversionForbidsHigh
#print axioms lowInversionNeedsFour
#print axioms iterComm
#print axioms iterFixed
#print axioms uniqueClosedLift
#print axioms smallQuotientDeterminants
end Overlap321Quotient46
