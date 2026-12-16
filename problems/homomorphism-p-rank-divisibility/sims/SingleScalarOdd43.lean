import MetabelianOddSpectrum52

/-! Core arithmetic for the single-scalar odd-modulus construction.
The prime-power inverse and two-factor transition are kernel checked; Fourier
inversion on finite abelian groups and Dirichlet remain mathematical proofs.
-/
namespace SingleScalarOdd43

-- Pick a finite field residue outside three exclusions.
theorem avoidThreeFin (p : Nat) (hp : 5 <= p) (a b c : Fin p) :
    Exists fun x : Fin p => x ≠ a /\ x ≠ b /\ x ≠ c := by
  obtain ⟨x, hx, ha, hb, hc⟩ := MetabelianOddSpectrum52.avoidThree p a.val b.val c.val hp
  exact ⟨(Fin.mk x hx), fun h => ha (congrArg Fin.val h),
    fun h => hb (congrArg Fin.val h), fun h => hc (congrArg Fin.val h)⟩

-- If the previous first coordinate is nonzero, make the new second
-- coordinate nonzero and avoid both previous coordinates. No restriction
-- on the target product: in particular, it can be zero.
theorem stepRight (p : Nat) [NeZero p] (hp : 5 <= p)
    (inv : forall a : Fin p, a ≠ 0 -> Exists fun b : Fin p => a*b = 1)
    (s t h : Fin p) (hs : s ≠ 0) :
    Exists fun u : Fin p => Exists fun v : Fin p =>
      u*v = h /\ u ≠ s /\ v ≠ t /\ v ≠ 0 := by
  obtain ⟨si, hsi⟩ := inv s hs
  obtain ⟨v, hv, hvt, hvs⟩ := avoidThreeFin p hp 0 t (h*si)
  obtain ⟨vi, hvi⟩ := inv v hv
  let u := h*vi
  have hu : u*v = h := by
    dsimp [u]
    rw [Fin.mul_assoc, Fin.mul_comm vi v, hvi, Fin.mul_one]
  refine ⟨u, v, hu, ?_, hvt, hv⟩
  intro heq
  have hprod : s*v = h := heq ▸ hu
  have hx : h*si = v := by
    rw [← hprod, Fin.mul_comm s v, Fin.mul_assoc, hsi, Fin.mul_one]
  exact hvs hx.symm

-- Symmetric transition. At least one coordinate stays nonzero at every step.
theorem step (p : Nat) [NeZero p] (hp : 5 <= p)
    (inv : forall a : Fin p, a ≠ 0 -> Exists fun b : Fin p => a*b = 1)
    (s t h : Fin p) (hst : s ≠ 0 \/ t ≠ 0) :
    Exists fun u : Fin p => Exists fun v : Fin p =>
      u*v = h /\ u ≠ s /\ v ≠ t /\ (u ≠ 0 \/ v ≠ 0) := by
  rcases hst with hs | ht
  . obtain ⟨u,v,huv,hus,hvt,hv⟩ := stepRight p hp inv s t h hs
    exact ⟨u,v,huv,hus,hvt,Or.inr hv⟩
  . obtain ⟨v,u,hvu,hvt,hus,hu⟩ := stepRight p hp inv t s h ht
    exact ⟨u,v,by rwa [Fin.mul_comm],hus,hvt,Or.inl hu⟩

-- General odd-modulus padding: the leftover is made from opposite pairs
-- and a block of m equal summands (which vanishes modulo m).
theorem padOdd (m n : Nat) (hm : m % 2 = 1) (hn : m-1 <= n) :
    Exists fun a : Nat => Exists fun b : Nat => n = 2*a + m*b := by
  by_cases he : n%2 = 0
  . exact ⟨n/2,0,by omega⟩
  . exact ⟨(n-m)/2,1,by omega⟩

-- Adjacent zero positions cannot lie in the same parity class.
theorem paritySplit (j : Nat) : (j+1)%2 ≠ j%2 := by omega

-- Any two adjacent nonzero ternary signs have different successors
-- available. A zero successor is valid exactly if the predecessor is nonzero.
theorem ternaryStep : forall (prev : Fin 3) (isZero : Bool),
    (isZero = true -> prev ≠ 0) ->
    Exists fun next : Fin 3 => next ≠ prev /\ (next = 0 <-> isZero = true) := by decide

-- Euclidean Bezout identity, using the core gcd induction principle.
theorem bezoutNat (a b : Nat) : Exists fun x : Int => Exists fun y : Int =>
    x*(a : Int)+y*(b : Int) = (a.gcd b : Nat) := by
  induction a, b using Nat.gcd.induction with
  | H0 n => exact ⟨0,1,by simp⟩
  | H1 m n hm ih =>
    obtain ⟨x,y,h⟩ := ih
    have hd := congrArg Int.ofNat (Nat.mod_add_div n m)
    change ((n%m:Nat):Int) + (m:Int)*((n/m:Nat):Int) = (n:Int) at hd
    refine ⟨y-x*(n/m : Nat),x,?_⟩
    rw [Nat.gcd_rec]
    calc
      (y-x*(n/m : Nat))*m+x*n = x*((n%m : Nat):Int)+y*m := by
        grind
      _ = _ := h

-- A coprime residue has an actual inverse in the modular finite type.
theorem coprimeInverse (m : Nat) [NeZero m] (hm : 1 < m) (a : Fin m)
    (hc : Nat.Coprime a.val m) : Exists fun b : Fin m => a*b = 1 := by
  obtain ⟨x,y,h⟩ := bezoutNat a.val m
  rw [hc.gcd_eq_one] at h
  have hm' : (0 : Int) < (m : Int) := by omega
  let r := x % (m : Int)
  have hr0 : 0 <= r := Int.emod_nonneg _ (by omega)
  have hrm : r < (m : Int) := Int.emod_lt_of_pos _ hm'
  let b : Fin m := ⟨r.toNat,by omega⟩
  refine ⟨b, Fin.ext ?_⟩
  rw [Fin.val_mul]
  change a.val * b.val % m = 1 % m
  rw [Nat.mod_eq_of_lt hm]
  apply Int.natCast_inj.mp
  rw [Int.natCast_emod, Int.natCast_mul]
  change (a.val : Int) * (r.toNat : Int) % (m : Int) = 1
  rw [Int.toNat_of_nonneg hr0]
  have hh : ((a.val : Int)*x - 1) % (m : Int) = 0 := by
    apply Int.emod_eq_zero_of_dvd
    refine ⟨-y, ?_⟩
    grind
  have hres := (Int.emod_eq_emod_iff_emod_sub_eq_zero).mpr hh
  have h1 : (1 : Int) % (m : Int) = 1 := Int.emod_eq_of_lt (by omega) (by omega)
  rw [h1] at hres
  dsimp [r]
  calc
    (a.val : Int) * (x % (m : Int)) % (m : Int) = ((a.val : Int)*x) % (m : Int) := by
      rw [Int.mul_emod, Int.mul_emod ((a.val : Int)) x, Int.emod_emod]
    _ = 1 := hres

-- The exact prime hypothesis is expressed in core Lean using divisors.
def PrimeLike (p : Nat) : Prop := 2 <= p /\ forall d : Nat, d ∣ p -> d = 1 \/ d = p

theorem nonzeroModCoprime (p a : Nat) (hp : PrimeLike p) (ha : a%p ≠ 0) :
    Nat.Coprime a p := by
  rcases hp.2 (a.gcd p) (Nat.gcd_dvd_right a p) with h | h
  . exact h
  . have hd := Nat.gcd_dvd_left a p
    rw [h] at hd
    exact False.elim (ha (Nat.mod_eq_zero_of_dvd hd))

-- Reduction from a prime-power residue to its residue field.
def red (p : Nat) (hp : 0 < p) {m : Nat} (a : Fin m) : Fin p :=
    ⟨a.val%p,Nat.mod_lt _ hp⟩

theorem redMul (p : Nat) (hp : 0 < p) {m : Nat} (hm : p ∣ m) (a b : Fin m) :
    red p hp (a*b) = red p hp a * red p hp b := by
  apply Fin.ext
  simp only [red,Fin.val_mul]
  rw [Nat.mod_mod_of_dvd _ hm, Nat.mul_mod]

theorem redOne (p m : Nat) [NeZero p] [NeZero m] (hp : 1 < p) (hm : 1 < m) :
    red p (by omega : 0 < p) (1 : Fin m) = 1 := by
  apply Fin.ext
  change (1%m)%p = 1%p
  rw [Nat.mod_eq_of_lt hm]

-- Every nonzero residue at p is a unit at p^k. This is the precise
-- prime-power bridge used in the paper, not an assumed inverse oracle.
theorem primePowerInverse (p k : Nat) [NeZero (p^k)] (hp : PrimeLike p)
    (_hk : 0 < k) (hm : 1 < p^k) (a : Fin (p^k))
    (ha : a.val%p ≠ 0) : Exists fun b : Fin (p^k) => a*b = 1 :=
  coprimeInverse (p^k) hm a ((nonzeroModCoprime p a.val hp ha).pow_right k)

-- Unconditional local transition at a prime power, preserving distinctness
-- modulo p and hitting the prescribed product modulo p^k.
theorem stepRightPower (p k : Nat) [NeZero p] [NeZero (p^k)]
    (hp : PrimeLike p) (h5 : 5 <= p) (hk : 0 < k) (hm : 1 < p^k)
    (s t h : Fin (p^k)) (hs : s.val%p ≠ 0) :
    Exists fun u : Fin (p^k) => Exists fun v : Fin (p^k) =>
      u*v = h /\ u.val%p ≠ s.val%p /\ v.val%p ≠ t.val%p /\ v.val%p ≠ 0 := by
  have hd : p ∣ p^k := by
    cases k with
    | zero => omega
    | succ k => rw [Nat.pow_succ]; exact Nat.dvd_mul_left p (p^k)
  let rr := red p (by omega : 0 < p) (m := p^k)
  obtain ⟨ si, hsi ⟩ := primePowerInverse p k hp hk hm s hs
  obtain ⟨ vr, hvr, hvrt, hvrs ⟩ := avoidThreeFin p h5 0 (rr t) (rr (h*si))
  let v : Fin (p^k) := ⟨ vr.val, Nat.lt_of_lt_of_le vr.isLt (Nat.le_of_dvd (by omega) hd) ⟩
  have hvred : rr v = vr := by
    apply Fin.ext
    exact Nat.mod_eq_of_lt vr.isLt
  have hv : v.val%p ≠ 0 := by
    intro he
    apply hvr
    apply Fin.ext
    rw [Fin.val_zero, ← hvred]
    exact he
  obtain ⟨ vi, hvi ⟩ := primePowerInverse p k hp hk hm v hv
  let u := h*vi
  have hu : u*v = h := by
    dsimp [u]
    rw [Fin.mul_assoc, Fin.mul_comm vi v, hvi, Fin.mul_one]
  refine ⟨ u,v,hu,?_,?_,hv ⟩
  . intro he
    have heq : rr u = rr s := Fin.ext he
    have heq2 : rr (h*si) = rr v := by
      calc
        rr (h*si) = rr ((u*v)*si) := by rw [hu]
        _ = rr u * rr v * rr si := by simp only [rr, redMul p _ hd]
        _ = rr s * rr v * rr si := by rw [heq]
        _ = rr v * (rr s * rr si) := by rw [Fin.mul_comm (rr s) (rr v), Fin.mul_assoc]
        _ = rr v * rr (s*si) := by dsimp [rr]; rw [redMul p _ hd]
        _ = rr v := by rw [hsi]; dsimp [rr]; rw [redOne p (p^k) (by omega) hm, Fin.mul_one]
    exact hvrs (hvred.symm.trans heq2.symm)
  . intro he
    exact hvrt (hvred.symm.trans (Fin.ext he))

-- Symmetric transition with at least one unit coordinate.
theorem stepPower (p k : Nat) [NeZero p] [NeZero (p^k)]
    (hp : PrimeLike p) (h5 : 5 <= p) (hk : 0 < k) (hm : 1 < p^k)
    (s t h : Fin (p^k)) (hst : s.val%p ≠ 0 ∨ t.val%p ≠ 0) :
    Exists fun u : Fin (p^k) => Exists fun v : Fin (p^k) =>
      u*v = h /\ u.val%p ≠ s.val%p /\ v.val%p ≠ t.val%p /\
      (u.val%p ≠ 0 ∨ v.val%p ≠ 0) := by
  rcases hst with hs | ht
  . obtain ⟨ u,v,huv,hus,hvt,hv ⟩ := stepRightPower p k hp h5 hk hm s t h hs
    exact ⟨ u,v,huv,hus,hvt,Or.inr hv ⟩
  . obtain ⟨ v,u,hvu,hvt,hus,hu ⟩ := stepRightPower p k hp h5 hk hm t s h ht
    exact ⟨ u,v,by rwa [Fin.mul_comm],hus,hvt,Or.inl hu ⟩

#print axioms stepRightPower
#print axioms stepPower
#print axioms bezoutNat
#print axioms coprimeInverse
#print axioms nonzeroModCoprime
#print axioms redMul
#print axioms redOne
#print axioms primePowerInverse
#print axioms avoidThreeFin
#print axioms stepRight
#print axioms step
#print axioms padOdd
#print axioms paritySplit
#print axioms ternaryStep
end SingleScalarOdd43
