import Std
open Lean.Grind
namespace Guday139Sharp
set_option maxHeartbeats 1500000
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unnecessarySimpa false
set_option linter.unusedSimpArgs false
variable {F : Type} [Field F] [IsCharP F 0]

-- Finite sums over the half-open interval [0,n), avoiding any imported algebra library.
def sumN : Nat → (Nat → F) → F
  | 0, _ => 0
  | n+1, f => sumN n f + f n

 theorem sum_congr (n : Nat) (f h : Nat → F) (e : ∀ i, i<n → f i=h i) :
    sumN n f = sumN n h := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumN]
    rw [ih (fun i hi => e i (by omega)),e n (by omega)]

 theorem sum_zero (n : Nat) : sumN n (fun _ => (0:F)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN,ih]; grind

 theorem sum_add (n : Nat) (f h : Nat → F) :
    sumN n (fun i => f i+h i) = sumN n f + sumN n h := by
  induction n with
  | zero => simp only [sumN]; grind
  | succ n ih => simp only [sumN,ih]; grind

 theorem sum_sub (n : Nat) (f h : Nat → F) :
    sumN n (fun i => f i-h i) = sumN n f - sumN n h := by
  induction n with
  | zero => simp only [sumN]; grind
  | succ n ih => simp only [sumN,ih]; grind

 theorem sum_mul (n : Nat) (f : Nat → F) (a : F) :
    sumN n (fun i => a*f i) = a*sumN n f := by
  induction n with
  | zero => simp only [sumN]; grind
  | succ n ih => simp only [sumN,ih]; grind

 theorem sum_single (n j : Nat) (f : Nat → F) (hj : j<n)
    (hz : ∀ i, i<n → i≠j → f i=0) : sumN n f=f j := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [sumN]
    by_cases h : j=n
    · subst j
      rw [sum_congr n f (fun _=>0) (by intro i hi; exact hz i (by omega) (by omega)),sum_zero]
      grind
    · rw [ih (by omega) (fun i hi hn => hz i (by omega) hn),hz n (by omega) (by omega)]
      grind

 theorem sum_swap (m n : Nat) (f : Nat → Nat → F) :
    sumN m (fun i => sumN n (f i)) = sumN n (fun j => sumN m (fun i => f i j)) := by
  induction m with
  | zero => simp only [sumN]; rw [sum_zero]
  | succ m ih =>
    change sumN m (fun i=>sumN n (f i)) + sumN n (f m) =
      sumN n (fun j=>sumN m (fun i=>f i j)+f m j)
    rw [ih,sum_add]

-- Nonzero distinct exponentials are linearly independent on every infinite tail.
 theorem exponential_independence (g : Nat) (p a : Nat → F)
    (hd : ∀ i j, i<g → j<g → i≠j → p i≠p j)
    (h : ∀ t : Nat, sumN g (fun j => a j * (p j)^t) = 0) :
    ∀ j, j<g → a j=0 := by
  induction g generalizing a with
  | zero => omega
  | succ g ih =>
    let b := fun j=>a j*(p j-p g)
    have hb : ∀ t : Nat, sumN g (fun j=>b j*(p j)^t)=0 := by
      intro t
      have h0 := h t
      have h1 := h (t+1)
      simp only [sumN] at h0 h1
      have he : sumN g (fun j=>b j*(p j)^t) =
          sumN g (fun j=>a j*(p j)^(t+1))-p g*sumN g (fun j=>a j*(p j)^t) := by
        rw [←sum_mul,←sum_sub]
        apply sum_congr
        intro j hj
        dsimp [b]
        rw [Semiring.pow_succ]
        grind
      rw [he,Semiring.pow_succ] at *
      grind
    have hz : ∀ j, j<g → a j=0 := by
      intro j hj
      have hh := ih b (fun i k hi hk hne => hd i k (by omega) (by omega) hne) hb j hj
      dsimp [b] at hh
      have hn := hd j g (by omega) (by omega) (by omega)
      grind
    intro j hj
    by_cases hlt : j<g
    · exact hz j hlt
    · have he : j=g := by omega
      subst j
      have h0 := h 0
      simp only [sumN,Semiring.pow_zero] at h0
      have hsum : sumN g (fun j=>a j*(1:F))=0 := by
        rw [sum_congr g _ (fun _=>0) (by intro k hk; rw [hz k hk]; grind),sum_zero]
      rw [hsum] at h0
      grind

-- Polynomial evaluation in ascending coefficient order and exact division by X-a.
def peval : List F → F → F
  | [], _ => 0
  | c::cs, x => c+x*peval cs x

def quotient (a : F) : List F → List F
  | [] => []
  | [_] => []
  | _::d::ds => peval (d::ds) a :: quotient a (d::ds)

 theorem quotient_len (a : F) (cs : List F) :
    (quotient a cs).length=cs.length-1 := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    cases cs with
    | nil => rfl
    | cons d ds => simp only [quotient,List.length_cons] at *; omega

 theorem difference_factor (a x : F) (cs : List F) :
    peval cs x-peval cs a=(x-a)*peval (quotient a cs) x := by
  induction cs with
  | nil => simp only [peval,quotient]; grind
  | cons c cs ih =>
    cases cs with
    | nil => simp only [peval,quotient]; grind
    | cons d ds =>
      change (c+x*peval (d::ds) x)-(c+a*peval (d::ds) a) =
        (x-a)*(peval (d::ds) a+x*peval (quotient a (d::ds)) x)
      grind

 theorem quotient_all_zero (a : F) (cs : List F) (h : peval cs a=0)
    (hz : ∀ c ∈ quotient a cs, c=0) : ∀ c ∈ cs, c=0 := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    cases cs with
    | nil =>
      simp only [peval] at h
      intro b hb
      simp at hb
      subst b
      grind
    | cons d ds =>
      have ht : peval (d::ds) a=0 := hz _ (by simp [quotient])
      have hq : ∀ b∈quotient a (d::ds), b=0 := by
        intro b hb
        exact hz b (by simp [quotient,hb])
      have hc : c=0 := by change c+a*peval (d::ds) a=0 at h; grind
      intro b hb
      simp only [List.mem_cons] at hb
      rcases hb with rfl|hb
      · exact hc
      · exact ih ht hq b (by simpa only [List.mem_cons] using hb)

-- A polynomial of length n with n distinct roots has every coefficient zero.
 theorem polynomial_root_bound (cs : List F) (p : Nat → F)
    (hd : ∀ i j, i<cs.length → j<cs.length → i≠j → p i≠p j)
    (h : ∀ i, i<cs.length → peval cs (p i)=0) : ∀ c∈cs, c=0 := by
  by_cases hn : cs.length=0
  · have hnil : cs=[] := List.length_eq_zero_iff.mp (by omega)
    subst cs; simp
  · let q := quotient (p 0) cs
    have hq : q.length=cs.length-1 := by simp [q,quotient_len]
    have hr : peval cs (p 0)=0 := h 0 (by omega)
    have hroots : ∀ i, i<q.length → peval q (p (i+1))=0 := by
      intro i hi
      have he := difference_factor (p 0) (p (i+1)) cs
      rw [h (i+1) (by omega),hr] at he
      have hn := hd (i+1) 0 (by omega) (by omega) (by omega)
      change (0:F)-0=(p (i+1)-p 0)*peval q (p (i+1)) at he
      grind
    have hdist : ∀ i j, i<q.length → j<q.length → i≠j → p (i+1)≠p (j+1) := by
      intro i j hi hj he
      exact hd (i+1) (j+1) (by omega) (by omega) (by omega)
    apply quotient_all_zero (p 0) cs hr
    exact polynomial_root_bound q (fun i=>p (i+1)) hdist hroots
termination_by cs.length
decreasing_by simp [quotient_len]; omega

 theorem peval_append (cs : List F) (c x : F) :
    peval (cs++[c]) x=peval cs x+c*x^cs.length := by
  induction cs with
  | nil => simp only [List.nil_append,peval,List.length_nil,Semiring.pow_zero]; grind
  | cons b cs ih =>
    simp only [List.cons_append,peval,List.length_cons,Semiring.pow_succ,ih]
    grind

 theorem peval_range (n : Nat) (c : Nat → F) (x : F) :
    peval ((List.range n).map c) x = sumN n (fun i=>c i*x^i) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [List.range_succ,List.map_append,List.map_singleton,peval_append,ih,List.length_map,List.length_range]; rfl

 theorem polynomial_coefficients (g : Nat) (c p : Nat → F)
    (hd : ∀ i j, i<g → j<g → i≠j → p i≠p j)
    (h : ∀ j, j<g → sumN g (fun i=>c i*(p j)^i)=0) : ∀ i, i<g → c i=0 := by
  intro i hi
  let cs := (List.range g).map c
  have hl : cs.length=g := by simp [cs]
  have hzero := polynomial_root_bound cs p (by simpa only [hl] using hd)
    (by intro j hj; rw [peval_range]; exact h j (by omega))
  apply hzero
  exact List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩

-- Periodic source sequence, with the explicit lag-m-only coefficients.
def part (m L : Nat) (p : F) (j n : Nat) : F :=
  if n%m=j then p^(n/L) else 0

def seq (m L g : Nat) (p : Nat → F) (n : Nat) : F :=
  sumN g (fun j=>part m L (p j) j n)

 theorem seq_value (m L g n : Nat) (p : Nat → F) :
    seq m L g p n = if n%m<g then (p (n%m))^(n/L) else 0 := by
  unfold seq
  by_cases h : n%m<g
  · rw [ite_eq_left h,sum_single g (n%m) _ h]
    · simp [part]
    · intro i hi hne
      simp [part,Ne.symm hne]
  · rw [ite_eq_right h,sum_congr g _ (fun _=>0),sum_zero]
    intro i hi
    have hne : n%m≠i := by omega
    simp [part,hne]

 theorem mod_shift (n L m t : Nat) (h : m∣L) : (n+L*t)%m=n%m := by
  obtain ⟨k,hk⟩ := h
  rw [hk,Nat.mul_assoc,Nat.add_mul_mod_self_left]

 theorem part_shift (m L j n t : Nat) (p : F) (hL : 0<L) (h : m∣L) :
    part m L p j (n+L*t)=part m L p j n*p^t := by
  unfold part
  rw [mod_shift n L m t h,Nat.add_mul_div_left n t hL]
  by_cases he : n%m=j
  · simp only [ite_eq_left he,Semiring.pow_add]
  · simp only [ite_eq_right he]; grind

 theorem mod_add_period (n L m : Nat) (hL : 0<L) (hmL : m≤L) :
    (n+m)%L=if L≤n%L+m then n%L+m-L else n%L+m := by
  have he : (n+m)%L=(n%L+m)%L := (Nat.mod_add_mod n L m).symm
  rw [he]
  have hlt : n%L<L := Nat.mod_lt n hL
  by_cases h : L≤n%L+m
  · rw [ite_eq_left h,Nat.mod_eq_sub_mod h,Nat.mod_eq_of_lt (by omega)]
  · rw [ite_eq_right h,Nat.mod_eq_of_lt (by omega)]

 theorem div_add_period (n L m : Nat) (hL : 0<L) (hmL : m≤L) :
    (n+m)/L=n/L+(if L≤n%L+m then 1 else 0) := by
  rw [Nat.add_div hL]
  by_cases h : m=L
  · subst m
    have hx : L≤n%L+L := by omega
    simp [Nat.div_self (by omega : L>0),Nat.mod_self,hx,Nat.not_le.mpr (Nat.mod_lt n hL)]
  · have hh : m<L := by omega
    rw [Nat.div_eq_of_lt hh,Nat.mod_eq_of_lt hh]
    omega

 theorem wrap_residue (n m L j : Nat) (hm : 0<m) (hL : 0<L) (hd : m∣L)
    (hj : j<m) (hn : n%m=j) :
    L≤n%L+m ↔ n%L=L-m+j := by
  have hml := Nat.le_of_dvd hL hd
  have hx : n%L<L := Nat.mod_lt n hL
  constructor
  · intro h
    have hz : (n%L-(L-m))%m=j := by
      have hd' : m∣L-m := Nat.dvd_sub hd (Nat.dvd_refl m)
      have he : n%L=(n%L-(L-m))+(L-m) := by omega
      have hmod := Nat.mod_mod_of_dvd n hd
      have hsplit : ((n%L-(L-m))+(L-m))%m=(n%L-(L-m))%m := by
        obtain ⟨k,hk⟩ := hd'
        rw [hk,Nat.add_mul_mod_self_left]
      rw [←hsplit,←he,hmod,hn]
    have hb : n%L-(L-m)<m := by omega
    rw [Nat.mod_eq_of_lt hb] at hz
    omega
  · omega

 theorem part_increment (n m L j : Nat) (p : F) (hm : 0<m) (hL : 0<L)
    (hd : m∣L) (hj : j<m) :
    part m L p j (n+m)-part m L p j n =
      if n%L=L-m+j then (p-1)*p^(n/L) else 0 := by
  have hml := Nat.le_of_dvd hL hd
  have hmod : (n+m)%m=n%m := by simpa using mod_shift n m m 1 (Nat.dvd_refl m)
  unfold part
  rw [hmod,div_add_period n L m hL hml]
  by_cases hn : n%m=j
  · have hw := wrap_residue n m L j hm hL hd hj hn
    simp only [ite_eq_left hn]
    by_cases h : n%L=L-m+j
    · simp only [ite_eq_left h,ite_eq_left (hw.mpr h),Semiring.pow_succ]; grind
    · simp only [ite_eq_right h,ite_eq_right (fun hw' => h (hw.mp hw')),Nat.add_zero]; grind
  · rw [ite_eq_right hn,ite_eq_right hn]
    have he : n%L≠L-m+j := by
      intro he
      have hd' : m∣L-m := Nat.dvd_sub hd (Nat.dvd_refl m)
      have hz := Nat.mod_mod_of_dvd n hd
      rw [he,Nat.add_comm (L-m) j] at hz
      obtain ⟨k,hk⟩ := hd'
      rw [hk,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hj] at hz
      exact hn hz.symm
    rw [ite_eq_right he]; grind

-- The spike difference is nonzero at exactly one residue of the long period.
def spike (m L : Nat) (p : F) (j n : Nat) : F :=
  if n%L=L-m+j then (p-1)*p^(n/L) else 0

 theorem spike_shift (m L j n t : Nat) (p : F) (hL : 0<L) :
    spike m L p j (n+L*t)=spike m L p j n*p^t := by
  unfold spike
  rw [Nat.add_mul_mod_self_left,Nat.add_mul_div_left n t hL]
  split
  · rw [Semiring.pow_add]; grind
  · grind

 theorem seq_difference (m L g n : Nat) (p : Nat→F) (hm:0<m) (hL:0<L)
    (hd:m∣L) (hg:g≤m) :
    seq m L g p (n+m)-seq m L g p n = sumN g (fun j=>spike m L (p j) j n) := by
  unfold seq
  rw [←sum_sub]
  apply sum_congr
  intro j hj
  exact part_increment n m L j (p j) hm hL hd (by omega)

-- A single residue class of spike components separates every coefficient column.
 theorem spike_columns (m L g N : Nat) (p : Nat→F) (c : Nat→Nat→F)
    (hm:0<m) (hL:0<L) (hml:m≤L) (hg:g≤m)
    (hp:∀ j, j<g→p j≠0 ∧ p j≠1)
    (hpd:∀ i j, i<g→j<g→i≠j→p i≠p j)
    (h:∀ n, N≤n→sumN L (fun i=>sumN g (fun k=> c i k *
      sumN g (fun j=>spike m L (p j) j (n+i+L*k))))=0) :
    ∀ i k, i<L→k<g→c i k=0 := by
  let E := fun i j=>sumN g (fun k=>c i k*(p j)^k)
  have he : ∀ n j, N≤n→j<g→sumN L (fun i=>E i j*spike m L (p j) j (n+i))=0 := by
    intro n j hn hj
    apply exponential_independence g p (fun j=>sumN L (fun i=>E i j*spike m L (p j) j (n+i))) hpd _ j hj
    intro t
    have hnt : N≤n+L*t := by omega
    have hh := h (n+L*t) hnt
    have hx : sumN L (fun i=>sumN g (fun k=>c i k *
        sumN g (fun j=>spike m L (p j) j ((n+L*t)+i+L*k)))) =
        sumN g (fun j=>sumN L (fun i=>E i j*spike m L (p j) j (n+i))*(p j)^t) := by
      -- Distribute, commute the three finite sums, and use the exact shift law.
      calc
        _ = sumN L (fun i=>sumN g (fun k=>sumN g (fun j=>c i k*spike m L (p j) j (n+L*t+i+L*k)))) := by
          apply sum_congr; intro i hi
          apply sum_congr; intro k hk
          rw [sum_mul]
        _ = sumN L (fun i=>sumN g (fun j=>sumN g (fun k=>c i k*spike m L (p j) j (n+L*t+i+L*k)))) := by
          apply sum_congr; intro i hi
          exact sum_swap g g _
        _ = sumN g (fun j=>sumN L (fun i=>sumN g (fun k=>c i k*spike m L (p j) j (n+L*t+i+L*k)))) := sum_swap L g _
        _ = _ := by
          apply sum_congr; intro j hj
          rw [show (sumN L (fun i=>E i j*spike m L (p j) j (n+i)))*(p j)^t =
            (p j)^t*sumN L (fun i=>E i j*spike m L (p j) j (n+i)) by grind,←sum_mul]
          apply sum_congr; intro i hi
          unfold E
          rw [show sumN g (fun k=>c i k*(p j)^k)*spike m L (p j) j (n+i) =
             spike m L (p j) j (n+i)*sumN g (fun k=>c i k*(p j)^k) by grind,←sum_mul,←sum_mul]
          apply sum_congr; intro k hk
          have harg : n+L*t+i+L*k = (n+i+L*k)+L*t := by omega
          rw [harg,spike_shift m L j (n+i+L*k) t (p j) hL,spike_shift m L j (n+i) k (p j) hL]
          grind
    rw [←hx]
    exact hh
  intro i k hi hk
  apply polynomial_coefficients g (c i) p hpd _ k hk
  intro j hj
  -- Choose n with n+i exactly at the spike of component j, beyond the threshold.
  let s := L-m+j
  have hs : s<L := by dsimp [s]; omega
  let n := s+L*(N+1)-i
  have hprod : N+1≤L*(N+1) := by
    have hp := Nat.mul_le_mul_right (N+1) (show 1≤L by omega)
    simpa using hp
  have hlarge : N+i≤s+L*(N+1) := by
    have he : L*(N+1)=L*N+L := by rw [Nat.mul_add]; simp
    have hp := Nat.mul_le_mul_right N (show 1≤L by omega)
    simp at hp
    omega
  have hn : N≤n := by dsimp [n]; omega
  have hn_i : n+i=s+L*(N+1) := by dsimp [n]; omega
  have hsp : (n+i)%L=s := by rw [hn_i,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hs]
  have hz : ∀ u, u<L→u≠i→spike m L (p j) j (n+u)=0 := by
    intro u hu hne
    unfold spike
    apply ite_eq_right
    intro hu'
    have hmod : (n+u)%L=(n+i)%L := by rw [hsp,hu']
    have hsum : (n+u)%L=(n%L+u)%L := by
      rw [Nat.mod_add_mod]
    have hsum' : (n+i)%L=(n%L+i)%L := by
      rw [Nat.mod_add_mod]
    rw [hsum,hsum'] at hmod
    have hn0 := Nat.mod_lt n hL
    have hw1 := mod_add_period (n%L) L u hL (by omega)
    have hw2 := mod_add_period (n%L) L i hL (by omega)
    rw [Nat.mod_eq_of_lt hn0] at hw1 hw2
    rw [hw1,hw2] at hmod
    split at hmod <;> split at hmod <;> omega
  have hh := he n j hn hj
  have hs' : spike m L (p j) j (n+i)≠0 := by
    unfold spike
    have heq : (n+i)%L=L-m+j := hsp
    rw [ite_eq_left heq]
    have hnz := (hp j hj).1
    have hn1 := (hp j hj).2
    have hpow : ∀ t : Nat, (p j)^t≠0 := by
      intro t
      induction t with
      | zero => rw [Semiring.pow_zero]; grind
      | succ t ih => rw [Semiring.pow_succ]; grind
    have hh := hpow ((n+i)/L)
    grind
  rw [sum_single L i _ hi (by intro u hu hne; rw [hz u hu hne]; grind)] at hh
  have hE : E i j=0 := by grind
  exact hE

 theorem sum_split (a b : Nat) (f : Nat→F) :
    sumN (a+b) f=sumN a f+sumN b (fun j=>f (a+j)) := by
  induction b with
  | zero => simp only [Nat.add_zero,sumN]; grind
  | succ b ih => simp only [Nat.add_succ,sumN,ih]; grind

 theorem sum_blocks (L g : Nat) (f : Nat→F) :
    sumN (L*g) f = sumN L (fun i=>sumN g (fun k=>f (i+L*k))) := by
  rw [sum_swap L g]
  induction g with
  | zero => rfl
  | succ g ih =>
    rw [Nat.mul_succ,sum_split,ih]
    simp only [sumN]
    congr 1
    apply sum_congr; intro i hi; congr 1; omega

 theorem all_shifts_independent (m L g N : Nat) (p c : Nat→F)
    (hm:0<m) (hL:0<L) (hdiv:m∣L) (hg:g≤m)
    (hp:∀ j, j<g→p j≠0 ∧ p j≠1)
    (hpd:∀ i j, i<g→j<g→i≠j→p i≠p j)
    (h:∀ n, N≤n→sumN (L*g) (fun k=>c k*seq m L g p (n+k))=0) :
    ∀ k, k<L*g→c k=0 := by
  let d := fun i k=>c (i+L*k)
  have he : ∀ n, N≤n→sumN L (fun i=>sumN g (fun k=>d i k *
      sumN g (fun j=>spike m L (p j) j (n+i+L*k))))=0 := by
    intro n hn
    simp only [d,Nat.add_assoc]
    rw [←sum_blocks L g (fun k=>c k*sumN g (fun j=>spike m L (p j) j (n+k)))]
    have heq : sumN (L*g) (fun k=>c k*sumN g (fun j=>spike m L (p j) j (n+k))) =
        sumN (L*g) (fun k=>c k*seq m L g p (n+m+k)) -
        sumN (L*g) (fun k=>c k*seq m L g p (n+k)) := by
      rw [←sum_sub]
      apply sum_congr; intro k hk
      rw [←seq_difference m L g (n+k) p hm hL hdiv hg]
      rw [show n+k+m=n+m+k by omega]
      grind
    have hbase := h n hn
    have hshift := h (n+m) (by omega)
    rw [hbase,hshift] at heq
    have hzero : (0:F)-0=0 := by grind
    rw [hzero] at heq
    exact heq
  have hz := spike_columns m L g N p d hm hL (Nat.le_of_dvd hL hdiv) hg hp hpd he
  intro k hk
  have hi := Nat.mod_lt k hL
  have hj : k/L<g := (Nat.div_lt_iff_lt_mul hL).mpr (by simpa only [Nat.mul_comm] using hk)
  have he := hz (k%L) (k/L) hi hj
  unfold d at he
  rw [Nat.mod_add_div] at he
  exact he

-- The literal period-r, lag-m-only coefficients of the witness.
 theorem common_residue (n m r j : Nat) (hm:0<m) (hr:0<r)
    (h : n%m=j) (hj:j<r) : n%r=j ↔ n%(m.lcm r)=j := by
  have hL := Nat.lcm_pos hm hr
  have hjm : j<m := by rw [←h]; exact Nat.mod_lt n hm
  have hjL : j<m.lcm r := by have hml := Nat.le_of_dvd hL (Nat.dvd_lcm_left m r); omega
  constructor
  · intro hn
    have hd1 : m∣n-j := by
      refine ⟨n/m,?_⟩
      have hx := Nat.mod_add_div n m
      rw [h] at hx
      omega
    have hd2 : r∣n-j := by
      refine ⟨n/r,?_⟩
      have hx := Nat.mod_add_div n r
      rw [hn] at hx
      omega
    obtain ⟨k,hk⟩ := Nat.lcm_dvd hd1 hd2
    have hx : j≤n := by have hz := Nat.mod_add_div n m; rw [h] at hz; omega
    have hn' : n=j+(m.lcm r)*k := by omega
    rw [hn',Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hjL]
  · intro hn
    have hmod := Nat.mod_mod_of_dvd n (Nat.dvd_lcm_right m r)
    rw [hn,Nat.mod_eq_of_lt hj] at hmod
    exact hmod.symm

 theorem seq_source_lag (m r n : Nat) (p : Nat→F) (hm:0<m) (hr:0<r) (hn:m≤n) :
    seq m (m.lcm r) (m.gcd r) p n =
    (if n%r<m.gcd r then p (n%r) else 1)*seq m (m.lcm r) (m.gcd r) p (n-m) := by
  let L:=m.lcm r
  let g:=m.gcd r
  let u:=n-m
  have hL:0<L := Nat.lcm_pos hm hr
  have hg:0<g := Nat.gcd_pos_of_pos_left r hm
  have hgm:g≤m := Nat.le_of_dvd hm (Nat.gcd_dvd_left m r)
  have hgr:g≤r := Nat.le_of_dvd hr (Nat.gcd_dvd_right m r)
  have hml:m≤L := Nat.le_of_dvd hL (Nat.dvd_lcm_left m r)
  have hn':n=u+m := by dsimp [u]; omega
  have hmod : n%m=u%m := by rw [hn']; simpa using mod_shift u m m 1 (Nat.dvd_refl m)
  change seq m L g p n=(if n%r<g then p (n%r) else 1)*seq m L g p u
  rw [seq_value,seq_value,hmod]
  by_cases hu:u%m<g
  · simp only [ite_eq_left hu]
    let j:=u%m
    have hjm:j<m := Nat.mod_lt u hm
    have hjr:j<r := by dsimp [j]; omega
    have hj:n%m=j := hmod
    have hcommon : n%r=j ↔ n%L=j := common_residue n m r j hm hr hj hjr
    have hwrap : L≤u%L+m ↔ n%L=j := by
      rw [hn',mod_add_period u L m hL hml]
      have hlt : u%L<L := Nat.mod_lt u hL
      by_cases hw:L≤u%L+m
      · have he := (wrap_residue u m L j hm hL (Nat.dvd_lcm_left m r) hjm rfl).mp hw
        simp [hw]; omega
      · simp [hw]; omega
    have hdiv : n/L=u/L+(if L≤u%L+m then 1 else 0) := by rw [hn']; exact div_add_period u L m hL hml
    by_cases hk:n%r<g
    · have hnj : n%r=j := by
        have ha := Nat.mod_mod_of_dvd n (Nat.gcd_dvd_left m r)
        have hb := Nat.mod_mod_of_dvd n (Nat.gcd_dvd_right m r)
        rw [hj,Nat.mod_eq_of_lt hu] at ha
        rw [Nat.mod_eq_of_lt hk] at hb
        omega
      have hw := hwrap.mpr (hcommon.mp hnj)
      rw [ite_eq_left hk,hnj,hdiv,ite_eq_left hw,Semiring.pow_succ]
      change (p j)^(u/L)*p j=p j*(p j)^(u/L)
      grind
    · have hnj : n%r≠j := by dsimp [j]; omega
      have hw : ¬ L≤u%L+m := fun h=>hnj (hcommon.mpr (hwrap.mp h))
      rw [ite_eq_right hk,hdiv,ite_eq_right hw,Nat.add_zero]
      grind
  · simp only [ite_eq_right hu]; grind

 def pNat (j : Nat) : F := @OfNat.ofNat F (j+2) (Semiring.ofNat (j+2))

 theorem pNat_nonzero_one (j : Nat) : (pNat j : F)≠0 ∧ (pNat j : F)≠1 := by
  unfold pNat
  constructor
  · intro h
    have he := (IsCharP.ofNat_eq_zero_iff (α:=F) 0 (j+2)).mp h
    simp at he
  · intro h
    have hh := (IsCharP.ofNat_ext_iff (α:=F) 0).mp h
    simp at hh

 theorem pNat_distinct (i j : Nat) (h:i≠j) : (pNat i : F)≠pNat j := by
  intro he
  unfold pNat at he
  have hh := (IsCharP.ofNat_ext_iff (α:=F) 0).mp he
  simp at hh
  omega

 def witness (m r n : Nat) : F := seq m (m.lcm r) (m.gcd r) pNat n

 def coefficient (m r phase lag : Nat) : F :=
    if lag=m then if phase<m.gcd r then pNat phase else 1 else 0

-- Exact original recurrence with all m lags, not merely a model assumption.
 theorem witness_source (m r n : Nat) (hm:0<m) (hr:0<r) (hn:m≤n) :
    (witness m r n : F)=sumN m (fun k=>coefficient m r (n%r) (k+1)*witness m r (n-(k+1))) := by
  rw [sum_single m (m-1) _ (by omega)]
  · have he : m-1+1=m := by omega
    rw [he]
    unfold coefficient witness
    simp only [ite_eq_left rfl]
    exact seq_source_lag m r n pNat hm hr hn
  · intro k hk hne
    have hneq:k+1≠m := by omega
    unfold coefficient
    rw [ite_eq_right hneq]
    grind

 theorem witness_initial (m r n : Nat) (hm:0<m) (hr:0<r) (hn:n<m) :
    (witness m r n : F)=if n<m.gcd r then 1 else 0 := by
  unfold witness
  rw [seq_value,Nat.mod_eq_of_lt hn]
  have hL := Nat.lcm_pos hm hr
  have hml := Nat.le_of_dvd hL (Nat.dvd_lcm_left m r)
  rw [Nat.div_eq_of_lt (by omega),Semiring.pow_zero]

 theorem witness_independence (m r N : Nat) (c : Nat→F) (hm:0<m) (hr:0<r)
    (h:∀ n, N≤n→sumN (m*r) (fun k=>c k*witness m r (n+k))=0) :
    ∀ k, k<m*r→c k=0 := by
  have he : m.lcm r * m.gcd r=m*r := by rw [Nat.mul_comm,Nat.gcd_mul_lcm]
  have h' : ∀ n, N≤n→sumN (m.lcm r * m.gcd r) (fun k=>c k*seq m (m.lcm r) (m.gcd r) pNat (n+k))=0 := by
    simpa only [he,witness] using h
  intro k hk
  apply all_shifts_independent m (m.lcm r) (m.gcd r) N pNat c hm (Nat.lcm_pos hm hr)
    (Nat.dvd_lcm_left m r) (Nat.le_of_dvd hm (Nat.gcd_dvd_left m r))
    (fun j _=>pNat_nonzero_one j) (fun i j _ _ h=>pNat_distinct i j h) h' k
  omega

-- Every possible eventual constant-coefficient recurrence is covered: arbitrary
-- field coefficients, arbitrary finite starting threshold, and arbitrary lags.
def eventualRec (q : Nat→F) (s : Nat) (a : Nat→F) : Prop :=
  ∃ N, ∀ n, N≤n→q (n+s)=sumN s (fun k=>a k*q (n+k))

 theorem sharp_lower_bound (m r s : Nat) (a : Nat→F) (hm:0<m) (hr:0<r)
    (h:eventualRec (witness m r) s a) : m*r≤s := by
  by_cases hn : m*r≤s
  · exact hn
  exfalso
  have hs:s<m*r := by omega
  obtain ⟨N,hN⟩:=h
  let c : Nat→F:=fun k=>if k=s then 1 else if k<s then -(a k) else 0
  have hz : ∀ n, N≤n→sumN (m*r) (fun k=>c k*witness m r (n+k))=0 := by
    intro n hn
    have he : m*r=(s+1)+(m*r-(s+1)) := by omega
    rw [he,sum_split]
    have htail : sumN (m*r-(s+1)) (fun j=>c (s+1+j)*witness m r (n+(s+1+j)))=0 := by
      rw [sum_congr _ _ (fun _=>0),sum_zero]
      intro j hj
      unfold c
      rw [ite_eq_right (by omega : s+1+j≠s),ite_eq_right (by omega : ¬s+1+j<s)]
      grind
    rw [htail]
    simp only [sumN]
    have heq : sumN s (fun k=>c k*witness m r (n+k)) = -(sumN s (fun k=>a k*witness m r (n+k))) := by
      rw [show -(sumN s (fun k=>a k*witness m r (n+k))) = (-(1:F))*sumN s (fun k=>a k*witness m r (n+k)) by grind,←sum_mul]
      apply sum_congr; intro k hk
      unfold c
      rw [ite_eq_right (by omega : k≠s),ite_eq_left hk]
      grind
    rw [heq,hN n hn]
    -- Rewriting the recurrence can duplicate the sum; the last coefficient is 1.
    have hc : c s=1 := by simp [c]
    rw [hc]
    grind
  have hzero := witness_independence m r N c hm hr hz s hs
  simp [c] at hzero
  grind

-- Elementary finite-dimensional dependence, proved without an imported
-- vector-space or matrix theorem.
def swapIndex (p q i : Nat) : Nat := if i=p then q else if i=q then p else i

 theorem swap_bounded (p q i n : Nat) (hp:p<n) (hq:q<n) (hi:i<n) : swapIndex p q i<n := by
  unfold swapIndex
  split
  · exact hq
  · split <;> omega

 theorem swap_twice (p q i : Nat) : swapIndex p q (swapIndex p q i)=i := by
  unfold swapIndex
  by_cases hp : i=p
  · subst i
    by_cases h:p=q
    · simp [h]
    · simp [h,Ne.symm h]
  · by_cases hq:i=q
    · subst i; simp [hp]
    · simp [hp,hq]

 theorem sum_swap_indices (n p q : Nat) (f : Nat→F) (hp:p<n) (hq:q<n) :
    sumN n (fun i=>f (swapIndex p q i))=sumN n f := by
  by_cases he:p=q
  · subst q
    apply sum_congr; intro i hi; unfold swapIndex; split <;> simp_all
  let df:=fun i=> f (swapIndex p q i)-f i
  have hdf : sumN n df=0 := by
    have hx : sumN n df = sumN n (fun i=>if i=p then df p else 0)+sumN n (fun i=>if i=q then df q else 0) := by
      rw [←sum_add]
      apply sum_congr
      intro i hi
      by_cases hip:i=p
      · subst i; simp only [ite_eq_left rfl,ite_eq_right he]; grind
      · by_cases hiq:i=q
        · subst i; simp only [ite_eq_right (Ne.symm he),ite_eq_left rfl]; grind
        · simp only [df,swapIndex,ite_eq_right hip,ite_eq_right hiq]; grind
    rw [hx,sum_single n p _ hp (by intro i hi hn; simp [hn]),sum_single n q _ hq (by intro i hi hn; simp [hn])]
    simp [df,swapIndex,he,Ne.symm he]
    grind
  dsimp [df] at hdf
  rw [sum_sub] at hdf
  grind

 theorem finite_dependence (d : Nat) (v : Nat→Nat→F) :
    ∃ c : Nat→F, (∃ i, i<d+1 ∧ c i≠0) ∧
      ∀ j, j<d→sumN (d+1) (fun i=>c i*v i j)=0 := by
  induction d generalizing v with
  | zero =>
    refine ⟨fun _=>1,⟨0,by omega,by grind⟩,?_⟩
    intro j hj; omega
  | succ d ih =>
    -- Move a nonzero pivot into the last vector if the final coordinate is nonzero anywhere.
    by_cases hz : ∀ i, i<d+2→v i d=0
    · obtain ⟨b,hb,hrel⟩:=ih v
      let c:=fun i=>if i<d+1 then b i else 0
      refine ⟨c,?_,?_⟩
      · obtain ⟨i,hi,hne⟩:=hb
        refine ⟨i,by omega,?_⟩
        simp [c,hi,hne]
      · intro j hj
        simp only [sumN]
        have hlast : c (d+1)=0 := by simp [c]
        -- `sumN` may unfold at both successors; reassemble the first d+1 terms.
        change sumN (d+1) (fun i=>c i*v i j)+c (d+1)*v (d+1) j=0
        rw [hlast]
        have hfirst : sumN (d+1) (fun i=>c i*v i j)=sumN (d+1) (fun i=>b i*v i j) := by
          apply sum_congr; intro i hi; simp [c,hi]
        rw [hfirst]
        by_cases hlt:j<d
        · have hh:=hrel j hlt; grind
        · have hjd:j=d:=by omega
          subst j
          have hh:sumN (d+1) (fun i=>b i*v i d)=0 := by
            rw [sum_congr _ _ (fun _=>0),sum_zero]
            intro i hi; rw [hz i (by omega)]; grind
          grind
    · have hp : ∃ p, p<d+2 ∧ v p d≠0 := by
        by_cases hh : ∃ p, p<d+2 ∧ v p d≠0
        · exact hh
        · exfalso; apply hz
          intro i hi
          by_cases hv:v i d=0
          · exact hv
          · exact False.elim (hh ⟨i,hi,hv⟩)
      obtain ⟨p,hp,hpv⟩:=hp
      let w:=fun i j=>v (swapIndex p (d+1) i) j
      have hw : w (d+1) d≠0 := by
        dsimp [w,swapIndex]
        by_cases h:p=d+1
        · subst p; simpa using hpv
        · simp [Ne.symm h,hpv]
      let u:=fun i j=>w i j-(w i d / w (d+1) d)*w (d+1) j
      obtain ⟨b,hb,hrel⟩:=ih u
      let B:=sumN (d+1) (fun i=>b i*(w i d/w (d+1) d))
      let c:=fun i=>if i<d+1 then b i else -B
      have hc : ∀ j, j<d+1→sumN (d+2) (fun i=>c i*w i j)=0 := by
        intro j hj
        change sumN (d+1) (fun i=>c i*w i j)+c (d+1)*w (d+1) j=0
        have hlast:c (d+1)= -B := by simp [c]
        rw [hlast]
        have hfirst : sumN (d+1) (fun i=>c i*w i j)=sumN (d+1) (fun i=>b i*w i j) := by
          apply sum_congr; intro i hi; simp [c,hi]
        rw [hfirst]
        have hu : sumN (d+1) (fun i=>b i*u i j)=sumN (d+1) (fun i=>b i*w i j)-B*w (d+1) j := by
          unfold B
          rw [show (sumN (d+1) (fun i=>b i*(w i d/w (d+1) d)))*w (d+1) j =
             w (d+1) j*sumN (d+1) (fun i=>b i*(w i d/w (d+1) d)) by grind,←sum_mul,←sum_sub]
          apply sum_congr; intro i hi; unfold u; grind
        by_cases hlt:j<d
        · have hh:=hrel j hlt
          rw [hu] at hh
          grind
        · have hjd:j=d:=by omega
          subst j
          have hzero:sumN (d+1) (fun i=>b i*u i d)=0 := by
            rw [sum_congr _ _ (fun _=>0),sum_zero]
            intro i hi; unfold u
            grind
          rw [hu] at hzero
          grind
      let a:=fun i=>c (swapIndex p (d+1) i)
      refine ⟨a,?_,?_⟩
      · obtain ⟨i,hi,hne⟩:=hb
        let k:=swapIndex p (d+1) i
        have hk:k<d+2:=swap_bounded p (d+1) i (d+2) hp (by omega) (by omega)
        refine ⟨k,hk,?_⟩
        unfold a k
        rw [swap_twice]
        simp [c,hi,hne]
      · intro j hj
        have hh:=hc j hj
        have he:=sum_swap_indices (d+2) p (d+1) (fun i=>a i*v i j) hp (by omega)
        have hEq:sumN (d+2) (fun i=>a (swapIndex p (d+1) i)*v (swapIndex p (d+1) i) j)=sumN (d+2) (fun i=>c i*w i j) := by
          apply sum_congr; intro i hi; unfold a w; rw [swap_twice]
        rw [hEq,hh] at he
        exact he.symm

-- A period-r order-m sequence is determined by its first m values.  The
-- translated sequences q(n+i*r) obey exactly the same equation.
def sourceRec (m r : Nat) (a : Nat→Nat→F) (q : Nat→F) : Prop :=
    ∀ n, m≤n→q n=sumN m (fun k=>a (n%r) (k+1)*q (n-(k+1)))

 theorem shift_source (m r i : Nat) (a : Nat→Nat→F) (q : Nat→F)
    (h:sourceRec m r a q) : sourceRec m r a (fun n=>q (n+i*r)) := by
  intro n hn
  dsimp
  have hh:=h (n+i*r) (by omega)
  rw [hh]
  apply sum_congr; intro k hk
  have hmod : (n+i*r)%r=n%r := by rw [Nat.mul_comm i r,Nat.add_mul_mod_self_left]
  have he : n+i*r-(k+1)=n-(k+1)+i*r := by omega
  rw [hmod,he]

 theorem linear_source (m r l : Nat) (a : Nat→Nat→F) (q c : Nat→F)
    (h:sourceRec m r a q) : sourceRec m r a (fun n=>sumN l (fun i=>c i*q (n+i*r))) := by
  intro n hn
  dsimp
  calc
    _ = sumN l (fun i=>c i*sumN m (fun k=>a (n%r) (k+1)*q (n-(k+1)+i*r))) := by
      apply sum_congr; intro i hi
      have hh := shift_source m r i a q h n hn
      dsimp at hh
      rw [hh]
    _ = sumN l (fun i=>sumN m (fun k=>c i*(a (n%r) (k+1)*q (n-(k+1)+i*r)))) := by
      apply sum_congr; intro i hi; rw [sum_mul]
    _ = sumN m (fun k=>sumN l (fun i=>c i*(a (n%r) (k+1)*q (n-(k+1)+i*r)))) := sum_swap l m _
    _ = _ := by
      apply sum_congr; intro k hk
      rw [←sum_mul]
      apply sum_congr; intro i hi; grind

 theorem zero_source (m r : Nat) (a : Nat→Nat→F) (q : Nat→F)
    (h:sourceRec m r a q) (hz:∀ n, n<m→q n=0) : ∀ n, q n=0 := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn:n<m
    · exact hz n hn
    · rw [h n (by omega),sum_congr m _ (fun _=>0),sum_zero]
      intro k hk
      rw [ih (n-(k+1)) (by omega)]
      grind

 theorem last_nonzero (l : Nat) (c : Nat→F) (h:∃ i, i<l ∧ c i≠0) :
    ∃ t, t<l ∧ c t≠0 ∧ ∀ i, i<l→t<i→c i=0 := by
  induction l with
  | zero => obtain ⟨i,hi,_⟩:=h; omega
  | succ l ih =>
    by_cases hl:c l=0
    · obtain ⟨i,hi,hne⟩:=h
      have hil:i<l := by
        by_cases he:i=l
        · subst i; contradiction
        · omega
      obtain ⟨t,ht,htne,hmax⟩:=ih ⟨i,hil,hne⟩
      refine ⟨t,by omega,htne,?_⟩
      intro j hj htj
      by_cases he:j=l
      · subst j; exact hl
      · exact hmax j (by omega) htj
    · exact ⟨l,by omega,hl,by intro i hi hlt; omega⟩

-- A nonzero relation among q(n),q(n+r),...,q(n+m*r), valid for every n.
 theorem phase_relation (m r : Nat) (a : Nat→Nat→F) (q : Nat→F)
    (h:sourceRec m r a q) : ∃ c : Nat→F, (∃ i, i<m+1 ∧ c i≠0) ∧
      ∀ n, sumN (m+1) (fun i=>c i*q (n+i*r))=0 := by
  obtain ⟨c,hc,hrel⟩:=finite_dependence m (fun i j=>q (j+i*r))
  refine ⟨c,hc,?_⟩
  exact zero_source m r a (fun n=>sumN (m+1) (fun i=>c i*q (n+i*r)))
      (linear_source m r (m+1) a q c h) hrel

-- Upper bound of m phase shifts (= ordinary order m*r), valid at every
-- index >= m*r.  This is even valid without characteristic-zero assumptions.
 theorem sharp_upper_bound (m r : Nat) (a : Nat→Nat→F) (q : Nat→F)
    (h:sourceRec m r a q) : ∃ b : Nat→F, ∀ n,
      q (n+m*r)=sumN m (fun i=>b i*q (n+i*r)) := by
  obtain ⟨c,hc,hrel⟩:=phase_relation m r a q h
  obtain ⟨t,ht,htne,hmax⟩:=last_nonzero (m+1) c hc
  let d:=fun i=> -(c i/c t)
  have hrec : ∀ n, q (n+t*r)=sumN t (fun i=>d i*q (n+i*r)) := by
    intro n
    have hh:=hrel n
    have hsplit:m+1=(t+1)+(m-t) := by omega
    rw [hsplit,sum_split] at hh
    have htail:sumN (m-t) (fun j=>c (t+1+j)*q (n+(t+1+j)*r))=0 := by
      rw [sum_congr _ _ (fun _=>0),sum_zero]
      intro j hj
      rw [hmax (t+1+j) (by omega) (by omega)]
      grind
    rw [htail] at hh
    change sumN t (fun i=>c i*q (n+i*r))+c t*q (n+t*r)+0=0 at hh
    have hsum : sumN t (fun i=>d i*q (n+i*r)) =
        -(1/c t)*sumN t (fun i=>c i*q (n+i*r)) := by
      rw [←sum_mul]
      apply sum_congr; intro i hi; unfold d; grind
    rw [hsum]
    grind
  let b:=fun i=>if m-t≤i then d (i-(m-t)) else 0
  refine ⟨b,?_⟩
  intro n
  have hn := hrec (n+(m-t)*r)
  have hm : m-t+t=m := by omega
  have he : n+(m-t)*r+t*r=n+m*r := by rw [Nat.add_assoc,←Nat.add_mul,hm]
  rw [he] at hn
  rw [hn]
  have hS : sumN m (fun i=>b i*q (n+i*r))=sumN (m-t) (fun i=>b i*q (n+i*r))+
        sumN t (fun j=>b (m-t+j)*q (n+(m-t+j)*r)) := by
    conv => lhs; rw [←hm]
    exact sum_split (m-t) t _
  rw [hS]
  have hz : sumN (m-t) (fun i=>b i*q (n+i*r))=0 := by
    rw [sum_congr _ _ (fun _=>0),sum_zero]
    intro i hi; unfold b; rw [ite_eq_right (by omega : ¬m-t≤i)]; grind
  rw [hz]
  have heq : sumN t (fun i=>d i*q (n+(m-t)*r+i*r))=sumN t (fun j=>b (m-t+j)*q (n+(m-t+j)*r)) := by
    apply sum_congr; intro i hi
    unfold b
    rw [ite_eq_left (by omega : m-t≤m-t+i),show m-t+i-(m-t)=i by omega,Nat.add_mul,Nat.add_assoc]
  rw [heq]
  grind

-- Literal sharp worst-case theorem over arbitrary characteristic-zero fields:
-- every source sequence has the stated mr upper bound, and an actual source
-- sequence with the original initial data admits no smaller eventual order.
 theorem sharp_worst_case (m r : Nat) (hm:0<m) (hr:0<r) :
    (∀ (a : Nat→Nat→F) (q : Nat→F), sourceRec m r a q→
       ∃ b : Nat→F, ∀ n, q (n+m*r)=sumN m (fun i=>b i*q (n+i*r))) ∧
    (∃ (a : Nat→Nat→F) (q : Nat→F), sourceRec m r a q ∧
       (∀ n, n<m→q n=if n<m.gcd r then 1 else 0) ∧
       ∀ s (b : Nat→F), eventualRec q s b→m*r≤s) := by
  constructor
  · intro a q h; exact sharp_upper_bound m r a q h
  · refine ⟨coefficient m r,witness m r,?_,?_,?_⟩
    · intro n hn; exact witness_source m r n hm hr hn
    · intro n hn; exact witness_initial m r n hm hr hn
    · intro s b h; exact sharp_lower_bound m r s b hm hr h

#print axioms exponential_independence
#print axioms polynomial_coefficients
#print axioms part_increment
#print axioms spike_columns
#print axioms all_shifts_independent
#print axioms witness_source
#print axioms witness_initial
#print axioms witness_independence
#print axioms sharp_lower_bound
#print axioms finite_dependence
#print axioms phase_relation
#print axioms sharp_upper_bound
#print axioms sharp_worst_case
end Guday139Sharp
