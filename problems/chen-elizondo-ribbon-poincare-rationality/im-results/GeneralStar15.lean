import Std
namespace GeneralStar15
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedSimpArgs false

def ell (q T : Nat) : Nat := q*(q+1)*T+2*q+1
def N (q : Nat) : Nat := q*(q+1)
def delta (q h a : Nat) : Nat := min (a/q) ((a+h)/(q+1))
def base (q a : Nat) : Nat := a/(q+1)+a/N q+(q-1)*(a/q)
def adj (q h a : Nat) : Nat := delta q h a+a/N q+(q-1)*(a/q)

-- Integral version of the reciprocal identity: 1/(q+1)+1/N+(q-1)/q=1.
theorem reciprocal_numerator (q : Nat) (hq : 1<=q) : q+1+(q-1)*(q+1)=N q := by
  unfold N
  have he : q-1+1=q := by omega
  have hm := congrArg (fun x : Nat => x*(q+1)) he
  rw [Nat.add_mul,Nat.one_mul] at hm
  omega

theorem div_first (q T j : Nat) : j*ell q T/(q+1)=j*q*T+(j*(2*q+1))/(q+1) := by
  have he : j*ell q T=(q+1)*(j*q*T)+j*(2*q+1) := by
    simp [ell,Nat.mul_add,Nat.add_mul,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm,Nat.add_assoc]
  rw [he,Nat.mul_add_div (by omega)]

theorem div_long (q T j : Nat) (hq : 1<=q) : j*ell q T/N q=j*T+(j*(2*q+1))/N q := by
  have hN : 0<N q := Nat.mul_pos (by omega) (by omega)
  have he : j*ell q T=N q*(j*T)+j*(2*q+1) := by
    simp [ell,N,Nat.mul_add,Nat.add_mul,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm,Nat.add_assoc]
  rw [he,Nat.mul_add_div hN]

theorem div_short (q T j : Nat) (hq : 1<=q) : j*ell q T/q=j*(q+1)*T+2*j+j/q := by
  have he : j*ell q T=q*(j*(q+1)*T+2*j)+j := by
    simp [ell,Nat.mul_add,Nat.add_mul,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm,Nat.add_assoc]
  rw [he,Nat.mul_add_div (by omega)]

theorem base_formula (q T j : Nat) (hq : 1<=q) :
  base q (j*ell q T) = j*N q*T+2*(q-1)*j+
    (j*(2*q+1))/(q+1)+(j*(2*q+1))/N q+(q-1)*(j/q) := by
  unfold base
  rw [div_first,div_long q T j hq,div_short q T j hq]
  have hrec : (q-1)*(q+1)+q+1=N q := by
    have := reciprocal_numerator q hq
    omega
  -- isolate the T-dependent expression and use the exact reciprocal numerator
  have hT : j*q*T+j*T+(q-1)*(j*(q+1)*T)=j*N q*T := by
    rw [← hrec]
    simp [Nat.add_mul,Nat.mul_add,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
    omega
  rw [Nat.mul_add (q-1),Nat.mul_add (q-1)]
  have h2 : (q-1)*(2*j)=2*(q-1)*j := by simp [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
  omega

-- Small multiples: j<=k, q=2k.
theorem small_div_first (q j : Nat) (hj : 1<=j) (hjq : j<=q+1) :
    j*(2*q+1)/(q+1)=2*j-1 := by
  apply Nat.div_eq_of_lt_le
  · have hh : 2*j-1+1=2*j := by omega
    have hm := congrArg (fun x : Nat => x*(q+1)) hh
    rw [Nat.add_mul,Nat.one_mul] at hm
    have he : 2*j*(q+1) = j*(2*q+1)+j := by grind
    omega
  · have h : 2*j-1+1=2*j := by omega
    rw [h]
    simp only [Nat.mul_add,Nat.mul_one]
    have he : 2*j*q=j*(2*q) := by grind
    omega

theorem small_div_long (k j : Nat) (hk : 2<=k) (hj : j<=k) :
    j*(2*(2*k)+1)/N (2*k)=0 := by
  apply Nat.div_eq_of_lt
  have hm := Nat.mul_le_mul_right (2*(2*k)+1) hj
  unfold N
  simp [Nat.mul_add,Nat.add_mul,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] at *
  omega

theorem small_base (k T j : Nat) (hk : 2<=k) (hj : 1<=j) (hjk : j<=k) :
    base (2*k) (j*ell (2*k) T)+(j+1)=j*ell (2*k) T := by
  rw [base_formula (2*k) T j (by omega),small_div_first (2*k) j hj (by omega),small_div_long k j hk hjk]
  rw [Nat.div_eq_of_lt (by omega : j<2*k)]
  simp only [Nat.mul_zero,Nat.add_zero]
  unfold ell N
  rw [Nat.mul_add,Nat.mul_add]
  have he : 2*(2*k-1)*j+2*j=2*(2*k)*j := by
    have hh : 2*k-1+1=2*k := by omega
    have hm := congrArg (fun x : Nat => 2*x*j) hh
    simp only [Nat.mul_add,Nat.add_mul,Nat.mul_one] at hm
    exact hm
  grind

theorem delta_ge_floor (q h a : Nat) (hq : 1<=q) : a/(q+1)<=delta q h a := by
  unfold delta
  exact Nat.le_min.mpr ⟨Nat.div_le_div_left (by omega) (by omega),Nat.div_le_div_right (by omega)⟩

-- The prior prefix bound does not interfere with a one-unit bonus.
theorem prefix_bonus (q a : Nat) (hq : 1<=q) (ha : N q<=a) : a/(q+1)+1<=a/q := by
  let b := a/(q+1)
  have hb : q<=b := (Nat.le_div_iff_mul_le (by omega)).2 ha
  have hba : b*(q+1)<=a := Nat.div_mul_le_self a (q+1)
  apply (Nat.le_div_iff_mul_le (by omega : 0<q)).2
  change (b+1)*q<=a
  rw [Nat.add_mul,Nat.one_mul,Nat.mul_add,Nat.mul_one] at *
  omega

theorem ell_large (q T : Nat) (hT : 1<=T) : N q<=ell q T := by
  have h := Nat.mul_le_mul_left (N q) hT
  simp [ell,N] at *
  omega

theorem small_div_adj (k T j : Nat) (hk : 2<=k) (hj : 1<=j) (hjk : j<=k) (hT : 1<=T) :
  delta (2*k) (k-1) (j*ell (2*k) T) = j*ell (2*k) T/(2*k+1)+(if j<k then 1 else 0) := by
  let q := 2*k
  let a := j*ell q T
  let b := a/(q+1)
  have hq : 1<=q := by dsimp [q]; omega
  have ha : N q<=a := by
    have hl := ell_large q T hT
    have hm := Nat.mul_le_mul_right (ell q T) hj
    simp only [Nat.one_mul] at hm
    exact Nat.le_trans hl hm
  have hb : b=j*q*T+2*j-1 := by
    dsimp [b,a]
    rw [div_first,small_div_first q j hj (by dsimp [q]; omega)]
    omega
  have he : a=b*(q+1)+(q+1-j) := by
    have hjs : j<=q+1 := by dsimp [q]; omega
    have hb2 : b+1=j*q*T+2*j := by omega
    have hm := congrArg (fun x : Nat => x*(q+1)) hb2
    rw [Nat.add_mul,Nat.one_mul] at hm
    have hprod : (j*q*T+2*j)*(q+1)=a+j := by
      dsimp [a,ell]
      grind
    omega
  have hp := prefix_bonus q a hq ha
  have hdiv : (a+(k-1))/(q+1)=b+(if j<k then 1 else 0) := by
    by_cases hjk' : j<k
    · simp [hjk']
      apply Nat.div_eq_of_lt_le
      · rw [Nat.add_mul,Nat.one_mul]
        dsimp [q] at he ⊢
        omega
      · have ht : (b+1+1)*(q+1)=b*(q+1)+2*(q+1) := by grind
        rw [ht]
        dsimp [q] at he ⊢
        omega
    · simp [hjk']
      apply Nat.div_eq_of_lt_le
      · omega
      · rw [Nat.add_mul,Nat.one_mul]
        dsimp [q] at he ⊢
        omega
  change min (a/q) ((a+(k-1))/(q+1))=b+(if j<k then 1 else 0)
  rw [hdiv]
  apply Nat.min_eq_right
  split <;> omega

theorem early_deficiency (k T j : Nat) (hk : 2<=k) (hj : 1<=j) (hjk : j<k) (hT : 1<=T) :
  adj (2*k) (k-1) (j*ell (2*k) T)+j=j*ell (2*k) T := by
  have hb := small_base k T j hk hj (by omega)
  unfold adj base at *
  rw [small_div_adj k T j hk hj (by omega) hT]
  simp [hjk]
  omega

theorem critical_deficiency (k T : Nat) (hk : 2<=k) (hT : 1<=T) :
  adj (2*k) (k-1) (k*ell (2*k) T)+(k+1)=k*ell (2*k) T := by
  have hb := small_base k T k hk (by omega) (by omega)
  unfold adj base at *
  rw [small_div_adj k T k hk (by omega) (by omega) hT]
  simp
  exact hb

-- Ceil(j/(q+1)) <= floor(2j/(q+1)) as soon as 2j>=q+1.
theorem ceil_le_double (q j : Nat) (_hq : 1<=q) (hj : q+1<=2*j) :
    ((j+q)/(q+1))*(q+1)<=2*j := by
  by_cases h : q<=j
  · have hm := Nat.div_mul_le_self (j+q) (q+1)
    omega
  · have hdiv : (j+q)/(q+1)=1 := by
      apply Nat.div_eq_of_lt_le <;> omega
    rw [hdiv,Nat.one_mul]
    exact hj

theorem later_floor_pair (q j : Nat) (hq : 1<=q) (hj : q+1<=2*j) :
    2*j <= (j*(2*q+1))/(q+1)+(j*(2*q+1))/N q := by
  let c := (j+q)/(q+1)
  have hc : c<=2*j := by
    apply (Nat.div_le_iff_le_mul (by omega : 0<q+1)).2
    have h0 : 2*j<=2*j*(q+1) := by
      have := Nat.mul_le_mul_left (2*j) (by omega : 1<=q+1)
      simpa using this
    omega
  have hcb : j<=c*(q+1) := by
    have hm := Nat.mod_add_div (j+q) (q+1)
    have hr := Nat.mod_lt (j+q) (by omega : 0<q+1)
    dsimp [c]
    rw [Nat.mul_comm (q+1) ((j+q)/(q+1))] at hm
    omega
  have hca : c*(q+1)<=2*j := ceil_le_double q j hq hj
  have hfirst : 2*j-c <= (j*(2*q+1))/(q+1) := by
    apply (Nat.le_div_iff_mul_le (by omega : 0<q+1)).2
    have hsum : (2*j-c)+c=2*j := by omega
    have hm := congrArg (fun x : Nat => x*(q+1)) hsum
    rw [Nat.add_mul] at hm
    have he : 2*j*(q+1)=j*(2*q+1)+j := by grind
    omega
  have hsecond : c<=(j*(2*q+1))/N q := by
    apply (Nat.le_div_iff_mul_le (Nat.mul_pos (by omega : 0<q) (by omega : 0<q+1))).2
    have hm := Nat.mul_le_mul_right q hca
    have he : c*N q=c*(q+1)*q := by simp [N,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
    change c * N q <= j*(2*q+1)
    rw [he]
    have he2 : j*(2*q+1)=2*j*q+j := by grind
    omega
  omega

theorem later_deficiency_j (k T j : Nat) (hk : 2<=k) (hj : k+1<=j) :
    j*ell (2*k) T <= adj (2*k) (k-1) (j*ell (2*k) T)+j := by
  let q := 2*k
  have hq : 1<=q := by dsimp [q]; omega
  have hp := later_floor_pair q j hq (by dsimp [q]; omega)
  have hf := base_formula q T j hq
  have hd := delta_ge_floor q (k-1) (j*ell q T) hq
  have hbase : base q (j*ell q T)<=adj q (k-1) (j*ell q T) := by
    unfold base adj
    omega
  have he : 2*(q-1)*j+2*j=2*q*j := by
    have h0 : q-1+1=q := by omega
    have hh := congrArg (fun x : Nat => 2*x*j) h0
    simp only [Nat.mul_add,Nat.add_mul,Nat.mul_one] at hh
    exact hh
  change j*ell q T<=adj q (k-1) (j*ell q T)+j
  have hL : j*ell q T=j*N q*T+2*q*j+j := by
    simp [ell,N,Nat.mul_add,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm,Nat.add_assoc]
  omega

-- Uniform remainder bound on the unmodified floor sum.
theorem deficiency_cap (q h a : Nat) (hq : 1<=q) : a<=adj q h a+q := by
  let A := a/(q+1)
  let B := a/N q
  let C := a/q
  have hn : 0<N q := Nat.mul_pos (by omega) (by omega)
  have h1 : a<(A+1)*(q+1) := by
    have := Nat.mod_add_div a (q+1)
    have := Nat.mod_lt a (by omega : 0<q+1)
    dsimp [A]
    rw [Nat.add_mul,Nat.one_mul,Nat.mul_comm (a/(q+1)) (q+1)]
    omega
  have h2 : a<(B+1)*N q := by
    have := Nat.mod_add_div a (N q)
    have := Nat.mod_lt a hn
    dsimp [B]
    rw [Nat.add_mul,Nat.one_mul,Nat.mul_comm (a/N q) (N q)]
    omega
  have h3 : a<(C+1)*q := by
    have := Nat.mod_add_div a q
    have := Nat.mod_lt a (by omega : 0<q)
    dsimp [C]
    rw [Nat.add_mul,Nat.one_mul,Nat.mul_comm (a/q) q]
    omega
  have h1' : q*a <= N q*(A+1) := by
    have hm := Nat.mul_le_mul_left q (Nat.le_of_lt h1)
    have he : q*((A+1)*(q+1))=N q*(A+1) := by simp [N,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
    rw [he] at hm
    exact hm
  have h3' : ((q-1)*(q+1))*a <= N q*((q-1)*(C+1)) := by
    have hm := Nat.mul_le_mul_left ((q-1)*(q+1)) (Nat.le_of_lt h3)
    have he : (q-1)*(q+1)*((C+1)*q)=N q*((q-1)*(C+1)) := by simp [N,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
    rw [he] at hm
    exact hm
  have hr := reciprocal_numerator q hq
  have he1 : q*a+a+((q-1)*(q+1))*a=N q*a := by
    rw [←hr,Nat.add_mul,Nat.add_mul,Nat.one_mul]
  have he2 : N q*(A+1)+(B+1)*N q+N q*((q-1)*(C+1))=N q*(base q a+q+1) := by
    unfold base
    change N q*(A+1)+(B+1)*N q+N q*((q-1)*(C+1))=N q*(A+B+(q-1)*C+q+1)
    rw [Nat.mul_comm (B+1)]
    have h : (A+1)+(B+1)+(q-1)*(C+1)=A+B+(q-1)*C+q+1 := by
      rw [Nat.mul_add,Nat.mul_one]
      omega
    rw [←h]
    simp only [Nat.mul_add]
  have hs : N q*a<N q*(base q a+q+1) := by omega
  have hs' := Nat.lt_of_mul_lt_mul_left hs
  have hd := delta_ge_floor q h a hq
  unfold base adj at *
  omega

theorem first_drop (l j : Nat) (hj : 1<=j) (hjl : j<=l+1) : j*l/(l+1)=j-1 := by
  apply Nat.div_eq_of_lt_le
  · have hm := congrArg (fun x : Nat => x*(l+1)) (show j-1+1=j by omega)
    rw [Nat.add_mul,Nat.one_mul] at hm
    have he : j*(l+1)=j*l+j := by simp [Nat.mul_add]
    omega
  · rw [show j-1+1=j by omega,Nat.mul_add,Nat.mul_one]
    omega

theorem second_drop_early (k l j : Nat) (hj : j<=k) : j*l/(k*l+1)=0 := by
  apply Nat.div_eq_of_lt
  have hm := Nat.mul_le_mul_right l hj
  omega

theorem second_drop_later (k l j : Nat) (hl : 1<=l) (hj : k+1<=j) : 1<=j*l/(k*l+1) := by
  apply (Nat.le_div_iff_mul_le (by omega : 0<k*l+1)).2
  have hm := Nat.mul_le_mul_right l hj
  rw [Nat.add_mul,Nat.one_mul] at hm
  omega

theorem first_drop_large (k l j : Nat) (hl : 2*k<=l) (hj : 2*k+1<=j) : 2*k<=j*l/(l+1) := by
  apply (Nat.le_div_iff_mul_le (by omega : 0<l+1)).2
  have hm := Nat.mul_le_mul_right l hj
  rw [Nat.add_mul,Nat.one_mul] at hm
  rw [Nat.mul_add,Nat.mul_one]
  omega

-- The exact critical divisor-degree deficits including the modified arms.
theorem early_total (k T j : Nat) (hk : 2<=k) (hj : 1<=j) (hjk : j<k) (hT : 1<=T) :
  let l := ell (2*k) T
  adj (2*k) (k-1) (j*l)+j*l/(l+1)+j*l/(k*l+1)+1=j*l := by
  dsimp
  have hl : k<=ell (2*k) T := by unfold ell; omega
  rw [first_drop _ _ hj (by omega),second_drop_early _ _ _ (by omega)]
  have := early_deficiency k T j hk hj hjk hT
  omega

theorem critical_total (k T : Nat) (hk : 2<=k) (hT : 1<=T) :
  let l := ell (2*k) T
  adj (2*k) (k-1) (k*l)+k*l/(l+1)+k*l/(k*l+1)+2=k*l := by
  dsimp
  have hl : k<=ell (2*k) T := by unfold ell; omega
  rw [first_drop _ _ (by omega) (by omega),second_drop_early _ _ _ (by omega)]
  have := critical_deficiency k T hk hT
  omega

theorem later_total_clamped (k T j U V : Nat) (hk : 2<=k) (hj : k+1<=j)
    (hU : 2*k+1<=U) (hV : 1<=V) :
  let l := ell (2*k) T
  j*l<=adj (2*k) (k-1) (j*l)+min U (j*l/(l+1))+min V (j*l/(k*l+1)) := by
  dsimp
  let l := ell (2*k) T
  have hl : 2*k+1<=l := by dsimp [l]; unfold ell; omega
  by_cases hs : j<=2*k+1
  · have h1 := first_drop l j (by omega) (by omega)
    have h2 := second_drop_later k l j (by omega) hj
    have hd := later_deficiency_j k T j hk hj
    change j*l<=adj (2*k) (k-1) (j*l)+min U (j*l/(l+1))+min V (j*l/(k*l+1))
    change j*l<=adj (2*k) (k-1) (j*l)+j at hd
    rw [h1,Nat.min_eq_right (by omega : j-1<=U)]
    have hm : 1<=min V (j*l/(k*l+1)) := Nat.le_min.mpr ⟨hV,h2⟩
    omega
  · have h1 := first_drop_large k l j (by omega) (by omega)
    have hm : 2*k<=min U (j*l/(l+1)) := Nat.le_min.mpr ⟨by omega,h1⟩
    have hd := deficiency_cap (2*k) (k-1) (j*l) (by omega)
    change j*l<=adj (2*k) (k-1) (j*l)+min U (j*l/(l+1))+min V (j*l/(k*l+1))
    exact Nat.le_trans hd (Nat.le_trans (Nat.add_le_add_left hm _) (Nat.le_add_right _ _))

#print axioms early_total
#print axioms critical_total
#print axioms later_total_clamped
end GeneralStar15
