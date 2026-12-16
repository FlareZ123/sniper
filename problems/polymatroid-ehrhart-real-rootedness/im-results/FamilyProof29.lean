import FamilyBase29
open Lean.Grind Newton29 PolySign29 Family29
namespace FamilyProof29
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

-- Homogeneous evaluation at the second endpoint selects the top coefficient.
theorem ev_at_zero (p : P) (n : Nat) (s : Int) : ev p n s 0 = (p[n]?.getD 0)*s^n := by
  induction n generalizing p with
  | zero => cases p <;> simp [ev]
  | succ n ih =>
    cases p with
    | nil => simp [ev]
    | cons a p =>
      simp only [ev,Int.zero_pow (by omega : n+1 ≠ 0),Int.mul_zero,Int.zero_add,
        List.getElem?_cons_succ,ih,Int.pow_succ]
      grind

theorem negative_value {n : Nat} (p : HP n) (hn : negative n p)
    (s t : Int) (hs : 0≤s) (ht : 0≤t) (hp : 0<s+t) : value p s t < 0 := by
  obtain ⟨hl,hr,ha⟩ := hn
  have hall : ∀ a ∈ p.cs, a ≤ 0 := by
    intro a hm
    have hh := List.all_eq_true.mp ha a hm
    simpa using hh
  by_cases he : t=0
  · subst t
    unfold value
    rw [ev_at_zero]
    exact Int.mul_neg_of_neg_of_pos hr (Int.pow_pos (by omega))
  · unfold value
    cases hcs : p.cs with
    | nil => simp [hcs] at hl
    | cons a ps =>
      have h1 : a<0 := by simpa [hcs] using hl
      have h2 : ∀ b∈ps,b≤0 := by intro b hb; apply hall; simp [hcs,hb]
      exact ev_neg_left a ps n s t hs (by omega) h1 h2

variable {R : Type u} [CommRing R]
attribute [local instance] Semiring.natCast Ring.intCast

def fsum : (k : Nat) → (Fin k → R) → R
  | 0,_ => 0
  | k+1,f => fsum k (fun i => f i.castSucc)+f ⟨k,by omega⟩

theorem fsum_rs (k : Nat) (f : Nat → R) : fsum k (fun i => f i.val)=rs f k := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [fsum,rs,Fin.val_castSucc,ih]

theorem fsum_congr (k : Nat) (f g : Fin k → R) (h : ∀ i, f i=g i) : fsum k f=fsum k g := by rw [funext h]

theorem cast_isum (k : Nat) (f : Fin k → Int) : ((isum k f : Int) : R)=fsum k (fun i => ((f i : Int) : R)) := by
  induction k with
  | zero => exact Ring.intCast_zero
  | succ k ih => simp only [isum,fsum,Ring.intCast_add,ih]

-- All positive moments of a putative root list match the computed table.
theorem table_match (u v : HP 1) (s t : Int) (roots : List R) (n : Nat)
    (ha : ∀ i : Fin n, coeff roots (i.val+1) = ((value (A u v i.val) s t : Int) : R))
    (i : Fin n) : ((value ((table u v n).get i) s t : Int) : R) = power roots (i.val+1) := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    by_cases h : i.val<n
    · have he : i = (⟨i.val,h⟩ : Fin n).castSucc := by apply Fin.ext; rfl
      rw [he]
      simp only [table,Table.get_before]
      exact ih (fun j => ha j.castSucc) ⟨i.val,h⟩
    · have he : i=⟨n,by omega⟩ := by apply Fin.ext; change i.val=n; have hi := i.isLt; omega
      rw [he]
      simp only [table,Table.get_last,next,value_add,value_scale,value_sum,value_cast,value_mul,
        Ring.intCast_add,Ring.intCast_mul,Ring.intCast_neg,Ring.intCast_one,Int.ofNat_eq_natCast,Ring.intCast_natCast]
      have hsum : (isum n (fun j => value (A u v j.val) s t * value ((table u v n).get ⟨n-j.val-1,by omega⟩) s t) : R) =
          rs (fun j => coeff roots (j+1)*power roots (n-j)) n := by
        rw [cast_isum,← fsum_rs]
        apply fsum_congr
        intro j
        have hjc := ha j.castSucc
        change coeff roots (j.val+1)=((value (A u v j.val) s t : Int):R) at hjc
        rw [Ring.intCast_mul,← hjc,ih (fun l => ha l.castSucc) ⟨n-j.val-1,by omega⟩]
        have hh : n-j.val-1+1=n-j.val := by have hj:=j.isLt; omega
        rw [hh]
      have hnc := ha ⟨n,by omega⟩
      change coeff roots (n+1)=((value (A u v n) s t:Int):R) at hnc
      rw [hsum,← hnc,newton_rec]
      grind

-- A Hankel form with indices shifted from 0..N-1 to 1..N.
open Std in
theorem shifted_nonneg [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R]
    [OrderedRing R] (roots : List R) (b : Nat → R) (N : Nat) :
    0 ≤ rs (fun i => rs (fun j => b i*b j*power roots (i+j+2)) N) N := by
  let a : Nat→R := fun i => match i with | 0 => 0 | j+1 => b j
  have h := hankel_nonneg roots a (N+1)
  unfold hankel at h
  rw [rs_head] at h
  have h0 : rs (fun j => a 0*a j*power roots (0+j)) (N+1)=0 := by
    change rs (fun j => 0*a j*power roots (0+j)) (N+1)=0
    simp only [Semiring.zero_mul,rs_zero]
  rw [h0,AddCommMonoid.zero_add] at h
  have he : rs (fun i => rs (fun j => a (i+1)*a j*power roots (i+1+j)) (N+1)) N =
      rs (fun i => rs (fun j => b i*b j*power roots (i+j+2)) N) N := by
    apply rs_congr; intro i _
    rw [rs_head]
    change b i*0*power roots (i+1+0)+rs (fun j => b i*b j*power roots (i+1+(j+1))) N = _
    simp only [Semiring.mul_zero,Semiring.zero_mul,AddCommMonoid.zero_add]
    apply rs_congr; intro j _
    have he : i+1+(j+1)=i+j+2 := by omega
    rw [he]
  rw [he] at h
  exact h

-- The computed polynomial value is nonnegative for ANY root list with matching coefficients.
open Std in
theorem cert_nonneg [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R]
    [OrderedRing R] (u v : HP 1) (s t : Int) (N : Nat) (z : Fin N→Int) (roots : List R)
    (ha : ∀ i : Fin (2*N), coeff roots (i.val+1)=((value (A u v i.val) s t : Int) : R)) :
    0 ≤ ((value (cert u v N z) s t : Int) : R) := by
  let q := value (Q u v) s t
  let b : Nat→R := fun i => if h : i<N then ((z ⟨i,h⟩*342^(i+1)*q^(N-i-1) : Int) : R) else 0
  have h := shifted_nonneg roots b N
  have he : ((value (cert u v N z) s t : Int) : R) =
      rs (fun i => rs (fun j => b i*b j*power roots (i+j+2)) N) N := by
    simp only [cert,value_sum,value_scale,value_cast,value_mul,value_pow,cast_isum,Ring.intCast_mul,Ring.intCast_pow]
    rw [← fsum_rs]
    apply fsum_congr; intro i
    rw [← fsum_rs]
    apply fsum_congr; intro j
    have hi := i.isLt; have hj := j.isLt
    rw [table_match u v s t roots (2*N) ha]
    simp only [Ring.intCast_mul,Ring.intCast_pow,b,hi,hj,dite_eq_left]
    have he1 : i.val+j.val+2-1+1=i.val+j.val+2 := by omega
    rw [he1]
    have he2 : 2*N-(i.val+j.val+2)=(N-i.val-1)+(N-j.val-1) := by omega
    have he3 : i.val+j.val+2=(i.val+1)+(j.val+1) := by omega
    rw [he2,he3,Semiring.pow_add,Semiring.pow_add]
    change _ = _ * _ * power roots ((i.val+1)+(j.val+1))
    grind
  rw [he]
  exact h

theorem pow_mul29 (x : R) (m n : Nat) : (x^m)^n=x^(m*n) := by
  induction n with
  | zero => simp [Semiring.pow_zero]
  | succ n ih => rw [Nat.mul_succ,Semiring.pow_succ,ih,Semiring.pow_add]

-- A root list with the actual descending coefficient ratios, after the
-- homogeneous scaling, must have exactly the table's signed coefficients.
theorem scaled_match (u v : HP 1) (s t d C : Int) (roots : List R)
    (hu : value u s t=C*d) (hv : value v s t=C)
    (hc : ∀ k, 1≤k → k≤18 → ((L*(d+37):Int):R)*coeff roots k=((UNum d k:Int):R))
    (k : Nat) (hk : k+1≤18) :
    coeff (roots.map fun x => ((-(L*(d+37))*C^3:Int):R)*x) (k+1) = ((value (A u v k) s t:Int):R) := by
  rw [coeff_scale,A_value _ _ _ _ _ _ _ hu hv]
  simp only [Ring.intCast_mul,Ring.intCast_pow,Ring.intCast_neg,Ring.intCast_one]
  have he : (((L*(d+37):Int):R)) * coeff roots (k+1) = ((UNum d (k+1):Int):R) := hc _ (by omega) hk
  let w : R := ((L*(d+37):Int):R)
  let c : R := (C:R)
  change w * coeff roots (k+1) = _ at he
  have hw : w=(L:R)*(d+37:Int) := by simp [w,Ring.intCast_mul]
  rw [← hw]
  change (-w*c^3)^(k+1)*coeff roots (k+1) = c^(3*(k+1))*((-1:R)^(k+1)*(UNum d (k+1):R)*w^k)
  have hn : -w*c^3 = (-1:R)*w*c^3 := by grind
  rw [hn,CommSemiring.mul_pow,CommSemiring.mul_pow,pow_mul29,Semiring.pow_succ w,← he]
  grind

open Std in
theorem no_roots_of_sign [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R]
    [OrderedRing R] (u v : HP 1) (s t d C : Int) (N : Nat) (z : Fin N→Int)
    (hn : negative (6*N) (cert u v N z)) (hN : 2*N≤18)
    (hu : value u s t=C*d) (hv : value v s t=C)
    (hs : 0≤s) (ht : 0≤t) (hst : 0<s+t) (roots : List R)
    (hc : ∀ k, 1≤k → k≤18 → ((L*(d+37):Int):R)*coeff roots k=((UNum d k:Int):R)) : False := by
  have hpos := cert_nonneg u v s t N z (roots.map fun x => ((-(L*(d+37))*C^3:Int):R)*x)
    (fun i => scaled_match u v s t d C roots hu hv hc i.val (by have hi := i.isLt; omega))
  have hneg := negative_value (cert u v N z) hn s t hs ht hst
  exact Preorder.not_ge_of_lt (OrderedRing.neg_intCast_of_neg (R:=R) _ hneg) hpos

#print axioms negative_value
#print axioms table_match
#print axioms shifted_nonneg
#print axioms cert_nonneg
#print axioms scaled_match
#print axioms no_roots_of_sign
-- Consecutive integer intervals, plus the unbounded tail. The five finite
-- sign checks are the only computational hypotheses of this theorem.
open Std in
theorem all_family_from_signs [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R]
    [OrderedRing R] (d : Int) (hd : 564≤d) (roots : List R)
    (hc : ∀ k, 1≤k → k≤18 → ((L*(d+37):Int):R)*coeff roots k=((UNum d k:Int):R))
    (h1 : negative 54 p1) (h2 : negative 42 p2) (h3 : negative 36 p3)
    (h4 : negative 36 p4) (h5 : negative 30 p5) : False := by
  by_cases h : d≤656
  · apply no_roots_of_sign (linear 564 656) (linear 1 1) (d-564) (656-d) d 92 9 z1 h1 (by decide) _ _ _ _ _ roots hc
    · simp [value_linear]; grind
    · simp [value_linear]; omega
    · omega
    · omega
    · omega
  by_cases h' : d≤845
  · apply no_roots_of_sign (linear 657 845) (linear 1 1) (d-657) (845-d) d 188 7 z2 h2 (by decide) _ _ _ _ _ roots hc
    · simp [value_linear]; grind
    · simp [value_linear]; omega
    · omega
    · omega
    · omega
  by_cases h'' : d≤1536
  · apply no_roots_of_sign (linear 846 1536) (linear 1 1) (d-846) (1536-d) d 690 6 z3 h3 (by decide) _ _ _ _ _ roots hc
    · simp [value_linear]; grind
    · simp [value_linear]; omega
    · omega
    · omega
    · omega
  by_cases h''' : d≤3986
  · apply no_roots_of_sign (linear 1537 3986) (linear 1 1) (d-1537) (3986-d) d 2449 6 z4 h4 (by decide) _ _ _ _ _ roots hc
    · simp [value_linear]; grind
    · simp [value_linear]; omega
    · omega
    · omega
    · omega
  · apply no_roots_of_sign (linear 3986 1) (linear 1 0) (d-3986) 1 d 1 5 z5 h5 (by decide) _ _ _ _ _ roots hc
    · simp [value_linear]; omega
    · simp [value_linear]
    · omega
    · omega
    · omega

#print axioms all_family_from_signs
end FamilyProof29
