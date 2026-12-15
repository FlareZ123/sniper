import Lean

namespace HexColumnParity16

def sq (x : Int) : Int := x*x

theorem sq_mod_two (x : Int) : sq x % 2 = x % 2 := by
  unfold sq
  rw [Int.mul_emod]
  rcases Int.emod_two_eq x with h|h <;> simp [h]

theorem sq_mod_four (x : Int) : sq x % 4 = x % 2 := by
  unfold sq
  rw [Int.mul_emod x x 4]
  have h : x%4=0 ∨ x%4=1 ∨ x%4=2 ∨ x%4=3 := by omega
  rcases h with h|h|h|h <;> rw [h] <;> omega

theorem odd_sq_mod_eight (x : Int) (hodd : x%2=1) : sq x % 8 = 1 := by
  unfold sq
  rw [Int.mul_emod x x 8]
  have h : x%8=1 ∨ x%8=3 ∨ x%8=5 ∨ x%8=7 := by omega
  rcases h with h|h|h|h <;> rw [h] <;> decide

theorem row_mass_parity (k x y c p : Int)
    (hm : k=2*x*y-sq c-sq p) : k%2=(c+p)%2 := by
  have he : k=2*(x*y)-sq c-sq p := by simpa [Int.mul_assoc] using hm
  have h1 := sq_mod_two c
  have h2 := sq_mod_two p
  omega

theorem top_mass_parity (k x zp z q p : Int)
    (hx : x=zp-z) (hm : k=x*(zp+z-2*q)-sq p) : k%2=(x+p)%2 := by
  have he : k=sq x+2*(x*(z-q))-sq p := by unfold sq at *; grind
  have h1 := sq_mod_two x
  have h2 := sq_mod_two p
  omega

theorem row_current (k x xn y c p pn : Int)
    (hm : k=2*x*y-sq c-sq p) (hkin : xn-x=pn-c) :
    (k+xn+pn)%2=(x+p)%2 := by
  have h := row_mass_parity k x y c p hm
  omega

def sumRows (K : Nat -> Int) : Nat -> Int
  | 0 => 0
  | n+1 => sumRows K n + K n

theorem prefix_current (K X P : Nat -> Int) (n : Nat)
    (h : forall j, j<n -> (K j+X (j+1)+P (j+1))%2=(X j+P j)%2) :
    (sumRows K n+X n+P n)%2=(X 0+P 0)%2 := by
  induction n with
  | zero => simp [sumRows]
  | succ n ih =>
    have hp := ih (fun j hj => h j (by omega))
    have hn := h n (by omega)
    rw [sumRows]
    omega

-- T is the top row index, so h=T+1 rows. All integer data, arbitrary h.
theorem column_mass_parity (T : Nat) (K X Y C P : Nat -> Int) (zp z q : Int)
    (hp0 : P 0=0)
    (hm : forall j, j<T -> K j=2*X j*Y j-sq (C (j+1))-sq (P j))
    (hkin : forall j, j<T -> X (j+1)-X j=P (j+1)-C (j+1))
    (hx : X T=zp-z) (htop : K T=X T*(zp+z-2*q)-sq (P T)) :
    (sumRows K (T+1))%2=X 0%2 := by
  have h := prefix_current K X P T (fun j hj => row_current (K j) (X j) (X (j+1)) (Y j) (C (j+1)) (P j) (P (j+1)) (hm j hj) (hkin j hj))
  have ht := top_mass_parity (K T) (X T) zp z q (P T) hx htop
  rw [sumRows]
  omega

theorem sum_constant_parity (K : Nat -> Int) (n : Nat) (a : Int)
    (h : forall j, j<n -> K j%2=a%2) : (sumRows K n)%2=((n:Int)*a)%2 := by
  induction n with
  | zero => simp [sumRows]
  | succ n ih =>
    have hi := ih (fun j hj => h j (by omega))
    have hj := h n (by omega)
    rw [sumRows]
    have hn : ((n+1:Nat):Int)*a=(n:Int)*a+a := by
      have he : ((n+1:Nat):Int)=(n:Int)+1 := by omega
      rw [he, Int.add_mul, Int.one_mul]
    rw [hn]
    omega

theorem bottom_mass_parity (k x q c : Int) (hm : k=2*x*q-sq c) : k%2=c%2 := by
  have h := row_mass_parity k x q c 0 (by simpa [sq] using hm)
  simpa using h

theorem even_width_mod_four (k x q c : Int) (hx : x%2=0)
    (hm : k=2*x*q-sq c) : k%4=(- (c%2))%4 := by
  have h2 : (2*x)%4=0 := by omega
  have hprod : (2*x*q)%4=0 := by rw [Int.mul_emod (2*x) q 4,h2]; simp
  have hs := sq_mod_four c
  omega

theorem odd_width_mod_four (k x q c : Int) (hx : x%2=1) (hc : c%2=1)
    (hm : k=2*x*q-sq c) : k%4=(2*q-1)%4 := by
  have h2 : (2*x)%4=2 := by omega
  have hprod : (2*x*q)%4=(2*q)%4 := by
    rw [Int.mul_emod (2*x) q 4,h2, Int.mul_emod 2 q 4]
    rfl
  have hs := sq_mod_four c
  omega

theorem even_width_height_odd_clip (k x q c : Int) (hx : x%2=0) (hq : q%2=0)
    (hc : c%2=1) (hm : k=2*x*q-sq c) : k%8=7 := by
  have h1 : x=2*(x/2) := by omega
  have h2 : q=2*(q/2) := by omega
  have hprod : 2*x*q=8*((x/2)*(q/2)) := by grind
  have hs := odd_sq_mod_eight c hc
  omega

-- Once the column parity identity is applied, this proves all homogeneous
-- two-column exclusions. Equal residues mod 8 suffice; equal masses not needed.
theorem two_homogeneous_bottoms (a k k' x x' q q' c c' : Int)
    (hk : k%8=a%8) (hk' : k'%8=a%8)
    (hm : k=2*x*q-sq c) (hm' : k'=2*x'*q'-sq c')
    (hq : q'=q-c) (hx : x%2=x'%2) (he : a%2=0 -> x%2=0) :
    (a%8=0 ∨ a%8=4 ∨ a%8=7) ∧ (a%2=1 -> x%2=0) := by
  have hc : c%2=a%2 := by have h := bottom_mass_parity k x q c hm; omega
  have hc' : c'%2=a%2 := by have h := bottom_mass_parity k' x' q' c' hm'; omega
  by_cases ha : a%2=0
  · have hh := even_width_mod_four k x q c (he ha) hm
    omega
  · have hao : a%2=1 := by omega
    by_cases hxe : x%2=0
    · have hxe' : x'%2=0 := by omega
      by_cases hqe : q%2=0
      · have hh := even_width_height_odd_clip k x q c hxe hqe (by omega) hm
        omega
      · have hqe' : q'%2=0 := by omega
        have hh := even_width_height_odd_clip k' x' q' c' hxe' hqe' (by omega) hm'
        omega
    · have hxo : x%2=1 := by omega
      have hxo' : x'%2=1 := by omega
      have h1 := odd_width_mod_four k x q c hxo (by omega) hm
      have h2 := odd_width_mod_four k' x' q' c' hxo' (by omega) hm'
      omega

-- The exact single-kink cap correction.  The local current is telescoped
-- over the bottom l rows in the manuscript; no smooth interpolation is used.
theorem bottom_prefix_step (k x xp q qn c p cn : Int)
    (hm : k=2*x*(qn-q)-sq cn-sq p) (hkin : x-xp=p-c) :
    k=(2*x*qn-sq cn)-(2*xp*q-sq c)+2*q*(c-p)-sq c-sq p := by
  unfold sq at *; grind

theorem lower_cap_shift (q qp qn c p : Int)
    (hc : c=q-qn) (hp : p=qp-q) :
    sq qn-sq q + 2*q*(c-p)-sq c-sq p = sq q-sq qp := by
  unfold sq at *; grind

theorem upper_cap_shift (q qp qn c p : Int)
    (hc : c=q-qn) (hp : p=qp-q) :
    sq q-sq qp - (2*q*(c-p)-sq c-sq p) = sq qn-sq q := by
  unfold sq at *; grind

theorem kink_added_center (q qn c x : Int) (hc : c=q-qn) :
    sq qn-sq q+2*x*q-sq c=2*q*(x-c) := by
  unfold sq at *; grind

theorem kink_removed_center (q qp c x : Int) :
    sq q-sq qp-(2*x*q-sq c) = sq q-sq qp-2*q*x+sq c := by
  grind

-- Pure finite-row summation lemma, with the exact prefix current.
theorem telescoping_current (K J E : Nat -> Int) (l : Nat)
    (h : forall j, j<l -> K j=J (j+1)-J j+E j) :
    sumRows K l = J l-J 0+sumRows E l := by
  induction l with
  | zero => simp [sumRows]
  | succ l ih =>
    have hp := ih (fun j hj => h j (by omega))
    have hn := h l (by omega)
    rw [sumRows, sumRows]
    omega

-- Height two: exact scalar interleaving, no averaging or seam substitution.
theorem interleaved_bottom (k x q qnext c wprev w : Int)
    (hc : c=q-qnext) (hx : x=wprev-w+c) (hm : k=2*x*q-sq c) :
    k=sq q+2*q*(wprev-w)-sq qnext := by unfold sq at *; grind

theorem interleaved_top (k x zp z qp q p wp w : Int)
    (hx : x=zp-z) (hp : p=qp-q) (hwp : wp=zp-qp) (hw : w=z-q)
    (hm : k=x*(zp+z-2*q)-sq p) :
    k=sq wp+2*wp*(qp-q)-sq w := by unfold sq at *; grind

def cap3 (x y z : Int) : Int := sq y+2*x*y+sq z

theorem interleaved_cap (x y z w : Int) :
    cap3 x y z-cap3 y z w=sq y+2*y*(x-z)-sq w := by unfold cap3 sq; grind

/- A rank certificate proves the small-prime computational obstruction
   directly in the kernel; arbitrary long paths need not be enumerated. -/
def mass4 (x y z w : Int) : Int := sq y+2*y*(x-z)-sq w

def rank3 (x y z : Fin 3) : Nat :=
  #[0,0,0,0,0,0,0,0,0,1,4,4,2,1,1,3,2,2,1,4,4,3,2,2,2,1,1][x.val*9+y.val*3+z.val]!

def rank5 (x y z : Fin 5) : Nat :=
  #[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,11,3,1,1,3,2,9,10,10,9,1,9,5,5,9,11,3,9,9,3,9,1,2,2,1,11,2,2,2,2,11,8,4,4,8,10,7,1,1,7,1,10,6,6,10,10,1,8,8,1,11,2,2,2,2,10,1,8,8,1,1,10,6,6,10,10,7,1,1,7,11,8,4,4,8,11,3,1,1,3,9,1,2,2,1,11,3,9,9,3,1,9,5,5,9,2,9,10,10,9][x.val*25+y.val*5+z.val]!

set_option maxRecDepth 10000 in
theorem rank3_edges : forall x y z w : Fin 3,
    mass4 x.val y.val z.val w.val % 3 = 1 -> rank3 x y z < rank3 y z w := by decide

theorem rank3_bound : forall x y z : Fin 3, rank3 x y z <= 4 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
theorem rank5_edges : forall x y z w : Fin 5,
    mass4 x.val y.val z.val w.val % 5 = 2 -> rank5 x y z < rank5 y z w := by decide

set_option maxRecDepth 10000 in
theorem rank5_bound : forall x y z : Fin 5, rank5 x y z <= 11 := by decide

theorem finite_rank_path {p L N : Nat} (a : Nat -> Fin p)
    (rank : Fin p -> Fin p -> Fin p -> Nat)
    (hb : forall x y z, rank x y z <= L)
    (he : forall i, i<N -> rank (a i) (a (i+1)) (a (i+2)) < rank (a (i+1)) (a (i+2)) (a (i+3))) : N<=L := by
  have h : forall i, i<=N -> i<=rank (a i) (a (i+1)) (a (i+2)) := by
    intro i hi
    induction i with
    | zero => omega
    | succ i ih =>
      have h1 := ih (by omega)
      have h2 := he i (by omega)
      have h3 : i+1+1=i+2 := by omega
      have h4 : i+1+2=i+3 := by omega
      rw [h3,h4]
      omega
  have hN := h N (by omega)
  have hL := hb (a N) (a (N+1)) (a (N+2))
  omega

theorem mod3_path (N : Nat) (a : Nat -> Fin 3)
    (h : forall i, i<N -> mass4 (a i).val (a (i+1)).val (a (i+2)).val (a (i+3)).val % 3=1) : N<=4 := by
  exact finite_rank_path a rank3 rank3_bound (fun i hi => rank3_edges _ _ _ _ (h i hi))

theorem mod5_path (N : Nat) (a : Nat -> Fin 5)
    (h : forall i, i<N -> mass4 (a i).val (a (i+1)).val (a (i+2)).val (a (i+3)).val % 5=2) : N<=11 := by
  exact finite_rank_path a rank5 rank5_bound (fun i hi => rank5_edges _ _ _ _ (h i hi))

#print axioms column_mass_parity
#print axioms sum_constant_parity
#print axioms two_homogeneous_bottoms
#print axioms bottom_prefix_step
#print axioms lower_cap_shift
#print axioms upper_cap_shift
#print axioms kink_added_center
#print axioms kink_removed_center
#print axioms telescoping_current
#print axioms interleaved_bottom
#print axioms interleaved_top
#print axioms interleaved_cap
#print axioms mod3_path
#print axioms mod5_path

end HexColumnParity16
