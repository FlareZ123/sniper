import Std

set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

namespace PrimarySeven113

def F (m : Nat) : Nat := 1+(m+1)^2/4
def T (s : Nat) : Nat := s*(s+1)/2
def w (n : Nat) : Nat := n*n/4

theorem literal_threshold (m n : Nat) : F m ≤ n ↔ m*(m+2)+4 ≤ 4*n := by
  have hsq : (m+1)^2 = m*(m+2)+1 := by grind
  have hr : (m*(m+2))%4 = 0 ∨ (m*(m+2))%4 = 3 := by
    have hc : m%4=0 ∨ m%4=1 ∨ m%4=2 ∨ m%4=3 := by omega
    rw [Nat.mul_mod, Nat.add_mod]
    rcases hc with h|h|h|h <;> simp [h]
  rw [F, hsq]
  omega

/-- Integer layer bound for c nonzero terms, multiplicity at most L > 0. -/
def layers (c L : Nat) : Nat :=
  1+(L-c%L)*(F (c/L)-1)+(c%L)*(F (c/L+1)-1)

/-- Largest feasible origin count ≤ m, computed by structural recursion
    (unlike the opaque optimized Nat.sqrt implementation). -/
def originScan (M N m : Nat) : Nat → Nat
  | 0 => 0
  | a+1 => if F (a+1)<N ∧ (M/N)*F (a+1)<F m then a+1 else originScan M N m a

def origin (M N m : Nat) : Nat := originScan M N m m

theorem originScan_upper (M N m a b : Nat) (hab : a≤b)
    (ha : F a<N ∧ (M/N)*F a<F m) : a≤originScan M N m b := by
  induction b with
  | zero => simp [originScan]; omega
  | succ b ih =>
    unfold originScan
    split
    · omega
    · rename_i h
      have hlt : a≤b := by
        by_cases hn : a≤b
        · exact hn
        · have he : a=b+1 := by omega
          exact (h (he ▸ ha)).elim
      exact ih hlt

theorem origin_upper (M N m a : Nat) (ham : a≤m)
    (ha : F a<N ∧ (M/N)*F a<F m) : a≤origin M N m :=
  originScan_upper M N m a m ham ha

def dense (M m : Nat) : Bool :=
  decide (m>0 ∧ m*m<4*M ∧ M+1<2*F m ∧ F (m-1)<M)

def cap (a : Nat) : Nat := if a≤1 then 4 else if a=2 then 3 else 2

def excludes (D m a b L : Nat) : Bool :=
  (List.range (D-1)).all fun i =>
    let j:=i+1
    let N:=7^j
    let M:=7^D
    decide (min M (F m) ≤ N*layers (m-(if j=1 then a else origin M N m)-b) (if j=1 then L else N))

/-- A witness using whole nonorigin bins and a permitted cardinality interval:
    size 4: interval 1..3 or 2..2; size 3: 1..2; size 2: 1..1. -/
def hasExtraction (D m a n2 n3 n4 : Nat) : Bool :=
  let need:=7-F a
  (List.range (min n4 ((need+2)/3)+1)).any fun x4a =>
    (List.range (min (n4-x4a) ((need+3)/4)+1)).any fun x4b =>
      (List.range (min n3 ((need+1)/2)+1)).any fun x3 =>
        let x2:=need-(3*x4a+4*x4b+2*x3)
        if x2>n2 then false else
          let b:=2*x4a+4*x4b+2*x3+2*x2
          let L:=max 1 (max (if n4>x4a+x4b then 4 else 0)
                   (max (if n3>x3 then 3 else 0)
                     (if n2>x2 ∨ x4a>0 then 2 else 0)))
          excludes D m a b L

/-- All profiles obeying the caps and violating directional weight ≤ 5. -/
def profileCheck (D m a : Nat) : Bool :=
  let C:=cap a
  (List.range (if C≥4 then (m-a)/4+1 else 1)).all fun n4 =>
    (List.range (if C≥3 then (m-a-4*n4)/3+1 else 1)).all fun n3 =>
      (List.range ((m-a-4*n4-3*n3)/2+1)).all fun n2 =>
        if w a+4*n4+2*n3+n2≥6 then hasExtraction D m a n2 n3 n4 else true

def structuralRow (D m : Nat) : Bool :=
  if !dense (7^D) m then true else
    let A:=origin (7^D) 7 m
    decide (A≤3) && (List.range (A+1)).all (fun a =>
      excludes D m a (if a≤1 then 4 else 2) 7 &&
      (if a=2 then excludes D m a 4 4 else if a=3 then excludes D m a 2 4 else true) &&
      (excludes D m a (2*(7-F a)) (cap a) || profileCheck D m a))

-- Split the small certificate into bounded cardinality blocks to keep
-- kernel reduction local.  No native_decide or compiler-trusted result.
theorem structural3a : (List.range 30).all (structuralRow 3)=true := by decide
theorem structural3b : (List.range 8).all (fun i => structuralRow 3 (i+30))=true := by decide
theorem structural4 : (List.range 98).all (structuralRow 4)=true := by decide

theorem structural3_each (m : Nat) (hm : m<38) : structuralRow 3 m=true := by
  by_cases h : m<30
  · exact List.all_eq_true.mp structural3a m (List.mem_range.mpr h)
  · have hh : m-30<8 := by omega
    have hx := List.all_eq_true.mp structural3b (m-30) (List.mem_range.mpr hh)
    have he : m-30+30=m := by omega
    rwa [he] at hx

theorem structural4_each (m : Nat) (hm : m<98) : structuralRow 4 m=true :=
  List.all_eq_true.mp structural4 m (List.mem_range.mpr hm)

/-- Near-half lower bound on aperiodic projected support after period lift. -/
def projection (M N m s : Nat) : Nat :=
  let c:=s-origin M N m
  let e:=min c 5
  max (c+1) (max (layers c (N/7+5)) (layers (c-e) (N/7)+e))

def triangle4 (m s j : Nat) : Bool :=
  let M:=7^4
  let N:=7^j
  let Z:=projection M N m s
  decide (Z≥M/N ∨ (N+1)*Z≥2*(T s+1))

def triangle4Row (m : Nat) : Bool :=
  if !dense (7^4) m then true else
    (List.range 49).all fun s =>
      if s<m/2-1 then true else
        (List.range 3).all fun i => triangle4 m s (i+1)

theorem triangles4 : (List.range 98).all triangle4Row=true := by decide

theorem triangle4_each (m s j : Nat) (hm : m<98) (hs : s<49) (hj : 1≤j ∧ j≤3)
    (hd : dense (7^4) m=true) (hstart : m/2-1≤s) : triangle4 m s j=true := by
  have h := List.all_eq_true.mp triangles4 m (List.mem_range.mpr hm)
  simp [triangle4Row,hd] at h
  have h' := h s hs
  have hn : ¬s<m/2-1 := by omega
  rcases h' with bad | good
  · exact (hn bad).elim
  have hj' : j-1<3 := by omega
  have h'' := good (j-1) hj'
  have he : j-1+1=j := by omega
  rwa [he] at h''

theorem endpoint4 : (List.range 98).all (fun m =>
    if dense (7^4) m && (m==97 || m==98) then
      (List.range 3).all fun i => decide (projection (7^4) (7^(i+1)) m 48≥7^(3-i))
    else true)=true := by decide

/-- Two antipodal bins with r existing opposite pairs, u,v singletons.
    The chosen red counts differ from half by at most 1/2 in each bin,
    and total red count is the floor of half the total. Complementing
    colors gives the ceil choice. -/
theorem balancedOppositeBins (r u v : Nat) :
    ∃ x y z : Nat, x≤r ∧ y≤u ∧ z≤v ∧
      2*(x+y)≤r+u+1 ∧ r+u≤2*(x+y)+1 ∧
      2*(r-x+z)≤r+v+1 ∧ r+v≤2*(r-x+z)+1 ∧
      x+y+(r-x)+z=(2*r+u+v)/2 := by
  let A:=(r+u)/2
  let B:=(2*r+u+v)/2-A
  let x:=max (A-u) (r-B)
  have hA : 2*A≤r+u ∧ r+u≤2*A+1 := by dsimp [A]; omega
  have hB : 2*B≤r+v+1 ∧ r+v≤2*B+1 := by dsimp [A,B]; omega
  have hx : x≤r ∧ x≤A ∧ A≤x+u ∧ r≤x+B ∧ B≤r-x+v := by
    dsimp [x]
    constructor
    · apply Nat.max_le.mpr
      constructor <;> omega
    constructor
    · apply Nat.max_le.mpr
      constructor <;> omega
    have h1 := Nat.le_max_left (A-u) (r-B)
    have h2 := Nat.le_max_right (A-u) (r-B)
    have h3 : max (A-u) (r-B) ≤ r+v-B := by
      apply Nat.max_le.mpr
      constructor <;> (dsimp [A,B] at *; omega)
    omega
  refine ⟨x,A-x,B-(r-x),?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> (dsimp [A,B] at *; omega)

/-- A balanced cubic half or a one-point deletion has ≥6 nonzero
    images modulo the unique index-seven subgroup. -/
theorem cubicBalance : (List.range 38).all (fun m =>
    if dense 343 m then decide (m/2-1≥(origin 343 49 m+1)/2+6 ∧ origin 343 7 m≤3 ∧ 26≤m ∧ m≤36)
    else true)=true := by decide

theorem cubicTriangle : (List.range 18).all (fun s =>
    if s≥12 then decide (T s+1≤4*(F (s-3)+1)) else true)=true := by decide

/-- The order-343, k=18 even middle endpoint cannot have a half
    with support T(18) and boundary ≤17 along its signed envelope.
    The finite word-ball deficit sums the j=0..9 upper bounds. -/
def ballBound (j : Nat) : Nat := if j=0 then 1 else min 343 (38*j-1)
def distanceBound : Nat := ((List.range 10).map fun j => 343-ballBound j).sum

theorem cubicBoundary : distanceBound=1728 ∧ 17*distanceBound<T 18*(343-T 18) := by decide

#print axioms literal_threshold
#print axioms origin_upper
#print axioms structural3a
#print axioms structural3b
#print axioms structural4
#print axioms structural3_each
#print axioms structural4_each
#print axioms triangles4
#print axioms triangle4_each
#print axioms endpoint4
#print axioms balancedOppositeBins
#print axioms cubicBalance
#print axioms cubicTriangle
#print axioms cubicBoundary

end PrimarySeven113
