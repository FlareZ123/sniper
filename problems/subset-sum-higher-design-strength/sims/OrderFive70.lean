import Std

-- Integer geometry of the primitive fifth-root signal.
def inv5 (i : Nat) : Nat := if i=1 then 1 else if i=2 then 3 else if i=3 then 2 else 4

def geom5 (r t a : Nat) (left : Bool) : Nat :=
  ((List.range 4).map (fun i => i+1)).foldl (fun c i =>
    let j := (r+5-i)%5
    if j=4 || (i<=r) != left then c else
      c + ((List.range (j+1)).filter (fun u => (inv5 i*(t+5-u))%5=a)).length) 0

def V5 (r t a : Nat) : Nat := geom5 r t a true
def W5 (r t a : Nat) : Nat := geom5 r t a false
def pairs5 : List (Nat × Nat) := (List.range 5).flatMap (fun i => (List.range 5).map (fun j => (i,j)))

def geometry_check (r t : Nat) : Bool :=
  if r=4 && t=2 then (List.range 5).all (fun a => V5 r t a=2 && W5 r t a=0)
  else if r=0 then pairs5.any (fun (i,j) => W5 r t i > W5 r t j)
  else pairs5.any (fun (i,j) => V5 r t i > V5 r t j && W5 r t i <= W5 r t j)

theorem geometry_check_all : (List.range 5).all (fun r => (List.range 5).all (geometry_check r)) = true := by decide

def foreignSlots (k t : Nat) : List Nat := (List.range (k+1-7)).map (fun j => (3*(t+5-j))%5)
def smallV (k t a : Nat) : Int := Int.ofNat (if k=10 then W5 0 t a else V5 (k%5) t a)
def smallPattern (k t : Nat) (s : List Nat) : Bool :=
  let w := fun a => smallV k t a - if s.contains a then 1 else 0
  (List.range 5).all (fun a => w a=w 0)
def small_check (k t : Nat) : Bool :=
  if k=9 && t=2 then true else
    let slots := foreignSlots k t
    let pats := [] :: slots :: slots.map (fun v => [v])
    pats.all (fun s => smallPattern k t s == (k=8 && ((t=1 && s=[0]) || (t=2 && s=[1]))))
theorem small_exception_check : (List.range 5).all (fun k => (List.range 5).all (small_check (k+6))) = true := by decide

-- Exact numerator identities; denominator is s*(h-1-s).
theorem scalar_r1 (h s : Int) :
  (h-2-s)*(h-1-s)-16*s*(h-1-s)+3*s*(s-1) =
    h*h-18*h*s-3*h+20*s*s+16*s+2 := by grind
theorem scalar_r2 (h s : Int) :
  -3*(h-2-s)*(h-1-s)+16*s*(h-1-s)-s*(s-1) =
    -3*h*h+22*h*s+9*h-20*s*s-24*s-6 := by grind
theorem discr_r1 (h s : Int) (he : h*h-18*h*s-3*h+20*s*s+16*s+2=0) :
  (20*s-9*h+8)^2=61*h*h-84*h+24 := by grind
theorem discr_r2 (h s : Int) (he : -3*h*h+22*h*s+9*h-20*s*s-24*s-6=0) :
  (20*s-11*h+12)^2=61*h*h-84*h+24 := by grind
theorem scalar_r3_nonzero (h s : Int) (hh : h%2=1) : 3*(h-2)-10*s ≠ 0 := by omega
theorem scalar_r4_nonzero (h s : Int) (hh : h%2=1) : h-2-2*s ≠ 0 := by omega

-- Large-quotient domination uses 3^6 h^2 > 25*720*4^5.
theorem large_cutoff (h : Nat) (hh : 192<=h) : 25*720*4^5 < 3^6*(h*h) := by
  have h1 : 192*192<=h*h := Nat.mul_le_mul hh hh
  omega
theorem mid_cutoff (h : Nat) (hh : 2048<=h) : 400*48<h*h := by
  have h1 : 2048*2048<=h*h := Nat.mul_le_mul hh hh
  omega
theorem s3_cutoff (h : Nat) (hh : 2048<=h) : 192*8<h := by omega
theorem s2_cutoff (h : Nat) (hh : 2048<=h) : 4*(71*h)<(h-3)*(h-36) := by
  have h1 : 2012*(h-3)<=(h-36)*(h-3) := Nat.mul_le_mul_right _ (by omega)
  rw [Nat.mul_comm (h-36)] at h1
  omega
theorem small_proper_foreign (h g f : Int) (hh : 2048<=h)
    (hg : 7*g<=h) (hf : 5*f<=h) : 220 < h-3*g-f-12 := by omega
theorem small_cubic_scalar (h : Int) (hh : 2048<=h) : 7*(110+48)<5*h := by omega
theorem alt_seventh (h m : Int) (hh : 2048<=h) (hm : 7*m=5*h) : 16+72<m-34 := by omega

#print axioms geometry_check_all
#print axioms small_exception_check
#print axioms scalar_r1
#print axioms scalar_r2
#print axioms discr_r1
#print axioms discr_r2
#print axioms scalar_r3_nonzero
#print axioms scalar_r4_nonzero
#print axioms large_cutoff
#print axioms mid_cutoff
#print axioms s3_cutoff
#print axioms s2_cutoff
#print axioms small_proper_foreign
#print axioms small_cubic_scalar
#print axioms alt_seventh
