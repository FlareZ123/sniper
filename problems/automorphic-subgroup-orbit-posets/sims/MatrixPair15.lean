import Std
import Std.Tactic

/-!
All-prime modular core of the two-matrix marked-pair construction.
Matrix products are actual finite dot products over natural-number lifts.
The final theorem starts with the literal four generator-coordinate layer
congruences (with arbitrary higher-valuation tails), not with the desired
simultaneous-intertwining conclusion. The finite-group correspondence,
strict embeddings and count theorem remain analytic.

The general leading-layer cancellation proof is adapted from the repository's
OrbitPrime15.lean, fetched at blob aee95547b20f135dd147b1f91ebf82c3cbf99dcf.
-/

namespace MatrixPair15

def evalTerms (p : Nat) (ts : List (Nat × Nat)) : Nat :=
  ts.foldr (fun t rest => p^t.1*t.2+rest) 0

theorem tail_dvd (p k : Nat) (ts : List (Nat × Nat))
    (h : ∀ t ∈ ts, k≤t.1) : p^k ∣ evalTerms p ts := by
  induction ts with
  | nil => simp [evalTerms]
  | cons t ts ih =>
    have ht : k≤t.1 := h t (List.mem_cons_self)
    have hr : ∀ t ∈ ts,k≤t.1 := fun t ht=>h t (List.mem_cons_of_mem _ ht)
    simp only [evalTerms,List.foldr_cons]
    exact Nat.dvd_add (Nat.dvd_mul_right_of_dvd (Nat.pow_dvd_pow p ht) t.2) (ih hr)

theorem leading_eq {p n k A B : Nat} (hp : 0<p) (hk : k<n)
    (ts us : List (Nat × Nat)) (ht : ∀ t ∈ ts,k+1≤t.1) (hu : ∀ t ∈ us,k+1≤t.1)
    (eq : (p^k*A+evalTerms p ts)%p^n = (p^k*B+evalTerms p us)%p^n) : A%p=B%p := by
  have hdiv : p^(k+1) ∣ p^n := Nat.pow_dvd_pow p (by omega)
  have he := congrArg (fun z : Nat => z % p^(k+1)) eq
  simp only [Nat.mod_mod_of_dvd _ hdiv] at he
  have htz : evalTerms p ts % p^(k+1)=0 := Nat.mod_eq_zero_of_dvd (tail_dvd p (k+1) ts ht)
  have huz : evalTerms p us % p^(k+1)=0 := Nat.mod_eq_zero_of_dvd (tail_dvd p (k+1) us hu)
  have left : (p^k*A+evalTerms p ts)%p^(k+1) = (p^k*A)%p^(k+1) := by
    rw [Nat.add_mod,htz]
    simp
  have right : (p^k*B+evalTerms p us)%p^(k+1) = (p^k*B)%p^(k+1) := by
    rw [Nat.add_mod,huz]
    simp
  rw [left,right] at he
  rw [Nat.pow_succ, Nat.mul_mod_mul_left, Nat.mul_mod_mul_left] at he
  exact Nat.eq_of_mul_eq_mul_left (Nat.pow_pos hp) he

def Layer (p n k a b : Nat) : Prop :=
  ∃ x y : Nat, (p^k*a+p^(k+1)*x)%p^n=(p^k*b+p^(k+1)*y)%p^n

theorem layer_residue {p n k a b : Nat} (hp : 0<p) (hk : k<n)
    (h : Layer p n k a b) : a%p=b%p := by
  obtain ⟨x,y,h⟩ := h
  apply leading_eq hp hk [(k+1,x)] [(k+1,y)]
  · simp
  · simp
  · simpa [evalTerms] using h

theorem add_cancel_mod {p a x y : Nat}
    (h : (a+x)%p=(a+y)%p) : x%p=y%p := by
  have hi := congrArg (fun z : Nat => (z : Int)) h
  simp only [Int.natCast_emod,Int.natCast_add] at hi
  have hr := Int.emod_add_cancel_left.mp hi
  exact Int.ofNat_inj.mp hr

def Mat (n m : Nat) := Fin n → Fin m → Nat
def zero {n m : Nat} : Mat n m := fun _ _ => 0
def add {n m : Nat} (a b : Mat n m) : Mat n m := fun i j => a i j+b i j
def mul {n k m : Nat} (a : Mat n k) (b : Mat k m) : Mat n m :=
  fun i j => ((List.finRange k).map (fun h => a i h*b h j)).sum
def EqMod (p : Nat) {n m : Nat} (a b : Mat n m) : Prop :=
  ∀ i j, a i j%p=b i j%p

theorem sum_mod_congr {α : Type} (p : Nat) (l : List α) (f g : α → Nat)
    (h : ∀ x ∈ l, f x%p=g x%p) : (l.map f).sum%p=(l.map g).sum%p := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [List.map_cons,List.sum_cons]
    calc
      _ = (f a%p+(l.map f).sum%p)%p := Nat.add_mod ..
      _ = (g a%p+(l.map g).sum%p)%p := by
        rw [h a (by simp),ih (fun x hx=>h x (by simp [hx]))]
      _ = _ := (Nat.add_mod ..).symm

theorem add_congr {p n m : Nat} {a aa b bb : Mat n m}
    (ha : EqMod p a aa) (hb : EqMod p b bb) : EqMod p (add a b) (add aa bb) := by
  intro i j
  simp only [add]
  calc
    _ = (a i j%p+b i j%p)%p := Nat.add_mod ..
    _ = (aa i j%p+bb i j%p)%p := by rw [ha i j,hb i j]
    _ = _ := (Nat.add_mod ..).symm

theorem mul_congr {p n k m : Nat} {a aa : Mat n k} {b bb : Mat k m}
    (ha : EqMod p a aa) (hb : EqMod p b bb) : EqMod p (mul a b) (mul aa bb) := by
  intro i j
  apply sum_mod_congr
  intro h _
  calc
    _ = (a i h%p*(b h j%p))%p := Nat.mul_mod ..
    _ = (aa i h%p*(bb h j%p))%p := by rw [ha i h,hb h j]
    _ = _ := (Nat.mul_mod ..).symm

theorem sum_zero {α : Type} (l : List α) : (l.map (fun _=>0 : α→Nat)).sum=0 := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [List.map_cons,List.sum_cons,ih,Nat.zero_add]

theorem mul_zero {n k m : Nat} (a : Mat n k) : mul a (zero : Mat k m)=zero := by
  funext i j
  simp only [mul,zero,Nat.mul_zero]
  exact sum_zero _

theorem zero_mul {n k m : Nat} (a : Mat k m) : mul (zero : Mat n k) a=zero := by
  funext i j
  simp only [mul,zero,Nat.zero_mul]
  exact sum_zero _

structure Blocks (n m : Nat) where
  tl : Mat n m
  tr : Mat n m
  bl : Mat n m
  br : Mat n m

def entry {n m : Nat} (a : Blocks n m) (r c : Bool) : Mat n m :=
  match r,c with
  | false,false => a.tl
  | false,true => a.tr
  | true,false => a.bl
  | true,true => a.br

def BlocksEqMod (p : Nat) {n m : Nat} (a b : Blocks n m) : Prop :=
  ∀ r c, EqMod p (entry a r c) (entry b r c)

def upper {n m : Nat} (c u d : Mat n m) : Blocks n m := ⟨c,u,zero,d⟩

-- Actual block products with Gamma=[0 A; I B]. Identity products and
-- zero products are simplified in these displayed definitions.
def rightGamma {n m : Nat} (q : Blocks n m) (a b : Mat m m) : Blocks n m :=
  ⟨q.tr,add (mul q.tl a) (mul q.tr b),q.br,add (mul q.bl a) (mul q.br b)⟩

def leftGamma {n m : Nat} (a b : Mat n n) (l : Blocks n m) : Blocks n m :=
  ⟨mul a l.bl,mul a l.br,add l.tl (mul b l.bl),add l.tr (mul b l.br)⟩

theorem rightGamma_congr {p n m : Nat} {q qq : Blocks n m} (a b : Mat m m)
    (h : BlocksEqMod p q qq) : BlocksEqMod p (rightGamma q a b) (rightGamma qq a b) := by
  intro r c
  cases r <;> cases c
  · exact h false true
  · exact add_congr (mul_congr (h false false) (fun _ _=>rfl))
      (mul_congr (h false true) (fun _ _=>rfl))
  · exact h true true
  · exact add_congr (mul_congr (h true false) (fun _ _=>rfl))
      (mul_congr (h true true) (fun _ _=>rfl))

theorem leftGamma_congr {p n m : Nat} (a b : Mat n n) {l ll : Blocks n m}
    (h : BlocksEqMod p l ll) : BlocksEqMod p (leftGamma a b l) (leftGamma a b ll) := by
  intro r c
  cases r <;> cases c
  · exact mul_congr (fun _ _=>rfl) (h true false)
  · exact mul_congr (fun _ _=>rfl) (h true true)
  · exact add_congr (h false false) (mul_congr (fun _ _=>rfl) (h true false))
  · exact add_congr (h false true) (mul_congr (fun _ _=>rfl) (h true true))

theorem blocks_symm {p n m : Nat} {a b : Blocks n m} (h : BlocksEqMod p a b) :
    BlocksEqMod p b a := fun r c i j => (h r c i j).symm

theorem blocks_trans {p n m : Nat} {a b c : Blocks n m}
    (h : BlocksEqMod p a b) (k : BlocksEqMod p b c) : BlocksEqMod p a c :=
  fun r c i j => (h r c i j).trans (k r c i j)

-- The four displayed coordinate equations from the actual g/k generators.
-- Higher-valuation terms are existentially arbitrary; no residue identity
-- or simultaneous-intertwining condition is assumed here.
structure GeneratorLayers (p : Nat) {n m : Nat}
    (a b : Mat m m) (aa bb : Mat n n) (c u d : Mat n m)
    (l qy qz k : Blocks n m) : Prop where
  high : ∀ i j,
    Layer p 7 3 (l.tl i j) (c i j) ∧
    Layer p 7 3 (l.tr i j) (u i j) ∧
    Layer p 6 2 (l.bl i j) 0 ∧
    Layer p 6 2 (l.br i j) (d i j)
  kY : ∀ r s i j, Layer p 4 2 (entry qy r s i j) (entry k r s i j)
  kZ : ∀ r s i j, Layer p 2 1 (entry qz r s i j) (entry k r s i j)
  gY : ∀ r s i j, Layer p 4 1
    (entry (rightGamma qy a b) r s i j + entry l r s i j)
    (entry (leftGamma aa bb l) r s i j + entry qy r s i j)
  gZ : ∀ r s i j, Layer p 2 0
    (entry (rightGamma qz a b) r s i j)
    (entry (leftGamma aa bb l) r s i j)

theorem high_residue {p n m : Nat} (hp : 0<p)
    {a b : Mat m m} {aa bb : Mat n n} {c u d : Mat n m}
    {l qy qz k : Blocks n m}
    (h : GeneratorLayers p a b aa bb c u d l qy qz k) :
    BlocksEqMod p l (upper c u d) := by
  intro r s i j
  cases r <;> cases s
  · exact layer_residue hp (by decide) (h.high i j).1
  · exact layer_residue hp (by decide) (h.high i j).2.1
  · exact layer_residue hp (by decide) (h.high i j).2.2.1
  · exact layer_residue hp (by decide) (h.high i j).2.2.2

theorem generator_block_residues {p n m : Nat} (hp : 0<p)
    {a b : Mat m m} {aa bb : Mat n n} {c u d : Mat n m}
    {l qy qz k : Blocks n m}
    (h : GeneratorLayers p a b aa bb c u d l qy qz k) :
    BlocksEqMod p qy l ∧ BlocksEqMod p qz l ∧ BlocksEqMod p k l ∧
    BlocksEqMod p (rightGamma l a b) (leftGamma aa bb l) := by
  have yk : BlocksEqMod p qy k := by
    intro r s i j
    exact layer_residue hp (by decide) (h.kY r s i j)
  have zk : BlocksEqMod p qz k := by
    intro r s i j
    exact layer_residue hp (by decide) (h.kZ r s i j)
  have yz := blocks_trans yk (blocks_symm zk)
  have prodsZ : BlocksEqMod p (rightGamma qz a b) (leftGamma aa bb l) := by
    intro r s i j
    exact layer_residue hp (by decide) (h.gZ r s i j)
  have prodsY := blocks_trans (rightGamma_congr a b yz) prodsZ
  have yl : BlocksEqMod p qy l := by
    intro r s i j
    have eq := layer_residue hp (by decide) (h.gY r s i j)
    have same := Nat.add_mod_eq_add_mod_right (entry l r s i j) (prodsY r s i j)
    exact (add_cancel_mod (same.symm.trans eq)).symm
  have zl := blocks_trans zk (blocks_trans (blocks_symm yk) yl)
  have kl := blocks_trans (blocks_symm yk) yl
  have comm := blocks_trans (rightGamma_congr a b (blocks_symm yl)) prodsY
  exact ⟨yl,zl,kl,comm⟩

theorem upper_intertwiners {p n m : Nat}
    {a b : Mat m m} {aa bb : Mat n n} {c u d : Mat n m}
    (h : BlocksEqMod p (rightGamma (upper c u d) a b)
      (leftGamma aa bb (upper c u d))) :
    EqMod p u zero ∧ EqMod p d c ∧
    EqMod p (mul c a) (mul aa c) ∧ EqMod p (mul c b) (mul bb c) := by
  have hu : EqMod p u zero := by
    simpa only [entry,rightGamma,leftGamma,upper,mul_zero] using h false false
  have hd : EqMod p d c := by
    simpa only [entry,rightGamma,leftGamma,upper,mul_zero,EqMod,add,zero,Nat.add_zero] using h true false
  have ub : EqMod p (mul u b) zero := by
    have hh := mul_congr hu (show EqMod p b b from fun _ _=>rfl)
    simpa only [zero_mul] using hh
  have hx : EqMod p (add (mul c a) (mul u b)) (mul c a) := by
    have hh := add_congr (show EqMod p (mul c a) (mul c a) from fun _ _=>rfl) ub
    simpa only [EqMod,add,zero,Nat.add_zero] using hh
  have hca : EqMod p (mul c a) (mul aa c) := by
    have ht := h false true
    have rhs := mul_congr (show EqMod p aa aa from fun _ _=>rfl) hd
    intro i j
    exact (hx i j).symm.trans ((ht i j).trans (rhs i j))
  have hcb : EqMod p (mul c b) (mul bb c) := by
    have ht := h true true
    have lhs := mul_congr hd (show EqMod p b b from fun _ _=>rfl)
    have rhs0 := add_congr hu (mul_congr (show EqMod p bb bb from fun _ _=>rfl) hd)
    have rhs : EqMod p (add u (mul bb d)) (mul bb c) := by
      simpa only [EqMod,add,zero,Nat.zero_add] using rhs0
    simp only [entry,rightGamma,leftGamma,upper,zero_mul,EqMod,add,zero,Nat.zero_add] at ht
    intro i j
    exact (lhs i j).symm.trans ((ht i j).trans (rhs i j))
  exact ⟨hu,hd,hca,hcb⟩

theorem simultaneous_intertwiner_from_generators {p n m : Nat} (hp : 0<p)
    {a b : Mat m m} {aa bb : Mat n n} {c u d : Mat n m}
    {l qy qz k : Blocks n m}
    (h : GeneratorLayers p a b aa bb c u d l qy qz k) :
    EqMod p u zero ∧ EqMod p d c ∧
    EqMod p (mul c a) (mul aa c) ∧ EqMod p (mul c b) (mul bb c) := by
  have hi := high_residue hp h
  have hg := (generator_block_residues hp h).2.2.2
  have comm := blocks_trans (rightGamma_congr a b (blocks_symm hi))
    (blocks_trans hg (leftGamma_congr aa bb hi))
  exact upper_intertwiners comm

#print axioms tail_dvd
#print axioms leading_eq
#print axioms layer_residue
#print axioms add_cancel_mod
#print axioms sum_mod_congr
#print axioms mul_congr
#print axioms rightGamma_congr
#print axioms leftGamma_congr
#print axioms high_residue
#print axioms generator_block_residues
#print axioms upper_intertwiners
#print axioms simultaneous_intertwiner_from_generators

end MatrixPair15
