import Std

namespace PeriodCritic

-- A closed additive set of walk lengths; its difference set is an additive subgroup on N.
def Diff (S : Nat -> Prop) (n : Nat) : Prop :=
  exists a b, S a /\ S b /\ a = b + n

theorem diff_add {S : Nat -> Prop} (hadd : forall a b, S a -> S b -> S (a+b))
    {m n : Nat} (hm : Diff S m) (hn : Diff S n) : Diff S (m+n) := by
  obtain ⟨a,b,ha,hb,hab⟩ := hm
  obtain ⟨c,d,hc,hd,hcd⟩ := hn
  exact ⟨a+c,b+d,hadd a c ha hc,hadd b d hb hd,by omega⟩

theorem diff_sub {S : Nat -> Prop} (hadd : forall a b, S a -> S b -> S (a+b))
    {m n : Nat} (hm : Diff S m) (hn : Diff S n) (hle : m <= n) : Diff S (n-m) := by
  obtain ⟨a,b,ha,hb,hab⟩ := hn
  obtain ⟨c,d,hc,hd,hcd⟩ := hm
  exact ⟨a+d,b+c,hadd a d ha hd,hadd b c hb hc,by omega⟩

theorem leastNat {S : Nat -> Prop} (h : exists n, S n) :
    exists m, S m /\ forall n, S n -> m <= n := by
  classical
  obtain ⟨n, hn⟩ := h
  revert hn
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    by_cases hlt : exists k, k < n /\ S k
    · obtain ⟨k,hk,hsk⟩ := hlt
      exact ih k hk hsk
    · refine ⟨n,hn,?_⟩
      intro k hk
      by_cases hkn : k < n
      · exact False.elim (hlt ⟨k,hkn,hk⟩)
      · omega

theorem min_diff_dvd {S : Nat -> Prop}
    (hadd : forall a b, S a -> S b -> S (a+b))
    {m : Nat} (hmpos : 0 < m) (hm : Diff S m)
    (hmin : forall n, 0 < n -> Diff S n -> m <= n) :
    forall n, Diff S n -> m ∣ n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    by_cases hzero : n = 0
    · subst n; exact Nat.dvd_zero m
    have hle : m <= n := hmin n (by omega) hn
    have hsub : Diff S (n-m) := diff_sub hadd hm hn hle
    have hsmall : n-m < n := by omega
    have hd := ih (n-m) hsmall hsub
    have hsum : m ∣ (n-m)+m := Nat.dvd_add hd (Nat.dvd_refl m)
    rwa [Nat.sub_add_cancel hle] at hsum

def DivisorSpec (S : Nat -> Prop) (p : Nat) : Prop :=
  0 < p /\ forall d, (forall n, S n -> d ∣ n) <-> d ∣ p

theorem period_diff {S : Nat -> Prop} (hz : S 0)
    (hadd : forall a b, S a -> S b -> S (a+b))
    (hpos : exists n, 0 < n /\ S n) {p : Nat}
    (hs : DivisorSpec S p) : Diff S p := by
  obtain ⟨n,hn,hSn⟩ := hpos
  have hD : Diff S n := ⟨n,0,hSn,hz,by omega⟩
  obtain ⟨m,⟨hmpos,hm⟩,hmin⟩ := leastNat (S := fun k => 0 < k /\ Diff S k) ⟨n,hn,hD⟩
  have hd : forall k, Diff S k -> m ∣ k := min_diff_dvd hadd hmpos hm (fun k hk hDk => hmin k ⟨hk,hDk⟩)
  have hmp : m ∣ p := (hs.2 m).mp (fun k hk => hd k ⟨k,0,hk,hz,by omega⟩)
  obtain ⟨a,b,ha,hb,hab⟩ := hm
  have hpd : forall k, S k -> p ∣ k := (hs.2 p).mpr (Nat.dvd_refl p)
  have hpm : p ∣ m := by
    have hh := Nat.dvd_sub (hpd a ha) (hpd b hb)
    have he : a-b=m := by omega
    rwa [he] at hh
  have he := Nat.dvd_antisymm hmp hpm
  exact ⟨a,b,ha,hb,by omega⟩

theorem additive_mul {S : Nat -> Prop} (hz : S 0)
    (hadd : forall a b, S a -> S b -> S (a+b)) {b : Nat} (hb : S b) :
    forall k, S (k*b) := by
  intro k
  induction k with
  | zero => simpa using hz
  | succ k ih => rw [Nat.succ_mul]; exact hadd _ _ ih hb

theorem diff_mul {S : Nat -> Prop} (hz : S 0)
    (hadd : forall a b, S a -> S b -> S (a+b)) {p : Nat} (hp : Diff S p) (k : Nat) :
    Diff S (k*p) := by
  obtain ⟨a,b,ha,hb,hab⟩ := hp
  exact ⟨k*a,k*b,additive_mul hz hadd ha k,additive_mul hz hadd hb k,by rw [hab,Nat.mul_add]⟩

-- A difference t in the length semigroup is represented modulo q by an actual nonnegative length.
theorem diff_to_residue {S : Nat -> Prop} (hz : S 0)
    (hadd : forall a b, S a -> S b -> S (a+b)) {t q : Nat}
    (ht : Diff S t) (hq : 0 < q) : exists b, S (q*b) /\ S (q*b+t) := by
  obtain ⟨a,b,ha,hb,hab⟩ := ht
  refine ⟨b,additive_mul hz hadd hb q,?_⟩
  have h1 := hadd a ((q-1)*b) ha (additive_mul hz hadd hb (q-1))
  have he : q*b = (q-1)*b + b := by
    calc
      q*b = ((q-1)+1)*b := by rw [Nat.sub_add_cancel (by omega : 1 <= q)]
      _ = (q-1)*b + b := by simp [Nat.add_mul]
  have he2 : a+(q-1)*b = q*b+t := by omega
  rwa [he2] at h1

-- Exact gcd of the lengths divisible by q, not just an upper estimate.
theorem slice_period {S : Nat -> Prop} (hz : S 0)
    (hadd : forall a b, S a -> S b -> S (a+b))
    (hpos : exists n, 0 < n /\ S n) {p q : Nat}
    (hp : DivisorSpec S p) (hq : 0 < q) :
    forall d, (forall n, S n -> q ∣ n -> d ∣ n) <-> d ∣ Nat.lcm p q := by
  intro d
  constructor
  · intro hd
    have hD := period_diff hz hadd hpos hp
    obtain ⟨k,hk⟩ := Nat.dvd_lcm_left p q
    have hDl : Diff S (Nat.lcm p q) := by
      rw [hk,Nat.mul_comm]
      exact diff_mul hz hadd hD k
    obtain ⟨b,hb,hbl⟩ := diff_to_residue hz hadd hDl hq
    have hqb : q ∣ q*b := Nat.dvd_mul_right q b
    have hd1 := hd (q*b) hb hqb
    have hd2 := hd (q*b + Nat.lcm p q) hbl (Nat.dvd_add hqb (Nat.dvd_lcm_right p q))
    exact (Nat.dvd_add_iff_right hd1).mpr hd2
  · intro hd n hn hqn
    have hpn := (hp.2 p).mpr (Nat.dvd_refl p) n hn
    exact Nat.dvd_trans hd (Nat.lcm_dvd hpn hqn)

-- Literal directed walks, including the empty walk.
inductive Walk {V : Type} (E : V -> V -> Prop) : V -> V -> Nat -> Prop where
  | nil (x : V) : Walk E x x 0
  | step {x y z : V} {n : Nat} : E x y -> Walk E y z n -> Walk E x z (n+1)

theorem walk_append {V : Type} {E : V -> V -> Prop} {x y z : V} {m n : Nat}
    (h1 : Walk E x y m) (h2 : Walk E y z n) : Walk E x z (m+n) := by
  induction h1 with
  | nil => simpa using h2
  | @step x v y m hE hw ih =>
    have h := Walk.step hE (ih h2)
    simpa [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using h

theorem walk_map {V W : Type} {E : V -> V -> Prop} {F : W -> W -> Prop}
    (f : V -> W) (hf : forall x y, E x y -> F (f x) (f y))
    {x y : V} {n : Nat} (h : Walk E x y n) : Walk F (f x) (f y) n := by
  induction h with
  | nil => exact Walk.nil _
  | step hE _ ih => exact Walk.step (hf _ _ hE) ih

-- A graph section, not merely a vertex-surjective homomorphism, preserves the exact closed-length set.
theorem section_closed_iff {V W : Type} {E : V -> V -> Prop} {F : W -> W -> Prop}
    (f : V -> W) (s : W -> V)
    (hf : forall x y, E x y -> F (f x) (f y))
    (hs : forall x y, F x y -> E (s x) (s y))
    (hsec : forall x, f (s x) = x) (x : W) (n : Nat) :
    Walk E (s x) (s x) n <-> Walk F x x n := by
  constructor
  · intro h; simpa only [hsec] using walk_map f hf h
  · exact walk_map s hs

-- The actual cyclic product support, colors in Fin q.
def Cover {V : Type} (q : Nat) (E : V -> V -> Prop) (u v : V × Fin q) : Prop :=
  E u.1 v.1 /\ v.2.val = (u.2.val+1)%q

theorem cover_walk_project {V : Type} {E : V -> V -> Prop} {q : Nat}
    {u v : V × Fin q} {n : Nat} (h : Walk (Cover q E) u v n) :
    Walk E u.1 v.1 n /\ v.2.val = (u.2.val+n)%q := by
  induction h with
  | nil x => exact ⟨Walk.nil _,by simpa using (Nat.mod_eq_of_lt x.2.isLt).symm⟩
  | @step u w v n he hw ih =>
    refine ⟨Walk.step he.1 ih.1,?_⟩
    rw [ih.2,he.2,Nat.mod_add_mod]
    congr 1
    omega

theorem cover_walk_lift {V : Type} {E : V -> V -> Prop} {q : Nat} (hq : 0 < q)
    {x y : V} {n : Nat} (h : Walk E x y n) (a : Fin q) :
    Walk (Cover q E) (x,a) (y,⟨(a.val+n)%q,Nat.mod_lt _ hq⟩) n := by
  induction h generalizing a with
  | nil x =>
    have he : (⟨(a.val+0)%q,Nat.mod_lt _ hq⟩ : Fin q) = a := Fin.ext (by simp [Nat.mod_eq_of_lt a.isLt])
    rw [he]; exact Walk.nil _
  | @step x z y n he hw ih =>
    let b : Fin q := ⟨(a.val+1)%q,Nat.mod_lt _ hq⟩
    have hh : Cover q E (x,a) (z,b) := ⟨he,rfl⟩
    have ht := Walk.step hh (ih b)
    have hcol : (⟨(b.val+n)%q,Nat.mod_lt _ hq⟩ : Fin q) = ⟨(a.val+(n+1))%q,Nat.mod_lt _ hq⟩ := by
      apply Fin.ext
      change ((a.val+1)%q+n)%q = (a.val+(n+1))%q
      rw [Nat.mod_add_mod]
      congr 1
      omega
    rwa [hcol] at ht

theorem residue_closed_iff {q n : Nat} (a : Fin q) :
    (a.val+n)%q = a.val <-> q ∣ n := by
  constructor
  · intro h
    have hdiv := Nat.mod_add_div (a.val+n) q
    rw [h] at hdiv
    exact ⟨(a.val+n)/q,by omega⟩
  · intro h
    rw [Nat.add_mod, Nat.mod_eq_of_lt a.isLt, Nat.mod_eq_zero_of_dvd h, Nat.add_zero, Nat.mod_eq_of_lt a.isLt]

theorem cover_closed_iff {V : Type} {E : V -> V -> Prop} {q : Nat} (hq : 0 < q)
    (x : V) (a : Fin q) (n : Nat) :
    Walk (Cover q E) (x,a) (x,a) n <-> Walk E x x n /\ q ∣ n := by
  constructor
  · intro h
    have hp := cover_walk_project h
    exact ⟨hp.1,(residue_closed_iff a).mp hp.2.symm⟩
  · intro h
    have hl := cover_walk_lift hq h.1 a
    have hc : (⟨(a.val+n)%q,Nat.mod_lt _ hq⟩ : Fin q) = a := Fin.ext ((residue_closed_iff a).mpr h.2)
    rwa [hc] at hl

-- Period of the cyclic product at a root; applies to the actual rooted SCC.
theorem cover_period {V : Type} {E : V -> V -> Prop} {q p : Nat} (hq : 0 < q)
    (x : V) (a : Fin q) (hpos : exists n, 0 < n /\ Walk E x x n)
    (hp : DivisorSpec (fun n => Walk E x x n) p) :
    forall d, (forall n, Walk (Cover q E) (x,a) (x,a) n -> d ∣ n) <-> d ∣ Nat.lcm p q := by
  intro d
  rw [← slice_period (S := fun n => Walk E x x n) (Walk.nil x) (fun _ _ h1 h2 => walk_append h1 h2) hpos hp hq d]
  constructor
  · intro h n hn hdiv
    exact h n ((cover_closed_iff hq x a n).mpr ⟨hn,hdiv⟩)
  · intro h n hn
    have hh := (cover_closed_iff hq x a n).mp hn
    exact h n hh.1 hh.2

-- Every multiple of the coarse period can be attained modulo q by a genuine rooted closed walk.
theorem walk_residue {V : Type} {E : V -> V -> Prop} {p q : Nat} (hq : 0 < q)
    (x : V) (hpos : exists n, 0 < n /\ Walk E x x n)
    (hp : DivisorSpec (fun n => Walk E x x n) p) (k : Nat) :
    exists n, Walk E x x n /\ n%q = (k*p)%q := by
  have hz : Walk E x x 0 := Walk.nil x
  have hadd : forall a b, Walk E x x a -> Walk E x x b -> Walk E x x (a+b) := fun _ _ h1 h2 => walk_append h1 h2
  have hD := diff_mul hz hadd (period_diff hz hadd hpos hp) k
  obtain ⟨b,_,h⟩ := diff_to_residue hz hadd hD hq
  refine ⟨q*b+k*p,h,?_⟩
  rw [Nat.add_mod,Nat.mod_eq_zero_of_dvd (Nat.dvd_mul_right q b),Nat.zero_add,Nat.mod_mod]

-- Every residue in the explicit period coset is reachable in the genuine product graph.
theorem cover_reach_coset {V : Type} {E : V -> V -> Prop} {p q : Nat} (hq : 0 < q)
    {x y : V} (a : Fin q) (hpos : exists n, 0 < n /\ Walk E x x n)
    (hp : DivisorSpec (fun n => Walk E x x n) p) {l : Nat} (hl : Walk E x y l) (k : Nat) :
    exists n, Walk (Cover q E) (x,a) (y,⟨(a.val+l+k*p)%q,Nat.mod_lt _ hq⟩) n := by
  obtain ⟨n,hn,hr⟩ := walk_residue hq x hpos hp k
  have h := cover_walk_lift hq (walk_append hn hl) a
  have hc : (⟨(a.val+(n+l))%q,Nat.mod_lt _ hq⟩ : Fin q) = ⟨(a.val+l+k*p)%q,Nat.mod_lt _ hq⟩ := by
    apply Fin.ext
    change (a.val+(n+l))%q = (a.val+l+k*p)%q
    have he : a.val+(n+l)=a.val+l+n := by omega
    rw [he, ← Nat.add_mod_mod (a.val+l) n q,hr,Nat.add_mod_mod]
  exact ⟨n+l,hc ▸ h⟩


-- Root independence of the divisor specification, with actual paths connecting the roots.
theorem root_divisors {V : Type} {E : V -> V -> Prop} {x y : V} {a b d : Nat}
    (hxy : Walk E x y a) (hyx : Walk E y x b) :
    (forall n, Walk E x x n -> d ∣ n) <-> (forall n, Walk E y y n -> d ∣ n) := by
  have transfer : forall u v : V, forall i j : Nat, Walk E u v i -> Walk E v u j ->
      (forall n, Walk E u u n -> d ∣ n) -> (forall n, Walk E v v n -> d ∣ n) := by
    intro u v i j hui hvj hd n hn
    have h0 := hd (i+j) (walk_append hui hvj)
    have h1 := hd ((i+n)+j) (walk_append (walk_append hui hn) hvj)
    have he : (i+n)+j = (i+j)+n := by omega
    rw [he] at h1
    exact (Nat.dvd_add_iff_right h0).mpr h1
  exact ⟨transfer x y a b hxy hyx,transfer y x b a hyx hxy⟩

-- Canonical column-maximum refinement. The count is witnessed by an actual
-- bijection, not by an axiom about a supplied cardinality.
def Fine {V : Type} (M : V -> Nat) := Sigma (fun x => Fin (M x))
def FineEdge {V : Type} (r : V -> V -> Nat) (M : V -> Nat) (a b : Fine M) : Prop :=
  b.2.val < r a.1 b.1

def rep {V : Type} {M : V -> Nat} (hM : forall x, 0 < M x) (x : V) : Fine M :=
  ⟨x,⟨0,hM x⟩⟩

theorem canonical_neighbor_bijection {V : Type} {r : V -> V -> Nat} {M : V -> Nat}
    (hcap : forall x z, r x z <= M z) (a : Fine M) (z : V) :
    exists f : Fin (r a.1 z) -> {j : Fin (M z) // FineEdge r M a ⟨z,j⟩},
    exists g : {j : Fin (M z) // FineEdge r M a ⟨z,j⟩} -> Fin (r a.1 z),
    (forall i, g (f i) = i) /\ (forall j, f (g j) = j) := by
  let f : Fin (r a.1 z) -> {j : Fin (M z) // FineEdge r M a ⟨z,j⟩} :=
    fun i => ⟨⟨i.val, Nat.lt_of_lt_of_le i.isLt (hcap a.1 z)⟩, i.isLt⟩
  let g : {j : Fin (M z) // FineEdge r M a ⟨z,j⟩} -> Fin (r a.1 z) :=
    fun j => ⟨j.val.val, j.property⟩
  exact ⟨f,g,fun i => rfl,fun j => rfl⟩

theorem canonical_lift {V : Type} {r : V -> V -> Nat} {M : V -> Nat}
    (hM : forall x, 0 < M x) {x z : V} {n : Nat}
    (h : Walk (fun x y => 0 < r x y) x z n) (a : Fine M) (ha : a.1=x) :
    exists b : Fine M, b.1=z /\ Walk (FineEdge r M) a b n := by
  induction h generalizing a with
  | nil x => exact ⟨a,ha,Walk.nil a⟩
  | @step x y z n he hw ih =>
    let b := rep hM y
    have hab : FineEdge r M a b := by
      change 0 < r a.1 y
      simpa only [ha] using he
    obtain ⟨c,hc,hbc⟩ := ih b rfl
    exact ⟨c,hc,Walk.step hab hbc⟩

theorem canonical_strong {V : Type} {r : V -> V -> Nat} {M : V -> Nat}
    (hM : forall x, 0 < M x) (hmax : forall z, exists x, r x z = M z)
    (hstrong : forall x y, exists n, Walk (fun x y => 0 < r x y) x y n)
    (a b : Fine M) : exists n, Walk (FineEdge r M) a b n := by
  obtain ⟨x,hx⟩ := hmax b.1
  obtain ⟨n,hw⟩ := hstrong a.1 x
  obtain ⟨c,hc,hac⟩ := canonical_lift hM hw a rfl
  have hcb : FineEdge r M c b := by
    change b.2.val < r c.1 b.1
    rw [hc,hx]
    exact b.2.isLt
  exact ⟨n+1,walk_append hac (Walk.step hcb (Walk.nil b))⟩

theorem canonical_closed_iff {V : Type} {r : V -> V -> Nat} {M : V -> Nat}
    (hM : forall x, 0 < M x) (x : V) (n : Nat) :
    Walk (FineEdge r M) (rep hM x) (rep hM x) n <-> Walk (fun x y => 0 < r x y) x x n := by
  apply section_closed_iff (fun a : Fine M => a.1) (rep hM)
  · intro a b hab
    exact Nat.lt_of_le_of_lt (Nat.zero_le b.2.val) hab
  · intro a b hab
    exact hab
  · intro a; rfl

-- Discrete version of the positive-additive mass calculation used in the
-- metric proof. The full real-valued argument is analytic in the manuscript.
theorem additive_grid (f : Nat -> Rat) (m : Nat)
    (h : forall a b, 0 < a -> 0 < b -> a+b < m -> f (a+b)=f a+f b) :
    forall k, 0 < k -> k < m -> f k = (k : Rat)*f 1 := by
  intro k
  induction k with
  | zero => omega
  | succ k ih =>
    intro hk hm
    cases k with
    | zero => simp
    | succ k =>
      have h1 := ih (by omega) (by omega)
      have h2 := h (k+1) 1 (by omega) (by omega) (by omega)
      change f (k+1+1) = ((k+1+1 : Nat) : Rat)*f 1
      rw [h2,h1]
      grind

#print axioms period_diff
#print axioms slice_period
#print axioms section_closed_iff
#print axioms cover_closed_iff
#print axioms cover_period
#print axioms root_divisors
#print axioms canonical_neighbor_bijection
#print axioms canonical_strong
#print axioms canonical_closed_iff
#print axioms additive_grid
#print axioms walk_residue
#print axioms cover_reach_coset

end PeriodCritic
