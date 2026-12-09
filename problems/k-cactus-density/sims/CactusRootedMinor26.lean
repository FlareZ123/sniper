import Std

namespace CactusRootedMinor26

/-- An actual adjacency walk on a vertex list (the empty list is allowed here). -/
def Chain {V : Type} (R : V → V → Prop) : List V → Prop
  | [] => True
  | [_] => True
  | x :: y :: xs => R x y ∧ Chain R (y :: xs)

/-- A simple, oriented path between specified vertices. -/
def Path {V : Type} (R : V → V → Prop) (s t : V) (p : List V) : Prop :=
  p.head? = some s ∧ p.getLast? = some t ∧ p.Nodup ∧ Chain R p

/-- Concatenation when the two end vertices are adjacent and the lists disjoint. -/
theorem chain_append_edge {V : Type} (R : V → V → Prop)
    {p q : List V} {u v : V} (hp : Chain R p) (hq : Chain R q)
    (hu : p.getLast? = some u) (hv : q.head? = some v) (he : R u v) :
    Chain R (p ++ q) := by
  induction p with
  | nil => simp at hu
  | cons a p ih =>
    cases p with
    | nil =>
      have hau : a = u := by simpa using hu
      obtain ⟨qs, rfl⟩ := List.head?_eq_some_iff.mp hv
      simpa [Chain, hau] using And.intro he hq
    | cons b ps =>
      have hpr : R a b ∧ Chain R (b :: ps) := hp
      have ht : (b :: ps).getLast? = some u := by simpa using hu
      exact ⟨hpr.1, ih hpr.2 ht⟩

/-- Paths concatenate without a repeated vertex, preserving their endpoints. -/
theorem path_append_edge {V : Type} (R : V → V → Prop)
    {p q : List V} {s u v t : V} (hp : Path R s u p) (hq : Path R v t q)
    (he : R u v) (disj : ∀ a ∈ p, ∀ b ∈ q, a ≠ b) :
    Path R s t (p ++ q) := by
  rcases hp with ⟨hps, hpu, hpn, hpc⟩
  rcases hq with ⟨hqv, hqt, hqn, hqc⟩
  refine ⟨?_, ?_, List.nodup_append.mpr ⟨hpn,hqn,disj⟩,
    chain_append_edge R hpc hqc hpu hqv he⟩
  · simp [List.head?_append, hps]
  · simp [List.getLast?_append, hqt]

/-- The nonempty initial constant run can be decoded; the other labels exclude it. -/
theorem decode_const_prefix (lab : Nat → Nat) (i : Nat) (p q : List Nat)
    (hp : p ≠ []) (hc : ∀ x ∈ p, lab x = i)
    (hnot : ∀ x ∈ q, lab x ≠ i) :
    ((p ++ q).map lab).eraseDups = i :: (q.map lab).eraseDups := by
  cases p with
  | nil => contradiction
  | cons a as =>
    have hai : lab a = i := hc a (by simp)
    have hfa : ((as.map lab).filter fun b => !b == i) = [] := by
      apply List.filter_eq_nil_iff.mpr
      intro b hb
      obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hb
      simp [hc x (by simp [hx])]
    have hfq : ((q.map lab).filter fun b => !b == i) = q.map lab := by
      apply List.filter_eq_self.mpr
      intro b hb
      obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hb
      simp [hnot x hx]
    simp only [List.cons_append, List.map_cons, hai, List.map_append,
      List.eraseDups_cons, List.filter_append, hfa, hfq, List.nil_append]

/-- A branch model only assumes connected fibres for its given actual adjacency. -/
def FibresConnected (adj : Nat → Nat → Prop) (lab : Nat → Nat) : Prop :=
  ∀ s t, lab s = lab t → ∃ p, Path adj s t p ∧ ∀ x ∈ p, lab x = lab s

def ModelEdge (adj : Nat → Nat → Prop) (lab : Nat → Nat) (i j : Nat) : Prop :=
  ∃ x y, lab x = i ∧ lab y = j ∧ adj x y

/-- Literal simple paths in a contracted graph lift to simple paths in the host.
The decoder proves that different simple label sequences give different paths. -/
theorem lift_minor_path (adj : Nat → Nat → Prop) (lab : Nat → Nat)
    (hc : FibresConnected adj lab) {labels : List Nat} {s t : Nat}
    (h : Path (ModelEdge adj lab) (lab s) (lab t) labels) :
    ∃ p, Path adj s t p ∧ (∀ x ∈ p, lab x ∈ labels) ∧
      (p.map lab).eraseDups = labels := by
  induction labels generalizing s with
  | nil => simp [Path] at h
  | cons i is ih =>
    rcases h with ⟨hfirst,hlast,hn,hchain⟩
    have hi : i = lab s := by simpa using hfirst
    cases is with
    | nil =>
      have hit : i = lab t := by simpa using hlast
      obtain ⟨p,hp,hpl⟩ := hc s t (hi.symm.trans hit)
      refine ⟨p,hp,?_,?_⟩
      · intro x hx
        simp [hpl x hx,hi]
      · have hpne : p ≠ [] := by
          intro he; simp [Path, he] at hp
        simpa [hi] using decode_const_prefix lab (lab s) p [] hpne hpl (by simp)
    | cons j js =>
      have hnd := List.nodup_cons.mp hn
      have hcstep : ModelEdge adj lab i j ∧ Chain (ModelEdge adj lab) (j::js) := hchain
      obtain ⟨u,v,hu,hv,he⟩ := hcstep.1
      obtain ⟨p,hp,hpl⟩ := hc s u (hi.symm.trans hu.symm)
      have htail : Path (ModelEdge adj lab) (lab v) (lab t) (j::js) := by
        refine ⟨?_,?_,hnd.2,hcstep.2⟩
        · simp [hv]
        · simpa using hlast
      obtain ⟨q,hq,hql,hdec⟩ := ih htail
      have hni : ∀ x ∈ q, lab x ≠ lab s := by
        intro x hx hxe
        apply hnd.1
        simpa [hi,hxe] using hql x hx
      have hdisj : ∀ a ∈ p, ∀ b ∈ q, a ≠ b := by
        intro a ha b hb hab
        exact hni b hb (by rw [← hab, hpl a ha])
      refine ⟨p++q,path_append_edge adj hp hq he hdisj,?_,?_⟩
      · intro x hx
        rcases List.mem_append.mp hx with hx | hx
        · simp [hpl x hx,hi]
        · exact List.mem_cons_of_mem _ (hql x hx)
      · have hpne : p ≠ [] := by
          intro he'; simp [Path, he'] at hp
        rw [decode_const_prefix lab (lab s) p q hpne hpl hni,hdec,hi]

/-- The selected links from a split branch tree have distinct opposite labels.
The two sides are connected and contain selected link endpoints; in a minimal
terminal-spanning tree these are the two components of a cut edge. -/
theorem split_tree_ports (adj : Nat → Nat → Prop) (lab : Nat → Nat)
    (left right : Nat → Prop) (port : Nat → Nat → Prop)
    (i s t : Nat) (hs : left s) (ht : right t)
    (disj : ∀ x, left x → right x → False)
    (cl : ∀ a b, left a → left b → ∃ p, Path adj a b p ∧ ∀ x ∈ p, left x)
    (cr : ∀ a b, right a → right b → ∃ p, Path adj a b p ∧ ∀ x ∈ p, right x)
    (alll : ∀ x, left x → lab x = i) (allr : ∀ x, right x → lab x = i)
    (pl : ∃ a j, left a ∧ port a j) (pr : ∃ b k, right b ∧ port b k)
    (unique : ∀ a b j, port a j → port b j → a = b) :
    ∃ a b j k p q, port a j ∧ port b k ∧ j ≠ k ∧
      Path adj s a p ∧ Path adj b t q ∧
      (∀ x ∈ p, lab x = i) ∧ (∀ x ∈ q, lab x = i) ∧
      (∀ x ∈ p, ∀ y ∈ q, x ≠ y) := by
  obtain ⟨a,j,ha,haj⟩ := pl
  obtain ⟨b,k,hb,hbk⟩ := pr
  obtain ⟨p,hp,hpl⟩ := cl s a hs ha
  obtain ⟨q,hq,hqr⟩ := cr b t hb ht
  refine ⟨a,b,j,k,p,q,haj,hbk,?_,hp,hq,?_,?_,?_⟩
  · intro hjk
    have hab := unique a b j haj (by simpa [hjk] using hbk)
    exact disj a ha (by simpa [hab] using hb)
  · exact fun x hx => alll x (hpl x hx)
  · exact fun x hx => allr x (hqr x hx)
  · intro x hx y hy hxy
    exact disj x (hpl x hx) (by simpa [hxy] using hqr y hy)

/-- The same-fibre root case: fixed disjoint terminal routes in the sacrificed
fibre splice around a lifted path avoiding that fibre. The output decoder
removes precisely the sacrificed label and recovers the minor path. -/
theorem lift_around_fibre (adj : Nat → Nat → Prop) (lab : Nat → Nat)
    (hc : FibresConnected adj lab) (i : Nat)
    {s u a b v t : Nat} {p q labels : List Nat}
    (hp : Path adj s u p) (hq : Path adj v t q)
    (hpl : ∀ x ∈ p, lab x = i) (hql : ∀ x ∈ q, lab x = i)
    (disj : ∀ x ∈ p, ∀ y ∈ q, x ≠ y)
    (he : adj u a) (hf : adj b v)
    (h : Path (ModelEdge adj lab) (lab a) (lab b) labels)
    (hi : i ∉ labels) :
    ∃ r, Path adj s t r ∧
      (((r.map lab).filter fun j => !j == i).eraseDups = labels) := by
  obtain ⟨mid,hm,hmemb,hdec⟩ := lift_minor_path adj lab hc h
  have hnot : ∀ x ∈ mid, lab x ≠ i := by
    intro x hx heq
    apply hi
    simpa [heq] using hmemb x hx
  have d1 : ∀ x ∈ p, ∀ y ∈ mid, x ≠ y := by
    intro x hx y hy heq
    exact hnot y hy (by rw [← heq,hpl x hx])
  have d2 : ∀ x ∈ p++mid, ∀ y ∈ q, x ≠ y := by
    intro x hx y hy heq
    rcases List.mem_append.mp hx with hx | hx
    · exact disj x hx y hy heq
    · exact hnot x hx (by rw [heq,hql y hy])
  have hfpl : ((p.map lab).filter fun j => !j == i) = [] := by
    apply List.filter_eq_nil_iff.mpr
    intro j hj
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hj
    simp [hpl x hx]
  have hfql : ((q.map lab).filter fun j => !j == i) = [] := by
    apply List.filter_eq_nil_iff.mpr
    intro j hj
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hj
    simp [hql x hx]
  have hfmid : ((mid.map lab).filter fun j => !j == i) = mid.map lab := by
    apply List.filter_eq_self.mpr
    intro j hj
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hj
    simp [hnot x hx]
  refine ⟨(p++mid)++q, path_append_edge adj (path_append_edge adj hp hm he d1) hq hf d2,?_⟩
  simpa only [List.map_append,List.filter_append,hfpl,hfql,hfmid,List.nil_append,List.append_nil] using hdec

/-- Fixed outside connectors preserve the distinctness of the entire lifted
path family (the same prefix and suffix are used for each member). -/
theorem fixed_connectors_injective {V : Type} (p q : List V) (x y : List V)
    (h : (p++x)++q = (p++y)++q) : x = y :=
  List.append_cancel_left (List.append_cancel_right h)

/-- Exact two-separator arithmetic: if the augmented sides both have bounded
2-density then the whole graph cannot violate the ordinary density bound.
The doubled threshold T=q+1 avoids fractional arithmetic. -/
theorem two_separator_density (T n1 n2 m1 m2 n m eps : Nat)
    (ht : 2 ≤ T) (hn1 : 3 ≤ n1) (hn2 : 3 ≤ n2)
    (hm1 : 1 ≤ m1) (hm2 : 1 ≤ m2)
    (hn : n1+n2 = n+2) (hm : m1+m2+eps = m+2) (he : eps ≤ 1)
    (h1 : 2*(m1-1) ≤ T*(n1-2)) (h2 : 2*(m2-1) ≤ T*(n2-2)) :
    2*m ≤ T*(n-1) := by
  have hn' : n-1 = (n1-2)+(n2-2)+1 := by omega
  rw [hn',Nat.mul_add,Nat.mul_add,Nat.mul_one]
  omega

/-- Either parity at the half-additive threshold gives q≤2d whenever
rho>(q+1)/2 and d=floor rho (encoded by rational edge count/denominator). -/
theorem half_threshold_floor (q d m den : Nat) (hd : 0 < den)
    (h : (q+1)*den < 2*m) (hf : m < (d+1)*den) : q ≤ 2*d := by
  by_cases hn : q ≤ 2*d
  · exact hn
  · exfalso
    have hqd : 2*(d+1) ≤ q+1 := by omega
    have hh := Nat.mul_le_mul_right den hqd
    rw [Nat.mul_assoc] at hh
    omega

#print axioms chain_append_edge
#print axioms path_append_edge
#print axioms decode_const_prefix
#print axioms lift_minor_path
#print axioms split_tree_ports
#print axioms lift_around_fibre
#print axioms fixed_connectors_injective
#print axioms two_separator_density
#print axioms half_threshold_floor

end CactusRootedMinor26
