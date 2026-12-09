import Std

/-! Exact integer certificate for the Gorenstein type-A alcoved theorem.
The ambient lattice is root-normalized integer potentials. The facet slack
k*c-m_a+m_b=1 is the geometric reflexivity certificate in that lattice.
The file proves the bijection for all integer t with 2*t+k>0, not just tests.
The finite Ehrhart generating-series and Eulerian counting arguments remain
in the accompanying analytic manuscript. -/
namespace GorensteinAlcoved101

abbrev Q (k t : Int) := 2*t+k
abbrev Rank (k m h : Int) := k*h-m
abbrev Par (k m h : Int) := (m-k*h)%2
abbrev T (k t : Int) := t+(k-1)/2

theorem shifted_edge (k t c ma mb a b : Int) (hc : k*c-ma+mb=1) :
    a-b<=t*c ↔ (2*a+ma)-(2*b+mb)<=Q k t*c-1 := by
  have he : Q k t*c=2*(t*c)+k*c := by
    unfold Q; rw [Int.add_mul,Int.mul_assoc]
  rw [he]; omega

def Arc (c a b r s : Int) : Prop := a-b<=c ∧ (a-b=c → r<s)

theorem quotient_edge (q c a b r s : Int) (hq : 0<q)
    (hr : 0<=r ∧ r<q) (hs : 0<=s ∧ s<q) :
    (q*a+r)-(q*b+s)<=q*c-1 ↔ Arc c a b r s := by
  have he : (q*a+r)-(q*b+s)-q*c=q*(a-b-c)+r-s := by
    rw [Int.mul_sub,Int.mul_sub]; omega
  unfold Arc
  constructor
  · intro h
    have hb : a-b<=c := by
      by_cases hh : a-b<=c
      · exact hh
      · have hm := Int.mul_le_mul_of_nonneg_left (show 1<=a-b-c by omega) (Int.le_of_lt hq)
        rw [Int.mul_one] at hm
        omega
    refine ⟨hb,?_⟩
    intro hd
    have hd' : a-b-c=0 := by omega
    rw [hd',Int.mul_zero] at he
    omega
  · rintro ⟨hb,hord⟩
    by_cases hd : a-b=c
    · have h := hord hd
      have hd' : a-b-c=0 := by omega
      rw [hd',Int.mul_zero] at he
      omega
    · have hm := Int.mul_le_mul_of_nonneg_left (show a-b-c<= -1 by omega) (Int.le_of_lt hq)
      rw [Int.mul_neg,Int.mul_one] at hm
      omega

theorem parity_equiv (k t m h w : Int) :
    (Q k t*h+w-m)%2=0 ↔ w%2=Par k m h := by
  have he : Q k t*h+w-m=2*(t*h)+(w-(m-k*h)) := by
    unfold Q; rw [Int.add_mul,Int.mul_assoc]; omega
  rw [he]; unfold Par; omega

theorem rank_tight (k c ma mb a b : Int) (hc : k*c-ma+mb=1) (hab : a-b=c) :
    Rank k ma a = Rank k mb b+1 := by
  have he := Int.mul_sub k a b
  rw [hab] at he
  unfold Rank; omega

theorem tight_parity (k c ma mb a b : Int) (hc : k*c-ma+mb=1) (hab : a-b=c) :
    Par k ma a ≠ Par k mb b := by
  have he := rank_tight k c ma mb a b hc hab
  unfold Rank at he; unfold Par; omega

theorem half_bounds (k t m h u : Int) :
    (0<=2*u+Par k m h ∧ 2*u+Par k m h<Q k t) ↔
    (0<=u ∧ u<=T k t - (if k%2=1 then Par k m h else 0)) := by
  unfold Q T Par
  split <;> omega

theorem half_edge (u v p r : Int) (hp : p=0 ∨ p=1) (hr : r=0 ∨ r=1) (hpr : p≠r) :
    2*u+p<2*v+r ↔ (u<v ∨ (u=v ∧ p=0)) := by omega

theorem root_out (k c m h w : Int) (hc : k*c+m=1)
    (hw : 0<=w) (hp : w%2=Par k m h) :
    Arc c 0 h 0 w ↔ -c<=h := by
  unfold Arc
  constructor
  · intro h; omega
  · intro hh
    refine ⟨by omega,?_⟩
    intro hd
    have he : h= -c := by omega
    subst h
    unfold Par at hp
    have hn : k * (-c) = -(k*c) := Int.mul_neg k c
    rw [hn] at hp
    omega

theorem root_in (c h w : Int) (hw : 0<=w) : Arc c h 0 w 0 ↔ h<=c-1 := by
  unfold Arc; omega

abbrev quotient (k t m f : Int) := (2*f+m)/Q k t
abbrev residue (k t m f : Int) := (2*f+m)%Q k t
abbrev decode (k t m h w : Int) := (Q k t*h+w-m)/2

theorem div_pair (k t m f : Int) (hq : 0<Q k t) :
    0<=residue k t m f ∧ residue k t m f<Q k t ∧
      Q k t*quotient k t m f+residue k t m f=2*f+m := by
  refine ⟨Int.emod_nonneg _ (Int.ne_of_gt hq),Int.emod_lt_of_pos _ hq,?_⟩
  have he := Int.ediv_mul_add_emod (2*f+m) (Q k t)
  unfold quotient residue; rw [Int.mul_comm (Q k t)]; exact he

theorem encoded_parity (k t m f : Int) (hq : 0<Q k t) :
    residue k t m f%2=Par k m (quotient k t m f) := by
  apply (parity_equiv k t m _ _).mp
  rw [(div_pair k t m f hq).2.2]; omega

theorem decode_encode (k t m f : Int) (hq : 0<Q k t) :
    decode k t m (quotient k t m f) (residue k t m f)=f := by
  unfold decode; rw [(div_pair k t m f hq).2.2]; omega

theorem decode_doubled (k t m h w : Int) (hp : w%2=Par k m h) :
    2*decode k t m h w+m=Q k t*h+w := by
  have he := (parity_equiv k t m h w).mpr hp
  unfold decode; omega

theorem encode_decode (k t m h w : Int) (hq : 0<Q k t)
    (hw : 0<=w ∧ w<Q k t) (hp : w%2=Par k m h) :
    quotient k t m (decode k t m h w)=h ∧ residue k t m (decode k t m h w)=w := by
  unfold quotient residue
  apply (Int.ediv_emod_unique hq).mpr
  refine ⟨?_,hw⟩
  rw [decode_doubled k t m h w hp]; omega

theorem arc_encode (k t c ma mb a b : Int) (hq : 0<Q k t) (hc : k*c-ma+mb=1) :
    a-b<=t*c ↔ Arc c (quotient k t ma a) (quotient k t mb b)
      (residue k t ma a) (residue k t mb b) := by
  have ha := div_pair k t ma a hq
  have hb := div_pair k t mb b hq
  rw [← quotient_edge _ _ _ _ _ _ hq ⟨ha.1,ha.2.1⟩ ⟨hb.1,hb.2.1⟩,ha.2.2,hb.2.2]
  exact shifted_edge k t c ma mb a b hc

theorem arc_decode (k t c ma mb a b r s : Int) (hq : 0<Q k t)
    (hc : k*c-ma+mb=1) (hr : 0<=r ∧ r<Q k t) (hs : 0<=s ∧ s<Q k t)
    (hp : r%2=Par k ma a) (hp' : s%2=Par k mb b) :
    decode k t ma a r-decode k t mb b s<=t*c ↔ Arc c a b r s := by
  rw [arc_encode _ _ _ _ _ _ _ hq hc]
  rw [(encode_decode k t ma a r hq hr hp).1,(encode_decode k t ma a r hq hr hp).2,
      (encode_decode k t mb b s hq hs hp').1,(encode_decode k t mb b s hq hs hp').2]

variable {V : Type}
abbrev Vertex := Option V
abbrev Potential (V : Type) := Option V → Int
abbrev Edges (V : Type) := Option V → Option V → Prop
abbrev Weights (V : Type) := Option V → Option V → Int

def Slack (E : Edges V) (c : Weights V) (k : Int) (m : Potential V) : Prop :=
  m none=0 ∧ ∀ a b, E a b → k*c a b-m a+m b=1

def Lip (E : Edges V) (c : Weights V) (t : Int) (f : Potential V) : Prop :=
  f none=0 ∧ ∀ a b, E a b → f a-f b<=t*c a b

def Height (E : Edges V) (c : Weights V) (h : Potential V) : Prop :=
  h none=0 ∧ (∀ a b, E a b → h a-h b<=c a b) ∧
  (∀ v, E (some v) none → h (some v)<=c (some v) none-1)

def Half (E : Edges V) (c : Weights V) (k t : Int) (m h u : Potential V) : Prop :=
  Height E c h ∧ u none=0 ∧
  (∀ v, 0<=u v ∧ u v<=T k t-(if k%2=1 then Par k (m v) (h v) else 0)) ∧
  (∀ a b, E a b → h a-h b=c a b → u a<u b ∨ (u a=u b ∧ Par k (m a) (h a)=0))

-- Root outgoing precedence is automatic given the half-bounds and parity;
-- root incoming precedence is impossible at tight height, hence c-1.
theorem encode_half (E : Edges V) (c : Weights V) (k t : Int) (m f : Potential V)
    (hq : 0<Q k t) (hc : Slack E c k m) (hf : Lip E c t f) :
    Half E c k t m (fun v=>quotient k t (m v) (f v)) (fun v=>residue k t (m v) (f v)/2) := by
  let h := fun v=>quotient k t (m v) (f v)
  let w := fun v=>residue k t (m v) (f v)
  have hh0 : h none=0 := by change quotient k t (m none) (f none)=0; rw [hc.1,hf.1]; simp [quotient]
  have hw0 : w none=0 := by change residue k t (m none) (f none)=0; rw [hc.1,hf.1]; simp [residue]
  have hb : ∀ v, 0<=w v ∧ w v<Q k t := fun v=>⟨(div_pair k t (m v) (f v) hq).1,(div_pair k t (m v) (f v) hq).2.1⟩
  have hp : ∀ v, w v%2=Par k (m v) (h v) := fun v=>encoded_parity k t (m v) (f v) hq
  have ha : ∀ a b, E a b → Arc (c a b) (h a) (h b) (w a) (w b) :=
    fun a b he=>(arc_encode k t (c a b) (m a) (m b) (f a) (f b) hq (hc.2 a b he)).mp (hf.2 a b he)
  have hre : ∀ v, 2*(w v/2)+Par k (m v) (h v)=w v := by intro v; have he := hp v; omega
  change Half E c k t m h (fun v=>w v/2)
  refine ⟨⟨hh0,fun a b he=>(ha a b he).1,?_⟩,?_,?_,?_⟩
  · intro v he
    have ht := ha (some v) none he
    rw [hh0,hw0] at ht
    exact (root_in _ _ _ (hb _).1).mp ht
  · change w none/2=0; rw [hw0]; decide
  · intro v; apply (half_bounds k t (m v) (h v) (w v/2)).mp; rw [hre v]; exact hb v
  · intro a b he ht
    have hpar := tight_parity k (c a b) (m a) (m b) (h a) (h b) (hc.2 a b he) ht
    apply (half_edge _ _ _ _ (by unfold Par; omega) (by unfold Par; omega) hpar).mp
    rw [hre a,hre b]; exact (ha a b he).2 ht

theorem decode_half (E : Edges V) (c : Weights V) (k t : Int) (m h u : Potential V)
    (hq : 0<Q k t) (hc : Slack E c k m) (hu : Half E c k t m h u) :
    Lip E c t (fun v=>decode k t (m v) (h v) (2*u v+Par k (m v) (h v))) := by
  let w := fun v=>2*u v+Par k (m v) (h v)
  have hb : ∀ v, 0<=w v ∧ w v<Q k t := fun v=>(half_bounds k t (m v) (h v) (u v)).mpr (hu.2.2.1 v)
  have hp : ∀ v, w v%2=Par k (m v) (h v) := by intro v; change (2*u v+Par k (m v) (h v))%2=Par k (m v) (h v); unfold Par; omega
  change Lip E c t (fun v=>decode k t (m v) (h v) (w v))
  refine ⟨?_,?_⟩
  · change decode k t (m none) (h none) (2*u none+Par k (m none) (h none))=0
    rw [hc.1,hu.1.1,hu.2.1]; simp [decode,Par]
  · intro a b he
    apply (arc_decode k t (c a b) (m a) (m b) (h a) (h b) (w a) (w b) hq (hc.2 a b he) (hb a) (hb b) (hp a) (hp b)).mpr
    refine ⟨hu.1.2.1 a b he,?_⟩
    intro ht
    have hpar := tight_parity k (c a b) (m a) (m b) (h a) (h b) (hc.2 a b he) ht
    exact (half_edge _ _ _ _ (by unfold Par; omega) (by unfold Par; omega) hpar).mpr (hu.2.2.2 a b he ht)

-- Two genuine inverse maps on the full predicates, not a finite count test.
def LatticePoints (E : Edges V) (c : Weights V) (t : Int) := {f : Potential V // Lip E c t f}
def HalfPoints (E : Edges V) (c : Weights V) (k t : Int) (m : Potential V) :=
  {p : Potential V × Potential V // Half E c k t m p.1 p.2}

def encode (E : Edges V) (c : Weights V) (k t : Int) (m : Potential V)
    (hq : 0<Q k t) (hc : Slack E c k m) : LatticePoints E c t → HalfPoints E c k t m :=
  fun f=>⟨(fun v=>quotient k t (m v) (f.val v),fun v=>residue k t (m v) (f.val v)/2),encode_half E c k t m f.val hq hc f.property⟩

def unencode (E : Edges V) (c : Weights V) (k t : Int) (m : Potential V)
    (hq : 0<Q k t) (hc : Slack E c k m) : HalfPoints E c k t m → LatticePoints E c t :=
  fun p=>⟨fun v=>decode k t (m v) (p.val.1 v) (2*p.val.2 v+Par k (m v) (p.val.1 v)),decode_half E c k t m p.val.1 p.val.2 hq hc p.property⟩

theorem inverse_left (E : Edges V) (c : Weights V) (k t : Int) (m : Potential V)
    (hq : 0<Q k t) (hc : Slack E c k m) (f : LatticePoints E c t) :
    unencode E c k t m hq hc (encode E c k t m hq hc f)=f := by
  apply Subtype.ext; funext v
  change decode k t (m v) (quotient k t (m v) (f.val v)) (2*(residue k t (m v) (f.val v)/2)+Par k (m v) (quotient k t (m v) (f.val v)))=f.val v
  have hp := encoded_parity k t (m v) (f.val v) hq
  have he : 2*(residue k t (m v) (f.val v)/2)+Par k (m v) (quotient k t (m v) (f.val v))=residue k t (m v) (f.val v) := by omega
  rw [he]; exact decode_encode k t (m v) (f.val v) hq

theorem inverse_right (E : Edges V) (c : Weights V) (k t : Int) (m : Potential V)
    (hq : 0<Q k t) (hc : Slack E c k m) (p : HalfPoints E c k t m) :
    encode E c k t m hq hc (unencode E c k t m hq hc p)=p := by
  have hb : ∀ v, 0<=2*p.val.2 v+Par k (m v) (p.val.1 v) ∧ 2*p.val.2 v+Par k (m v) (p.val.1 v)<Q k t :=
    fun v=>(half_bounds k t (m v) (p.val.1 v) (p.val.2 v)).mpr (p.property.2.2.1 v)
  have hp : ∀ v, (2*p.val.2 v+Par k (m v) (p.val.1 v))%2=Par k (m v) (p.val.1 v) := by intro v; unfold Par; omega
  apply Subtype.ext; apply Prod.ext
  · funext v; exact (encode_decode k t (m v) (p.val.1 v) _ hq (hb v) (hp v)).1
  · funext v
    change residue k t (m v) (decode k t (m v) (p.val.1 v) (2*p.val.2 v+Par k (m v) (p.val.1 v)))/2=p.val.2 v
    rw [(encode_decode k t (m v) (p.val.1 v) _ hq (hb v) (hp v)).2]
    unfold Par; omega

-- Off-root complement is the literal reflection pairing of height sets.
def complement (h : Potential V) : Potential V
  | none => 0
  | some v => -1-h (some v)

theorem complement_height (E : Edges V) (c : Weights V) (h : Potential V) (hh : Height E c h) :
    Height (fun a b=>E b a) (fun a b=>c b a) (complement h) := by
  refine ⟨rfl,?_,?_⟩
  · intro a b he
    cases a with
    | none =>
      cases b with
      | none => have ht := hh.2.1 none none he; simp only [complement]; omega
      | some v => have ht := hh.2.2 v he; simp only [complement]; omega
    | some u =>
      cases b with
      | none => have ht := hh.2.1 none (some u) he; rw [hh.1] at ht; simp only [complement]; omega
      | some v => have ht := hh.2.1 (some v) (some u) he; simp only [complement]; omega
  · intro v he
    have ht := hh.2.1 none (some v) he
    rw [hh.1] at ht
    simp only [complement]; omega

theorem complement_inverse (h : Potential V) (h0 : h none=0) : complement (complement h)=h := by
  funext v; cases v <;> simp [complement,h0] <;> omega

theorem complement_parity (k m h : Int) : Par k (-m) (-1-h) = (k-Par k m h)%2 := by
  unfold Par
  have he : k*(-1-h)= -k-k*h := by rw [Int.mul_sub,Int.mul_neg,Int.mul_one]
  rw [he]; omega

theorem complement_tight (c a b : Int) : (-1-b)-(-1-a)=c ↔ a-b=c := by omega

theorem reflect_lip (E : Edges V) (c : Weights V) (t : Int) (f : Potential V) :
    Lip E c t f ↔ Lip (fun a b=>E b a) (fun a b=>c b a) t (fun v=>-f v) := by
  constructor <;> intro h
  · refine ⟨by change -f none=0; rw [h.1]; decide,?_⟩
    intro a b he; have ht := h.2 b a he; change -f a- -f b<=t*c b a; omega
  · refine ⟨?_,?_⟩
    · have ht := h.1; change -f none=0 at ht; omega
    · intro a b he; have ht := h.2 b a he; change -f b- -f a<=t*c a b at ht; omega

-- A nonempty directed path (a cycle is allowed).
inductive Reach {A : Type} (R : A → A → Prop) : A → A → Prop where
  | edge {a b} : R a b → Reach R a b
  | step {a b c} : R a b → Reach R b c → Reach R a c

theorem reach_order {A : Type} (R : A → A → Prop) (pos : A → Int)
    (hpos : ∀ a b, R a b → pos a<pos b) {a b : A} (hr : Reach R a b) : pos a<pos b := by
  induction hr with
  | edge he=>exact hpos _ _ he
  | step he _ ih=>exact Int.lt_trans (hpos _ _ he) ih

-- Negative algebraic dilation cannot be feasible: the transformed
-- potential k*f-t*m strictly increases along every arc, impossible on a cycle.
theorem negative_infeasible (E : Edges V) (c : Weights V) (k t : Int) (m f : Potential V)
    (hk : 0<k) (ht : t<0) (hc : Slack E c k m) (hf : Lip E c t f)
    (v : Option V) (hcyc : Reach E v v) : False := by
  let pos := fun a=>k*f a-t*m a
  have hm : ∀ a b, E a b → pos a<pos b := by
    intro a b he
    have hmul := Int.mul_le_mul_of_nonneg_left (hf.2 a b he) (Int.le_of_lt hk)
    have heq : k*(t*c a b)=t*(k*c a b) := by rw [← Int.mul_assoc,Int.mul_comm k t,Int.mul_assoc]
    rw [Int.mul_sub,heq] at hmul
    have hsl := hc.2 a b he
    have hx : k*c a b=1+m a-m b := by omega
    rw [hx,Int.mul_sub,Int.mul_add,Int.mul_one] at hmul
    change k*f a-t*m a<k*f b-t*m b
    omega
  exact Int.lt_irrefl _ (reach_order E pos hm hcyc)

-- Every tight path between same-parity endpoints has an opposite-parity
-- intermediate vertex, so a consecutive parity run is an antichain.
def Tight (E : Edges V) (c : Weights V) (h : Potential V) (a b : Option V) : Prop := E a b ∧ h a-h b=c a b

theorem run_antichain (E : Edges V) (c : Weights V) (k : Int) (m h : Potential V)
    (hc : Slack E c k m) (pos : Option V → Int)
    (hp : ∀ a b, Tight E c h a b → pos a<pos b)
    (lo hi p : Int) (hrun : ∀ v, lo<=pos v → pos v<=hi → Par k (m v) (h v)=p)
    (a b : Option V) (ha : lo<=pos a ∧ pos a<=hi) (hb : lo<=pos b ∧ pos b<=hi) :
    ¬ Reach (Tight E c h) a b := by
  intro hr
  have hpa := hrun a ha.1 ha.2
  have hpb := hrun b hb.1 hb.2
  cases hr with
  | edge he=>exact tight_parity k _ _ _ _ _ (hc.2 a b he.1) he.2 (hpa.trans hpb.symm)
  | @step _ v _ he tail=>
    have hav := hp a v he
    have hvb := reach_order _ pos hp tail
    have hpv := hrun v (by omega) (by omega)
    exact tight_parity k _ _ _ _ _ (hc.2 a v he.1) he.2 (hpa.trans hpv.symm)

theorem reorder_runs (E : Edges V) (c : Weights V) (k : Int) (m h : Potential V)
    (hc : Slack E c k m) (pos pos' run : Option V → Int)
    (hp : ∀ a b, Tight E c h a b → pos a<pos b)
    (hsame : ∀ a b, run a=run b → Par k (m a) (h a)=Par k (m b) (h b))
    (hmono : ∀ a b, pos a<pos b → run a<=run b)
    (hcross : ∀ a b, run a<run b → pos' a<pos' b) :
    ∀ a b, Tight E c h a b → pos' a<pos' b := by
  intro a b he
  have hle := hmono a b (hp a b he)
  have hne : run a≠run b := fun eq=>tight_parity k _ _ _ _ _ (hc.2 a b he.1) he.2 (hsame a b eq)
  exact hcross a b (by omega)

theorem reverse_tight_extension (E : Edges V) (c : Weights V) (h : Potential V)
    (pos : V → Int) (M : Int)
    (hp : ∀ a b, Tight E c h (some a) (some b) → pos a<pos b) :
    ∀ a b, Tight (fun a b=>E b a) (fun a b=>c b a) (complement h) (some a) (some b) →
      M-pos a<M-pos b := by
  intro a b he
  have hh := he.2
  change (-1-h (some a))-(-1-h (some b))=c (some b) (some a) at hh
  have ht := hp b a ⟨he.1,by omega⟩
  omega

-- Odd-modulus endpoint cap: sorted equal-value blocks cannot have an
-- earlier odd vertex at T followed by an even last vertex.
theorem endpoint_bound (T u last p q : Int) (hp : p=0 ∨ p=1) (hq : q=0 ∨ q=1)
    (horder : u<=last) (hlast : last<=T-q)
    (hcross : p=1 → q=0 → u<last) : u<=T-p := by omega

-- Exact degree arithmetic for both Gorenstein parities.
theorem odd_center (d a b s : Nat) (hd : d=a+b+s) (h : a=b) : d=2*b+s := by omega
theorem odd_low (d a b s : Nat) (hd : d=a+b+s) (h : a=b+1) : d=2*b+s+1 := by omega
theorem odd_high (d a b s : Nat) (hd : d=a+b+s) (h : b=a+1) : d=2*(b-1)+s+1 := by omega
theorem even_ends_same (d a b s : Nat) (hd : d=a+b+s) (h : a=b+1 ∨ b=a+1) :
    d=2*min a b+s+1 := by omega
theorem even_ends_different (d a b s : Nat) (hd : d=a+b+s) (h : a=b) (hb : 0<b) :
    d=2*(b-1)+s+2 := by omega
theorem final_degree (k d : Int) (_hk : 0<k) :
    (if k%2=1 then d else d-1)-2*((k-1)/2)=d+1-k := by split <;> omega

-- The manuscript uses only off-root precedence edges. This formulation
-- establishes that removing root edges from the half-coordinate order
-- introduces no extra lattice points.
def OffHalf (E : Edges V) (c : Weights V) (k t : Int) (m h u : Potential V) : Prop :=
  Height E c h ∧ u none=0 ∧
  (∀ v, 0<=u v ∧ u v<=T k t-(if k%2=1 then Par k (m v) (h v) else 0)) ∧
  (∀ a b : V, Tight E c h (some a) (some b) → u (some a)<u (some b) ∨
    (u (some a)=u (some b) ∧ Par k (m (some a)) (h (some a))=0))

theorem offhalf_equiv (E : Edges V) (c : Weights V) (k t : Int) (m h u : Potential V)
    (hc : Slack E c k m) : Half E c k t m h u ↔ OffHalf E c k t m h u := by
  constructor
  · intro h'; exact ⟨h'.1,h'.2.1,h'.2.2.1,fun a b he=>h'.2.2.2 _ _ he.1 he.2⟩
  · intro h'
    refine ⟨h'.1,h'.2.1,h'.2.2.1,?_⟩
    intro a b he ht
    cases a with
    | none =>
      cases b with
      | none =>
        have hp := tight_parity k _ _ _ _ _ (hc.2 _ _ he) ht
        exact False.elim (hp rfl)
      | some v =>
        have hb := h'.2.2.1 (some v)
        have hp : Par k (m none) (h none)=0 := by rw [hc.1,h'.1.1]; simp [Par]
        rw [h'.2.1,hp]
        omega
    | some a =>
      cases b with
      | none =>
        have hb := h'.1.2.2 a he
        rw [h'.1.1] at ht
        omega
      | some b => exact h'.2.2.2 a b ⟨he,ht⟩

-- A symmetric graph's directed difference inequalities are exactly its
-- undirected two-sided Lipschitz inequalities in the root lattice.
def PolarLip (E : Edges V) (t : Int) (f : Potential V) : Prop :=
  f none=0 ∧ ∀ a b, E a b → -t<=f a-f b ∧ f a-f b<=t

theorem polar_slack (E : Edges V) : Slack E (fun _ _=>1) 1 (fun _=>0) := by
  constructor
  · rfl
  · intros; rfl

theorem polar_equiv (E : Edges V) (sym : ∀ a b, E a b → E b a) (t : Int) (f : Potential V) :
    PolarLip E t f ↔ Lip E (fun _ _=>1) t f := by
  constructor
  · intro hp; exact ⟨hp.1,fun a b he=>by simpa using (hp.2 a b he).2⟩
  · intro hp
    refine ⟨hp.1,?_⟩
    intro a b he
    have h1 := hp.2 a b he
    have h2 := hp.2 b a (sym a b he)
    simp at h1 h2
    omega

-- The poset on the non-root vertices is acyclic: the integer rank
-- strictly decreases on every tight edge.
theorem offroot_acyclic (E : Edges V) (c : Weights V) (k : Int) (m h : Potential V)
    (hc : Slack E c k m) (a : V) :
    ¬ Reach (fun a b : V=>Tight E c h (some a) (some b)) a a := by
  intro hr
  have hp : ∀ a b : V, Tight E c h (some a) (some b) →
      -Rank k (m (some a)) (h (some a)) < -Rank k (m (some b)) (h (some b)) := by
    intro a b he
    have ht := rank_tight k _ _ _ _ _ (hc.2 _ _ he.1) he.2
    omega
  exact Int.lt_irrefl _ (reach_order _ (fun v : V=>-Rank k (m (some v)) (h (some v))) hp hr)

theorem offroot_run_antichain (E : Edges V) (c : Weights V) (k : Int) (m h : Potential V)
    (hc : Slack E c k m) (pos : V → Int)
    (hp : ∀ a b, Tight E c h (some a) (some b) → pos a<pos b)
    (lo hi p : Int) (hrun : ∀ v, lo<=pos v → pos v<=hi → Par k (m (some v)) (h (some v))=p)
    (a b : V) (ha : lo<=pos a ∧ pos a<=hi) (hb : lo<=pos b ∧ pos b<=hi) :
    ¬ Reach (fun a b : V=>Tight E c h (some a) (some b)) a b := by
  intro hr
  have hpa := hrun a ha.1 ha.2
  have hpb := hrun b hb.1 hb.2
  cases hr with
  | edge he=>exact tight_parity k _ _ _ _ _ (hc.2 _ _ he.1) he.2 (hpa.trans hpb.symm)
  | @step _ v _ he tail=>
    have hav := hp a v he
    have hvb := reach_order _ pos hp tail
    have hpv := hrun v (by omega) (by omega)
    exact tight_parity k _ _ _ _ _ (hc.2 _ _ he.1) he.2 (hpa.trans hpv.symm)

-- Sorting by (half-value, label) gives a genuine total order on distinct
-- labels. A forced tight precedence is weak exactly in the even-to-odd case.
def KeyLE (u l : V → Int) (a b : V) : Prop := u a<u b ∨ (u a=u b ∧ l a<=l b)

theorem key_trans (u l : V → Int) (a b c : V)
    (hab : KeyLE u l a b) (hbc : KeyLE u l b c) : KeyLE u l a c := by
  unfold KeyLE at *; omega

theorem key_total (u l : V → Int) (a b : V) : KeyLE u l a b ∨ KeyLE u l b a := by
  unfold KeyLE; omega

theorem key_antisymm (u l : V → Int) (hinj : ∀ a b, l a=l b → a=b)
    (a b : V) (hab : KeyLE u l a b) (hba : KeyLE u l b a) : a=b := by
  apply hinj; unfold KeyLE at *; omega

theorem tight_key_iff (u l : V → Int) (a b : V) (p r : Int)
    (hp : p=0 ∨ p=1) (hr : r=0 ∨ r=1) (hpr : p≠r)
    (hl : (l a<=l b ↔ p=0)) :
    KeyLE u l a b ↔ 2*u a+p<2*u b+r := by
  rw [half_edge _ _ _ _ hp hr hpr]
  unfold KeyLE; rw [hl]

-- Exact gap-shift bijection: the forced strict descents cost precisely
-- the sum of their gap minima. This applies to any list of minima,
-- including the first and last gaps in the Ehrhart counting argument.
inductive GapBounds : List Nat → List Nat → Prop where
  | nil : GapBounds [] []
  | cons {r g : Nat} {rs gs : List Nat} : r<=g → GapBounds rs gs → GapBounds (r::rs) (g::gs)

def gapSubtract (rs gs : List Nat) : List Nat := List.zipWith (fun r g=>g-r) rs gs
def gapAdd (rs gs : List Nat) : List Nat := List.zipWith (·+·) rs gs

theorem gapSubtract_spec {rs gs : List Nat} (h : GapBounds rs gs) :
    (gapSubtract rs gs).length=rs.length ∧ (gapSubtract rs gs).sum+rs.sum=gs.sum ∧
      gapAdd rs (gapSubtract rs gs)=gs := by
  induction h with
  | nil => simp [gapSubtract,gapAdd]
  | @cons r g rs gs hle hb ih =>
    rcases ih with ⟨hl,hs,hi⟩
    refine ⟨?_,?_,?_⟩
    · simp [gapSubtract] at hl |-; exact hl
    · simp [gapSubtract,List.sum_cons] at hs ⊢; omega
    · simp [gapSubtract,gapAdd]; constructor
      · omega
      · exact hi

theorem gapAdd_spec (rs gs : List Nat) (hl : rs.length=gs.length) :
    GapBounds rs (gapAdd rs gs) ∧ (gapAdd rs gs).sum=rs.sum+gs.sum ∧
      gapSubtract rs (gapAdd rs gs)=gs := by
  induction rs generalizing gs with
  | nil =>
    have he : gs=[] := List.length_eq_zero_iff.mp (by simpa using hl.symm)
    subst gs; exact ⟨.nil,rfl,rfl⟩
  | cons r rs ih =>
    cases gs with
    | nil => simp at hl
    | cons g gs =>
      have hlen : rs.length=gs.length := by simpa using hl
      rcases ih gs hlen with ⟨hb,hs,hi⟩
      refine ⟨?_,?_,?_⟩
      · exact .cons (Nat.le_add_right r g) hb
      · simp [gapAdd,List.sum_cons] at hs ⊢; omega
      · simp [gapSubtract,gapAdd]; exact hi

def ForcedGaps (rs : List Nat) (N : Nat) := {gs : List Nat // GapBounds rs gs ∧ gs.sum=N}
def FreeGaps (n N : Nat) := {gs : List Nat // gs.length=n ∧ gs.sum=N}

def stripGaps (rs : List Nat) (N : Nat) : ForcedGaps rs N → FreeGaps rs.length (N-rs.sum) :=
  fun gs => ⟨gapSubtract rs gs.val, (gapSubtract_spec gs.property.1).1, by
    have hs := (gapSubtract_spec gs.property.1).2.1
    have ht := gs.property.2
    omega⟩

def fillGaps (rs : List Nat) (N : Nat) (hN : rs.sum<=N) :
    FreeGaps rs.length (N-rs.sum) → ForcedGaps rs N :=
  fun gs => ⟨gapAdd rs gs.val,(gapAdd_spec rs gs.val gs.property.1.symm).1,by
    have hs := (gapAdd_spec rs gs.val gs.property.1.symm).2.1
    have ht := gs.property.2; omega⟩

theorem gap_left (rs : List Nat) (N : Nat) (hN : rs.sum<=N) (g : ForcedGaps rs N) :
    fillGaps rs N hN (stripGaps rs N g)=g := by
  apply Subtype.ext; exact (gapSubtract_spec g.property.1).2.2

theorem gap_right (rs : List Nat) (N : Nat) (hN : rs.sum<=N) (g : FreeGaps rs.length (N-rs.sum)) :
    stripGaps rs N (fillGaps rs N hN g)=g := by
  apply Subtype.ext; exact (gapAdd_spec rs g.val g.property.1.symm).2.2

theorem gap_impossible (rs : List Nat) (N : Nat) (hN : N<rs.sum) (g : ForcedGaps rs N) : False := by
  have hs := (gapSubtract_spec g.property.1).2.1
  have ht := g.property.2
  omega

#print axioms shifted_edge
#print axioms quotient_edge
#print axioms parity_equiv
#print axioms rank_tight
#print axioms tight_parity
#print axioms half_bounds
#print axioms root_out
#print axioms root_in
#print axioms inverse_left
#print axioms inverse_right
#print axioms complement_height
#print axioms complement_inverse
#print axioms complement_parity
#print axioms complement_tight
#print axioms reflect_lip
#print axioms negative_infeasible
#print axioms run_antichain
#print axioms reorder_runs
#print axioms reverse_tight_extension
#print axioms endpoint_bound
#print axioms odd_center
#print axioms odd_low
#print axioms odd_high
#print axioms even_ends_same
#print axioms even_ends_different
#print axioms final_degree
#print axioms offhalf_equiv
#print axioms polar_slack
#print axioms polar_equiv
#print axioms offroot_acyclic
#print axioms offroot_run_antichain
#print axioms key_trans
#print axioms key_total
#print axioms key_antisymm
#print axioms tight_key_iff
#print axioms gap_left
#print axioms gap_right
#print axioms gap_impossible
end GorensteinAlcoved101
