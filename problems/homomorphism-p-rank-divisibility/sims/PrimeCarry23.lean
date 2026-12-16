import Lean

/-! Agent 23: universal prime projective-chart filter and exact carry.
The cyclotomic module ideal-size and finite-group correspondences are proved in
 the accompanying manuscript, not assumed as Lean declarations of groups. -/
namespace PrimeCarry23

def weights : Nat → List Nat
  | 0 => [0]
  | d+1 => weights d ++ (weights d).map (fun k => k+2^d)

def powSum (p : Nat) (xs : List Nat) : Nat := (xs.map (fun k => p^k)).sum

theorem powSum_append (p : Nat) (xs ys : List Nat) : powSum p (xs++ys)=powSum p xs+powSum p ys := by
  simp [powSum,List.sum_append]

theorem powSum_shift (p : Nat) (xs : List Nat) (a : Nat) :
    powSum p (xs.map (fun k => k+a))=powSum p xs*p^a := by
  induction xs with
  | nil => simp [powSum]
  | cons k ks ih =>
    simp only [List.map_cons,powSum,List.sum_cons] at ih ⊢
    rw [ih,Nat.pow_add,Nat.add_mul]

-- The exact prime or prime-power carry, including all p>=1.
theorem geometric_binary_carry (p d : Nat) (hp : 1≤p) :
    1+(p-1)*powSum p (weights d)=p^(2^d) := by
  induction d with
  | zero => simp [weights,powSum]; omega
  | succ d ih =>
    rw [weights,powSum_append,powSum_shift]
    let x := powSum p (weights d)
    have he : 1+(p-1)*x=p^(2^d) := ih
    change 1+(p-1)*(x+x*p^(2^d))=p^(2^(d+1))
    rw [← he]
    have hr : 1+(p-1)*(x+x*(1+(p-1)*x))=(1+(p-1)*x)*(1+(p-1)*x) := by
      simp only [Nat.mul_add,Nat.add_mul,Nat.mul_one,Nat.one_mul,Nat.mul_assoc]
      omega
    rw [hr,he,← Nat.pow_add,Nat.pow_succ]
    congr 1; omega

theorem exact_projective_count (p d base : Nat) (hp : 1≤p) :
    p^base*(1+(p-1)*powSum p (weights d))=p^(base+2^d) := by
  rw [geometric_binary_carry p d hp,Nat.pow_add]

theorem prime_power_base (p a d b : Nat) (hp : 1≤p) :
    p^b*(1+(p^a-1)*powSum (p^a) (weights d))=p^(b+a*2^d) := by
  have hpa : 1≤p^a := Nat.pow_pos (by omega)
  rw [geometric_binary_carry (p^a) d hpa,← Nat.pow_mul,Nat.pow_add]

-- The predicate is literal: x_i=0 or x_i=x_0. It is not a heuristic
-- estimate on the number of liftable vectors.
def admissible (a : Nat) (xs : List Nat) : Prop := ∀ x∈xs, x=0 ∨ x=a

def encode (a : Nat) (bs : List Bool) : List Nat := bs.map (fun b => if b then a else 0)
def decode (xs : List Nat) : List Bool := xs.map (fun x => x != 0)

theorem admissible_zero (xs : List Nat) (h : admissible 0 xs) :
    xs=List.replicate xs.length 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx : x=0 := by rcases h x (by simp) with h|h <;> exact h
    have hs : admissible 0 xs := fun y hy => h y (by simp [hy])
    rw [List.length_cons,List.replicate_succ,hx]
    congr 1
    exact ih hs

theorem encode_admissible (a : Nat) (bs : List Bool) : admissible a (encode a bs) := by
  intro x hx
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hx
  cases b <;> simp

theorem encode_decode (a : Nat) (xs : List Nat) (h : admissible a xs) :
    encode a (decode xs)=xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs : admissible a xs := fun y hy => h y (by simp [hy])
    simp only [encode,decode,List.map_cons,List.cons.injEq]
    constructor
    · rcases hx with hx|hx
      · rw [hx]; simp
      · rw [hx]; by_cases ha:a=0 <;> simp [ha]
    · exact ih hs

theorem decode_encode (a : Nat) (ha : a≠0) (bs : List Bool) :
    decode (encode a bs)=bs := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    simp only [decode,encode,List.map_cons,List.cons.injEq]
    constructor
    · cases b <;> simp [ha]
    · exact ih

theorem chart_unique (a : Nat) (ha : a≠0) (xs : List Nat) (h : admissible a xs) :
    ∃ bs : List Bool, encode a bs=xs ∧ ∀ cs : List Bool, encode a cs=xs → cs=bs := by
  refine ⟨decode xs,encode_decode a xs h,?_⟩
  intro cs hc
  rw [← hc,decode_encode a ha]

-- If a subgroup projects into the admissible locus, its first coordinate
-- is injective: the difference of two elements with equal first coordinate
-- is admissible at anchor zero, hence is the zero vector.
theorem residue_difference_zero (p a b : Nat) (ha : a<p) (hb : b<p)
    (h : (p:Int) ∣ (a:Int)-(b:Int)) : a=b := by
  have hs : ((a:Int)-(b:Int)).natAbs < (p:Int).natAbs := by omega
  have hz := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs h hs
  omega

theorem chart_projection_injective (p : Nat) (a b : List Nat)
    (hlen : a.length=b.length) (ha : ∀ x∈a,x<p) (hb : ∀ x∈b,x<p)
    (hd : ∀ i (hi : i<a.length), (p:Int) ∣ (a[i] : Int)-(b[i]'(by omega) : Int)) : a=b := by
  apply List.ext_getElem hlen
  intro i hi hj
  apply residue_difference_zero p _ _ (ha _ (List.getElem_mem hi)) (hb _ (List.getElem_mem hj))
  exact hd i hi

-- A polynomial identity for the norm of the shear extension. The proof
-- uses only the ring laws of Z; the same formal polynomial identities
-- hold on substitution in Z[zeta]/(pi^n).
def geo (z : Int) : Nat → Int
  | 0 => 0
  | n+1 => geo z n+z^n

def tri (z : Int) : Nat → Int
  | 0 => 0
  | n+1 => tri z n+geo z n

theorem geo_factor (z : Int) (n : Nat) : (z-1)*geo z n=z^n-1 := by
  induction n with
  | zero => simp [geo]
  | succ n ih =>
    rw [geo,Int.mul_add,ih,Int.pow_succ,Int.sub_mul,Int.one_mul]
    rw [Int.mul_comm z (z^n)]
    omega

theorem tri_factor (z : Int) (n : Nat) : (z-1)*tri z n=geo z n-(n:Int) := by
  induction n with
  | zero => simp [tri,geo]
  | succ n ih =>
    rw [tri,Int.mul_add,ih,geo_factor,geo]
    omega

theorem geo_shift (z : Int) (n : Nat) : geo z (n+1)=1+z*geo z n := by
  induction n with
  | zero => simp [geo]
  | succ n ih =>
    calc
      geo z (n+1+1)=geo z (n+1)+z^(n+1) := by rw [geo]
      _=1+z*geo z n+z^(n+1) := by rw [ih]
      _=1+z*geo z (n+1) := by rw [geo,Int.mul_add,Int.pow_succ,Int.mul_comm (z^n) z]; omega

def sheared (z w : Int) (a m : Int) : Int := z*m+a*w

def iter (z w a m : Int) : Nat → Int
  | 0 => m
  | n+1 => sheared z w a (iter z w a m n)

theorem iterate_formula (z w a m : Int) (n : Nat) :
    iter z w a m n=z^n*m+a*w*geo z n := by
  induction n with
  | zero => simp [iter,geo]
  | succ n ih =>
    rw [iter,sheared,ih,geo_shift,Int.pow_succ]
    simp only [Int.mul_add,Int.mul_one,Int.mul_assoc]
    have h1 : z*(z^n*m)=z^n*(z*m) := by rw [← Int.mul_assoc,Int.mul_comm z (z^n),Int.mul_assoc]
    have h2 : z*(a*(w*geo z n))=a*(w*(z*geo z n)) := by
      rw [← Int.mul_assoc,Int.mul_comm z a,Int.mul_assoc,← Int.mul_assoc z w,Int.mul_comm z w,Int.mul_assoc]
    rw [h1,h2]
    omega

def normSum (z w a m : Int) : Nat → Int
  | 0 => 0
  | n+1 => normSum z w a m n+iter z w a m n

theorem norm_formula (z w a m : Int) (n : Nat) :
    normSum z w a m n=m*geo z n+a*w*tri z n := by
  induction n with
  | zero => simp [normSum,geo,tri]
  | succ n ih =>
    rw [normSum,ih,iterate_formula,geo,tri]
    simp only [Int.mul_add]
    rw [Int.mul_comm (z^n) m]
    omega

-- Exponents in the ideal proof: the norm on the constrained short
-- coordinate is a nonzero element of the last cyclotomic ideal layer.
theorem last_layer_exponent (p e n : Nat) (hp : 2≤p) (he : 1≤e)
    (hn : e*(p-1)≤n) :
    (e-1)*(p-1)+(p-2)+(n-e*(p-1))=n-1 := by
  have hh : e-1+1=e := by omega
  have heq : (e-1)*(p-1)+(p-1)=e*(p-1) := by
    calc
      (e-1)*(p-1)+(p-1)=((e-1)+1)*(p-1) := by rw [Nat.add_mul,Nat.one_mul]
      _=e*(p-1) := by rw [hh]
  omega

-- Count exponent simplification for e>1 and the elementary source extension.
theorem base_exponent (p e d : Nat) (hp : 1≤p) (he : 1≤e) :
    d*(e*(p-1)+(e-1))=d*(e*p-1) := by
  have h : e*(p-1)+e=e*p := by rw [← Nat.mul_succ]; congr 1; omega
  congr 1; omega

theorem elementary_ratio (p a w : Nat) (hp : 2≤p) (ha : 1≤a) :
    ((p-2)*a+1+w)+(a-1)=(p-1)*a+w := by
  have h : (p-2)*a+a=(p-1)*a := by rw [← Nat.succ_mul]; congr 1; omega
  omega

-- Mixed cyclic heights: the additional non-top-supported characters occur
-- only in the all-active fiber. Their correction gives another exact power.
theorem mixed_height_carry (p a b d base : Nat) (hp : 1≤p) (hb : b≤a) :
    p^base*(1+(p^b-1)*powSum (p^b) (weights d))+
      (p^a-p^b)*p^(base+b*(2^d-1))=p^(base+b*2^d+(a-b)) := by
  rw [prime_power_base p b d base hp]
  have hd : 1≤2^d := Nat.pow_pos (by decide)
  have he : b*(2^d-1)+b=b*2^d := by
    rw [← Nat.mul_succ]; congr 1; omega
  have hbase : base+b*2^d=(base+b*(2^d-1))+b := by omega
  have hpa : p^a=p^b*p^(a-b) := by rw [← Nat.pow_add]; congr 1; omega
  have hsub : p^a-p^b=p^b*(p^(a-b)-1) := by
    rw [hpa,Nat.mul_sub,Nat.mul_one]
  rw [hbase,Nat.pow_add p (base+b*(2^d-1)) b,hsub]
  let x := p^(base+b*(2^d-1))
  let y := p^b
  let z := p^(a-b)
  have hz : 1≤z := Nat.pow_pos (by omega)
  change x*y+(y*(z-1))*x=p^((base+b*(2^d-1))+b+(a-b))
  rw [Nat.pow_add,Nat.pow_add p (base+b*(2^d-1)) b]
  change x*y+(y*(z-1))*x=x*y*z
  have hcomm : y*(z-1)*x=(x*y)*(z-1) := by
    rw [Nat.mul_comm (y*(z-1)) x,Nat.mul_assoc]
  rw [hcomm,Nat.add_comm (x*y),← Nat.mul_succ (x*y)]
  congr 1; omega

-- For a short coordinate with p-adic exponent v, the p^k-th power
-- obstruction vanishes exactly when v+k>e.
theorem norm_root_exponents (p e n k v : Nat) (hp : 2≤p) (hk : 1≤k)
    (hn : e*(p-1)≤n) :
    n≤n-e*(p-1)+(p-2)+(k-1)*(p-1)+v*(p-1) ↔ e<k+v := by
  have h1 : (k-1)*(p-1)+(p-1)=k*(p-1) := by
    calc
      (k-1)*(p-1)+(p-1)=((k-1)+1)*(p-1) := by rw [Nat.add_mul,Nat.one_mul]
      _=k*(p-1) := by congr 1; omega
  have h2 : (k+v)*(p-1)=k*(p-1)+v*(p-1) := Nat.add_mul _ _ _
  have h3 : n-e*(p-1)+(p-2)+(k-1)*(p-1)+v*(p-1)+1+e*(p-1)=n+(k+v)*(p-1) := by omega
  constructor
  · intro h
    by_cases hlt : e<k+v
    · exact hlt
    · have hle : k+v≤e := by omega
      have hh := Nat.mul_le_mul_right (p-1) hle
      omega
  · intro h
    have hh := Nat.mul_lt_mul_of_pos_right h (by omega : 0<p-1)
    omega

theorem fixed_generator_layer (p e n : Nat) (_hp : 2≤p) (he : 1≤e)
    (hn : e*(p-1)+1≤n) :
    n-e*(p-1)-1+(p-1)+(e-1)*(p-1)=n-1 := by
  have h : (e-1)*(p-1)+(p-1)=e*(p-1) := by
    calc
      (e-1)*(p-1)+(p-1)=((e-1)+1)*(p-1) := by rw [Nat.add_mul,Nat.one_mul]
      _=e*(p-1) := by congr 1; omega
  omega

theorem rank_upper_mixed (p d k : Nat) (hp : 2≤p) (hd : 1≤d) (hk : k≤1) :
    d+k≤p*d := by
  have h := Nat.mul_le_mul_right d hp
  omega

#print axioms geometric_binary_carry
#print axioms exact_projective_count
#print axioms prime_power_base
#print axioms admissible_zero
#print axioms encode_admissible
#print axioms chart_unique
#print axioms chart_projection_injective
#print axioms geo_factor
#print axioms tri_factor
#print axioms iterate_formula
#print axioms norm_formula
#print axioms last_layer_exponent
#print axioms base_exponent
#print axioms elementary_ratio
#print axioms mixed_height_carry
#print axioms norm_root_exponents
#print axioms fixed_generator_layer
#print axioms rank_upper_mixed
end PrimeCarry23
