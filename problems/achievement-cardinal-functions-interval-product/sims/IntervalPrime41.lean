import Std

set_option maxHeartbeats 0
namespace IntervalPrime41

-- A second independent coefficient calculation using labelled bit masks.
def pfx : List Nat := [2,2,2,2,2,5,5]
def maskSum (m : Nat) : Nat :=
  ((List.range 7).filter (fun i => m.testBit i)).foldl (fun s i => s + pfx[i]!) 0
def coeff (s : Nat) : Nat := ((List.range 128).filter (fun m => maskSum m == s)).length
def cs : List Nat := (List.range 21).map coeff
def sp : List Nat :=
  (List.range 257).filter (fun x => x != 0 &&
    (cs.contains x || (cs.map (2*·)).contains x ||
    (List.zipWith (·+·) (0::cs) (cs++[0])).contains x))
def M : List Nat := [1,2,4,5,10,12,15,20,22,25,40]

theorem coeff_exact : cs=[1,0,5,0,10,2,10,10,5,20,2,20,5,10,10,2,10,0,5,0,1] := by decide
theorem spectrum_exact : sp=M := by decide
theorem masks_bounded : (List.range 128).all (fun m => maskSum m ≤ 20) = true := by decide

theorem triple_bool : M.all (fun u => !(u>=2 && M.contains (u+1) &&
    (M.contains (2*u) || M.contains (2*u-1)))) = true := by decide

theorem no_interval_triple (u : Nat) (hu : 2≤u) (h : u∈M) (h' : u+1∈M) :
    2*u∉M ∧ 2*u-1∉M := by
  have t := List.all_eq_true.mp triple_bool u h
  simp [hu,h'] at t
  exact t

-- Generic exact characterization of a doubling product; the factor A
-- can be chosen to be all members whose double is also a member.
theorem doubling_iff (S : Nat → Prop) :
    (∃ A : Nat → Prop, ∀ x, S x ↔ A x ∨ ∃ a, A a ∧ x=2*a) ↔
    (∀ x, S x → S (2*x) ∨ ∃ a, S a ∧ x=2*a) := by
  constructor
  · rintro ⟨A,hA⟩ x hx
    rcases (hA x).mp hx with h|⟨a,ha,he⟩
    · exact Or.inl ((hA (2*x)).mpr (Or.inr ⟨x,h,rfl⟩))
    · exact Or.inr ⟨a,(hA a).mpr (Or.inl ha),he⟩
  · intro h
    refine ⟨fun x => S x ∧ S (2*x),?_⟩
    intro x
    constructor
    · intro hx
      rcases h x hx with hd|⟨a,ha,he⟩
      · exact Or.inl ⟨hx,hd⟩
      · exact Or.inr ⟨a,⟨ha,he ▸ hx⟩,he⟩
    · rintro (ha|⟨a,ha,he⟩)
      · exact ha.1
      · exact he.symm ▸ ha.2

-- Abstract prime-spectrum criterion, not merely an exclusion of {1,2}.
-- A product x above half the maximum which can only factor trivially
-- inside S forces one whole factor to be {1}.
theorem prime_of_large (S : Nat → Prop) (N t : Nat)
    (ht : S t) (hN : ∀ x, S x → x≤N) (hl : N<2*t)
    (hfactor : ∀ a b, S a → S b → a*b=t → a=1 ∨ b=1)
    (A B : Nat → Prop) (ha : A 1) (hb : B 1)
    (hApos : ∀ a, A a → 0<a) (hBpos : ∀ b, B b → 0<b)
    (hprod : ∀ x, S x ↔ ∃ a b, A a ∧ B b ∧ x=a*b) :
    (∀ a, A a → a=1) ∨ (∀ b, B b → b=1) := by
  have asub : ∀ a, A a → S a := fun a hx => (hprod a).mpr ⟨a,1,hx,hb,by simp⟩
  have bsub : ∀ b, B b → S b := fun b hx => (hprod b).mpr ⟨1,b,ha,hx,by simp⟩
  obtain ⟨a,b,ha',hb',he⟩ := (hprod t).mp ht
  rcases hfactor a b (asub a ha') (bsub b hb') he.symm with hea|heb
  · have hbt : B t := by
      rw [hea,Nat.one_mul] at he
      rw [he]
      exact hb'
    left
    intro x hx
    have hp := hN (x*t) ((hprod (x*t)).mpr ⟨x,t,hx,hbt,rfl⟩)
    by_cases hn : x=1
    · exact hn
    · have h2 : 2≤x := by have := hApos x hx; omega
      have := Nat.mul_le_mul_right t h2
      omega
  · have hat : A t := by
      rw [heb,Nat.mul_one] at he
      rw [he]
      exact ha'
    right
    intro x hx
    have hp := hN (t*x) ((hprod (t*x)).mpr ⟨t,x,hat,hx,rfl⟩)
    by_cases hn : x=1
    · exact hn
    · have h2 : 2≤x := by have := hBpos x hx; omega
      have := Nat.mul_le_mul_left t h2
      have heq : t*2=2*t := Nat.mul_comm _ _
      omega

theorem boundM : M.all (fun x => x≤40) = true := by decide
theorem factor22 : M.all (fun a => M.all (fun b => a*b != 22 || a==1 || b==1)) = true := by decide

theorem witness_prime (A B : Nat → Prop) (ha : A 1) (hb : B 1)
    (hApos : ∀ a, A a → 0<a) (hBpos : ∀ b, B b → 0<b)
    (hprod : ∀ x, x∈M ↔ ∃ a b, A a ∧ B b ∧ x=a*b) :
    (∀ a, A a → a=1) ∨ (∀ b, B b → b=1) := by
  apply prime_of_large (fun x => x∈M) 40 22 (by decide) _ (by decide) _ A B ha hb hApos hBpos hprod
  · intro x hx
    simpa using List.all_eq_true.mp boundM x hx
  · intro a b ha hb he
    have h := List.all_eq_true.mp (List.all_eq_true.mp factor22 a ha) b hb
    simpa [he] using h

#print axioms coeff_exact
#print axioms spectrum_exact
#print axioms masks_bounded
#print axioms no_interval_triple
#print axioms doubling_iff
#print axioms prime_of_large
#print axioms witness_prime
end IntervalPrime41
