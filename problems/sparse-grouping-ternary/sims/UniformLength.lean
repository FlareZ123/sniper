import JointLength

namespace UniformLength
open WeakAvoidance JointLength

/-- A small interval of b aligned cells extends on one side to a valid
    m-cell grouping. In particular no divisibility of m by b is assumed. -/
theorem extend_aligned (h n g b m w : Nat)
    (hb : b<=m) (hm : m<=2*b) (hn : 4*(b*w)<=n)
    (hg : h<=g) (hend : g+b*w<=h+n) :
    ∃ start j : Nat, h<=start ∧ start+m*w<=h+n ∧ g=start+j*w ∧ j+b<=m := by
  have hw : m*w <= 2*(b*w) := by
    simpa [Nat.mul_assoc] using Nat.mul_le_mul_right w hm
  have he : (m-b)*w+b*w=m*w := by
    rw [←Nat.add_mul, Nat.sub_add_cancel hb]
  by_cases H : g+m*w<=h+n
  · exact ⟨g,0,hg,H,by simp,by simpa using hb⟩
  · have hl : h+(m-b)*w<=g := by omega
    refine ⟨g-(m-b)*w,m-b,by omega,?_,by omega,by omega⟩
    omega

/-- Conditional total variation on a subset of at least half the cells.
    Exact cross multiplication: S,T,U are total, conditioning-event, and
    selected-event masses; m,b,a the corresponding cell counts.
    The four premises are the two-sided 2*(1-p/q) variation bounds on
    the two events in the original grouping. The conclusion is the
    two-sided 16*(1-p/q) bound after conditioning on the b cells. -/
theorem condition_variation (p q m b a S T U : Nat)
    (hq : 0<q) (hm : 0<m) (_hb : b<=m) (hhalf : m<=2*b) (ha : a<=b)
    (heta : 8*(q-p)<=q)
    (hTlo : q*b*S <= q*m*T+2*(q-p)*m*S)
    (hThi : q*m*T <= q*b*S+2*(q-p)*m*S)
    (hUlo : q*a*S <= q*m*U+2*(q-p)*m*S)
    (hUhi : q*m*U <= q*a*S+2*(q-p)*m*S) :
    q*b*U <= q*a*T+16*(q-p)*b*T ∧
    q*a*T <= q*b*U+16*(q-p)*b*T := by
  have h1 : q*m*S<=2*(q*b*S) := by
    calc
      _ = q*m*S := rfl
      _ <= q*(2*b)*S := Nat.mul_le_mul_right S (Nat.mul_le_mul_left q hhalf)
      _ = _ := by ac_rfl
  have h2 : 4*(2*(q-p)*m*S)<=q*m*S := by
    calc
      _ = ((4*2)*(q-p))*m*S := by ac_rfl
      _ = (8*(q-p))*m*S := rfl
      _ <= _ := Nat.mul_le_mul_right S (Nat.mul_le_mul_right m heta)
  have hST : S<=4*T := by
    have H : (q*m)*S <= (q*m)*(4*T) := by
      calc
        _ = q*m*S := rfl
        _ <= 4*(q*m*T) := by omega
        _ = _ := by ac_rfl
    exact Nat.le_of_mul_le_mul_left H (Nat.mul_pos hq hm)
  let E := 2*(q-p)*m*S
  have hE : a*E+b*E <= m*(16*(q-p)*b*T) := by
    calc
      a*E+b*E <= b*E+b*E := Nat.add_le_add_right (Nat.mul_le_mul_right E ha) _
      _ = ((2*2)*(q-p)*m*b)*S := by unfold E; rw [←Nat.two_mul]; ac_rfl
      _ = (4*(q-p)*m*b)*S := rfl
      _ <= (4*(q-p)*m*b)*(4*T) := Nat.mul_le_mul_left _ hST
      _ = m*((4*4)*(q-p)*b*T) := by ac_rfl
      _ = _ := rfl
  constructor
  · have hu := Nat.mul_le_mul_left b hUhi
    have ht := Nat.mul_le_mul_left a hTlo
    change b*(q*m*U)<=b*(q*a*S+E) at hu
    change a*(q*b*S)<=a*(q*m*T+E) at ht
    rw [Nat.mul_add] at hu ht
    have H : m*(q*b*U) <= m*(q*a*T)+m*(16*(q-p)*b*T) := by
      calc
        _ = b*(q*m*U) := by ac_rfl
        _ <= b*(q*a*S)+b*E := hu
        _ = a*(q*b*S)+b*E := by ac_rfl
        _ <= a*(q*m*T)+a*E+b*E := Nat.add_le_add_right ht _
        _ = m*(q*a*T)+(a*E+b*E) := by ac_rfl
        _ <= _ := Nat.add_le_add_left hE _
    rw [←Nat.mul_add] at H
    exact Nat.le_of_mul_le_mul_left H hm
  · have hu := Nat.mul_le_mul_left b hUlo
    have ht := Nat.mul_le_mul_left a hThi
    change b*(q*a*S)<=b*(q*m*U+E) at hu
    change a*(q*m*T)<=a*(q*b*S+E) at ht
    rw [Nat.mul_add] at hu ht
    have H : m*(q*a*T) <= m*(q*b*U)+m*(16*(q-p)*b*T) := by
      calc
        _ = a*(q*m*T) := by ac_rfl
        _ <= a*(q*b*S)+a*E := ht
        _ = b*(q*a*S)+a*E := by ac_rfl
        _ <= b*(q*m*U)+b*E+a*E := Nat.add_le_add_right hu _
        _ = m*(q*b*U)+(a*E+b*E) := by ac_rfl
        _ <= _ := Nat.add_le_add_left hE _
    rw [←Nat.mul_add] at H
    exact Nat.le_of_mul_le_mul_left H hm

/-- A periodic sequence has the same mass on every full period. -/
theorem mass_period (f : Nat -> Nat) (P : Nat)
    (H : ∀ i, f (i+P)=f i) (h : Nat) : mass f h P=mass f 0 P := by
  induction h with
  | zero => rfl
  | succ h ih =>
    have he : mass f (h+1) P + f h = mass f h P + f (h+P) := by
      have H1 := mass_append f h 1 P
      have H2 := mass_append f h P 1
      rw [Nat.add_comm 1 P,H2,mass_one,mass_one] at H1
      omega
    rw [H h,ih] at he
    omega

/-- The sum of t complete periods is exactly t times the period sum. -/
theorem mass_period_multiple (f : Nat -> Nat) (P : Nat)
    (H : ∀ i, f (i+P)=f i) (h t : Nat) : mass f h (t*P)=t*mass f 0 P := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [Nat.succ_mul,mass_append,ih,Nat.succ_mul]
    rw [mass_period f P H (h+t*P)]

/-- Recursion for a bounded periodic product. `F r` is the numerator of the
    normalized product at scale r. Its period is B^r and mean C^r.
    Every new factor lies in [C-A,C+A] in the cross-multiplied sense.
    Then the discrepancy on every interval is <=2*(A/C)*B^r*C^r.
    Unlike a cell-cover estimate, the error is linear in A/C. -/
theorem product_discrepancy (F : Nat -> Nat -> Nat) (B C A : Nat)
    (hB : 4<=B) (hC : 2*A<=C) (h0 : ∀ i, F 0 i=1)
    (hper : ∀ r i, F r (i+B^r)=F r i)
    (hmean : ∀ r, mass (F r) 0 (B^r)=B^r*C^r)
    (hup : ∀ r i, F (r+1) i <= (C+A)*F r i)
    (hlo : ∀ r i, C*F r i <= F (r+1) i+A*F r i) :
    ∀ r h k : Nat,
      C*mass (F r) h k <= C*k*C^r+2*A*B^r*C^r ∧
      C*k*C^r <= C*mass (F r) h k+2*A*B^r*C^r := by
  have hAC : 2*(C+A)<=B*C := by
    have H := Nat.mul_le_mul_right C hB
    omega
  intro r
  induction r with
  | zero =>
    intro h k
    have H : mass (F 0) h k=k := by
      have E : F 0=fun _ => 1 := funext h0
      simp [E,mass_const]
    rw [H]
    simp
  | succ r ih =>
    let P := B^r
    let M := C^r
    have hP : 0<P := Nat.pow_pos (by omega)
    have hbpow : B^(r+1)=B*P := by simp [P,Nat.pow_succ,Nat.mul_comm]
    have hcpow : C^(r+1)=C*M := by simp [M,Nat.pow_succ,Nat.mul_comm]
    have short : ∀ h k : Nat, k<=B*P ->
        C*mass (F (r+1)) h k <= C*k*(C*M)+2*A*(B*P)*(C*M) ∧
        C*k*(C*M) <= C*mass (F (r+1)) h k+2*A*(B*P)*(C*M) := by
      intro h k hk
      let U := mass (F r) h k
      let V := mass (F (r+1)) h k
      obtain ⟨iu,il⟩ := ih h k
      change C*U<=C*k*M+2*A*P*M at iu
      change C*k*M<=C*U+2*A*P*M at il
      have vup : V<=(C+A)*U := by
        have H := mass_mono (F (r+1)) (fun i => (C+A)*F r i) h k (fun i _ _ => hup r i)
        rwa [mass_scale] at H
      have vlo : C*U<=V+A*U := by
        have H := mass_mono (fun i => C*F r i) (fun i => F (r+1) i+A*F r i) h k (fun i _ _ => hlo r i)
        rwa [mass_scale,mass_add,mass_scale] at H
      have E1 : A*C*k*M<=A*C*(B*P)*M := Nat.mul_le_mul_right M (Nat.mul_le_mul_left (A*C) hk)
      have E2 : 2*A*(C+A)*P*M<=A*C*(B*P)*M := by
        calc
          _ = (2*(C+A))*(A*P*M) := by ac_rfl
          _ <= (B*C)*(A*P*M) := Nat.mul_le_mul_right _ hAC
          _ = _ := by ac_rfl
      have E : A*C*k*M+2*A*(C+A)*P*M<=2*A*(B*P)*(C*M) := by
        calc
          _ <= A*C*(B*P)*M+A*C*(B*P)*M := Nat.add_le_add E1 E2
          _ = _ := by rw [←Nat.two_mul]; ac_rfl
      constructor
      · calc
          C*V <= C*((C+A)*U) := Nat.mul_le_mul_left C vup
          _ = (C+A)*(C*U) := by ac_rfl
          _ <= (C+A)*(C*k*M+2*A*P*M) := Nat.mul_le_mul_left _ iu
          _ = C*k*(C*M)+(A*C*k*M+2*A*(C+A)*P*M) := by
            rw [Nat.mul_add, Nat.add_mul C A]; ac_rfl
          _ <= _ := Nat.add_le_add_left E _
      · calc
          C*k*(C*M) = C*(C*k*M) := by ac_rfl
          _ <= C*(C*U+2*A*P*M) := Nat.mul_le_mul_left C il
          _ = C*(C*U)+C*(2*A*P*M) := by rw [Nat.mul_add]
          _ <= C*(V+A*U)+C*(2*A*P*M) := Nat.add_le_add_right (Nat.mul_le_mul_left C vlo) _
          _ = C*V+A*(C*U)+C*(2*A*P*M) := by rw [Nat.mul_add]; ac_rfl
          _ <= C*V+A*(C*k*M+2*A*P*M)+C*(2*A*P*M) := Nat.add_le_add_right (Nat.add_le_add_left (Nat.mul_le_mul_left A iu) _) _
          _ = C*V+(A*C*k*M+2*A*(C+A)*P*M) := by
            simp only [Nat.mul_add,Nat.add_mul]; ac_rfl
          _ <= _ := Nat.add_le_add_left E _
    intro h k
    let L := B^(r+1)
    have hL : 0<L := by rw [show L=B*P from hbpow]; exact Nat.mul_pos (by omega) hP
    let t := k/L
    let l := k%L
    have he : t*L+l=k := by simpa [t,l,Nat.mul_comm] using Nat.div_add_mod k L
    have hl : l<=B*P := by
      have hh := Nat.mod_lt k hL
      simpa [l,L,hbpow] using Nat.le_of_lt hh
    obtain ⟨su,sl⟩ := short (h+t*L) l hl
    have hp : mass (F (r+1)) h (t*L)=t*(L*C^(r+1)) := by
      rw [mass_period_multiple (F (r+1)) L (hper (r+1)),hmean (r+1)]
    have hv : mass (F (r+1)) h k=t*(L*C^(r+1))+mass (F (r+1)) (h+t*L) l := by
      rw [←he,mass_append,hp]
    rw [←hbpow,←hcpow] at su sl
    rw [hv,←he]
    simp only [Nat.mul_add,Nat.add_mul]
    constructor
    · have e : C*(t*(L*C^(r+1)))=C*(t*L)*C^(r+1) := by ac_rfl
      rw [e]
      omega
    · have e : C*(t*(L*C^(r+1)))=C*(t*L)*C^(r+1) := by ac_rfl
      rw [e]
      omega

/-- Variation on an arbitrary union of whole cells of one admissible grouping. -/
theorem block_union_variation (F : Nat -> Nat) (V : Nat -> Bool) (m S p q : Nat)
    (hpq : p<=q) (hS : mass F 0 m=S)
    (H : p*m<q*mass (heavyB F m S p q) 0 m) :
    q*S*selectedCount V 0 m <= q*m*selectedMass F V 0 m+2*(q-p)*m*S ∧
    q*m*selectedMass F V 0 m <= q*S*selectedCount V 0 m+2*(q-p)*m*S := by
  let u := fun i => if V i then 1 else 0
  let w := fun i => if V i then F i else 0
  have hu : ∀ i : Nat, i<m -> u i<=1 := by intro i _; cases e : V i <;> simp [u,e]
  have hw : ∀ i : Nat, i<m -> w i<=F i := by intro i _; cases e : V i <;> simp [w,e]
  have h0 : ∀ i : Nat, i<m -> u i=0 -> w i=0 := by intro i _ H; cases e : V i <;> simp [u,w,e] at H ⊢
  have hf : ∀ i : Nat, i<m -> u i=1 -> w i=F i := by intro i _ H; cases e : V i <;> simp [u,w,e] at H ⊢
  have hc : mass (fun i => if 0<u i ∧ u i<1 then 1 else 0) 0 m<=0 := by
    have E : mass (fun i => if 0<u i ∧ u i<1 then 1 else 0) 0 m=mass (fun _ => 0) 0 m := by
      apply mass_congr
      intro i _ _
      cases e : V i <;> simp [u,e]
    rw [E,mass_const]
    simp
  have H' := coarse_union_both F u w m S 1 p q 0 hpq H hS hu hw h0 hf hc
  simpa [u,w,selectedCount,selectedMass] using H'

/-- The selected b cells can be anywhere inside the grouping; conditional
    variation follows for every Boolean union of them. -/
theorem conditioned_block_variation (F : Nat -> Nat) (m b j p q : Nat)
    (hq : 0<q) (hm : 0<m) (hb : b<=m) (hhalf : m<=2*b) (hj : j+b<=m)
    (hpq : p<=q) (heta : 8*(q-p)<=q)
    (H : p*m<q*mass (heavyB F m (mass F 0 m) p q) 0 m) (V : Nat -> Bool) :
    q*b*selectedMass F V j b <= q*selectedCount V j b*mass F j b+16*(q-p)*b*mass F j b ∧
    q*selectedCount V j b*mass F j b <= q*b*selectedMass F V j b+16*(q-p)*b*mass F j b := by
  let I := fun i : Nat => decide (j<=i ∧ i<j+b)
  let W := fun i => I i && V i
  let S := mass F 0 m
  let T := mass F j b
  let U := selectedMass F V j b
  let a := selectedCount V j b
  have eI : selectedCount I 0 m=b := by
    have E : selectedCount I 0 m=mass (mask (fun _ => 1) j b) 0 m := by
      apply mass_congr
      intro i _ _
      by_cases h : j<=i ∧ i<j+b <;> simp [I,mask,h]
    rw [E,mass_mask_full _ (by omega) (by omega),mass_const]
    simp
  have eT : selectedMass F I 0 m=T := by
    have E : selectedMass F I 0 m=mass (mask F j b) 0 m := by
      apply mass_congr
      intro i _ _
      by_cases h : j<=i ∧ i<j+b <;> simp [I,mask,h]
    rw [E,mass_mask_full _ (by omega) (by omega)]
  have eA : selectedCount W 0 m=a := by
    have E : selectedCount W 0 m=mass (mask (fun i => if V i then 1 else 0) j b) 0 m := by
      apply mass_congr
      intro i _ _
      by_cases h : j<=i ∧ i<j+b <;> simp [I,W,mask,h]
    rw [E,mass_mask_full _ (by omega) (by omega)]
    rfl
  have eU : selectedMass F W 0 m=U := by
    have E : selectedMass F W 0 m=mass (mask (fun i => if V i then F i else 0) j b) 0 m := by
      apply mass_congr
      intro i _ _
      by_cases h : j<=i ∧ i<j+b <;> simp [I,W,mask,h]
    rw [E,mass_mask_full _ (by omega) (by omega)]
    rfl
  have t := block_union_variation F I m S p q hpq rfl H
  have u := block_union_variation F W m S p q hpq rfl H
  rw [eI,eT] at t
  rw [eA,eU] at u
  have ha : a<=b := selected_count_le V j b
  have t1 : q*b*S<=q*m*T+2*(q-p)*m*S := by simpa [Nat.mul_comm q, Nat.mul_assoc,Nat.mul_left_comm] using t.1
  have t2 : q*m*T<=q*b*S+2*(q-p)*m*S := by simpa [Nat.mul_comm q, Nat.mul_assoc,Nat.mul_left_comm] using t.2
  have u1 : q*a*S<=q*m*U+2*(q-p)*m*S := by simpa [Nat.mul_comm q, Nat.mul_assoc,Nat.mul_left_comm] using u.1
  have u2 : q*m*U<=q*a*S+2*(q-p)*m*S := by simpa [Nat.mul_comm q, Nat.mul_assoc,Nat.mul_left_comm] using u.2
  exact condition_variation p q m b a S T U hq hm hb hhalf ha heta t1 t2 u1 u2

theorem mass_shift (F : Nat -> Nat) (j b : Nat) :
    mass F j b=mass (fun i => F (j+i)) 0 b := by
  induction b with
  | zero => simp
  | succ b ih => rw [mass_succ,mass_succ,ih]; simp

/-- The exact literal Avoid predicate implies conditional variation in the
    small b-cell window after extending it to a valid m-grouping. -/
theorem aligned_avoidance_conditioned (f : Nat -> Nat) (h n g b m w p q : Nat)
    (hq : 0<q) (hm : 0<m) (hb : b<=m) (hhalf : m<=2*b) (hn : 4*(b*w)<=n)
    (hg : h<=g) (hend : g+b*w<=h+n) (hw : 0<w)
    (hpq : p<=q) (heta : 8*(q-p)<=q) (H : Avoid f h n m p q) :
    ∃ start j : Nat, h<=start ∧ start+m*w<=h+n ∧ g=start+j*w ∧ j+b<=m ∧
      ∀ V : Nat -> Bool,
        let F := fun i => mass f (start+i*w) w
        q*b*selectedMass F V j b <= q*selectedCount V j b*mass f g (b*w)+16*(q-p)*b*mass f g (b*w) ∧
        q*selectedCount V j b*mass f g (b*w) <= q*b*selectedMass F V j b+16*(q-p)*b*mass f g (b*w) := by
  obtain ⟨start,j,hs,he,hg',hj⟩ := extend_aligned h n g b m w hb hhalf hn hg hend
  refine ⟨start,j,hs,he,hg',hj,?_⟩
  intro V
  let F := fun i => mass f (start+i*w) w
  have hS : mass F 0 m=mass f start (m*w) := (mass_blocks f start m w).symm
  have H' : p*m<q*mass (heavyB F m (mass F 0 m) p q) 0 m := by
    rw [hS]
    exact H start w hs he hw
  have ht : mass F j b=mass f g (b*w) := by
    rw [mass_shift F j b,hg',mass_blocks f (start+j*w) b w]
    apply mass_congr
    intro i _ _
    simp [F,Nat.add_mul,Nat.add_assoc]
  have HC := conditioned_block_variation F m b j p q hq hm hb hhalf hj hpq heta H' V
  rw [ht] at HC
  exact HC

/-- Exact divisibility of dyadic coarse cells by aligned microcells. -/
theorem dyadic_alignment (s q l : Nat) (hs : s<=q) (hq : q<=l) :
    ∃ cells w : Nat, 0<w ∧ 2^s*cells=2^q ∧ cells*w=2^l ∧ 2^q*w=2^s*2^l := by
  let cells := 2^(q-s)
  let w := 2^(l-(q-s))
  have e1 : 2^s*cells=2^q := by rw [show cells=2^(q-s) from rfl,←Nat.pow_add]; congr 1; omega
  have e2 : cells*w=2^l := by rw [show cells=2^(q-s) from rfl,show w=2^(l-(q-s)) from rfl,←Nat.pow_add]; congr 1; omega
  refine ⟨cells,w,Nat.pow_pos (by decide),e1,e2,?_⟩
  rw [←e1,Nat.mul_assoc,e2]

#print axioms aligned_avoidance_conditioned
#print axioms dyadic_alignment

#print axioms extend_aligned
#print axioms condition_variation
#print axioms product_discrepancy

end UniformLength
