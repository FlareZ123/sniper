import Std
namespace UniversalStar15
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedSimpArgs false

def N (q : Nat) : Nat := q*(q+1)
def rho (q r : Nat) : Nat := (r+1)*q+r
def ell (q r T : Nat) : Nat := N q*T+rho q r
def hshift (q k r : Nat) : Nat := (r-1)*(q+1)+(k-1)
def delta (q h a : Nat) : Nat := min (a/q) ((a+h)/(q+1))
def base (q a : Nat) : Nat := a/(q+1)+a/N q+(q-1)*(a/q)
def adj (q h a : Nat) : Nat := delta q h a+a/N q+(q-1)*(a/q)

theorem reciprocal_numerator (q : Nat) (hq : 1<=q) : q+1+(q-1)*(q+1)=N q := by
  unfold N
  have he : q-1+1=q := by omega
  have hm := congrArg (fun x : Nat => x*(q+1)) he
  rw [Nat.add_mul,Nat.one_mul] at hm
  omega

theorem div_first (q r T j : Nat) : j*ell q r T/(q+1)=j*q*T+(j*rho q r)/(q+1) := by
  have he : j*ell q r T=(q+1)*(j*q*T)+j*rho q r := by
    simp [ell,N,Nat.mul_add,Nat.add_mul,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm,Nat.add_assoc]
  rw [he,Nat.mul_add_div (by omega)]

theorem div_long (q r T j : Nat) (hq : 1<=q) : j*ell q r T/N q=j*T+(j*rho q r)/N q := by
  have hN : 0<N q := Nat.mul_pos (by omega) (by omega)
  have he : j*ell q r T=N q*(j*T)+j*rho q r := by
    simp [ell,N,Nat.mul_add,Nat.add_mul,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm,Nat.add_assoc]
  rw [he,Nat.mul_add_div hN]

theorem div_short (q r T j : Nat) (hq : 1<=q) : j*ell q r T/q=j*(q+1)*T+j*(r+1)+j*r/q := by
  have he : j*ell q r T=q*(j*(q+1)*T+j*(r+1))+j*r := by
    simp [ell,N,rho,Nat.mul_add,Nat.add_mul,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm,Nat.add_assoc]
  rw [he,Nat.mul_add_div (by omega)]

theorem base_formula (q r T j : Nat) (hq : 1<=q) :
  base q (j*ell q r T) = j*N q*T+(q-1)*(j*(r+1))+
    (j*rho q r)/(q+1)+(j*rho q r)/N q+(q-1)*(j*r/q) := by
  unfold base
  rw [div_first,div_long q r T j hq,div_short q r T j hq]
  have hrec : (q-1)*(q+1)+q+1=N q := by
    have := reciprocal_numerator q hq
    omega
  have hT : j*q*T+j*T+(q-1)*(j*(q+1)*T)=j*N q*T := by
    rw [← hrec]
    simp [Nat.add_mul,Nat.mul_add,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
    omega
  rw [Nat.mul_add (q-1),Nat.mul_add (q-1)]
  omega

-- j*rho = j*(r+1)*(q+1)-j, without truncated subtraction.
theorem rho_identity (q r j : Nat) : j*rho q r+j=j*(r+1)*(q+1) := by
  unfold rho
  grind

theorem small_div_first (q r j : Nat) (hj : 1<=j) (hjq : j<=q+1) :
    j*rho q r/(q+1)=j*(r+1)-1 := by
  have hp : 1<=j*(r+1) := Nat.mul_pos (by omega) (by omega)
  have he := rho_identity q r j
  apply Nat.div_eq_of_lt_le
  · have hh : j*(r+1)-1+1=j*(r+1) := by omega
    have hm := congrArg (fun x : Nat => x*(q+1)) hh
    rw [Nat.add_mul,Nat.one_mul] at hm
    omega
  · rw [show j*(r+1)-1+1=j*(r+1) by omega]
    omega

theorem small_div_long (k r j : Nat) (hk : 2<=k) (hr : 1<=r) (hj : j<=k) :
    j*rho (k*(r+1)) r/N (k*(r+1))=0 := by
  let q := k*(r+1)
  have hq : 1<=q := Nat.mul_pos (by omega) (by omega)
  have hkr : k*r<q := by dsimp [q]; rw [Nat.mul_add,Nat.mul_one]; omega
  have hkρ : k*rho q r=q*q+k*r := by
    unfold rho
    have hh : k*(r+1)=q := rfl
    rw [Nat.mul_add,←Nat.mul_assoc,hh]
  change j*rho q r/N q=0
  apply Nat.div_eq_of_lt
  have hm := Nat.mul_le_mul_right (rho q r) hj
  unfold N
  rw [Nat.mul_add,Nat.mul_one]
  omega

theorem small_div_short (k r j : Nat) (hk : 2<=k) (hj : j<=k) :
    j*r/(k*(r+1))=0 := by
  apply Nat.div_eq_of_lt
  have hm := Nat.mul_le_mul_right r hj
  rw [Nat.mul_add,Nat.mul_one]
  omega

theorem small_base (k r T j : Nat) (hk : 2<=k) (hr : 1<=r) (hj : 1<=j) (hjk : j<=k) :
    base (k*(r+1)) (j*ell (k*(r+1)) r T)+(r*j+1)=j*ell (k*(r+1)) r T := by
  let q := k*(r+1)
  have hq : 1<=q := Nat.mul_pos (by omega) (by omega)
  have hqk : k<=q := by
    dsimp [q]
    rw [Nat.mul_add,Nat.mul_one]
    omega
  change base q (j*ell q r T)+(r*j+1)=j*ell q r T
  rw [base_formula q r T j hq,small_div_first q r j hj (by omega)]
  have hl := small_div_long k r j hk hr hjk
  have hs := small_div_short k r j hk hjk
  change j*rho q r/N q=0 at hl
  change j*r/q=0 at hs
  rw [hl,hs]
  simp only [Nat.mul_zero,Nat.add_zero]
  have hp : 1<=j*(r+1) := Nat.mul_pos (by omega) (by omega)
  have hqj : (q-1)*(j*(r+1))+j*(r+1)=q*(j*(r+1)) := by
    have hm := congrArg (fun x : Nat => x*(j*(r+1))) (show q-1+1=q by omega)
    simpa [Nat.add_mul] using hm
  have he : j*ell q r T=j*N q*T+q*(j*(r+1))+r*j := by
    unfold ell rho
    grind
  omega

theorem delta_ge_floor (q h a : Nat) (hq : 1<=q) : a/(q+1)<=delta q h a := by
  unfold delta
  exact Nat.le_min.mpr ⟨Nat.div_le_div_left (by omega) (by omega),Nat.div_le_div_right (by omega)⟩

-- If a >= r N, the earlier prefix allows all r units of bonus.
theorem prefix_bonus (q r a : Nat) (hq : 1<=q) (ha : r*N q<=a) : a/(q+1)+r<=a/q := by
  let b := a/(q+1)
  have hrq : r*q<=b := by
    apply (Nat.le_div_iff_mul_le (by omega : 0<q+1)).2
    simpa [N,Nat.mul_assoc] using ha
  have hba : b*(q+1)<=a := Nat.div_mul_le_self a (q+1)
  apply (Nat.le_div_iff_mul_le (by omega : 0<q)).2
  change (b+r)*q<=a
  rw [Nat.add_mul,Nat.mul_add,Nat.mul_one] at *
  omega

theorem ell_large (q r T : Nat) (hT : r<=T) : r*N q<=ell q r T := by
  have hm := Nat.mul_le_mul_left (N q) hT
  rw [Nat.mul_comm (N q) r] at hm
  unfold ell
  omega

theorem small_div_adj (k r T j : Nat) (hk : 2<=k) (hr : 1<=r) (hj : 1<=j) (hjk : j<=k) (hT : r<=T) :
  let q := k*(r+1)
  delta q (hshift q k r) (j*ell q r T) = j*ell q r T/(q+1)+(r-1)+(if j<k then 1 else 0) := by
  dsimp
  let q := k*(r+1)
  let a := j*ell q r T
  let b := a/(q+1)
  have hq : 1<=q := Nat.mul_pos (by omega) (by omega)
  have hqk : k<=q := by dsimp [q]; rw [Nat.mul_add,Nat.mul_one]; omega
  have ha : r*N q<=a := by
    have hl := ell_large q r T hT
    have hm := Nat.mul_le_mul_right (ell q r T) hj
    simp only [Nat.one_mul] at hm
    exact Nat.le_trans hl hm
  have hb : b=j*q*T+(j*(r+1)-1) := by
    dsimp [b,a]
    rw [div_first,small_div_first q r j hj (by omega)]
  have he : a=b*(q+1)+(q+1-j) := by
    have hp : 1<=j*(r+1) := Nat.mul_pos (by omega) (by omega)
    have hb2 : b+1=j*q*T+j*(r+1) := by omega
    have hm := congrArg (fun x : Nat => x*(q+1)) hb2
    rw [Nat.add_mul,Nat.one_mul] at hm
    have hprod : (j*q*T+j*(r+1))*(q+1)=a+j := by
      dsimp [a,ell,N,rho]
      grind
    omega
  have hp := prefix_bonus q r a hq ha
  have hdiv : (a+hshift q k r)/(q+1)=b+(r-1)+(if j<k then 1 else 0) := by
    unfold hshift
    by_cases hjk' : j<k
    · simp [hjk']
      apply Nat.div_eq_of_lt_le
      · have ht : (b+(r-1)+1)*(q+1)=b*(q+1)+(r-1)*(q+1)+(q+1) := by grind
        rw [ht]
        omega
      · have ht : (b+(r-1)+1+1)*(q+1)=b*(q+1)+(r-1)*(q+1)+2*(q+1) := by grind
        rw [ht]
        omega
    · simp [hjk']
      apply Nat.div_eq_of_lt_le
      · rw [Nat.add_mul]
        omega
      · have ht : (b+(r-1)+1)*(q+1)=b*(q+1)+(r-1)*(q+1)+(q+1) := by grind
        rw [ht]
        omega
  change min (a/q) ((a+hshift q k r)/(q+1))=b+(r-1)+(if j<k then 1 else 0)
  rw [hdiv]
  apply Nat.min_eq_right
  split <;> omega

theorem early_deficiency (k r T j : Nat) (hk : 2<=k) (hr : 1<=r) (hj : 1<=j) (hjk : j<k) (hT : r<=T) :
  let q := k*(r+1)
  adj q (hshift q k r) (j*ell q r T)+r*(j-1)+1=j*ell q r T := by
  dsimp
  have hb := small_base k r T j hk hr hj (by omega)
  have hd := small_div_adj k r T j hk hr hj (by omega) hT
  dsimp at hd
  unfold adj base at *
  rw [hd]
  simp [hjk]
  have he : r*(j-1)+r=r*j := by
    have hm := congrArg (fun x : Nat => r*x) (show j-1+1=j by omega)
    simpa [Nat.mul_add] using hm
  omega

theorem critical_deficiency (k r T : Nat) (hk : 2<=k) (hr : 1<=r) (hT : r<=T) :
  let q := k*(r+1)
  adj q (hshift q k r) (k*ell q r T)+r*(k-1)+2=k*ell q r T := by
  dsimp
  have hb := small_base k r T k hk hr (by omega) (by omega)
  have hd := small_div_adj k r T k hk hr (by omega) (by omega) hT
  dsimp at hd
  unfold adj base at *
  rw [hd]
  simp
  have he : r*(k-1)+r=r*k := by
    have hm := congrArg (fun x : Nat => r*x) (show k-1+1=k by omega)
    simpa [Nat.mul_add] using hm
  omega


theorem later_floor_pair (k r j : Nat) (hk : 2<=k)(hr : 1<=r)(hj : k+1<=j) :
  let q := k*(r+1)
  j*(r+1) <= j*rho q r/(q+1)+j*rho q r/N q := by
  dsimp
  let q := k*(r+1)
  let c := (j+q)/(q+1)
  have hq : 1<=q := Nat.mul_pos (by omega) (by omega)
  have hcb : j<=c*(q+1) := by
    have hm := Nat.mod_add_div (j+q) (q+1)
    have hb := Nat.mod_lt (j+q) (by omega : 0<q+1)
    dsimp [c]
    rw [Nat.mul_comm (q+1) ((j+q)/(q+1))] at hm
    omega
  have hca : c*(q+1)<=j*(r+1) := by
    by_cases h : q<=j
    · have hm : c*(q+1)<=j+q := Nat.div_mul_le_self (j+q) (q+1)
      have hjr := Nat.mul_le_mul_left j hr
      rw [Nat.mul_one] at hjr
      have hex : j*(r+1)=j*r+j := by simp [Nat.mul_add]
      omega
    · have hdiv : (j+q)/(q+1)=1 := by apply Nat.div_eq_of_lt_le <;> omega
      dsimp [c]
      rw [hdiv,Nat.one_mul]
      have hm := Nat.mul_le_mul_right (r+1) hj
      rw [Nat.add_mul,Nat.one_mul] at hm
      change q+1<=j*(r+1)
      omega
  have hc : c<=j*(r+1) := by
    have hm := Nat.mul_le_mul_left c (by omega : 1<=q+1)
    rw [Nat.mul_one] at hm
    exact Nat.le_trans hm hca
  have hfirst : j*(r+1)-c<=j*rho q r/(q+1) := by
    apply (Nat.le_div_iff_mul_le (by omega : 0<q+1)).2
    have hs : j*(r+1)-c+c=j*(r+1) := by omega
    have hm := congrArg (fun x : Nat => x*(q+1)) hs
    rw [Nat.add_mul] at hm
    have he := rho_identity q r j
    omega
  have hsecond : c<=j*rho q r/N q := by
    apply (Nat.le_div_iff_mul_le (Nat.mul_pos (by omega : 0<q) (by omega : 0<q+1))).2
    have hm := Nat.mul_le_mul_right q hca
    have he : c*N q=c*(q+1)*q := by simp [N,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
    change c*N q<=j*rho q r
    rw [he]
    have hex : j*rho q r=j*(r+1)*q+j*r := by unfold rho; grind
    omega
  change j*(r+1)<=j*rho q r/(q+1)+j*rho q r/N q
  omega

theorem later_base (k r T j : Nat) (hk : 2<=k)(hr : 1<=r)(hj : k+1<=j) :
  let q := k*(r+1)
  j*ell q r T<=base q (j*ell q r T)+r*j := by
  dsimp
  let q := k*(r+1)
  have hq : 1<=q := Nat.mul_pos (by omega) (by omega)
  have hp := later_floor_pair k r j hk hr hj
  change j*(r+1)<=j*rho q r/(q+1)+j*rho q r/N q at hp
  have hf := base_formula q r T j hq
  have he : (q-1)*(j*(r+1))+j*(r+1)=q*(j*(r+1)) := by
    have hm := congrArg (fun x : Nat => x*(j*(r+1))) (show q-1+1=q by omega)
    simpa [Nat.add_mul] using hm
  have hL : j*ell q r T=j*N q*T+q*(j*(r+1))+r*j := by
    unfold ell rho
    grind
  change j*ell q r T<=base q (j*ell q r T)+r*j
  omega

theorem bonus_lower (q r k a : Nat) (hq : 1<=q) (ha : r*N q<=a) :
  a/(q+1)+(r-1)<=delta q (hshift q k r) a := by
  have hp := prefix_bonus q r a hq ha
  unfold delta
  apply Nat.le_min.mpr
  constructor
  · omega
  · apply (Nat.le_div_iff_mul_le (by omega : 0<q+1)).2
    rw [Nat.add_mul]
    have hm := Nat.div_mul_le_self a (q+1)
    unfold hshift
    omega

theorem later_adj (k r T j : Nat) (hk : 2<=k)(hr : 1<=r)(hj : k+1<=j)(hT : r<=T) :
  let q := k*(r+1)
  j*ell q r T<=adj q (hshift q k r) (j*ell q r T)+r*(j-1)+1 := by
  dsimp
  let q := k*(r+1)
  let a := j*ell q r T
  have hq : 1<=q := Nat.mul_pos (by omega) (by omega)
  have ha : r*N q<=a := by
    have hm := Nat.mul_le_mul_right (ell q r T) (show 1<=j by omega)
    rw [Nat.one_mul] at hm
    exact Nat.le_trans (ell_large q r T hT) hm
  have hd := bonus_lower q r k a hq ha
  have hb := later_base k r T j hk hr hj
  change a<=base q a+r*j at hb
  have hsum : base q a+(r-1)<=adj q (hshift q k r) a := by
    unfold base adj
    omega
  have he : r*(j-1)+r=r*j := by
    have hm := congrArg (fun x : Nat => r*x) (show j-1+1=j by omega)
    simpa [Nat.mul_add] using hm
  change a<=adj q (hshift q k r) a+r*(j-1)+1
  omega
theorem base_cap (q a : Nat) (hq : 1<=q) : a<=base q a+q := by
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

theorem first_drop_large (q l j : Nat) (hl : q<=l) (hj : q+1<=j) : q<=j*l/(l+1) := by
  apply (Nat.le_div_iff_mul_le (by omega : 0<l+1)).2
  have hm := Nat.mul_le_mul_right l hj
  rw [Nat.add_mul,Nat.one_mul] at hm
  rw [Nat.mul_add,Nat.mul_one]
  omega



def sumClamped (us : List Nat) (drop : Nat) : Nat := (us.map (fun u => min u drop)).sum

theorem sumClamped_eq (us : List Nat) (drop : Nat) (h : ∀ u ∈ us, drop<=u) :
  sumClamped us drop=us.length*drop := by
  induction us with
  | nil => simp [sumClamped]
  | cons u us ih =>
    have hu := h u (by simp)
    have ht : ∀ v ∈ us, drop<=v := by intro v hv; exact h v (by simp [hv])
    change min u drop+sumClamped us drop=(us.length+1)*drop
    rw [Nat.min_eq_right hu,ih ht,Nat.add_mul,Nat.one_mul]
    omega

theorem sumClamped_ge (us : List Nat) (drop q : Nat) (hne : us≠[]) (hd : q<=drop)
    (h : ∀ u ∈ us, q<=u) : q<=sumClamped us drop := by
  cases us with
  | nil => contradiction
  | cons u us =>
    have hu := h u (by simp)
    have hm : q<=min u drop := Nat.le_min.mpr ⟨hu,hd⟩
    simp [sumClamped]
    omega

-- All modified-chain drops, including actual weight clamps. The list consists
-- of one weight per first modified chain.  The unmodified-clamp inequality
-- is separate and follows by the large common weight choice in the manuscript.
theorem early_total (k T j V : Nat) (us : List Nat) (hk : 2<=k) (hr : 1<=us.length)
    (hj : 1<=j) (hjk : j<k) (hT : us.length<=T)
    (hU : ∀ u ∈ us, k*(us.length+1)+1<=u) :
  let r := us.length
  let q := k*(r+1)
  let l := ell q r T
  adj q (hshift q k r) (j*l)+sumClamped us (j*l/(l+1))+min V (j*l/(k*l+1))+1=j*l := by
  dsimp
  let r := us.length
  let q := k*(r+1)
  let l := ell q r T
  have hq : k<=q := by
    dsimp [q]
    rw [Nat.mul_add,Nat.mul_one]
    omega
  have hl : q<=l := by
    have hm := Nat.mul_le_mul_right q (show 1<=r+1 by omega)
    rw [Nat.one_mul] at hm
    unfold l ell rho
    omega
  have h1 := first_drop l j hj (by omega)
  have h2 := second_drop_early k l j (by omega)
  have h3 := early_deficiency k r T j hk hr hj hjk hT
  have h4 : sumClamped us (j-1)=r*(j-1) := by
    apply sumClamped_eq
    intro u hu
    have hb := hU u hu
    change q+1<=u at hb
    omega
  change adj q (hshift q k r) (j*l)+sumClamped us (j*l/(l+1))+min V (j*l/(k*l+1))+1=j*l
  rw [h1,h2,h4]
  simpa [r,q,l] using h3

theorem critical_total (k T V : Nat) (us : List Nat) (hk : 2<=k) (hr : 1<=us.length)
    (hT : us.length<=T) (hU : ∀ u ∈ us, k*(us.length+1)+1<=u) :
  let r := us.length
  let q := k*(r+1)
  let l := ell q r T
  adj q (hshift q k r) (k*l)+sumClamped us (k*l/(l+1))+min V (k*l/(k*l+1))+2=k*l := by
  dsimp
  let r := us.length
  let q := k*(r+1)
  let l := ell q r T
  have hq : k<=q := by
    dsimp [q]
    rw [Nat.mul_add,Nat.mul_one]
    omega
  have hl : q<=l := by
    have hm := Nat.mul_le_mul_right q (show 1<=r+1 by omega)
    rw [Nat.one_mul] at hm
    unfold l ell rho
    omega
  have h1 := first_drop l k (by omega) (by omega)
  have h2 := second_drop_early k l k (by omega)
  have h3 := critical_deficiency k r T hk hr hT
  have h4 : sumClamped us (k-1)=r*(k-1) := by
    apply sumClamped_eq
    intro u hu
    have hb := hU u hu
    change q+1<=u at hb
    omega
  change adj q (hshift q k r) (k*l)+sumClamped us (k*l/(l+1))+min V (k*l/(k*l+1))+2=k*l
  rw [h1,h2,h4]
  simpa [r,q,l] using h3

theorem later_total (k T j V : Nat) (us : List Nat) (hk : 2<=k) (hr : 1<=us.length)
    (hj : k+1<=j) (hT : us.length<=T) (hV : 1<=V)
    (hU : ∀ u ∈ us, k*(us.length+1)+1<=u) :
  let r := us.length
  let q := k*(r+1)
  let l := ell q r T
  j*l<=adj q (hshift q k r) (j*l)+sumClamped us (j*l/(l+1))+min V (j*l/(k*l+1)) := by
  dsimp
  let r := us.length
  let q := k*(r+1)
  let l := ell q r T
  have hq : 1<=q := Nat.mul_pos (by omega) (by omega)
  have hl : q<=l := by
    have hm := Nat.mul_le_mul_right q (show 1<=r+1 by omega)
    rw [Nat.one_mul] at hm
    unfold l ell rho
    omega
  change j*l<=adj q (hshift q k r) (j*l)+sumClamped us (j*l/(l+1))+min V (j*l/(k*l+1))
  by_cases hs : j<=q+1
  · have h1 := first_drop l j (by omega) (by omega)
    have h2 := second_drop_later k l j (by omega) hj
    have h3 : j*l<=adj q (hshift q k r) (j*l)+r*(j-1)+1 := later_adj k r T j hk hr hj hT
    have h4 : sumClamped us (j-1)=r*(j-1) := by
      apply sumClamped_eq
      intro u hu
      have hb := hU u hu
      change q+1<=u at hb
      omega
    have hm : 1<=min V (j*l/(k*l+1)) := Nat.le_min.mpr ⟨hV,h2⟩
    rw [h1,h4]
    omega
  · have h1 := first_drop_large q l j hl (by omega)
    have hne : us≠[] := by intro he; simp [he] at hr
    have hm : q<=sumClamped us (j*l/(l+1)) := sumClamped_ge us _ q hne h1 (by intro u hu; have hb := hU u hu; change q+1<=u at hb; omega)
    have hd := base_cap q (j*l) hq
    have hb := delta_ge_floor q (hshift q k r) (j*l) hq
    have hc : base q (j*l)<=adj q (hshift q k r) (j*l) := by unfold base adj; omega
    exact Nat.le_trans hd (Nat.le_trans (Nat.add_le_add hc hm) (Nat.le_add_right _ _))

#print axioms early_total
#print axioms critical_total
#print axioms later_total
end UniversalStar15
