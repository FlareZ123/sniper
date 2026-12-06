import Std

namespace MakGrowth86

set_option linter.unusedSimpArgs false

/-- q-integers evaluated at a natural q. Equality at all q >= 1
    suffices for equality of the finite generating polynomials. -/
def qi (q : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => qi q n + q^n

def fac (q : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => fac q n * qi q (n+1)

def gb (q : Nat) : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => gb q n k + q^(k+1) * gb q n (k+1)

@[simp] theorem qi_zero (q : Nat) : qi q 0 = 0 := rfl
@[simp] theorem qi_one (q : Nat) : qi q 1 = 1 := by simp [qi]
@[simp] theorem fac_zero (q : Nat) : fac q 0 = 1 := rfl
@[simp] theorem gb_kzero (q n : Nat) : gb q n 0 = 1 := by cases n <;> rfl

theorem qi_add (q a b : Nat) : qi q (a+b) = qi q a + q^a * qi q b := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [Nat.add_succ, qi, ih, qi, Nat.pow_add]
    grind

theorem qi_succ_left (q n : Nat) : qi q (n+1) = 1+q*qi q n := by
  rw [Nat.add_comm n 1, qi_add]
  simp

theorem qi_pos (q n : Nat) (hn : 0<n) : 0 < qi q n := by
  obtain ⟨k,rfl⟩ : ∃ k, n=k+1 := ⟨n-1, by omega⟩
  rw [qi_succ_left]
  omega

theorem fac_pos (q n : Nat) : 0 < fac q n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [fac]
    exact Nat.mul_pos ih (qi_pos q (n+1) (by omega))

theorem gb_out (q n k : Nat) (h : n<k) : gb q n k = 0 := by
  induction n generalizing k with
  | zero => cases k with | zero => omega | succ k => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k =>
      rw [gb, ih k (by omega), ih (k+1) (by omega)]
      simp

theorem gb_diag (q n : Nat) : gb q n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [gb, ih, gb_out q n (n+1) (by omega)]; simp

/-- Factorial identity for the Gaussian coefficient, proved without division. -/
theorem gb_fac (q k m : Nat) : gb q (k+m) k * fac q k * fac q m = fac q (k+m) := by
  cases k with
  | zero => simp
  | succ k =>
    cases m with
    | zero => simp [gb_diag]
    | succ m =>
      have h1 := gb_fac q k (m+1)
      have h2 := gb_fac q (k+1) m
      have he : k+(m+1) = (k+1)+m := by omega
      have hs : (k+1)+(m+1) = (k+(m+1))+1 := by omega
      rw [hs, gb]
      have fk : fac q (k+1) = fac q k * qi q (k+1) := rfl
      have fm : fac q (m+1) = fac q m * qi q (m+1) := rfl
      have fn : fac q (k+(m+1)+1) = fac q (k+(m+1))*qi q (k+(m+1)+1) := rfl
      rw [← he] at h2
      rw [fk] at h2
      rw [fm] at h1
      have hq : qi q (k+(m+1)+1) = qi q (k+1) + q^(k+1) * qi q (m+1) := by
        rw [show k+(m+1)+1=(k+1)+(m+1) by omega, qi_add]
      rw [fk, fm, fn, hq]
      calc
        _ = (gb q (k+(m+1)) k * fac q k * (fac q m * qi q (m+1))) * qi q (k+1) +
            (gb q (k+(m+1)) (k+1) * (fac q k * qi q (k+1)) * fac q m) *
              (q^(k+1)*qi q (m+1)) := by
              simp only [Nat.add_mul]
              ac_rfl
        _ = _ := by rw [h1,h2,Nat.mul_add]

termination_by k + m

decreasing_by all_goals omega

/-- The previous-row, left-adjacent Gaussian coefficient, with zero padding. -/
def prevL (q n k : Nat) : Nat := if k=0 then 0 else gb q (n-1) (k-1)

theorem ratioL (q n k : Nat) (hn : 0<n) (hk : k≤n) :
    qi q n * prevL q n k = qi q k * gb q n k := by
  cases k with
  | zero => simp [prevL]
  | succ k =>
    let m := n-(k+1)
    have he : n=k+1+m := by dsimp [m]; omega
    have he' : n-1=k+m := by omega
    have h1 := gb_fac q k m
    have h2 := gb_fac q (k+1) m
    rw [← he'] at h1
    rw [← he] at h2
    simp only [prevL, Nat.succ_ne_zero, ite_false, Nat.add_sub_cancel]
    apply Nat.eq_of_mul_eq_mul_right (Nat.mul_pos (fac_pos q k) (fac_pos q m))
    calc
      _ = qi q n * (gb q (n-1) k * fac q k * fac q m) := by ac_rfl
      _ = qi q n * fac q (n-1) := by rw [h1]
      _ = fac q n := by
        rw [show fac q n = fac q (n-1)*qi q n by
          obtain ⟨j,rfl⟩ : ∃ j,n=j+1 := ⟨n-1, by omega⟩
          simp only [Nat.add_sub_cancel, fac]]
        ac_rfl
      _ = gb q n (k+1) * fac q (k+1) * fac q m := h2.symm
      _ = _ := by rw [show fac q (k+1)=fac q k*qi q (k+1) from rfl]; ac_rfl

theorem ratioM (q n k : Nat) (hn : 0<n) (hk : k≤n) :
    qi q n * gb q (n-1) k = qi q (n-k) * gb q n k := by
  by_cases hm : n=k
  · subst k
    rw [gb_out q (n-1) n (by omega)]
    simp
  · let m := n-k-1
    have he : n=k+(m+1) := by dsimp [m]; omega
    have he' : n-1=k+m := by omega
    have hnm : n-k=m+1 := by omega
    have h1 := gb_fac q k m
    have h2 := gb_fac q k (m+1)
    rw [← he'] at h1
    rw [← he] at h2
    rw [hnm]
    apply Nat.eq_of_mul_eq_mul_right (Nat.mul_pos (fac_pos q k) (fac_pos q m))
    calc
      _ = qi q n * (gb q (n-1) k * fac q k * fac q m) := by ac_rfl
      _ = qi q n * fac q (n-1) := by rw [h1]
      _ = fac q n := by
        rw [show fac q n = fac q (n-1)*qi q n by
          obtain ⟨j,rfl⟩ : ∃ j,n=j+1 := ⟨n-1, by omega⟩
          simp only [Nat.add_sub_cancel, fac]]
        ac_rfl
      _ = gb q n k * fac q k * fac q (m+1) := h2.symm
      _ = _ := by rw [show fac q (m+1)=fac q m*qi q (m+1) from rfl]; ac_rfl

theorem ratioR (q n k : Nat) (hn : 0<n) (hk : k≤n) :
    qi q n * qi q (k+1) * gb q (n-1) (k+1) =
      qi q (n-k) * qi q (n-k-1) * gb q n k := by
  by_cases hm : n≤k+1
  · rw [gb_out q (n-1) (k+1) (by omega), show n-k-1=0 by omega]
    simp
  · let m := n-k-2
    have he : n=k+(m+2) := by dsimp [m]; omega
    have he' : n-1=(k+1)+m := by omega
    have hnm : n-k=m+2 := by omega
    have hnm' : n-k-1=m+1 := by omega
    have h1 := gb_fac q (k+1) m
    have h2 := gb_fac q k (m+2)
    rw [← he'] at h1
    rw [← he] at h2
    rw [hnm', hnm]
    apply Nat.eq_of_mul_eq_mul_right (Nat.mul_pos (fac_pos q k) (fac_pos q m))
    calc
      _ = qi q n * (gb q (n-1) (k+1) * fac q (k+1) * fac q m) := by
        rw [show fac q (k+1)=fac q k*qi q (k+1) from rfl]; ac_rfl
      _ = qi q n * fac q (n-1) := by rw [h1]
      _ = fac q n := by
        rw [show fac q n = fac q (n-1)*qi q n by
          obtain ⟨j,rfl⟩ : ∃ j,n=j+1 := ⟨n-1, by omega⟩
          simp only [Nat.add_sub_cancel, fac]]
        ac_rfl
      _ = gb q n k * fac q k * fac q (m+2) := h2.symm
      _ = _ := by
        rw [show fac q (m+2)=fac q (m+1)*qi q (m+2) from rfl,
            show fac q (m+1)=fac q m*qi q (m+1) from rfl]
        ac_rfl

/-- Scalar identity for the correct right-embracing (MAK) history operator. -/
theorem scalarK (q n k : Nat) (hn : 0<n) (hk : k≤n) :
    q^(n+1-k)*qi q (k-1)*qi q k +
      (1+q^n)*qi q k*qi q (n-k) +
      q^k*qi q (n-k)*qi q (n-k-1) =
    qi q (n-1)*(qi q (n-k)+q^(n+1-k)*qi q k) := by
  by_cases h0 : k=0
  · subst k; simp [Nat.mul_comm]
  by_cases h1 : k=n
  · subst k; simp; ac_rfl
  have hs : qi q (n-1)=qi q k+q^k*qi q (n-k-1) := by
    simpa only [show k+(n-k-1)=n-1 by omega] using qi_add q k (n-k-1)
  have ht : qi q (n-1)=qi q (k-1)+q^(k-1)*qi q (n-k) := by
    simpa only [show k-1+(n-k)=n-1 by omega] using qi_add q (k-1) (n-k)
  have hp : q^n=q^(n+1-k)*q^(k-1) := by
    simpa only [show n+1-k+(k-1)=n by omega] using Nat.pow_add q (n+1-k) (k-1)
  calc
    _ = qi q (n-k)*(qi q k+q^k*qi q (n-k-1)) +
          q^(n+1-k)*qi q k*(qi q (k-1)+q^(k-1)*qi q (n-k)) := by
      rw [hp]
      simp only [Nat.add_mul,Nat.mul_add,Nat.one_mul]; ac_rfl
    _ = qi q (n-k)*qi q (n-1)+q^(n+1-k)*qi q k*qi q (n-1) := by rw [← hs,← ht]
    _ = _ := by simp only [Nat.mul_add]; ac_rfl

theorem normalizedK (q n k : Nat) (hn : 0<n) (hk : k≤n) :
    q^(n+1-k)*qi q (k-1)*prevL q n k+(1+q^n)*qi q k*gb q (n-1) k+
      q^k*qi q (k+1)*gb q (n-1) (k+1) =
    qi q (n-1)*(gb q (n-1) k+q^(n+1-k)*prevL q n k) := by
  apply Nat.eq_of_mul_eq_mul_left (qi_pos q n hn)
  calc
    _ = q^(n+1-k)*qi q (k-1)*(qi q n*prevL q n k)+
        (1+q^n)*qi q k*(qi q n*gb q (n-1) k)+
        q^k*(qi q n*qi q (k+1)*gb q (n-1) (k+1)) := by
      simp only [Nat.mul_add,Nat.add_mul]; ac_rfl
    _ = (q^(n+1-k)*qi q (k-1)*qi q k+(1+q^n)*qi q k*qi q (n-k)+
        q^k*qi q (n-k)*qi q (n-k-1))*gb q n k := by
      rw [ratioL q n k hn hk,ratioM q n k hn hk,ratioR q n k hn hk]
      simp only [Nat.add_mul]; ac_rfl
    _ = qi q (n-1)*(qi q (n-k)+q^(n+1-k)*qi q k)*gb q n k := by rw [scalarK q n k hn hk]
    _ = qi q (n-1)*(qi q (n-k)*gb q n k+q^(n+1-k)*(qi q k*gb q n k)) := by
      simp only [Nat.add_mul,Nat.mul_add]; ac_rfl
    _ = _ := by
      rw [← ratioL q n k hn hk,← ratioM q n k hn hk]
      simp only [Nat.mul_add]; ac_rfl

theorem gb_pascal_other (q n k : Nat) (hn : 0<n) (hk : k≤n) :
    gb q n k = gb q (n-1) k+q^(n-k)*prevL q n k := by
  have hq : qi q n=qi q (n-k)+q^(n-k)*qi q k := by
    simpa only [show n-k+k=n by omega] using qi_add q (n-k) k
  apply Nat.eq_of_mul_eq_mul_left (qi_pos q n hn)
  calc
    _ = (qi q (n-k)+q^(n-k)*qi q k)*gb q n k := by rw [← hq]
    _ = qi q (n-k)*gb q n k+q^(n-k)*(qi q k*gb q n k) := by
      simp only [Nat.add_mul]; ac_rfl
    _ = _ := by rw [← ratioL q n k hn hk,← ratioM q n k hn hk]; simp only [Nat.mul_add]; ac_rfl

/-- Coefficients of product (1+z)(1+q z)...(1+q^(n-2) z). -/
def wt (q : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => wt q k * q^k

def prev (v : Nat → Nat) (k : Nat) : Nat := if k=0 then 0 else v (k-1)

def V (q n k : Nat) : Nat := wt q k * gb q (n-1) k

theorem prevScale (c : Nat) (v : Nat → Nat) (k : Nat) :
    prev (fun j => c*v j) k = c*prev v k := by
  cases k <;> simp [prev]

theorem prevAdd (u v : Nat → Nat) (k : Nat) :
    prev (fun j => u j+v j) k=prev u k+prev v k := by cases k <;> simp [prev]

theorem V_out (q n k : Nat) (h : n≤k) (hn : 0<n) : V q n k=0 := by
  unfold V; rw [gb_out q (n-1) k (by omega)]; simp

theorem prevVpow (q n k : Nat) (hk : k≤n+1) :
    q^n*prev (V q n) k=wt q k*q^(n+1-k)*prevL q n k := by
  cases k with
  | zero => simp [prev,prevL]
  | succ k =>
    simp only [prev,prevL,Nat.succ_ne_zero,ite_false,Nat.add_sub_cancel,V,wt]
    rw [show q^n=q^(n-k)*q^k by
      simpa only [show n-k+k=n by omega] using Nat.pow_add q (n-k) k]
    rw [show n+1-(k+1)=n-k by omega]
    ac_rfl

theorem V_step (q n k : Nat) (hn : 0<n) :
    V q (n+1) k=V q n k+q^(n-1)*prev (V q n) k := by
  by_cases hk : k≤n
  · rw [show V q (n+1) k=wt q k*gb q n k from rfl,gb_pascal_other q n k hn hk]
    rw [show V q n k=wt q k*gb q (n-1) k from rfl]
    have hp : q^(n-1)*prev (V q n) k=wt q k*q^(n-k)*prevL q n k := by
      cases k with
      | zero => simp [prev,prevL]
      | succ k =>
        simp only [prev,prevL,Nat.succ_ne_zero,ite_false,Nat.add_sub_cancel,V,wt]
        rw [show q^(n-1)=q^(n-(k+1))*q^k by
          simpa only [show n-(k+1)+k=n-1 by omega] using Nat.pow_add q (n-(k+1)) k]
        ac_rfl
    rw [hp,Nat.mul_add]
    ac_rfl
  · have hp : prev (V q n) k=0 := by
      have hk0:k≠0:=by omega
      simp only [prev,hk0,ite_false]
      exact V_out q n (k-1) (by omega) hn
    rw [V_out q (n+1) k (by omega) (by omega),V_out q n k (by omega) hn,hp]; simp

/-- Actual correct partial-history operators, indexed by non-sentinel holes. -/
def K (q n : Nat) (v : Nat → Nat) (k : Nat) : Nat :=
  q^n*qi q (k-1)*prev v k+(1+q^n)*qi q k*v k+qi q (k+1)*v (k+1)

def T (q n : Nat) (v : Nat → Nat) (k : Nat) : Nat :=
  qi q (k+1)*(q^n*prev v k+(q+q^n)*v k+q*v (k+1))

def Rstep (q n : Nat) (e r : Nat → Nat) (k : Nat) : Nat :=
  q^n*qi q k*prev r k+(q*qi q k+q^n*qi q (k+1))*r k+
    q*qi q (k+1)*r (k+1)+q^(n+k)*prev e k+q^(k+1)*e k

def S (v : Nat → Nat) (k : Nat) : Nat := prev v k+v k

theorem Rstep_same (q n : Nat) (v : Nat → Nat) (k : Nat) : Rstep q n v v k=T q n v k := by
  unfold Rstep T
  have h1 : qi q (k+1)=qi q k+q^k:=rfl
  have h2 : q*qi q (k+1)=q*qi q k+q^(k+1):=by rw [h1,Nat.mul_add,Nat.pow_succ]; ac_rfl
  rw [Nat.pow_add q n k]
  calc
    _ = q^n*(qi q k+q^k)*prev v k+
          (q*qi q k+q^(k+1)+q^n*qi q (k+1))*v k+
          q*qi q (k+1)*v (k+1) := by
      simp only [Nat.add_mul,Nat.mul_add]; ac_rfl
    _ = _ := by rw [← h1,← h2]; simp only [Nat.mul_add,Nat.add_mul]; ac_rfl

theorem K_V (q n k : Nat) (hn : 0<n) :
    K q n (V q n) k=qi q (n-1)*(V q n k+q^n*prev (V q n) k) := by
  by_cases hk : k≤n
  · unfold K
    calc
      _ = qi q (k-1)*(q^n*prev (V q n) k)+(1+q^n)*qi q k*V q n k+
            qi q (k+1)*V q n (k+1) := by ac_rfl
      _ = wt q k*(q^(n+1-k)*qi q (k-1)*prevL q n k+
            (1+q^n)*qi q k*gb q (n-1) k+q^k*qi q (k+1)*gb q (n-1) (k+1)) := by
        rw [prevVpow q n k (by omega)]
        unfold V
        simp only [wt,Nat.mul_add,Nat.add_mul]; ac_rfl
      _ = _ := by
        rw [normalizedK q n k hn hk,prevVpow q n k (by omega)]
        unfold V
        simp only [Nat.mul_add]; ac_rfl
  · have hp:prev (V q n) k=0 := by
      have hk0:k≠0:=by omega
      simp only [prev,hk0,ite_false]
      exact V_out q n (k-1) (by omega) hn
    unfold K
    rw [hp,V_out q n k (by omega) hn,V_out q n (k+1) (by omega) hn]; simp

theorem K_linear (q n a b k : Nat) (u v : Nat → Nat) :
    K q n (fun j=>a*u j+b*v j) k=a*K q n u k+b*K q n v k := by
  unfold K
  simp only [prevAdd,prevScale,Nat.mul_add,Nat.add_mul]
  ac_rfl

theorem K_scale (q n a k : Nat) (v : Nat → Nat) :
    K q n (fun j=>a*v j) k=a*K q n v k := by
  unfold K; simp only [prevScale,Nat.mul_add,Nat.add_mul]; ac_rfl

theorem S_T (q n : Nat) (v : Nat → Nat) (k : Nat) :
    S (T q n v) k=q*K q n (S v) k+q^n*S (S v) k := by
  cases k with
  | zero =>
    simp [S,T,K,prev,qi_one,qi_zero,Nat.mul_add,Nat.add_mul]
    ac_rfl
  | succ k =>
    simp only [S,T,K,prev,Nat.succ_ne_zero,ite_false,Nat.add_sub_cancel]
    rw [qi_succ_left q (k+1),qi_succ_left q k]
    simp only [Nat.mul_add,Nat.add_mul,Nat.one_mul,Nat.mul_one]
    ac_rfl

theorem K_prev (q n : Nat) (v : Nat → Nat) (k : Nat) :
    K q n (prev v) k=q*prev (K q n v) k+
      (v k+(1+q^n)*prev v k+q^n*prev (prev v) k) := by
  cases k with
  | zero => simp [K,prev]
  | succ k =>
    cases k with
    | zero =>
      simp only [K,prev,qi_zero,qi_one,Nat.reduceAdd,Nat.succ_ne_zero,ite_false,Nat.add_sub_cancel,
        ite_true,Nat.mul_zero,Nat.zero_mul,Nat.zero_add,Nat.add_zero,Nat.mul_one]
      rw [qi_succ_left q 1,qi_one]
      simp only [Nat.reduceSub,qi_zero,Nat.mul_zero,Nat.zero_mul,Nat.zero_add,Nat.add_zero,
        Nat.mul_one,Nat.mul_add,Nat.add_mul,Nat.one_mul]; ac_rfl
    | succ k =>
      simp only [K,prev,Nat.succ_ne_zero,ite_false,Nat.add_sub_cancel]
      rw [qi_succ_left q (k+2),qi_succ_left q (k+1),qi_succ_left q k]
      simp only [Nat.mul_add,Nat.add_mul,Nat.one_mul,Nat.mul_one]; ac_rfl

theorem K_prev_V (q n k : Nat) (hn : 0<n) :
    K q n (prev (V q n)) k = V q n k+(qi q n+q^n)*prev (V q n) k+
      qi q n*q^n*prev (prev (V q n)) k := by
  rw [K_prev]
  have hK : K q n (V q n) = fun j=>qi q (n-1)*(V q n j+q^n*prev (V q n) j) := by
    funext j; exact K_V q n j hn
  rw [hK,prevScale,prevAdd,prevScale]
  have hq : qi q n=1+q*qi q (n-1) := by
    simpa only [show n-1+1=n by omega] using qi_succ_left q (n-1)
  rw [hq]
  simp only [Nat.mul_add,Nat.add_mul,Nat.one_mul,Nat.mul_one]
  ac_rfl

/-- The sum of neighboring E/R states, in closed form. -/
def B (q n k : Nat) : Nat :=
  q^(n-1)*(n*fac q (n-1)*V q n k+fac q n*prev (V q n) k)

/-- The elementary coefficient comparison in the B recurrence. -/
theorem B_alg (q n m N Q H x y z : Nat) (h1:N=m+Q) (h2:N=1+q*m)
    (h3:H=1+q*N) (h4:H=N+q*Q) :
    n*m*(x+q*Q*y)+N*(x+(N+q*Q)*y+N*q*Q*z)+Q*(n*(x+y)+N*(y+z)) =
      N*((n+1)*(x+Q*y)+H*(y+Q*z)) := by
  have c0 : n*m+N+Q*n=N*(n+1) := by
    calc
      _ = n*(m+Q)+N := by simp only [Nat.mul_add]; ac_rfl
      _ = _ := by rw [← h1]; simp only [Nat.mul_add,Nat.mul_one]; ac_rfl
  have c1 : n*m*q*Q+N*(N+q*Q)+Q*(n+N)=N*((n+1)*Q+H) := by
    calc
      _ = n*Q*(1+q*m)+N*(N+q*Q+Q) := by
        simp only [Nat.mul_add,Nat.add_mul,Nat.mul_one]; ac_rfl
      _ = _ := by rw [← h2,← h4]; simp only [Nat.mul_add,Nat.add_mul,Nat.one_mul]; ac_rfl
  have c2 : N*N*q*Q+Q*N=N*H*Q := by
    rw [h3]; simp only [Nat.mul_add,Nat.add_mul,Nat.mul_one]; ac_rfl
  calc
    _ = (n*m+N+Q*n)*x+(n*m*q*Q+N*(N+q*Q)+Q*(n+N))*y+
        (N*N*q*Q+Q*N)*z := by simp only [Nat.mul_add,Nat.add_mul]; ac_rfl
    _ = _ := by rw [c0,c1,c2]; simp only [Nat.mul_add,Nat.add_mul]; ac_rfl

theorem B_step (q n k : Nat) (hn : 0<n) :
    q*K q n (B q n) k+q^n*S (B q n) k=B q (n+1) k := by
  have hp : q^n=q*q^(n-1) := by
    obtain ⟨j,rfl⟩ : ∃ j,n=j+1 := ⟨n-1,by omega⟩
    simp only [Nat.add_sub_cancel,Nat.pow_succ]; ac_rfl
  have hf : fac q n=fac q (n-1)*qi q n := by
    obtain ⟨j,rfl⟩ : ∃ j,n=j+1 := ⟨n-1,by omega⟩
    simp only [Nat.add_sub_cancel,fac]
  have hs : qi q n=qi q (n-1)+q^(n-1) := by
    simpa only [show n-1+1=n by omega] using (show qi q (n-1+1)=qi q (n-1)+q^(n-1) from rfl)
  have ht : qi q n=1+q*qi q (n-1) := by
    simpa only [show n-1+1=n by omega] using qi_succ_left q (n-1)
  have hB : B q n = fun j=>q^(n-1)*(n*fac q (n-1)*V q n j+fac q n*prev (V q n) j) := rfl
  have hV : V q (n+1)=fun j=>V q n j+q^(n-1)*prev (V q n) j := by
    funext j; exact V_step q n j hn
  rw [hB,K_scale,K_linear,K_V q n k hn,K_prev_V q n k hn]
  unfold S
  rw [prevScale,prevAdd,prevScale,prevScale]
  rw [show B q (n+1) k=q^n*((n+1)*fac q n*V q (n+1) k+fac q (n+1)*prev (V q (n+1)) k) from by simp [B],hV,prevAdd,prevScale]
  rw [show fac q (n+1)=fac q n*qi q (n+1) from rfl,hf,hp]
  calc
    _ = (q*q^(n-1))*fac q (n-1)*
          (n*qi q (n-1)*(V q n k+q*q^(n-1)*prev (V q n) k)+
            qi q n*(V q n k+(qi q n+q*q^(n-1))*prev (V q n) k+
              qi q n*q*q^(n-1)*prev (prev (V q n)) k)+
            q^(n-1)*(n*(V q n k+prev (V q n) k)+qi q n*(prev (V q n) k+prev (prev (V q n)) k))) := by
        simp only [Nat.mul_add,Nat.add_mul]; ac_rfl
    _ = _ := by
      rw [B_alg q n (qi q (n-1)) (qi q n) (q^(n-1)) (qi q (n+1))
        (V q n k) (prev (V q n) k) (prev (prev (V q n)) k) hs ht
        (qi_succ_left q n) (by rw [← hp]; rfl)]
      simp only [Nat.mul_add,Nat.add_mul]; ac_rfl

def series (q : Nat) : Nat → Nat
  | 0 => 0
  | m+1 => qi q (m+1)+q*series q m

theorem series_append (q m : Nat) : series q (m+1)=series q m+(m+1)*q^m := by
  induction m with
  | zero => simp [series]
  | succ m ih =>
    calc
      _ = qi q (m+2)+q*series q (m+1) := rfl
      _ = qi q (m+1)+q^(m+1)+q*(series q m+(m+1)*q^m) := by
        rw [show qi q (m+2)=qi q (m+1)+q^(m+1) from rfl,ih]
      _ = (qi q (m+1)+q*series q m)+(m+2)*q^(m+1) := by
        simp only [Nat.pow_succ,Nat.add_mul,Nat.mul_add,Nat.one_mul]; grind
      _ = _ := rfl

/-- The completed right-endpoint-first state after t+1 labels. -/
def scalar (q : Nat) : Nat → Nat
  | 0 => 0
  | m+1 => fac q m*series q (m+1)

theorem scalar_rec (q t : Nat) :
    scalar q (t+1)=qi q t*scalar q t+(t+1)*q^t*fac q t := by
  cases t with
  | zero => simp [scalar,series]
  | succ t =>
    rw [show scalar q (t+2)=fac q (t+1)*series q (t+2) from rfl,
        show scalar q (t+1)=fac q t*series q (t+1) from rfl,series_append q (t+1)]
    rw [show fac q (t+1)=fac q t*qi q (t+1) from rfl]
    simp only [Nat.mul_add,Nat.add_mul]; ac_rfl

theorem scalar_rec_alt (q t : Nat) :
    scalar q (t+1)=q*qi q t*scalar q t+fac q (t+1) := by
  cases t with
  | zero => simp [scalar,series,fac]
  | succ t =>
    rw [show scalar q (t+2)=fac q (t+1)*series q (t+2) from rfl,
        show scalar q (t+1)=fac q t*series q (t+1) from rfl,
        show series q (t+2)=qi q (t+2)+q*series q (t+1) from rfl,
        show fac q (t+2)=fac q (t+1)*qi q (t+2) from rfl,
        show fac q (t+1)=fac q t*qi q (t+1) from rfl]
    simp only [Nat.mul_add,Nat.add_mul]; ac_rfl

/-- A-step using the closed neighboring E/R sum. -/
theorem A_step (q t k : Nat) :
    K q (t+1) (fun j=>scalar q t*V q (t+1) j) k+B q (t+1) k =
      scalar q (t+1)*V q (t+2) k := by
  rw [K_scale,K_V q (t+1) k (by omega),V_step q (t+1) k (by omega)]
  simp only [Nat.add_sub_cancel,B]
  have h1 := scalar_rec q t
  have h2 := scalar_rec_alt q t
  calc
    _ = (qi q t*scalar q t+(t+1)*q^t*fac q t)*V q (t+1) k+
        q^t*(q*qi q t*scalar q t+fac q (t+1))*prev (V q (t+1)) k := by
      simp only [Nat.pow_succ,Nat.mul_add,Nat.add_mul]; ac_rfl
    _ = _ := by rw [← h1,← h2]; simp only [Nat.mul_add]; ac_rfl

structure States where
  emptyEnds : Nat → Nat
  rightEnd : Nat → Nat
  bothEnds : Nat → Nat

/-- The correct slot history, after t+1 real letters. -/
def history (q : Nat) : Nat → States
  | 0 => ⟨fun k=>if k=0 then 1 else 0,fun k=>if k=0 then 1 else 0,fun _=>0⟩
  | t+1 => let s:=history q t
           ⟨T q (t+1) s.emptyEnds,Rstep q (t+1) s.emptyEnds s.rightEnd,
            fun k=>K q (t+1) s.bothEnds k+S s.rightEnd k⟩

theorem history_ER (q t : Nat) : (history q t).emptyEnds=(history q t).rightEnd := by
  induction t with
  | zero => rfl
  | succ t ih =>
    simp only [history,← ih]
    funext k; exact (Rstep_same q (t+1) _ k).symm

theorem history_B (q t : Nat) : S (history q t).emptyEnds=B q (t+1) := by
  induction t with
  | zero =>
    funext k
    cases k with
    | zero => simp [history,S,prev,B,fac,V,wt,gb]
    | succ k =>
      cases k <;> simp [history,S,prev,B,fac,V,wt,gb]
  | succ t ih =>
    simp only [history]
    funext k
    rw [S_T,ih]
    exact B_step q (t+1) k (by omega)

theorem history_A (q t : Nat) : (history q t).bothEnds=(fun k=>scalar q t*V q (t+1) k) := by
  induction t with
  | zero => funext k; simp [history,scalar]
  | succ t ih =>
    simp only [history,ih,← history_ER q t,history_B q t]
    funext k; exact A_step q t k

theorem endpoint_count (q m : Nat) : (history q (m+1)).bothEnds 0=fac q m*series q (m+1) := by
  rw [history_A]
  simp [scalar,V,wt]

def revSeries (q : Nat) : Nat → Nat
  | 0 => 0
  | m+1 => revSeries q m+qi q (m+1)

theorem triangular_convolution (q m : Nat) :
    series q m+q^m*revSeries q m=qi q m*qi q (m+1) := by
  induction m with
  | zero => simp [series,revSeries]
  | succ m ih =>
    rw [series,revSeries,Nat.pow_succ]
    calc
      _ = qi q (m+1)*(1+q^(m+1))+q*(series q m+q^m*revSeries q m) := by
        simp only [Nat.pow_succ,Nat.mul_add,Nat.add_mul,Nat.one_mul,Nat.mul_one]; ac_rfl
      _ = qi q (m+1)*(1+q^(m+1))+q*(qi q m*qi q (m+1)) := by rw [ih]
      _ = qi q (m+1)*(1+q*qi q m+q^(m+1)) := by
        simp only [Nat.mul_add,Nat.add_mul,Nat.one_mul,Nat.mul_one]; ac_rfl
      _ = _ := by
        rw [← qi_succ_left q m]
        exact congrArg (fun x => qi q (m+1)*x) (show qi q (m+1)+q^(m+1)=qi q (m+2) from rfl)

theorem combined_law (q m : Nat) :
    (history q (m+1)).bothEnds 0+q^(m+1)*(fac q m*revSeries q (m+1)) = fac q (m+2) := by
  rw [endpoint_count]
  calc
    _ = fac q m*(series q (m+1)+q^(m+1)*revSeries q (m+1)) := by
      simp only [Nat.mul_add]; ac_rfl
    _ = fac q m*(qi q (m+1)*qi q (m+2)) := by rw [triangular_convolution]
    _ = _ := by
      rw [show fac q (m+2)=fac q (m+1)*qi q (m+2) from rfl,
          show fac q (m+1)=fac q m*qi q (m+1) from rfl]
      ac_rfl

#print axioms gb_fac
#print axioms normalizedK
#print axioms V_step
#print axioms K_V
#print axioms S_T
#print axioms K_prev
#print axioms K_prev_V
#print axioms B_step
#print axioms A_step
#print axioms history_B
#print axioms history_A
#print axioms endpoint_count
#print axioms combined_law

end MakGrowth86
