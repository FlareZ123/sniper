import Std

namespace Carousel5

/-- Congruence is preserved by adding the same number. -/
theorem add_congr (n a b c : Nat) (h : a % n = b % n) :
    (a+c)%n = (b+c)%n := by
  rw [Nat.add_mod a, Nat.add_mod b, h]

/-- Cancellation for addition modulo n, without any field assumption. -/
theorem add_cancel_mod (n a b c : Nat) (h : (a+c)%n = (b+c)%n) :
    a%n = b%n := by
  obtain ⟨u,v,hh⟩ := Nat.mod_eq_mod_iff.mp h
  apply Nat.mod_eq_mod_iff.mpr
  exact ⟨u,v, by omega⟩

/-- A coprime multiplier is injective on the canonical residue interval. -/
theorem coprime_mul_inj (t s x y : Nat) (_ht : 0 < t)
    (hc : Nat.Coprime t s) (hx : x<t) (hy : y<t)
    (h : (s*x)%t = (s*y)%t) : x=y := by
  have aux (a b : Nat) (ha : a≤b) (hb : b<t)
      (he : (s*a)%t = (s*b)%t) : a=b := by
    have he' : s*b = s*a + s*(b-a) := by
      rw [← Nat.mul_add, Nat.add_sub_of_le ha]
    rw [he'] at he
    have hh : (s*(b-a))%t = 0 := by
      apply add_cancel_mod t (s*(b-a)) 0 (s*a)
      simpa [Nat.add_comm] using he.symm
    have hd : t ∣ b-a := hc.dvd_of_dvd_mul_left (Nat.dvd_of_mod_eq_zero hh)
    have hz : (b-a)%t = b-a := Nat.mod_eq_of_lt (by omega)
    rw [Nat.mod_eq_zero_of_dvd hd] at hz
    omega
  by_cases hxy : x≤y
  · exact aux x y hxy hy h
  · exact (aux y x (by omega) hx h.symm).symm

/-- Bounded injections on a finite initial segment are onto. -/
theorem bounded_inj_onto (n : Nat) (f : Nat → Nat)
    (hb : ∀ i<n, f i<n) (hi : ∀ i<n, ∀ j<n, f i=f j → i=j) :
    ∀ x<n, ∃ i<n, f i=x := by
  intro x hx
  classical
  by_cases hn : ∃ i<n, f i=x
  · exact hn
  exfalso
  let l := (List.range n).map f
  have hnd : l.Nodup := by
    apply List.pairwise_iff_getElem.mpr
    intro i j hi' hj' hij
    simp only [l, List.length_map, List.length_range] at hi' hj'
    intro he
    have hf : f i = f j := by simpa [l] using he
    have := hi i hi' j hj' hf
    omega
  have hxn : x ∉ l := by
    intro hm
    obtain ⟨i,hi',he⟩ := List.mem_map.mp hm
    exact hn ⟨i, List.mem_range.mp hi', he⟩
  have hnd' : (x::l).Nodup := List.nodup_cons.mpr ⟨hxn,hnd⟩
  have hsub : ∀ a, a ∈ x::l → a ∈ List.range n := by
    intro a ha
    rcases List.mem_cons.mp ha with h | h
    · subst a; exact List.mem_range.mpr hx
    · obtain ⟨i,hi',rfl⟩ := List.mem_map.mp h
      exact List.mem_range.mpr (hb i (List.mem_range.mp hi'))
  have hlen := hnd'.length_le_of_subset hsub
  simp [l] at hlen
  omega

/-- The arithmetic content of the starter criterion. -/
structure Starter (n : Nat) where
  k : Nat
  kpos : 0 < k
  divides : k ∣ n
  d : Nat → Nat
  pref : Nat → Nat
  pref_zero : pref 0 = 0
  step : ∀ i<k, pref (i+1) = pref i + d i
  diff_bound : ∀ i<k, 0 < d i ∧ d i ≤ (n-1)/2
  diff_inj : ∀ i<k, ∀ j<k, d i = d j → i=j
  pref_inj : ∀ i<k, ∀ j<k, pref i % k = pref j % k → i=j
  gcd_sum : Nat.gcd (pref k) n = k

def Starter.vertex {n : Nat} (B : Starter n) (r l : Nat) : Nat :=
  (B.pref (l % B.k) + (l / B.k)*B.pref B.k + r) % n

/-- The sum and the ambient order have exactly the claimed common divisor. -/
theorem Starter.factor {n : Nat} (B : Starter n) :
    ∃ t s : Nat, n=B.k*t ∧ B.pref B.k=B.k*s ∧ Nat.Coprime t s := by
  obtain ⟨t,ht⟩ := B.divides
  have hdiv : B.k ∣ B.pref B.k := by
    have h := Nat.gcd_dvd_left (B.pref B.k) n
    rw [B.gcd_sum] at h
    exact h
  obtain ⟨s,hs⟩ := hdiv
  refine ⟨t,s,ht,hs,?_⟩
  have h := B.gcd_sum
  have h' : Nat.gcd (B.k*s) (B.k*t) = B.k := by
    calc
      _ = Nat.gcd (B.pref B.k) (B.k*t) := congrArg (fun x => Nat.gcd x (B.k*t)) hs.symm
      _ = Nat.gcd (B.pref B.k) n := congrArg (Nat.gcd (B.pref B.k)) ht.symm
      _ = B.k := h
  rw [Nat.gcd_mul_left] at h'
  apply Nat.Coprime.symm
  apply Nat.mul_left_cancel B.kpos
  simpa using h'

/-- Distinct positions of the lifted cyclic list give distinct vertices. -/
theorem Starter.vertex_inj {n : Nat} (B : Starter n) (r l l' : Nat)
    (hl : l<n) (hl' : l'<n)
    (h : B.vertex r l = B.vertex r l') : l=l' := by
  obtain ⟨t,s,ht,hs,hc⟩ := B.factor
  unfold Starter.vertex at h
  have h0 := add_cancel_mod n _ _ r h
  have hmod := congrArg (· % B.k) h0
  rw [Nat.mod_mod_of_dvd _ B.divides, Nat.mod_mod_of_dvd _ B.divides, hs] at hmod
  rw [show l / B.k * (B.k*s) = B.k * (l / B.k*s) by ac_rfl,
      show l' / B.k * (B.k*s) = B.k * (l' / B.k*s) by ac_rfl,
      Nat.add_mul_mod_self_left, Nat.add_mul_mod_self_left] at hmod
  have hi := B.pref_inj (l%B.k) (Nat.mod_lt _ B.kpos) (l'%B.k) (Nat.mod_lt _ B.kpos) hmod
  rw [hi, hs, Nat.add_comm (B.pref _), Nat.add_comm (B.pref _)] at h0
  have hj := add_cancel_mod n _ _ _ h0
  have hj0 : l/B.k * (B.k*s) % (B.k*t) = l'/B.k * (B.k*s) % (B.k*t) := by
    calc
      _ = l/B.k * (B.k*s) % n := congrArg (fun x => l/B.k * (B.k*s) % x) ht.symm
      _ = l'/B.k * (B.k*s) % n := hj
      _ = _ := congrArg (fun x => l'/B.k * (B.k*s) % x) ht
  rw [show l/B.k * (B.k*s) = B.k*(s*(l/B.k)) by ac_rfl,
      show l'/B.k * (B.k*s) = B.k*(s*(l'/B.k)) by ac_rfl,
      Nat.mul_mod_mul_left, Nat.mul_mod_mul_left] at hj0
  have hj' := Nat.mul_left_cancel B.kpos hj0
  have hlt : l/B.k < t := by
    apply (Nat.div_lt_iff_lt_mul B.kpos).mpr
    rw [Nat.mul_comm, ← ht]
    exact hl
  have hlt' : l'/B.k < t := by
    apply (Nat.div_lt_iff_lt_mul B.kpos).mpr
    rw [Nat.mul_comm, ← ht]
    exact hl'
  have he := coprime_mul_inj t s (l/B.k) (l'/B.k) (Nat.zero_lt_of_lt hlt) hc hlt hlt' hj'
  have H := Nat.mod_add_div l B.k
  have H' := Nat.mod_add_div l' B.k
  rw [hi,he] at H
  omega

/-- Every vertex is visited, not merely distinctness of the path. -/
theorem Starter.vertex_onto {n : Nat} (B : Starter n) (hn : 0<n) (r x : Nat) (hx : x<n) :
    ∃ l<n, B.vertex r l=x :=
  bounded_inj_onto n (B.vertex r) (fun _ _ => Nat.mod_lt _ hn)
    (fun l hl l' hl' h => B.vertex_inj r l l' hl hl' h) x hx

/-- The actual next-vertex relation; in particular each edge uses the prescribed difference. -/
theorem Starter.vertex_succ {n : Nat} (B : Starter n) (r l : Nat) :
    B.vertex r (l+1) = (B.vertex r l + B.d (l%B.k))%n := by
  let i := l%B.k
  let j := l/B.k
  have hi : i < B.k := Nat.mod_lt _ B.kpos
  have hl : l+1 = (i+1)+B.k*j := by
    have H := Nat.mod_add_div l B.k
    change i+B.k*j=l at H
    omega
  unfold Starter.vertex
  have he : l%B.k=i := rfl
  have hd : l/B.k=j := rfl
  rw [he,hd]
  have hm : (l+1)%B.k=(i+1)%B.k := by rw [hl,Nat.add_mul_mod_self_left]
  have hd' : (l+1)/B.k=(i+1)/B.k+j := by rw [hl,Nat.add_mul_div_left _ _ B.kpos]
  rw [Nat.mod_add_mod (B.pref i+j*B.pref B.k+r) n (B.d i), hm,hd']
  by_cases hic : i+1<B.k
  · rw [Nat.mod_eq_of_lt hic, Nat.div_eq_of_lt hic, Nat.zero_add, B.step i hi]
    congr 1
    omega
  · have H : i+1=B.k := by omega
    rw [H, Nat.mod_self, Nat.div_self B.kpos, B.pref_zero, Nat.zero_add, Nat.add_mul, Nat.one_mul]
    have hlast := B.step i hi
    rw [H] at hlast
    congr 1
    omega

/-- Periodicity by a whole ambient cycle. -/
theorem Starter.vertex_period {n : Nat} (B : Starter n) (r l : Nat) :
    B.vertex r (l+n) = B.vertex r l := by
  obtain ⟨t,ht⟩ := B.divides
  have hdiv : B.k ∣ B.pref B.k := by
    have h := Nat.gcd_dvd_left (B.pref B.k) n
    rw [B.gcd_sum] at h; exact h
  obtain ⟨s,hs⟩ := hdiv
  have hm : (l+n)%B.k = l%B.k := by
    calc
      _ = (l+B.k*t)%B.k := congrArg (fun x => (l+x)%B.k) ht
      _ = _ := Nat.add_mul_mod_self_left _ _ _
  have hd : (l+n)/B.k=l/B.k+t := by
    calc
      _ = (l+B.k*t)/B.k := congrArg (fun x => (l+x)/B.k) ht
      _ = _ := Nat.add_mul_div_left _ _ B.kpos
  have hsum : t*B.pref B.k = n*s := by
    rw [hs]
    calc
      _ = (B.k*t)*s := by ac_rfl
      _ = n*s := congrArg (·*s) ht.symm
  unfold Starter.vertex
  rw [hm,hd,Nat.add_mul,hsum]
  rw [show B.pref (l%B.k)+(l/B.k*B.pref B.k+n*s)+r =
      B.pref (l%B.k)+l/B.k*B.pref B.k+r+n*s by ac_rfl]
  exact Nat.add_mul_mod_self_left _ _ _

/-- Translation of a lifted cycle by one is translation of its offset. -/
theorem Starter.vertex_translate {n : Nat} (B : Starter n) (r l : Nat) :
    B.vertex (r+1) l = (B.vertex r l+1)%n := by
  unfold Starter.vertex
  rw [← Nat.add_assoc, Nat.mod_add_mod]

/-- Offset k is the same cycle as offset zero, with a rotation of the vertex list. -/
theorem Starter.rotate_offset {n : Nat} (B : Starter n) (hn : 0<n) :
    ∃ a : Nat, ∀ l, B.vertex B.k l = B.vertex 0 (l+a) := by
  obtain ⟨t,s,ht,hs,hc⟩ := B.factor
  have htp : 0<t := by
    by_cases hz : t=0
    · rw [hz,Nat.mul_zero] at ht; omega
    · omega
  obtain ⟨j,hj,hjs⟩ := bounded_inj_onto t (fun j => (s*j)%t)
    (fun _ _ => Nat.mod_lt _ htp)
    (fun x hx y hy he => coprime_mul_inj t s x y htp hc hx hy he)
    (1%t) (Nat.mod_lt _ htp)
  refine ⟨B.k*j, fun l => ?_⟩
  have hm : (l+B.k*j)%B.k=l%B.k := Nat.add_mul_mod_self_left _ _ _
  have hd : (l+B.k*j)/B.k=l/B.k+j := Nat.add_mul_div_left _ _ B.kpos
  unfold Starter.vertex
  rw [hm,hd,Nat.add_mul,Nat.add_zero]
  have hmul : (j*B.pref B.k)%n=B.k%n := by
    rw [hs]
    calc
      _ = (B.k*(s*j))%n := by congr 1; ac_rfl
      _ = (B.k*(s*j))%(B.k*t) := congrArg (fun x => B.k*(s*j)%x) ht
      _ = B.k*((s*j)%t) := Nat.mul_mod_mul_left _ _ _
      _ = B.k*(1%t) := congrArg (B.k*·) hjs
      _ = (B.k*1)%(B.k*t) := (Nat.mul_mod_mul_left _ _ _).symm
      _ = B.k%n := by rw [Nat.mul_one]; exact congrArg (B.k%·) ht.symm
  rw [← Nat.add_assoc]
  exact Nat.add_mod_eq_add_mod_left (B.pref (l%B.k)+l/B.k*B.pref B.k) hmul.symm

/-- The residue of a vertex in the lift identifies its position in the starter,
    shifted by the cycle's offset. -/
theorem Starter.vertex_mod_k {n : Nat} (B : Starter n) (r l : Nat) :
    B.vertex r l % B.k = (B.pref (l%B.k)+r)%B.k := by
  have hdiv : B.k ∣ B.pref B.k := by
    have h := Nat.gcd_dvd_left (B.pref B.k) n
    rw [B.gcd_sum] at h; exact h
  obtain ⟨s,hs⟩ := hdiv
  unfold Starter.vertex
  rw [Nat.mod_mod_of_dvd _ B.divides,hs]
  rw [show B.pref (l%B.k)+l/B.k*(B.k*s)+r =
      B.pref (l%B.k)+r+B.k*(l/B.k*s) by ac_rfl]
  exact Nat.add_mul_mod_self_left _ _ _

/-- For a fixed position in the starter and any starting vertex x, exactly one
    offset cycle contains that directed difference from x. -/
theorem Starter.arc_cover {n : Nat} (B : Starter n) (hn : 0<n) (i x : Nat)
    (hi : i<B.k) (hx : x<n) :
    ∃ r<B.k, ∃ l<n, l%B.k=i ∧ B.vertex r l=x := by
  obtain ⟨r,hr,hrr⟩ := bounded_inj_onto B.k (fun a => (B.pref i+a)%B.k)
    (fun _ _ => Nat.mod_lt _ B.kpos) (fun a ha b hb h => by
      have hh := add_cancel_mod B.k a b (B.pref i) (by simpa [Nat.add_comm] using h)
      simpa [Nat.mod_eq_of_lt ha,Nat.mod_eq_of_lt hb] using hh)
    (x%B.k) (Nat.mod_lt _ B.kpos)
  obtain ⟨l,hl,hv⟩ := B.vertex_onto hn r x hx
  refine ⟨r,hr,l,hl,?_,hv⟩
  apply B.pref_inj (l%B.k) (Nat.mod_lt _ B.kpos) i hi
  have h := B.vertex_mod_k r l
  rw [hv,← hrr] at h
  exact add_cancel_mod B.k _ _ r h.symm

theorem Starter.arc_unique {n : Nat} (B : Starter n) (r r' l l' : Nat)
    (hr : r<B.k) (hr' : r'<B.k) (hl : l<n) (hl' : l'<n)
    (hi : l%B.k=l'%B.k) (hx : B.vertex r l=B.vertex r' l') : r=r' ∧ l=l' := by
  have h := congrArg (·%B.k) hx
  rw [B.vertex_mod_k,B.vertex_mod_k,hi] at h
  have hh := add_cancel_mod B.k r r' (B.pref (l'%B.k)) (by simpa [Nat.add_comm] using h)
  rw [Nat.mod_eq_of_lt hr,Nat.mod_eq_of_lt hr'] at hh
  subst r'
  exact ⟨rfl,B.vertex_inj r l l' hl hl' hx⟩

/-- Literal arcs of the carousel tournament on canonical residues. -/
def Arc (n x y : Nat) : Prop :=
  x<n ∧ y<n ∧ ∃ d, 0<d ∧ d≤(n-1)/2 ∧ y=(x+d)%n

/-- A directed Hamilton cycle, represented by an n-periodic vertex list.
    We explicitly require every vertex exactly once in the initial n positions. -/
def Hamilton (n : Nat) (C : Nat → Nat) : Prop :=
  (∀ l, C l<n) ∧ (∀ l, C (l+n)=C l) ∧
  (∀ l<n, ∀ l'<n, C l=C l' → l=l') ∧
  (∀ x<n, ∃ l<n, C l=x) ∧
  (∀ l, Arc n (C l) (C (l+1)))

def EdgeOf (n : Nat) (C : Nat → Nat) (x y : Nat) : Prop :=
  ∃ l<n, C l=x ∧ C (l+1)=y

/-- An edge partition into Hamilton cycles, closed under +1 modulo n up to
    cyclic rotation of the vertex list. Uniqueness is actual cycle-index
    uniqueness, so duplicate copies of a cycle are excluded. -/
def CyclicDecomposition (n : Nat) {I : Type} (C : I → Nat → Nat) : Prop :=
  (∀ c, Hamilton n (C c)) ∧
  (∀ x y, Arc n x y → ∃ c, EdgeOf n (C c) x y ∧
      ∀ c', EdgeOf n (C c') x y → c'=c) ∧
  (∀ c, ∃ c' a, ∀ l, (C c l+1)%n=C c' (l+a))

/-- Each individual lifted cycle is literally a Hamilton cycle. -/
theorem Starter.hamilton {n : Nat} (B : Starter n) (hn : 0<n) (r : Nat) :
    Hamilton n (B.vertex r) := by
  refine ⟨fun _ => Nat.mod_lt _ hn, B.vertex_period r, (fun l hl l' hl' h => B.vertex_inj r l l' hl hl' h),
      B.vertex_onto hn r, fun l => ?_⟩
  have h := B.diff_bound (l%B.k) (Nat.mod_lt _ B.kpos)
  exact ⟨Nat.mod_lt _ hn,Nat.mod_lt _ hn,B.d (l%B.k),h.1,h.2,B.vertex_succ r l⟩

/-- One starter for each member of a partition of the positive differences.
    The index type may be any finite type; the condition itself bounds the
    number of used indices because every starter is nonempty and disjoint. -/
structure StarterPartition (n : Nat) where
  I : Type
  block : I → Starter n
  covers : ∀ d, 0<d → d≤(n-1)/2 → ∃ b, ∃ i<(block b).k, (block b).d i=d
  disjoint : ∀ b b' : I, ∀ i<(block b).k, ∀ i'<(block b').k,
    (block b).d i=(block b').d i' → b=b'

def StarterPartition.CycleIndex {n : Nat} (P : StarterPartition n) :=
  Sigma fun b : P.I => Fin (P.block b).k

def StarterPartition.cycle {n : Nat} (P : StarterPartition n) (c : P.CycleIndex) : Nat → Nat :=
  (P.block c.1).vertex c.2.val

/-- Full starter-to-carousel equivalence, forward direction. All graph arcs,
    vertex visits, closure under translation, and uniqueness are explicit. -/
theorem StarterPartition.decomposition {n : Nat} (P : StarterPartition n) (hn : 0<n) :
    CyclicDecomposition n P.cycle := by
  refine ⟨fun c => (P.block c.1).hamilton hn c.2.val, ?_, ?_⟩
  · intro x y hxy
    obtain ⟨hx,hy,d,hd,hd',hdy⟩ := hxy
    obtain ⟨b,i,hi,hdi⟩ := P.covers d hd hd'
    obtain ⟨r,hr,l,hl,hm,hv⟩ := (P.block b).arc_cover hn i x hi hx
    let c : P.CycleIndex := ⟨b,⟨r,hr⟩⟩
    have he : P.cycle c (l+1)=y := by
      change (P.block b).vertex r (l+1)=y
      rw [(P.block b).vertex_succ,hm,hv,hdi,hdy]
    refine ⟨c,⟨l,hl,hv,he⟩,?_⟩
    intro c' hc'
    rcases c' with ⟨b',r'⟩
    obtain ⟨l',hl',hv',he'⟩ := hc'
    change (P.block b').vertex r'.val l'=x at hv'
    change (P.block b').vertex r'.val (l'+1)=y at he'
    rw [(P.block b').vertex_succ,hv',hdy] at he'
    have hdmod : (P.block b').d (l'%(P.block b').k)%n=d%n :=
      add_cancel_mod n _ _ x (by simpa [Nat.add_comm] using he')
    have hbound := (P.block b').diff_bound (l'%(P.block b').k)
      (Nat.mod_lt _ (P.block b').kpos)
    rw [Nat.mod_eq_of_lt (by omega : (P.block b').d (l'%(P.block b').k)<n),
      Nat.mod_eq_of_lt (by omega : d<n)] at hdmod
    have hbb := P.disjoint b' b (l'%(P.block b').k) (Nat.mod_lt _ (P.block b').kpos) i hi
      (hdmod.trans hdi.symm)
    subst b'
    have hii := (P.block b).diff_inj (l'%(P.block b).k) (Nat.mod_lt _ (P.block b).kpos) i hi
      (hdmod.trans hdi.symm)
    have ⟨hrr,_⟩ := (P.block b).arc_unique r'.val r l' l r'.isLt hr hl' hl
      (hii.trans hm.symm) (hv'.trans hv.symm)
    have hrf : r'=(⟨r,hr⟩ : Fin (P.block b).k) := Fin.ext hrr
    subst r'
    rfl
  · intro c
    rcases c with ⟨b,r⟩
    by_cases h : r.val+1 < (P.block b).k
    · refine ⟨⟨b,⟨r.val+1,h⟩⟩,0,fun l => ?_⟩
      simpa [StarterPartition.cycle] using ((P.block b).vertex_translate r.val l).symm
    · have h' : r.val+1=(P.block b).k := by have := r.isLt; omega
      obtain ⟨a,ha⟩ := (P.block b).rotate_offset hn
      refine ⟨⟨b,⟨0,(P.block b).kpos⟩⟩,a,fun l => ?_⟩
      change ((P.block b).vertex r.val l+1)%n=(P.block b).vertex 0 (l+a)
      rw [← (P.block b).vertex_translate,h',ha]

#print axioms StarterPartition.decomposition
#print axioms Starter.arc_cover
#print axioms Starter.rotate_offset

/-- The list of literal partial sums used by the existing certificate format. -/
def partials (B : List Nat) : List Nat := (B.scanl (· + ·) 0).dropLast

def ValidList (n : Nat) (B : List Nat) : Prop :=
  0<B.length ∧ n % B.length=0 ∧ Nat.gcd B.sum n=B.length ∧
  B.Nodup ∧ ((partials B).map (· % B.length)).Nodup ∧
  ∀ d ∈ B, 0<d ∧ d≤(n-1)/2

theorem partials_length (B : List Nat) : (partials B).length=B.length := by
  simp [partials]

theorem partial_at (B : List Nat) (i : Nat) (hi : i<B.length) :
    (partials B).getD i 0 = (B.take i).sum := by
  unfold partials
  have h : i<(B.scanl (· + ·) 0).dropLast.length := by simpa using hi
  rw [← List.getElem_eq_getD 0 (h:=h),List.getElem_dropLast,List.getElem_scanl,List.sum_eq_foldl]

/-- The certificate predicate is sufficient for the actual starter structure. -/
def Starter.ofList {n : Nat} {B : List Nat} (h : ValidList n B) : Starter n where
  k := B.length
  kpos := h.1
  divides := Nat.dvd_of_mod_eq_zero h.2.1
  d := fun i => B.getD i 0
  pref := fun i => (B.take i).sum
  pref_zero := by simp
  step := by
    intro i hi
    rw [List.take_succ_eq_append_getElem hi,List.sum_append, List.sum_singleton,List.getElem_eq_getD 0]
  diff_bound := by
    intro i hi
    rw [← List.getElem_eq_getD 0 (h:=hi)]
    exact h.2.2.2.2.2 _ (List.getElem_mem hi)
  diff_inj := by
    intro i hi j hj he
    rw [← List.getElem_eq_getD 0 (h:=hi),← List.getElem_eq_getD 0 (h:=hj)] at he
    exact h.2.2.2.1.eq_of_getElem_eq hi hj he
  pref_inj := by
    intro i hi j hj he
    let L := (partials B).map (· % B.length)
    have hlen : L.length=B.length := by simp [L,partials_length]
    have hi' : i<L.length := by omega
    have hj' : j<L.length := by omega
    apply h.2.2.2.2.1.eq_of_getElem_eq hi' hj'
    change L[i]=L[j]
    rw [show L[i] = (B.take i).sum % B.length by
          simp only [L,List.getElem_map]; rw [List.getElem_eq_getD 0,partial_at B i hi],
        show L[j] = (B.take j).sum % B.length by
          simp only [L,List.getElem_map]; rw [List.getElem_eq_getD 0,partial_at B j hj]]
    exact he
  gcd_sum := by simpa using h.2.2.1

/-- A full certificate with singleton unit starters included. -/
def ValidPartition (n : Nat) (blocks : List (List Nat)) : Prop :=
  (∀ B ∈ blocks, ValidList n B) ∧ blocks.flatten.Nodup ∧
  (∀ d, 0<d → d≤(n-1)/2 → d∈blocks.flatten)

/-- Flat-list distinctness enforces cross-block disjointness even if the
    two selected list entries were syntactically identical. -/
theorem flat_disjoint {blocks : List (List Nat)} (h : blocks.flatten.Nodup)
    (i j : Nat) (hi : i<blocks.length) (hj : j<blocks.length)
    (x : Nat) (hxi : x∈blocks[i]) (hxj : x∈blocks[j]) : i=j := by
  have hp := List.pairwise_flatten.mp h
  by_cases hh : i<j
  · have H := List.pairwise_iff_getElem.mp hp.2 i j hi hj hh
    exact False.elim (H x hxi x hxj rfl)
  · by_cases hh' : j<i
    · have H := List.pairwise_iff_getElem.mp hp.2 j i hj hi hh'
      exact False.elim (H x hxj x hxi rfl)
    · omega

/-- Construct the partition from a literal finite list of valid blocks. -/
def StarterPartition.ofLists {n : Nat} {blocks : List (List Nat)}
    (h : ValidPartition n blocks) : StarterPartition n where
  I := Fin blocks.length
  block := fun i => Starter.ofList (h.1 _ (List.getElem_mem i.isLt))
  covers := by
    intro d hd hd'
    obtain ⟨B,hB,hdB⟩ := List.mem_flatten.mp (h.2.2 d hd hd')
    obtain ⟨i,hi,he⟩ := List.getElem_of_mem hB
    obtain ⟨j,hj,hje⟩ := List.getElem_of_mem hdB
    refine ⟨⟨i,hi⟩,j,?_,?_⟩
    · change j<blocks[i].length
      simpa [he] using hj
    · change blocks[i].getD j 0=d
      rw [he,← List.getElem_eq_getD 0 (h:=hj)]
      exact hje
  disjoint := by
    intro b b' i hi j hj he
    change i<blocks[b.val].length at hi
    change j<blocks[b'.val].length at hj
    change blocks[b.val].getD i 0=blocks[b'.val].getD j 0 at he
    rw [← List.getElem_eq_getD 0 (h:=hi),← List.getElem_eq_getD 0 (h:=hj)] at he
    apply Fin.ext
    apply flat_disjoint h.2.1 b.val b'.val b.isLt b'.isLt blocks[b.val][i]
    · exact List.getElem_mem hi
    · rw [he]; exact List.getElem_mem hj

/-- Graph-level soundness of any full literal starter-partition certificate. -/
theorem literal_decomposition {n : Nat} (hn : 0<n) {blocks : List (List Nat)}
    (h : ValidPartition n blocks) :
    CyclicDecomposition n (StarterPartition.ofLists h).cycle :=
  (StarterPartition.ofLists h).decomposition hn

#print axioms literal_decomposition

end Carousel5
