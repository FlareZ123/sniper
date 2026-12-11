import Std
set_option maxHeartbeats 1000000
set_option linter.unusedVariables false
namespace ArithmeticOmega90
abbrev len (l : List Int) : Int := (l.length : Int)
def Good (k : Int) (l : List Int) : Prop := ∀ j ∈ l, 0 ≤ j ∧ j ≤ k
theorem sum_bounds {k : Int} {l : List Int} (h : Good k l) :
    0 ≤ l.sum ∧ l.sum ≤ len l * k := by
  induction l with
  | nil => simp [len]
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun j hj => h j (by simp [hj]))
    simp only [len, List.sum_cons, List.length_cons, Int.natCast_succ, Int.add_mul, Int.one_mul] at *
    omega

theorem sum_ge_mem {k j : Int} {l : List Int} (h : Good k l) (hj : j ∈ l) : j ≤ l.sum := by
  induction l with
  | nil => simp at hj
  | cons a t ih =>
    have ha := h a (by simp)
    have ht : Good k t := fun z hz => h z (by simp [hz])
    have hs := (sum_bounds ht).1
    rcases List.mem_cons.mp hj with he | hm
    · subst j; simp only [List.sum_cons]; omega
    · have hp := ih ht hm
      simp only [List.sum_cons]; omega

theorem sum_constant {a : Int} {l : List Int} (h : ∀ j ∈ l, j = a) :
    l.sum = len l * a := by
  induction l with
  | nil => simp [len]
  | cons b t ih =>
    have hb := h b (by simp)
    have ht := ih (fun j hj => h j (by simp [hj]))
    simp only [len, List.sum_cons, List.length_cons, Int.natCast_succ, Int.add_mul, Int.one_mul] at *
    omega

theorem all_sums (k : Int) (hk : 0 ≤ k) (p : Nat) (s : Int) (hs : 0 ≤ s) (hcap : s ≤ (p:Int)*k) :
    ∃ l : List Int, Good k l ∧ l.length = p ∧ l.sum = s := by
  induction p generalizing s with
  | zero =>
    have he : s=0 := by simp at hcap; omega
    subst s; exact ⟨[], by simp [Good], rfl, rfl⟩
  | succ p ih =>
    let a := min k s
    have ha : 0 ≤ a ∧ a ≤ k ∧ a ≤ s := by dsimp [a]; omega
    have hb : s-a ≤ (p:Int)*k := by
      simp only [Int.natCast_succ, Int.add_mul, Int.one_mul] at hcap
      have hnon := Int.mul_nonneg (show 0 ≤ (p:Int) by omega) hk
      dsimp [a]; omega
    obtain ⟨l, hl, hlen, hsum⟩ := ih (s-a) (by omega) hb
    refine ⟨a::l, ?_, by simp [hlen], ?_⟩
    · intro j hj
      rcases List.mem_cons.mp hj with h | h
      · subst j; exact ⟨ha.1,ha.2.1⟩
      · exact hl j h
    · simp [hsum]; omega

theorem replicate_list (m a : Int) (hm : 0 ≤ m) :
    len (List.replicate m.toNat a) = m ∧ (List.replicate m.toNat a).sum = m*a ∧
      (∀ j ∈ List.replicate m.toNat a, j=a) := by
  refine ⟨by simp [len, Int.toNat_of_nonneg hm],by simp [List.sum_replicate_int, Int.toNat_of_nonneg hm],fun j hj => (List.mem_replicate.mp hj).2⟩

theorem balanced (p k u : Int) (hp : 0 < p) (hk : 0 ≤ k) (hu : 0 ≤ u) (hcap : u ≤ p*k) :
    ∃ l : List Int, Good k l ∧ len l = p+1 ∧
      (∀ j ∈ l, u-1 ≤ l.sum-j ∧ l.sum-j ≤ u ∧ (u%p=0 → l.sum-j=u)) := by
  let a := u/p
  let b := u%p
  have ha : 0 ≤ a := Int.ediv_nonneg hu (by omega)
  have hb : 0 ≤ b := Int.emod_nonneg u (by omega)
  have hbp : b < p := Int.emod_lt_of_pos u hp
  have he : a*p+b=u := Int.ediv_mul_add_emod u p
  have hak : a ≤ k := by
    by_cases h : a ≤ k
    · exact h
    · exfalso
      have hm := Int.mul_le_mul_of_nonneg_right (show k+1 ≤ a by omega) (show 0 ≤ p by omega)
      rw [Int.add_mul, Int.one_mul, Int.mul_comm k p] at hm
      omega
  have hstrict : b>0 → a+1 ≤ k := by
    intro h
    by_cases hh : a+1 ≤ k
    · exact hh
    · exfalso
      have eq : a=k := by omega
      rw [eq,Int.mul_comm k p] at he
      omega
  let c := p+1-b
  have hc : 0 ≤ c := by dsimp [c]; omega
  let l := List.replicate c.toNat a ++ List.replicate b.toNat (a+1)
  have hL := replicate_list c a hc
  have hR := replicate_list b (a+1) hb
  have hlen : len l = p+1 := by
    change (↑(List.replicate c.toNat a ++ List.replicate b.toNat (a+1)).length : Int) = p+1
    rw [List.length_append,Int.natCast_add]
    have hLc : (↑(List.replicate c.toNat a).length : Int) = c := hL.1
    have hRb : (↑(List.replicate b.toNat (a+1)).length : Int) = b := hR.1
    rw [hLc,hRb]; dsimp [c]; omega
  have hsum : l.sum = u+a := by
    dsimp [l]; rw [List.sum_append,hL.2.1,hR.2.1]
    dsimp [c]
    rw [Int.sub_mul, Int.add_mul, Int.one_mul, Int.mul_add, Int.mul_one, Int.mul_comm p a]
    omega
  have hgood : Good k l := by
    intro j hj
    rcases List.mem_append.mp hj with h | h
    · rw [hL.2.2 j h]; exact ⟨ha,hak⟩
    · rw [hR.2.2 j h]
      have hn := (List.mem_replicate.mp h).1
      have hbpos : 0 < b := by omega
      exact ⟨by omega,hstrict hbpos⟩
  refine ⟨l,hgood,hlen,?_⟩
  intro j hj
  rcases List.mem_append.mp hj with h | h
  · rw [hL.2.2 j h,hsum]; omega
  · rw [hR.2.2 j h,hsum]
    have hn := (List.mem_replicate.mp h).1
    have hbpos : 0 < b := by omega
    change u-1 ≤ u+a-(a+1) ∧ u+a-(a+1) ≤ u ∧ (b=0 → u+a-(a+1)=u)
    omega


structure Parameters (n k q r : Int) : Prop where
  kpos : 0 < k
  kn : k < n
  qpos : 0 < q
  rpos : 0 < r
  rk : r ≤ k
  eqn : (q-1)*k+r = n-1

theorem Parameters.cap {n k q r : Int} (h : Parameters n k q r) : n-1 ≤ q*k := by
  have he := h.eqn
  rw [Int.sub_mul, Int.one_mul] at he
  have := h.rk
  omega

theorem constant_difference_dvd {p u : Int} {l : List Int} (hp : 0 < p) (hm : len l=p+1)
    (hd : ∀ j ∈ l, l.sum-j=u) : u%p=0 := by
  have hn : l ≠ [] := by intro h; rw [h] at hm; simp [len] at hm; omega
  obtain ⟨a,ha⟩ := List.exists_mem_of_ne_nil l hn
  have hconst : ∀ j ∈ l, j=a := by intro j hj; have h1 := hd j hj; have h2 := hd a ha; omega
  have hs := sum_constant hconst
  rw [hm,Int.add_mul,Int.one_mul] at hs
  have hh := hd a ha
  apply Int.emod_eq_zero_of_dvd
  exact ⟨a,by omega⟩

theorem canonical_parameters (n k : Int) (hk : 0<k) (hn : k<n) :
    Parameters n k ((n-2)/k+1) ((n-2)%k+1) := by
  have hq := Int.ediv_nonneg (show 0≤n-2 by omega) (show 0≤k by omega)
  have hr := Int.emod_nonneg (n-2) (show k≠0 by omega)
  have hr' := Int.emod_lt_of_pos (n-2) hk
  have he := Int.ediv_mul_add_emod (n-2) k
  refine ⟨hk,hn,by omega,by omega,by omega,?_⟩
  rw [show (n-2)/k+1-1=(n-2)/k by omega]
  omega


/-- AP monoid membership in coefficient form. -/
def InS (n k d x : Int) : Prop := ∃ p s : Int, 0 ≤ p ∧ 0 ≤ s ∧ s ≤ p*k ∧ x = p*n+s*d

/-- Every arithmetic progression monoid element is a literal sum of generators. -/
theorem literal_membership (n k d x : Int) (hk : 0 ≤ k) :
    InS n k d x ↔ ∃ l : List Int, Good k l ∧ x = len l * n + l.sum*d := by
  constructor
  · rintro ⟨p,s,hp,hs,hcap,hx⟩
    have hp' := Int.toNat_of_nonneg hp
    obtain ⟨l,hl,hlen,hsum⟩ := all_sums k hk p.toNat s hs (by rw [hp']; exact hcap)
    exact ⟨l,hl,by simp only [len]; rw [hx,hlen,hp',hsum]⟩
  · rintro ⟨l,hl,hx⟩
    exact ⟨len l,l.sum,by simp [len],(sum_bounds hl).1,(sum_bounds hl).2,hx⟩

theorem coprime_cancel {n d s : Int} (hg : Int.gcd n d = 1) (h : n ∣ s*d) : n ∣ s := by
  have h' : n ∣ d*s := by rw [Int.mul_comm]; exact h
  have he := Int.dvd_gcd_mul_iff_dvd_mul.mpr h'
  simpa [hg] using he

theorem other_rep {n d P R p s : Int} (hn : 0<n) (hg : Int.gcd n d = 1)
    (he : P*n+R*d=p*n+s*d) : ∃ t : Int, s=R+t*n ∧ p=P-t*d := by
  have eq : (s-R)*d=(P-p)*n := by grind
  have hdiv : n ∣ (s-R)*d := by rw [eq]; exact Int.dvd_mul_left _ _
  obtain ⟨t, ht⟩ := coprime_cancel hg hdiv
  have ht' : s=R+t*n := by rw [Int.mul_comm] at ht; omega
  have eq' : (P-p)*n=(t*d)*n := by grind
  have hh := Int.eq_of_mul_eq_mul_right (show n≠0 by omega) eq'
  exact ⟨t,ht',by omega⟩

theorem t_nonneg {n s R t : Int} (hn : 0<n) (hs : 0≤s) (hr : R<n) (ht : s=R+t*n) : 0≤t := by
  by_cases h : 0≤t
  · exact h
  · have hh := Int.mul_le_mul_of_nonneg_right (show t≤ -1 by omega) (show 0≤n by omega)
    simp at hh
    omega

theorem cell_membership {n k d P R : Int} (hn : 0<n) (hk : 0<k) (hd : 0<d)
    (hg : Int.gcd n d=1) (hr : 0≤R) (hrn : R<n) : InS n k d (P*n+R*d) ↔ R≤P*k := by
  constructor
  · rintro ⟨p,s,hp,hs,hcap,he⟩
    obtain ⟨t,ht,ht'⟩ := other_rep hn hg he
    have htn := t_nonneg hn hs hrn ht
    have htd := Int.mul_nonneg htn (show 0≤d by omega)
    have htn' := Int.mul_nonneg htn (show 0≤n by omega)
    have hpP : p≤P := by omega
    have hsR : R≤s := by omega
    have hh := Int.mul_le_mul_of_nonneg_right hpP (show 0≤k by omega)
    omega
  · intro hcap
    have hP : 0≤P := by
      by_cases hh : 0≤P
      · exact hh
      · have hh' := Int.mul_pos (show 0< -P by omega) hk
        rw [Int.neg_mul] at hh'
        omega
    exact ⟨P,R,hP,hr,hcap,rfl⟩


structure AP (n k d q r : Int) : Prop where
  par : Parameters n k q r
  dpos : 0<d
  cop : Int.gcd n d=1

theorem AP.cell {n k d q r P R : Int} (h : AP n k d q r) (hr : 0≤R) (hrn : R<n) :
    InS n k d (P*n+R*d) ↔ R≤P*k :=
  cell_membership (by have := h.par.kn; have := h.par.kpos; omega) h.par.kpos h.dpos h.cop hr hrn

def Excess (n d A B : Int) (l : List Int) : Int := (len l-A)*n+(l.sum-B)*d

def Bullet (n k d A B : Int) (l : List Int) : Prop :=
  Good k l ∧ InS n k d (Excess n d A B l) ∧ ∀ j ∈ l, ¬InS n k d (Excess n d A B l-n-j*d)

theorem nonnegative {n k d x : Int} (hn : 0≤n) (hd : 0≤d) (h : InS n k d x) : 0≤x := by
  obtain ⟨p,s,hp,hs,_,he⟩ := h
  have := Int.mul_nonneg hp hn
  have := Int.mul_nonneg hs hd
  omega

theorem bullet_nonempty {n k d A B : Int} {l : List Int} (h : Bullet n k d A B l)
    (hx : 0<A*n+B*d) (hn : 0<n) (hd : 0<d) : l ≠ [] := by
  intro he
  have hz := nonnegative (show 0≤n by omega) (show 0≤d by omega) h.2.1
  rw [he] at hz
  simp [Excess,len,Int.neg_mul] at hz
  omega

theorem normalized_excess {n d A B t R : Int} {l : List Int} (he : l.sum-B=t*n+R) :
    Excess n d A B l=(len l-A+t*d)*n+R*d := by unfold Excess; grind

theorem deletion_nonwrap {n k d q r P R j E : Int} (h : AP n k d q r) (he : E=P*n+R*d)
    (hr : 0≤R) (hrn : R<n) (hj : 0≤j) (hjr : j≤R) :
    (¬InS n k d (E-n-j*d)) ↔ R-j>(P-1)*k := by
  have eq : E-n-j*d=(P-1)*n+(R-j)*d := by grind
  rw [eq,h.cell (show 0≤R-j by omega) (show R-j<n by omega)]
  omega

theorem deletion_wrap {n k d q r P R j E : Int} (h : AP n k d q r) (he : E=P*n+R*d)
    (hr : 0≤R) (hrn : R<n) (hj : j≤k) (hjr : R<j) :
    (¬InS n k d (E-n-j*d)) ↔ R+n-j>(P-1-d)*k := by
  have hkn := h.par.kn
  have eq : E-n-j*d=(P-1-d)*n+(R+n-j)*d := by grind
  rw [eq,h.cell (show 0≤R+n-j by omega) (show R+n-j<n by omega)]
  omega

theorem strict_gap_bound {n k q r P v : Int} (h : Parameters n k q r) (hv : v<n) (hp : v>(P-1)*k) : P≤q := by
  by_cases hh : P≤q
  · exact hh
  · have hm := Int.mul_le_mul_of_nonneg_right (show q≤P-1 by omega) (show 0≤k by have := h.kpos; omega)
    have hc := h.cap
    omega

theorem deletion_bound {n k d q r P R E j : Int} (h : AP n k d q r) (he : E=P*n+R*d)
    (hr : 0≤R) (hrn : R<n) (hj : 0≤j ∧ j≤k) (hdel : ¬InS n k d (E-n-j*d)) :
    P≤q+d ∧ (j≤R → P≤q) := by
  by_cases hjr : j≤R
  · have hgap := (deletion_nonwrap h he hr hrn hj.1 hjr).mp hdel
    have hb := strict_gap_bound h.par (show R-j<n by omega) hgap
    have hd := h.dpos
    omega
  · have hgap := (deletion_wrap h he hr hrn hj.2 (by omega)).mp hdel
    have hgap' : R+n-j>((P-d)-1)*k := by rwa [show P-d-1=P-1-d by omega]
    have hb := strict_gap_bound h.par (show R+n-j<n by omega) hgap'
    omega

theorem length_bound {n k d q r A B : Int} {l : List Int} (h : AP n k d q r)
    (hB : 0≤B) (hBn : B<n) (hx : 0<A*n+B*d) (hb : Bullet n k d A B l) :
    len l≤if B=0 then A+q else A+q+d := by
  have hn : 0<n := by have := h.par.kn; have := h.par.kpos; omega
  have hd := h.dpos
  obtain ⟨j,hj⟩ := List.exists_mem_of_ne_nil l (bullet_nonempty hb hx hn hd)
  have hs := sum_ge_mem hb.1 hj
  have hjs := hb.1 j hj
  let t := (l.sum-B)/n
  let R := (l.sum-B)%n
  have hr : 0≤R := Int.emod_nonneg _ (by omega)
  have hrn : R<n := Int.emod_lt_of_pos _ hn
  have he : l.sum-B=t*n+R := (Int.ediv_mul_add_emod _ _).symm
  have ht : -1≤t := (Int.le_ediv_iff_mul_le hn).2 (by simp; omega)
  have hE := normalized_excess (A:=A) (d:=d) he
  have hbnd := deletion_bound h hE hr hrn hjs (hb.2.2 j hj)
  split
  · next hzero =>
    have ht0 : 0≤t := (Int.le_ediv_iff_mul_le hn).2 (by simp; omega)
    by_cases htz : t=0
    · have hR : R=l.sum := by rw [htz,hzero] at he; simp at he; omega
      have hp := hbnd.2 (by omega)
      rw [htz] at hp; simp at hp; omega
    · have hm := Int.mul_le_mul_of_nonneg_right (show 1≤t by omega) (show 0≤d by omega)
      simp at hm
      omega
  · next hne =>
    by_cases htm : t= -1
    · have hR : j≤R := by rw [htm] at he; simp at he; omega
      have hp := hbnd.2 hR
      rw [htm] at hp; simp at hp; omega
    · have htd := Int.mul_nonneg (show 0≤t by omega) (show 0≤d by omega)
      omega


/-- The upper-bound equality criterion holds even for the noncanonical residue B=n.
    Taking B=n and replacing A by A-d handles canonical residue zero. -/
theorem top_test {n k d q r A B : Int} {l : List Int} (h : AP n k d q r)
    (hB : 0<B) (hBn : B≤n) (hl : Good k l) (hm : len l=A+q+d) (hml : 0<len l) :
    Bullet n k d A B l ↔ ∀ j ∈ l, B-r≤l.sum-j ∧ l.sum-j≤B-1 := by
  have hk := h.par.kpos
  have hkn := h.par.kn
  have hn : 0<n := by omega
  have hd := h.dpos
  have hcap := h.par.cap
  have heq := h.par.eqn
  have hs := (sum_bounds hl).1
  have hne : l≠[] := by intro hnil; rw [hnil] at hml; simp [len] at hml
  obtain ⟨j0,hj0⟩ := List.exists_mem_of_ne_nil l hne
  let t := (l.sum-B)/n
  let R := (l.sum-B)%n
  have hr : 0≤R := Int.emod_nonneg _ (by omega)
  have hrn : R<n := Int.emod_lt_of_pos _ hn
  have he : l.sum-B=t*n+R := (Int.ediv_mul_add_emod _ _).symm
  have ht : -1≤t := (Int.le_ediv_iff_mul_le hn).2 (by simp; omega)
  let P := len l-A+t*d
  have hE : Excess n d A B l=P*n+R*d := normalized_excess he
  have hP : P=q+d+t*d := by dsimp [P]; omega
  constructor
  · intro hb
    have hbnd := deletion_bound h hE hr hrn (hl j0 hj0) (hb.2.2 j0 hj0)
    have ht0 : t≤0 := by
      by_cases hh : t≤0
      · exact hh
      · have := Int.mul_pos (show 0<t by omega) hd
        omega
    intro j hj
    have hjs := hl j hj
    have hjT := sum_ge_mem hl hj
    by_cases htm : t= -1
    · have hPq : P=q := by rw [htm] at hP; simp at hP; omega
      have hR : R=n+l.sum-B := by rw [htm] at he; simp at he; omega
      have hjr : j≤R := by omega
      have hgap := (deletion_nonwrap h hE hr hrn hjs.1 hjr).mp (hb.2.2 j hj)
      rw [hPq,hR] at hgap
      omega
    · have htz : t=0 := by omega
      have hPq : P=q+d := by rw [htz] at hP; simp at hP; omega
      have hR : R=l.sum-B := by rw [htz] at he; simp at he; omega
      have hbnd' := deletion_bound h hE hr hrn hjs (hb.2.2 j hj)
      have hjr : R<j := by omega
      have hgap := (deletion_wrap h hE hr hrn hjs.2 hjr).mp (hb.2.2 j hj)
      rw [hPq,hR,show q+d-1-d=q-1 by omega] at hgap
      omega
  · intro htests
    have hT := htests j0 hj0
    have hj0k := (hl j0 hj0).2
    have ht0 : t≤0 := (Int.ediv_le_iff_le_mul hn).2 (by simp; omega)
    by_cases htm : t= -1
    · have hPq : P=q := by rw [htm] at hP; simp at hP; omega
      have hR : R=n+l.sum-B := by rw [htm] at he; simp at he; omega
      refine ⟨hl, ?_, ?_⟩
      · rw [hE,h.cell hr hrn,hPq]; omega
      · intro j hj
        have hjs := hl j hj
        have hjT := sum_ge_mem hl hj
        have hh := htests j hj
        apply (deletion_nonwrap h hE hr hrn hjs.1 (by omega)).2
        rw [hPq,hR]; omega
    · have htz : t=0 := by omega
      have hPq : P=q+d := by rw [htz] at hP; simp at hP; omega
      have hR : R=l.sum-B := by rw [htz] at he; simp at he; omega
      refine ⟨hl, ?_, ?_⟩
      · rw [hE,h.cell hr hrn,hPq]
        have hh := Int.mul_le_mul_of_nonneg_right (show q≤q+d by omega) (show 0≤k by omega)
        omega
      · intro j hj
        have hjs := hl j hj
        have hh := htests j hj
        apply (deletion_wrap h hE hr hrn hjs.2 (by omega)).2
        rw [hPq,hR,show q+d-1-d=q-1 by omega]; omega

theorem zero_shift {n k d A : Int} {l : List Int} :
    Bullet n k d A 0 l ↔ Bullet n k d (A-d) n l := by
  have eq : Excess n d A 0 l=Excess n d (A-d) n l := by unfold Excess; grind
  unfold Bullet; rw [eq]

theorem top_zero_test {n k d q r A : Int} {l : List Int} (h : AP n k d q r)
    (hl : Good k l) (hm : len l=A+q) (hml : 0<len l) :
    Bullet n k d A 0 l ↔ ∀ j ∈ l, n-r≤l.sum-j ∧ l.sum-j≤n-1 := by
  rw [zero_shift]
  exact top_test h (by have := h.par.kn; have := h.par.kpos; omega) (by omega) hl (by omega) hml


theorem top_exists_iff {n k d q r A B : Int} (h : AP n k d q r)
    (hB : 0<B) (hBn : B≤n) (hm : 1<A+q+d) (hU : B-1≤(A+q+d-1)*k) :
    (∃ l, Bullet n k d A B l ∧ len l=A+q+d) ↔ 2≤r ∨ (B-1)%(A+q+d-1)=0 := by
  have hr := h.par.rpos
  have hk := h.par.kpos
  constructor
  · rintro ⟨l,hb,hlen⟩
    have ht := (top_test h hB hBn hb.1 hlen (by omega)).mp hb
    by_cases hrr : 2≤r
    · exact Or.inl hrr
    · right
      apply constant_difference_dvd (p:=A+q+d-1) (u:=B-1) (by omega) (by omega : len l=A+q+d-1+1)
      intro j hj; have := ht j hj; omega
  · intro hc
    obtain ⟨l,hl,hlen,ht⟩ := balanced (A+q+d-1) k (B-1) (by omega) (by omega) (by omega) hU
    refine ⟨l,(top_test h hB hBn hl (by omega) (by omega)).mpr ?_,by omega⟩
    intro j hj
    have hb := ht j hj
    rcases hc with hc | hc
    · omega
    · have hlast := hb.2.2 hc; omega

theorem top_zero_exists_iff {n k d q r A : Int} (h : AP n k d q r) (hA : 1≤A) :
    (∃ l, Bullet n k d A 0 l ∧ len l=A+q) ↔ 2≤r ∨ (n-1)%(A+q-1)=0 := by
  have hq := h.par.qpos
  have hk := h.par.kpos
  have hn := h.par.kn
  have hc := Int.mul_le_mul_of_nonneg_right (show q≤A+q-1 by omega) (show 0≤k by omega)
  have cap := h.par.cap
  have eq : A-d+q+d=A+q := by omega
  have ht := top_exists_iff (A:=A-d) h (show 0<n by omega) (show n≤n by omega) (by omega) (by rw [eq]; omega)
  rw [eq] at ht
  constructor
  · rintro ⟨l,hb,hl⟩; exact ht.mp ⟨l,zero_shift.mp hb,hl⟩
  · intro h'; obtain ⟨l,hb,hl⟩ := ht.mpr h'; exact ⟨l,zero_shift.mpr hb,hl⟩

theorem r1_gap {n k q r : Int} (h : Parameters n k q r) (hk2 : 2≤k) (hr : r=1) :
    2≤q ∧ n-2=(q-1)*k := by
  have hq := h.qpos
  have he := h.eqn
  have hn := h.kn
  have hq2 : 2≤q := by
    by_cases hq1 : q=1
    · rw [hq1,hr] at he; simp at he; omega
    · omega
  omega

theorem list_sums_int (k m s : Int) (hk : 0≤k) (hm : 0≤m) (hs : 0≤s) (hcap : s≤m*k) :
    ∃ l : List Int, Good k l ∧ len l=m ∧ l.sum=s := by
  obtain ⟨l,hl,hlen,hsum⟩ := all_sums k hk m.toNat s hs (by rw [Int.toNat_of_nonneg hm]; exact hcap)
  exact ⟨l,hl,by rw [len,hlen,Int.toNat_of_nonneg hm],hsum⟩

theorem shifted_list_sums (k m s : Int) (hk : 1≤k) (hm : 0≤m) (hs : m≤s) (hcap : s≤m*k) :
    ∃ l : List Int, (∀ j ∈ l, 1≤j ∧ j≤k) ∧ len l=m ∧ l.sum=s := by
  have hcap' : s-m≤m*(k-1) := by rw [Int.mul_sub,Int.mul_one]; omega
  obtain ⟨l,hl,hlen,hsum⟩ := list_sums_int (k-1) m (s-m) (by omega) hm (by omega) hcap'
  have hsum' : (l.map (·+1)).sum=l.sum+len l := by
    clear hlen hsum hl
    induction l with
    | nil => simp [len]
    | cons j l ih => simp only [List.map_cons,List.sum_cons,len,List.length_cons,Int.natCast_succ] at *; omega
  refine ⟨l.map (·+1),?_,by simpa only [len,List.length_map] using hlen,by rw [hsum',hsum,hlen]; omega⟩
  intro j hj
  obtain ⟨a,ha,he⟩ := List.mem_map.mp hj
  have hj' := hl a ha
  rw [←he]; omega

theorem positive_fallback {n k d q r A B : Int} (h : AP n k d q r) (hk2 : 2≤k) (hr : r=1)
    (hA : 0≤A) (hB : 2≤B) (hBn : B<n) (hAB : B≤A*k) :
    ∃ l, Bullet n k d A B l ∧ len l=A+q+d-1 := by
  have hk := h.par.kpos
  have hn := h.par.kn
  have hq := h.par.qpos
  have hd := h.dpos
  have hc := h.par.cap
  obtain ⟨hq2,he⟩ := r1_gap h.par hk2 hr
  let m := A+q+d-1
  have hm : 0≤m := by dsimp [m]; omega
  have hcap : B-2≤m*(k-1) := by
    have h1 : 2*B≤(A+q)*k := by rw [Int.add_mul]; omega
    have h2 := Int.mul_le_mul_of_nonneg_right (show k≤2*(k-1) by omega) (show 0≤A+q by omega)
    rw [Int.mul_comm k (A+q),Int.mul_assoc,Int.mul_comm (k-1) (A+q),←Int.mul_assoc,Int.mul_comm 2 (A+q),Int.mul_assoc] at h2
    have h2' : (A+q)*k≤2*((A+q)*(k-1)) := by
      have eq : (A+q)*(2*(k-1))=2*((A+q)*(k-1)) := by grind
      rwa [←eq]
    have h3 := Int.mul_le_mul_of_nonneg_right (show A+q≤m by dsimp [m]; omega) (show 0≤k-1 by omega)
    omega
  obtain ⟨l,hl,hlen,hsum⟩ := list_sums_int (k-1) m (B-2) (by omega) hm (by omega) hcap
  have hlg : Good k l := by intro j hj; have := hl j hj; omega
  have hE : Excess n d A B l=(q-1)*n+(n-2)*d := by unfold Excess; rw [hlen,hsum]; dsimp [m]; grind
  refine ⟨l,⟨hlg,?_,?_⟩,hlen⟩
  · rw [hE,h.cell (show 0≤n-2 by omega) (show n-2<n by omega)]; omega
  · intro j hj
    have hjk := hl j hj
    have hkR : k≤n-1 := by omega
    apply (deletion_nonwrap h hE (show 0≤n-2 by omega) (show n-2<n by omega) hjk.1 (by omega)).2
    rw [Int.sub_mul,Int.one_mul] at he
    rw [show q-1-1=q-2 by omega,Int.sub_mul]
    omega

theorem zero_fallback {n k d q r A : Int} (h : AP n k d q r) (hk2 : 2≤k) (hr : r=1) (hA : 1≤A) :
    ∃ l, Bullet n k d A 0 l ∧ len l=A+q-1 := by
  have hk := h.par.kpos
  have hn := h.par.kn
  have hq := h.par.qpos
  have hd := h.dpos
  obtain ⟨hq2,he⟩ := r1_gap h.par hk2 hr
  let m := A+q-1
  have hmq : q≤m := by dsimp [m]; omega
  have hm : 0≤m := by omega
  by_cases hmN : m≤n
  · have hcap : n≤m*k := by
      have hm' := Int.mul_le_mul_of_nonneg_right hmq (show 0≤k by omega)
      rw [Int.sub_mul,Int.one_mul] at he; omega
    obtain ⟨l,hl,hlen,hsum⟩ := shifted_list_sums k m n (by omega) hm hmN hcap
    have hlg : Good k l := by intro j hj; have := hl j hj; omega
    have hE : Excess n d A 0 l=(q+d-1)*n+0*d := by unfold Excess; rw [hlen,hsum]; dsimp [m]; grind
    refine ⟨l,⟨hlg,?_,?_⟩,hlen⟩
    · rw [hE,h.cell (show 0≤(0:Int) by omega) (show (0:Int)<n by omega)]
      exact Int.mul_nonneg (by omega) (by omega)
    · intro j hj
      have hjk := hl j hj
      apply (deletion_wrap h hE (show 0≤(0:Int) by omega) (show (0:Int)<n by omega) hjk.2 (by omega)).2
      rw [show q+d-1-1-d=q-2 by omega,Int.sub_mul]
      rw [Int.sub_mul,Int.one_mul] at he
      omega
  · have hcap : n-2≤m*(k-1) := by
      have hh := Int.mul_le_mul_of_nonneg_left (show 1≤k-1 by omega) hm
      rw [Int.mul_one] at hh; omega
    obtain ⟨l,hl,hlen,hsum⟩ := list_sums_int (k-1) m (n-2) (by omega) hm (by omega) hcap
    have hlg : Good k l := by intro j hj; have := hl j hj; omega
    have hE : Excess n d A 0 l=(q-1)*n+(n-2)*d := by unfold Excess; rw [hlen,hsum]; dsimp [m]; grind
    refine ⟨l,⟨hlg,?_,?_⟩,hlen⟩
    · rw [hE,h.cell (show 0≤n-2 by omega) (show n-2<n by omega)]; omega
    · intro j hj
      have hjk := hl j hj
      apply (deletion_nonwrap h hE (show 0≤n-2 by omega) (show n-2<n by omega) hjk.1 (by omega)).2
      rw [Int.sub_mul,Int.one_mul] at he
      rw [show q-1-1=q-2 by omega,Int.sub_mul]; omega


def FormulaGE2 (n q r d A B : Int) : Int :=
  if B=0 then
    if 2≤r ∨ (n-1)%(A+q-1)=0 then A+q else A+q-1
  else
    if 2≤r ∨ (B-1)%(A+q+d-1)=0 then A+q+d else A+q+d-1

theorem exact_max_ge2 {n k d q r A B : Int} (h : AP n k d q r) (hk2 : 2≤k)
    (hA : 0≤A) (hB : 0≤B) (hBn : B<n) (hAB : B≤A*k) (hx : 0<A*n+B*d) :
    (∀ l, Bullet n k d A B l → len l≤FormulaGE2 n q r d A B) ∧
    (∃ l, Bullet n k d A B l ∧ len l=FormulaGE2 n q r d A B) := by
  have hq := h.par.qpos
  have hk := h.par.kpos
  have hr := h.par.rpos
  have hd := h.dpos
  have hn := h.par.kn
  by_cases hz : B=0
  · subst B
    have hA1 : 1≤A := by by_cases hA0 : A=0 <;> simp [hA0] at hx <;> omega
    have ht : ∀ l, Bullet n k d A 0 l → len l≤A+q := by
      intro l hb; simpa using length_bound h hB hBn hx hb
    by_cases hc : 2≤r ∨ (n-1)%(A+q-1)=0
    · simp [FormulaGE2,hc]
      exact ⟨ht,(top_zero_exists_iff h hA1).mpr hc⟩
    · have hrr : r=1 := by omega
      simp [FormulaGE2,hc]
      refine ⟨?_,zero_fallback h hk2 hrr hA1⟩
      intro l hb
      have hm := ht l hb
      by_cases he : len l=A+q
      · exact False.elim (hc ((top_zero_exists_iff h hA1).mp ⟨l,hb,he⟩))
      · omega
  · have hBp : 0<B := by omega
    have hA1 : 1≤A := by
      by_cases hA0 : A=0
      · rw [hA0,Int.zero_mul] at hAB; omega
      · omega
    have hcap : B-1≤(A+q+d-1)*k := by
      have hh := Int.mul_le_mul_of_nonneg_right (show A≤A+q+d-1 by omega) (show 0≤k by omega)
      omega
    have he := top_exists_iff h hBp (show B≤n by omega) (show 1<A+q+d by omega) hcap
    have ht : ∀ l, Bullet n k d A B l → len l≤A+q+d := by
      intro l hb; simpa [hz] using length_bound h hB hBn hx hb
    by_cases hc : 2≤r ∨ (B-1)%(A+q+d-1)=0
    · simp [FormulaGE2,hz,hc]
      exact ⟨ht,he.mpr hc⟩
    · have hrr : r=1 := by omega
      have hB2 : 2≤B := by
        by_cases hb1 : B=1
        · exfalso; apply hc; right; rw [hb1]; simp
        · omega
      simp [FormulaGE2,hz,hc]
      refine ⟨?_,positive_fallback h hk2 hrr hA hB2 hBn hAB⟩
      intro l hb
      have hm := ht l hb
      by_cases hh : len l=A+q+d
      · exact False.elim (hc (he.mp ⟨l,hb,hh⟩))
      · omega

#print axioms exact_max_ge2

def PureSmall (n d A B : Int) : Int := if B=0 then A else A+d+n-B
def PureBig (n d A B : Int) : Int := B+n*((A-B+n+d-1)/(n+d))
def FormulaOne (n d A B : Int) : Int := max (PureSmall n d A B) (PureBig n d A B)

theorem two_coeff {n d x : Int} : InS n 1 d x ↔ ∃ u v : Int, 0≤u ∧ 0≤v ∧ x=u*n+v*(n+d) := by
  constructor
  · rintro ⟨p,s,hp,hs,hcap,he⟩
    rw [Int.mul_one] at hcap
    exact ⟨p-s,s,by omega,hs,by grind⟩
  · rintro ⟨u,v,hu,hv,he⟩
    exact ⟨u+v,v,by omega,hv,by simp; omega,by grind⟩

theorem normalized_two_coeff {n d P R : Int} (hn : 0<n) (hd : 0<d) (hg : Int.gcd n d=1)
    (hr : 0≤R) (hrn : R<n+d) : InS n 1 d (P*(n+d)+R*n) ↔ 0≤P := by
  constructor
  · intro hm
    obtain ⟨u,v,hu,hv,he⟩ := two_coeff.mp hm
    have he' : P*(n+d)+R*n=v*(n+d)+u*n := by omega
    have hg' : Int.gcd (n+d) n=1 := by rw [Int.gcd_self_add_left,Int.gcd_comm]; exact hg
    obtain ⟨t,ht,ht'⟩ := other_rep (show 0<n+d by omega) hg' he'
    have ht0 := t_nonneg (show 0<n+d by omega) hu hrn ht
    have hh := Int.mul_nonneg ht0 (show 0≤n by omega)
    omega
  · intro hp
    exact two_coeff.mpr ⟨R,P,hr,hp,by omega⟩

theorem pure_small_member {n d A B m : Int} (hn : 0<n) (hd : 0<d) (hg : Int.gcd n d=1)
    (hB : 0≤B) (hBn : B<n) : InS n 1 d ((m-A)*n-B*d) ↔ PureSmall n d A B≤m := by
  by_cases hz : B=0
  · subst B
    have he : (m-A)*n-(0:Int)*d=(m-A)*n+0*d := by simp
    rw [he,cell_membership hn (by omega : 0<(1:Int)) hd hg (show 0≤(0:Int) by omega) (show (0:Int)<n by omega)]
    simp [PureSmall]
  · have he : (m-A)*n-B*d=(m-A-d)*n+(n-B)*d := by grind
    rw [he,cell_membership hn (by omega : 0<(1:Int)) hd hg (show 0≤n-B by omega) (show n-B<n by omega)]
    simp [PureSmall,hz]; omega

theorem ceiling_residue {b X : Int} (hb : 0<b) :
    0≤((X+b-1)/b)*b-X ∧ ((X+b-1)/b)*b-X<b := by
  have hr := Int.emod_nonneg (X+b-1) (show b≠0 by omega)
  have hr' := Int.emod_lt_of_pos (X+b-1) hb
  have he := Int.ediv_mul_add_emod (X+b-1) b
  omega

theorem pure_big_member {n d A B m : Int} (hn : 0<n) (hd : 0<d) (hg : Int.gcd n d=1) :
    InS n 1 d ((m-A)*n+(m-B)*d) ↔ PureBig n d A B≤m := by
  let c := (A-B+(n+d)-1)/(n+d)
  have hres := ceiling_residue (X:=A-B) (show 0<n+d by omega)
  have hr : 0≤c*(n+d)-(A-B) := by dsimp [c]; omega
  have hr' : c*(n+d)-(A-B)<n+d := by dsimp [c]; omega
  have he : (m-A)*n+(m-B)*d=(m-B-c*n)*(n+d)+(c*(n+d)-(A-B))*n := by grind
  rw [he,normalized_two_coeff hn hd hg hr hr']
  unfold PureBig
  have hq : (A-B+n+d-1)/(n+d)=c := by dsimp [c]; congr 2; omega
  rw [hq,Int.mul_comm n c]
  omega

theorem mixed_excess_zero {n d E : Int} (h : InS n 1 d E) (h0 : ¬InS n 1 d (E-n))
    (h1 : ¬InS n 1 d (E-n-d)) : E=0 := by
  obtain ⟨u,v,hu,hv,he⟩ := two_coeff.mp h
  have hu0 : u=0 := by
    by_cases hz : u=0
    · exact hz
    · exfalso; apply h0
      exact two_coeff.mpr ⟨u-1,v,by omega,hv,by grind⟩
  have hv0 : v=0 := by
    by_cases hz : v=0
    · exact hz
    · exfalso; apply h1
      exact two_coeff.mpr ⟨u,v-1,hu,by omega,by grind⟩
  simp [hu0,hv0] at he; exact he

theorem exact_max_one {n d A B : Int} (hn : 1<n) (hd : 0<d) (hg : Int.gcd n d=1)
    (hA : 0≤A) (hB : 0≤B) (hBn : B<n) (hBA : B≤A) (hx : 0<A*n+B*d) :
    (∀ l, Bullet n 1 d A B l → len l≤FormulaOne n d A B) ∧
    (∃ l, Bullet n 1 d A B l ∧ len l=FormulaOne n d A B) := by
  have hA1 : 1≤A := by
    by_cases ha : A=0
    · have hB0 : B=0 := by omega
      simp [ha,hB0] at hx
    · omega
  have hPA : A≤PureSmall n d A B := by unfold PureSmall; split <;> omega
  have hP : 0<PureSmall n d A B := by omega
  have hQ : 0<PureBig n d A B := by
    unfold PureBig
    have hc : 0≤(A-B+n+d-1)/(n+d) := Int.ediv_nonneg (by omega) (by omega)
    have hc' := Int.mul_nonneg (show 0≤n by omega) hc
    by_cases hz : B=0
    · have hcc : 1≤(A-B+n+d-1)/(n+d) := (Int.le_ediv_iff_mul_le (by omega)).2 (by simp; omega)
      have hh := Int.mul_le_mul_of_nonneg_left hcc (show 0≤n by omega)
      simp only [Int.mul_one] at hh
      omega
    · omega
  have hbound : ∀ l, Bullet n 1 d A B l → len l≤FormulaOne n d A B := by
    intro l hb
    obtain ⟨j,hj⟩ := List.exists_mem_of_ne_nil l (bullet_nonempty hb hx (by omega) hd)
    have hj0 := hb.1 j hj
    by_cases h0 : (0:Int)∈l
    · by_cases h1 : (1:Int)∈l
      · have hd0 := hb.2.2 0 h0
        have hd1 := hb.2.2 1 h1
        rw [Int.zero_mul,Int.sub_zero] at hd0
        rw [Int.one_mul] at hd1
        have hE := mixed_excess_zero hb.2.1 hd0 hd1
        have eq : A*n+B*d=len l*n+l.sum*d := by unfold Excess at hE; grind
        obtain ⟨t,ht,ht'⟩ := other_rep (show 0<n by omega) hg eq
        have ht0 := t_nonneg (show 0<n by omega) (sum_bounds hb.1).1 hBn ht
        have htd := Int.mul_nonneg ht0 (show 0≤d by omega)
        unfold FormulaOne; omega
      · have hconst : ∀ j ∈ l, j=0 := by
          intro a ha; have hh := hb.1 a ha
          by_cases he : a=1
          · subst a; contradiction
          · omega
        have hsum : l.sum=0 := by simpa using sum_constant hconst
        have hE : Excess n d A B l=(len l-A)*n-B*d := by unfold Excess; rw [hsum]; grind
        have hd0 := hb.2.2 0 h0
        rw [hE,Int.zero_mul,Int.sub_zero,show (len l-A)*n-B*d-n=(len l-1-A)*n-B*d by grind,pure_small_member (show 0<n by omega) hd hg hB hBn] at hd0
        unfold FormulaOne; omega
    · have hconst : ∀ j ∈ l, j=1 := by
        intro a ha; have hh := hb.1 a ha
        by_cases he : a=0
        · subst a; contradiction
        · omega
      have hsum : l.sum=len l := by simpa using sum_constant hconst
      have hE : Excess n d A B l=(len l-A)*n+(len l-B)*d := by unfold Excess; rw [hsum]
      have h1 : (1:Int)∈l := by rw [←hconst j hj]; exact hj
      have hd1 := hb.2.2 1 h1
      rw [hE,Int.one_mul,show (len l-A)*n+(len l-B)*d-n-d=(len l-1-A)*n+(len l-1-B)*d by grind,pure_big_member (show 0<n by omega) hd hg] at hd1
      unfold FormulaOne; omega
  refine ⟨hbound,?_⟩
  by_cases hc : PureBig n d A B≤PureSmall n d A B
  · let m := PureSmall n d A B
    let l := List.replicate m.toNat (0:Int)
    have hl := replicate_list m 0 (by dsimp [m]; omega)
    have hsum : l.sum=0 := by simpa only [Int.mul_zero] using hl.2.1
    have hE : Excess n d A B l=(m-A)*n-B*d := by unfold Excess; rw [hl.1,hsum]; grind
    have hgood : Good 1 l := by intro j hj; rw [hl.2.2 j hj]; omega
    refine ⟨l,⟨hgood,?_,?_⟩,?_⟩
    · rw [hE,pure_small_member (show 0<n by omega) hd hg hB hBn]; exact Int.le_refl _
    · intro j hj
      rw [hl.2.2 j hj,hE,Int.zero_mul,Int.sub_zero,show (m-A)*n-B*d-n=(m-1-A)*n-B*d by grind,pure_small_member (show 0<n by omega) hd hg hB hBn]
      dsimp [m]; omega
    · rw [hl.1]; unfold FormulaOne; dsimp [m]; omega
  · let m := PureBig n d A B
    let l := List.replicate m.toNat (1:Int)
    have hl := replicate_list m 1 (by dsimp [m]; omega)
    have hsum : l.sum=m := by simpa only [Int.mul_one] using hl.2.1
    have hE : Excess n d A B l=(m-A)*n+(m-B)*d := by unfold Excess; rw [hl.1,hsum]
    have hgood : Good 1 l := by intro j hj; rw [hl.2.2 j hj]; omega
    refine ⟨l,⟨hgood,?_,?_⟩,?_⟩
    · rw [hE,pure_big_member (show 0<n by omega) hd hg]; exact Int.le_refl _
    · intro j hj
      rw [hl.2.2 j hj,hE,Int.one_mul,show (m-A)*n+(m-B)*d-n-d=(m-1-A)*n+(m-1-B)*d by grind,pure_big_member (show 0<n by omega) hd hg]
      dsimp [m]; omega
    · rw [hl.1]; unfold FormulaOne; dsimp [m]; omega

#print axioms exact_max_one

theorem add_mem {n k d x y : Int} (hx : InS n k d x) (hy : InS n k d y) : InS n k d (x+y) := by
  obtain ⟨p,s,hp,hs,hcap,he⟩ := hx
  obtain ⟨p',s',hp',hs',hcap',he'⟩ := hy
  exact ⟨p+p',s+s',by omega,by omega,by rw [Int.add_mul]; omega,by grind⟩

theorem zero_mem (n k d : Int) : InS n k d 0 := ⟨0,0,by omega,by omega,by simp,by simp⟩

def Atom (n k d a : Int) : Prop :=
  InS n k d a ∧ 0<a ∧ ¬ ∃ x y : Int, InS n k d x ∧ InS n k d y ∧ 0<x ∧ 0<y ∧ a=x+y

theorem generator_mem {n k d j : Int} (hj : 0≤j) (hjk : j≤k) : InS n k d (n+j*d) :=
  ⟨1,j,by omega,hj,by simpa using hjk,by simp⟩

theorem positive_coeff {n k d x : Int} (hx : 0<x) :
    ∀ p s : Int, 0≤p → 0≤s → s≤p*k → x=p*n+s*d → 1≤p := by
  intro p s hp hs hcap he
  by_cases hp0 : p=0
  · rw [hp0,Int.zero_mul] at hcap he
    have hs0 : s=0 := by omega
    simp [hs0] at he; omega
  · omega

theorem atom_iff {n k d a : Int} (hk : 0<k) (hn : k<n) (hd : 0<d) (hg : Int.gcd n d=1) :
    Atom n k d a ↔ ∃ j : Int, 0≤j ∧ j≤k ∧ a=n+j*d := by
  constructor
  · rintro ⟨hs,ha,hnot⟩
    obtain ⟨p,s,hp,hsp,hcap,he⟩ := hs
    have hp1 := positive_coeff (n:=n) (k:=k) (d:=d) ha p s hp hsp hcap he
    by_cases hp2 : p=1
    · rw [hp2,Int.one_mul] at hcap he
      exact ⟨s,hsp,hcap,he⟩
    · exfalso
      apply hnot
      let j := min k s
      have hj : 0≤j ∧ j≤k ∧ j≤s := by dsimp [j]; omega
      have hb : s-j≤(p-1)*k := by
        rw [Int.sub_mul,Int.one_mul]
        have hprod := Int.mul_nonneg (show 0≤p-1 by omega) (show 0≤k by omega)
        rw [Int.sub_mul,Int.one_mul] at hprod
        dsimp [j]; omega
      have hm := Int.mul_pos (show 0<p-1 by omega) (show 0<n by omega)
      have hn' := Int.mul_nonneg hj.1 (show 0≤d by omega)
      have hd' := Int.mul_nonneg (show 0≤s-j by omega) (show 0≤d by omega)
      refine ⟨n+j*d,(p-1)*n+(s-j)*d,generator_mem hj.1 hj.2.1,⟨p-1,s-j,by omega,by omega,hb,rfl⟩,by omega,by omega,by grind⟩
  · rintro ⟨j,hj,hjk,he⟩
    have hjd := Int.mul_nonneg hj (show 0≤d by omega)
    have ha : 0<a := by omega
    refine ⟨by rw [he]; exact generator_mem hj hjk,ha,?_⟩
    rintro ⟨x,y,hx,hy,hxp,hyp,hxy⟩
    obtain ⟨p,s,hp,hs,hcap,hxe⟩ := hx
    obtain ⟨p',s',hp',hs',hcap',hye⟩ := hy
    have hp1 := positive_coeff (n:=n) (k:=k) (d:=d) hxp p s hp hs hcap hxe
    have hp1' := positive_coeff (n:=n) (k:=k) (d:=d) hyp p' s' hp' hs' hcap' hye
    have eq : 1*n+j*d=(p+p')*n+(s+s')*d := by grind
    obtain ⟨t,ht,ht'⟩ := other_rep (show 0<n by omega) hg eq
    have ht0 := t_nonneg (show 0<n by omega) (show 0≤s+s' by omega) (show j<n by omega) ht
    have htd := Int.mul_nonneg ht0 (show 0≤d by omega)
    omega

theorem sum_map_ap (n d : Int) (l : List Int) : (l.map (fun j => n+j*d)).sum=len l*n+l.sum*d := by
  induction l with
  | nil => simp [len]
  | cons a t ih =>
    simp only [List.map_cons,List.sum_cons,ih,len,List.length_cons,Int.natCast_succ,Int.add_mul,Int.one_mul]
    omega

def SourceBullet (n k d x : Int) (l : List Int) : Prop :=
  (∀ a ∈ l, Atom n k d a) ∧ InS n k d (l.sum-x) ∧ ∀ a ∈ l, ¬InS n k d (l.sum-x-a)

theorem source_bullet_map {n k d A B : Int} (hk : 0<k) (hn : k<n) (hd : 0<d) (hg : Int.gcd n d=1) (l : List Int) :
    SourceBullet n k d (A*n+B*d) (l.map (fun j => n+j*d)) ↔ Bullet n k d A B l := by
  have he : (l.map (fun j => n+j*d)).sum-(A*n+B*d)=Excess n d A B l := by
    rw [sum_map_ap]; unfold Excess; grind
  constructor
  · rintro ⟨ha,hs,hdel⟩
    refine ⟨?_,by rw [he] at hs; exact hs,?_⟩
    · intro j hj
      have hm : n+j*d ∈ l.map (fun z => n+z*d) := List.mem_map.mpr ⟨j,hj,rfl⟩
      obtain ⟨j',hj',hj'k,hje⟩ := (atom_iff hk hn hd hg).mp (ha _ hm)
      have eq : j*d=j'*d := by omega
      have h := Int.eq_of_mul_eq_mul_right (show d≠0 by omega) eq
      omega
    · intro j hj
      have hm : n+j*d ∈ l.map (fun z => n+z*d) := List.mem_map.mpr ⟨j,hj,rfl⟩
      have hh := hdel _ hm
      rw [he] at hh
      rw [show Excess n d A B l-n-j*d=Excess n d A B l-(n+j*d) by omega]
      exact hh
  · rintro ⟨hl,hs,hdel⟩
    refine ⟨?_,by rw [he]; exact hs,?_⟩
    · intro a ha
      obtain ⟨j,hj,hje⟩ := List.mem_map.mp ha
      exact (atom_iff hk hn hd hg).mpr ⟨j,(hl j hj).1,(hl j hj).2,hje.symm⟩
    · intro a ha
      obtain ⟨j,hj,hje⟩ := List.mem_map.mp ha
      rw [he,←hje,show Excess n d A B l-(n+j*d)=Excess n d A B l-n-j*d by omega]
      exact hdel j hj

theorem map_offset_inverse {n k d : Int} (hk : 0<k) (hn : k<n) (hd : 0<d) (hg : Int.gcd n d=1) (l : List Int)
    (ha : ∀ a ∈ l, Atom n k d a) : (l.map (fun a => (a-n)/d)).map (fun j => n+j*d)=l := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    have hAt := ha a (by simp)
    have ht : ∀ a ∈ t, Atom n k d a := fun b hb => ha b (by simp [hb])
    obtain ⟨j,hj,hjk,he⟩ := (atom_iff hk hn hd hg).mp hAt
    have hEq : a-n=j*d := by omega
    simp only [List.map_cons,ih ht]
    congr 1
    rw [hEq,Int.mul_ediv_cancel j (show d≠0 by omega)]
    exact he.symm

def Formula (n k d A B : Int) : Int :=
  if A=0 ∧ B=0 then 0 else
  if k=1 then FormulaOne n d A B else FormulaGE2 n ((n-2)/k+1) ((n-2)%k+1) d A B

theorem source_zero {n k d : Int} (hn : 0<n) (hd : 0<d) :
    (∀ l, SourceBullet n k d 0 l → len l≤0) ∧ (∃ l, SourceBullet n k d 0 l ∧ len l=0) := by
  have sum_mem (l : List Int) (ha : ∀ a ∈ l, Atom n k d a) : InS n k d l.sum := by
    induction l with
    | nil => exact zero_mem n k d
    | cons a t ih =>
      rw [List.sum_cons]
      exact add_mem (ha a (by simp)).1 (ih (fun b hb => ha b (by simp [hb])))
  constructor
  · intro l hl
    cases l with
    | nil => simp [len]
    | cons a t =>
      exfalso
      apply hl.2.2 a (by simp)
      have he : (a::t).sum-0-a=t.sum := by simp [List.sum_cons]; omega
      rw [he]
      exact sum_mem t (fun b hb => hl.1 b (by simp [hb]))
  · exact ⟨[],⟨by simp,by simpa using zero_mem n k d,by simp⟩,rfl⟩

theorem source_exact {n k d A B : Int} (hk : 0<k) (hn : k<n) (hd : 0<d) (hg : Int.gcd n d=1)
    (hA : 0≤A) (hB : 0≤B) (hBn : B<n) (hAB : B≤A*k) :
    (∀ l, SourceBullet n k d (A*n+B*d) l → len l≤Formula n k d A B) ∧
    (∃ l, SourceBullet n k d (A*n+B*d) l ∧ len l=Formula n k d A B) := by
  by_cases hz : A=0 ∧ B=0
  · obtain ⟨ha,hb⟩ := hz
    subst A; subst B
    have hh := source_zero (n:=n) (k:=k) (d:=d) (by omega) hd
    simpa [Formula] using hh
  · have hx : 0<A*n+B*d := by
      by_cases ha : A=0
      · have hb := Int.mul_pos (show 0<B by omega) hd
        rw [ha,Int.zero_mul,Int.zero_add]; exact hb
      · have ha' := Int.mul_pos (show 0<A by omega) (show 0<n by omega)
        have hb' := Int.mul_nonneg hB (show 0≤d by omega)
        omega
    have hbnd : (∀ l, Bullet n k d A B l → len l≤Formula n k d A B) ∧
      (∃ l, Bullet n k d A B l ∧ len l=Formula n k d A B) := by
      by_cases hk1 : k=1
      · subst k
        simp [Formula,hz]
        rw [Int.mul_one] at hAB
        exact exact_max_one (by omega) hd hg hA hB hBn hAB hx
      · simp [Formula,hz,hk1]
        exact exact_max_ge2 ⟨canonical_parameters n k hk hn,hd,hg⟩ (by omega) hA hB hBn hAB hx
    constructor
    · intro l hl
      let z := l.map (fun a => (a-n)/d)
      have he : z.map (fun j => n+j*d)=l := map_offset_inverse hk hn hd hg l hl.1
      have hB := (source_bullet_map hk hn hd hg z).mp (by rw [he]; exact hl)
      have hlen : len z=len l := by simp [z,len]
      have hm := hbnd.1 z hB
      omega
    · obtain ⟨l,hb,hm⟩ := hbnd.2
      refine ⟨l.map (fun j => n+j*d),(source_bullet_map hk hn hd hg l).mpr hb,?_⟩
      simpa [len] using hm

#print axioms atom_iff
#print axioms source_exact

/-- The arithmetic-progression coordinates of every monoid element exist and are unique. -/
theorem normalized_exists {n k d x : Int} (hn : 0<n) (hk : 0<k) (hd : 0<d) (hg : Int.gcd n d=1)
    (hx : InS n k d x) : ∃ A B : Int, 0≤A ∧ 0≤B ∧ B<n ∧ B≤A*k ∧ x=A*n+B*d := by
  obtain ⟨p,s,hp,hs,hcap,he⟩ := hx
  let t := s/n
  let B := s%n
  let A := p+t*d
  have ht : 0≤t := Int.ediv_nonneg hs (show 0≤n by omega)
  have hb := Int.emod_nonneg s (show n≠0 by omega)
  have hbn := Int.emod_lt_of_pos s hn
  have hs' : t*n+B=s := Int.ediv_mul_add_emod s n
  have htd := Int.mul_nonneg ht (show 0≤d by omega)
  have he' : x=A*n+B*d := by dsimp [A]; grind
  have hm : InS n k d (A*n+B*d) := by rw [←he']; exact ⟨p,s,hp,hs,hcap,he⟩
  exact ⟨A,B,by dsimp [A]; omega,hb,hbn,(cell_membership hn hk hd hg hb hbn).mp hm,he'⟩

theorem normalized_unique {n d A B A' B' : Int} (hn : 0<n) (hg : Int.gcd n d=1)
    (hB : 0≤B) (hBn : B<n) (hB' : 0≤B') (hBn' : B'<n)
    (he : A*n+B*d=A'*n+B'*d) : A=A' ∧ B=B' := by
  obtain ⟨t,ht,ht'⟩ := other_rep hn hg he
  have ht0 := t_nonneg hn hB' hBn ht
  have ht1 : t=0 := by
    by_cases hz : t=0
    · exact hz
    · have h := Int.mul_le_mul_of_nonneg_right (show 1≤t by omega) (show 0≤n by omega)
      simp at h
      omega
  rw [ht1] at ht ht'
  simp at ht ht'
  omega

theorem erase_sum {l : List Int} {a : Int} (ha : a∈l) : (l.erase a).sum=l.sum-a := by
  induction l with
  | nil => simp at ha
  | cons b t ih =>
    by_cases he : b=a
    · subst b; rw [List.erase_cons_head,List.sum_cons]; omega
    · have hat : a∈t := by rcases List.mem_cons.mp ha with h | h <;> first | exact h | exact False.elim (he h.symm)
      rw [List.erase_cons_tail (by simpa using he),List.sum_cons,List.sum_cons,ih hat]
      omega

theorem difference_mem {n k d : Int} {s l : List Int} (hs : s.Sublist l)
    (ha : ∀ a∈l, InS n k d a) : InS n k d (l.sum-s.sum) := by
  induction hs with
  | slnil => simpa using zero_mem n k d
  | @cons s t a h ih =>
    have ht := ih (fun b hb => ha b (by simp [hb]))
    have ha' := ha a (by simp)
    have he : (a::t).sum-s.sum=a+(t.sum-s.sum) := by simp [List.sum_cons]; omega
    rw [he]; exact add_mem ha' ht
  | @cons_cons s t a h ih =>
    have ht := ih (fun b hb => ha b (by simp [hb]))
    have he : (a::t).sum-(a::s).sum=t.sum-s.sum := by simp [List.sum_cons]; omega
    rwa [he]

theorem proper_sublist_gap {n k d : Int} {s l : List Int} (hs : s.Sublist l) (hlt : s.length<l.length)
    (ha : ∀ a∈l, InS n k d a) : ∃ a∈l, InS n k d (l.sum-s.sum-a) := by
  induction hs with
  | slnil => simp at hlt
  | @cons s t a h ih =>
    refine ⟨a,by simp,?_⟩
    have eq : (a::t).sum-s.sum-a=t.sum-s.sum := by simp [List.sum_cons]; omega
    rw [eq]
    exact difference_mem h (fun b hb => ha b (by simp [hb]))
  | @cons_cons s t a h ih =>
    have hl : s.length<t.length := by simpa using hlt
    obtain ⟨b,hb,hm⟩ := ih hl (fun z hz => ha z (by simp [hz]))
    refine ⟨b,by simp [hb],?_⟩
    have eq : (a::t).sum-(a::s).sum-b=t.sum-s.sum-b := by simp [List.sum_cons]; omega
    rwa [eq]

theorem bullet_minimal {n k d x : Int} {l s : List Int} (hb : SourceBullet n k d x l)
    (hs : s.Sublist l) (hlt : s.length<l.length) : ¬InS n k d (s.sum-x) := by
  intro hm
  obtain ⟨a,ha,hd⟩ := proper_sublist_gap hs hlt (fun b hb' => (hb.1 b hb').1)
  have hsum := add_mem hm hd
  have eq : s.sum-x+(l.sum-s.sum-a)=l.sum-x-a := by omega
  rw [eq] at hsum
  exact hb.2.2 a ha hsum

theorem contains_bullet {n k d x : Int} (l : List Int) (ha : ∀ a∈l, Atom n k d a)
    (hm : InS n k d (l.sum-x)) : ∃ s, s.Sublist l ∧ SourceBullet n k d x s := by
  classical
  by_cases hb : SourceBullet n k d x l
  · exact ⟨l,List.Sublist.refl l,hb⟩
  · have hbad : ∃ a∈l, InS n k d (l.sum-x-a) := by
      by_cases hh : ∃ a∈l, InS n k d (l.sum-x-a)
      · exact hh
      · exfalso; apply hb
        exact ⟨ha,hm,fun a ha' hm' => hh ⟨a,ha',hm'⟩⟩
    obtain ⟨a,ha',hm'⟩ := hbad
    let t := l.erase a
    have ht : t.Sublist l := List.erase_sublist
    have hlen : t.length<l.length := by
      have hh := List.length_erase_of_mem ha'
      have hn : l.length≠0 := by intro hz; have he := List.length_eq_zero_iff.mp hz; rw [he] at ha'; simp at ha'
      dsimp [t]; omega
    have hA : ∀ b∈t, Atom n k d b := fun b hb' => ha b (ht.mem hb')
    have hM : InS n k d (t.sum-x) := by dsimp [t]; rw [erase_sum ha',show l.sum-a-x=l.sum-x-a by omega]; exact hm'
    obtain ⟨s,hs,hb'⟩ := contains_bullet t hA hM
    exact ⟨s,hs.trans ht,hb'⟩
termination_by l.length

/-- Literal source Definition 3.4: a divisible finite atom multiset has a divisible submultiset of length <= M. -/
def OmegaBound (n k d x M : Int) : Prop := ∀ l : List Int,
  (∀ a∈l, Atom n k d a) → InS n k d (l.sum-x) → ∃ s, s.Sublist l ∧ len s≤M ∧ InS n k d (s.sum-x)

theorem bound_iff_bullets {n k d x M : Int} : OmegaBound n k d x M ↔
    ∀ l, SourceBullet n k d x l → len l≤M := by
  constructor
  · intro hb l hl
    obtain ⟨s,hs,hm,hmem⟩ := hb l hl.1 hl.2.1
    have hle := hs.length_le
    by_cases he : s.length=l.length
    · have eq := hs.eq_of_length he
      rwa [eq] at hm
    · exact False.elim (bullet_minimal hl hs (by omega) hmem)
  · intro hb l ha hm
    obtain ⟨s,hs,hb'⟩ := contains_bullet l ha hm
    exact ⟨s,hs,hb s hb',hb'.2.1⟩

theorem omega_exact {n k d A B : Int} (hk : 0<k) (hn : k<n) (hd : 0<d) (hg : Int.gcd n d=1)
    (hA : 0≤A) (hB : 0≤B) (hBn : B<n) (hAB : B≤A*k) :
    ∀ M : Int, OmegaBound n k d (A*n+B*d) M ↔ Formula n k d A B≤M := by
  intro M
  have h := source_exact hk hn hd hg hA hB hBn hAB
  rw [bound_iff_bullets]
  constructor
  · intro hM
    obtain ⟨l,hb,he⟩ := h.2
    rw [←he]; exact hM l hb
  · intro hM l hb
    have hh := h.1 l hb; omega

#print axioms normalized_exists
#print axioms normalized_unique
#print axioms literal_membership
#print axioms bound_iff_bullets
#print axioms omega_exact

/-- Redundant tail of the generating progression changes neither the monoid nor its atoms. -/
theorem redundant_tail {n k d x : Int} (hn : 1<n) (hk : n-1≤k) (hd : 0<d) (hg : Int.gcd n d=1) :
    InS n k d x ↔ InS n (n-1) d x := by
  constructor
  · intro hm
    obtain ⟨A,B,hA,hB,hBn,hAB,he⟩ := normalized_exists (show 0<n by omega) (show 0<k by omega) hd hg hm
    have hb' : B≤A*(n-1) := by
      by_cases hz : A=0
      · rw [hz,Int.zero_mul] at hAB ⊢; omega
      · have hh := Int.mul_le_mul_of_nonneg_right (show 1≤A by omega) (show 0≤n-1 by omega)
        rw [Int.one_mul] at hh; omega
    exact ⟨A,B,hA,hB,hb',he⟩
  · rintro ⟨A,B,hA,hB,hAB,he⟩
    have hh := Int.mul_le_mul_of_nonneg_left hk hA
    exact ⟨A,B,hA,hB,by omega,he⟩

theorem truncated_monoid {n k d x : Int} (hn : 1<n) (hk : 0<k) (hd : 0<d) (hg : Int.gcd n d=1) :
    InS n k d x ↔ InS n (min k (n-1)) d x := by
  by_cases hh : k≤n-1
  · rw [Int.min_eq_left hh]
  · rw [Int.min_eq_right (by omega)]
    exact redundant_tail hn (by omega) hd hg

theorem omega_bound_congr {n k d n' k' d' : Int} (he : ∀ x, InS n k d x ↔ InS n' k' d' x)
    (x M : Int) : OmegaBound n k d x M ↔ OmegaBound n' k' d' x M := by
  have ha (a : Int) : Atom n k d a ↔ Atom n' k' d' a := by simp only [Atom,he]
  simp only [OmegaBound,ha,he]

theorem n1_mem {k d x : Int} (hk : 0≤k) (hd : 0<d) : InS 1 k d x ↔ 0≤x := by
  constructor
  · intro hm; exact nonnegative (by omega) (by omega) hm
  · intro hx; exact ⟨x,0,hx,by omega,Int.mul_nonneg hx hk,by simp⟩

theorem n1_atom {k d a : Int} (hk : 0≤k) (hd : 0<d) : Atom 1 k d a ↔ a=1 := by
  simp only [Atom,n1_mem hk hd]
  constructor
  · rintro ⟨ha,hap,hnot⟩
    by_cases h : a=1
    · exact h
    · exfalso; apply hnot
      exact ⟨1,a-1,by omega,by omega,by omega,by omega,by omega⟩
  · intro h; subst a; refine ⟨by omega,by omega,?_⟩; rintro ⟨x,y,hx,hy,hxp,hyp,he⟩; omega

theorem n1_omega_exact {k d x : Int} (hk : 0≤k) (hd : 0<d) (hx : 0≤x) :
    ∀ M, OmegaBound 1 k d x M ↔ x≤M := by
  intro M
  rw [bound_iff_bullets]
  have exactB (l : List Int) : SourceBullet 1 k d x l → len l=x := by
    rintro ⟨ha,hm,hdel⟩
    have hc : ∀ a∈l, a=1 := fun a ha' => (n1_atom hk hd).mp (ha a ha')
    have hs : l.sum=len l := by simpa using sum_constant hc
    rw [n1_mem hk hd,hs] at hm
    cases l with
    | nil => simp [len] at hm ⊢; omega
    | cons a t =>
      have ha' := hc a (by simp)
      have h := hdel a (by simp)
      rw [n1_mem hk hd,hs] at h
      omega
  constructor
  · intro hb
    let l := List.replicate x.toNat (1:Int)
    have hL := replicate_list x 1 hx
    have hsum : l.sum=x := by simpa only [Int.mul_one] using hL.2.1
    have hl : SourceBullet 1 k d x l := by
      refine ⟨fun a ha => (n1_atom hk hd).mpr (hL.2.2 a ha),?_,?_⟩
      · rw [hsum,n1_mem hk hd]; omega
      · intro a ha; rw [hsum,hL.2.2 a ha,n1_mem hk hd]; omega
    have hh := hb l hl
    rw [hL.1] at hh; exact hh
  · intro hM l hb; rw [exactB l hb]; exact hM

/-- Full all-target source theorem, with redundant generators reduced automatically. -/
theorem full_AP_omega {n k d x : Int} (hn : 1<n) (hk : 0<k) (hd : 0<d) (hg : Int.gcd n d=1)
    (hx : InS n k d x) :
    ∃ A B : Int, 0≤A ∧ 0≤B ∧ B<n ∧ B≤A*(min k (n-1)) ∧ x=A*n+B*d ∧
      (∀ M : Int, OmegaBound n k d x M ↔ Formula n (min k (n-1)) d A B≤M) := by
  let kk := min k (n-1)
  have hk0 : 0<kk := by dsimp [kk]; omega
  have hkn : kk<n := by dsimp [kk]; omega
  have hmono (z : Int) : InS n k d z ↔ InS n kk d z := truncated_monoid hn hk hd hg
  obtain ⟨A,B,hA,hB,hBn,hAB,he⟩ := normalized_exists (show 0<n by omega) hk0 hd hg ((hmono x).mp hx)
  refine ⟨A,B,hA,hB,hBn,hAB,he,?_⟩
  intro M
  rw [omega_bound_congr hmono x M,he]
  exact omega_exact hk0 hkn hd hg hA hB hBn hAB M

#print axioms full_AP_omega
#print axioms n1_omega_exact
end ArithmeticOmega90
