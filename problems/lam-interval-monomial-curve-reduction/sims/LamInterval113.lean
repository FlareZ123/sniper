import Std

/-! Interval mixed-count arithmetic for Lam Q3.6. All finite arithmetic
checks use the kernel, not native_decide. The monomial ring bridge is analytic. -/
namespace LamInterval113

def Within (a b n s : Nat) : Prop := n*a <= s /\ s <= n*b

/-- Literal n-fold interval sum predicate, including the empty word. -/
def Word (a b : Nat) : Nat -> Nat -> Prop
  | 0,s => s=0
  | n+1,s => ∃ t c, Word a b n t ∧ a<=c ∧ c<=b ∧ t+c=s

theorem word_iff {a b n s : Nat} (hab : a <= b) : Word a b n s ↔ Within a b n s := by
  induction n generalizing s with
  | zero => simp [Word,Within]
  | succ n ih =>
    unfold Word Within
    rw [Nat.add_mul,Nat.one_mul,Nat.add_mul,Nat.one_mul]
    constructor
    · rintro ⟨t,c,ht,hac,hcb,he⟩
      have H := ih.mp ht
      unfold Within at H
      omega
    · intro h
      let c := max a (s-n*b)
      have hn := Nat.mul_le_mul_left n hab
      have hc1 : a <= c := Nat.le_max_left _ _
      have hc2 : c <= b := Nat.max_le.mpr ⟨hab,by omega⟩
      have hc3 : c <= s-n*a := Nat.max_le.mpr ⟨by omega,by omega⟩
      have hc4 : s-n*b <= c := Nat.le_max_right _ _
      refine ⟨s-c,c,ih.mpr ?_,hc1,hc2,by omega⟩
      unfold Within
      omega

def Shortest (d a b n s : Nat) : Prop :=
  Within a b n s /\ forall m t : Nat, Within a b m t -> t % d = s % d -> n <= m

theorem residue_step {d s t : Nat} (_hd : 0 < d) (he : s % d = t % d)
    (hlt : t < s) : t+d <= s := by
  have hs := Nat.mod_add_div s d
  have ht := Nat.mod_add_div t d
  have hdiv : t/d < s/d := by
    by_cases h : t/d < s/d
    · exact h
    · have H := Nat.mul_le_mul_left d (show s/d <= t/d by omega)
      omega
  have H := Nat.mul_le_mul_left d (show t/d+1 <= s/d by omega)
  rw [Nat.mul_add, Nat.mul_one] at H
  omega

/-- The shortest word in a residue has the smallest x coordinate, even
among longer words. This also proves uniqueness at the shortest length. -/
theorem shortest_min_x {a b d n s m t : Nat} (hd : 0 < d) (hbd : b < d)
    (hs : Shortest d a b n s) (ht : Within a b m t) (he : t%d = s%d) : s <= t := by
  by_cases hn : s <= t
  · exact hn
  · exfalso
    have hts : t < s := by omega
    have hnpos : 0 < n := by
      by_cases h : 0 < n
      · exact h
      · have hz : n = 0 := by omega
        have hb := hs.1.2
        rw [hz, Nat.zero_mul] at hb
        omega
    have hnm := hs.2 m t ht he
    have hdif := residue_step hd he.symm hts
    have h1 := Nat.mul_le_mul_right a (show n-1 <= m by omega)
    have h2 : (n-1)*b+b = n*b := by
      calc
        (n-1)*b+b = ((n-1)+1)*b := by rw [Nat.add_mul, Nat.one_mul]
        _ = n*b := by congr 1; omega
    have hnew : Within a b (n-1) t := by
      constructor
      · exact Nat.le_trans h1 ht.1
      · have hsb := hs.1.2
        omega
    have H := hs.2 (n-1) t hnew he
    omega

/-- The same interval arithmetic identifies the degree of the residue basis
monomial as ceil(s/b); written without variable division. -/
theorem shortest_ceiling {a b d n s : Nat} (_ha : a <= b)
    (hs : Shortest d a b n s) {m : Nat} (hm : m <= n) (hmb : s <= m*b) : n <= m := by
  have hma := Nat.mul_le_mul_right a hm
  exact hs.2 m s ⟨Nat.le_trans hma hs.1.1,hmb⟩ rfl

theorem reflect_one {d n s : Nat} (hd : 0 < d) (hs : s <= n*d) :
    (n*d-s)%d = (d-s%d)%d := by
  have hsn := Nat.mod_add_div s d
  have hdiv : s/d <= n := by
    apply (Nat.div_le_iff_le_mul hd).2
    omega
  have H : n*d = d*(s/d) + d*(n-s/d) := by
    rw [<- Nat.mul_add]
    rw [Nat.mul_comm n d]
    congr 1
    omega
  by_cases hz : s%d=0
  · have H2 : n*d-s = d*(n-s/d) := by omega
    rw [H2, Nat.mul_mod_right, hz, Nat.sub_zero, Nat.mod_self]
  · have hp := Nat.mod_lt s hd
    have hn : s/d < n := by
      by_cases hh : s/d < n
      · exact hh
      · have heq : s/d=n := by omega
        rw [heq, Nat.mul_comm d n] at hsn
        omega
    have H2 : d*(n-s/d) = d*(n-s/d-1)+d := by
      rw [<- Nat.mul_succ]
      congr 1
      omega
    have H3 : n*d-s = d*(n-s/d-1)+(d-s%d) := by omega
    rw [H3,Nat.add_mod,Nat.mul_mod_right,Nat.zero_add,Nat.mod_mod]

theorem reflected_mod {d n s m t : Nat} (hd : 0 < d)
    (hs : s <= n*d) (ht : t <= m*d) (he : t % d = s % d) :
    (m*d-t)%d = (n*d-s)%d := by
  rw [reflect_one hd hs,reflect_one hd ht,he]

theorem within_bound {a b d n s : Nat} (hbd : b <= d) (hs : Within a b n s) :
    s <= n*d := Nat.le_trans hs.2 (Nat.mul_le_mul_left n hbd)

theorem within_reflect {a b d n s : Nat} (hab : a <= b) (hbd : b <= d)
    (hs : Within a b n s) : Within (d-b) (d-a) n (n*d-s) := by
  have had : a <= d := Nat.le_trans hab hbd
  have h1 := Nat.mul_sub_left_distrib n d b
  have h2 := Nat.mul_sub_left_distrib n d a
  unfold Within at hs ⊢
  omega

theorem shortest_reflect {a b d n s : Nat} (hd : 0 < d) (hab : a <= b)
    (hbd : b <= d) (hs : Shortest d a b n s) :
    Shortest d (d-b) (d-a) n (n*d-s) := by
  constructor
  · exact within_reflect hab hbd hs.1
  · intro m t ht he
    have H := within_reflect (a:=d-b) (b:=d-a) (d:=d)
      (by omega) (by omega) ht
    have ht' : Within a b m (m*d-t) := by
      have h1 : d-(d-a)=a := by omega
      have h2 : d-(d-b)=b := by omega
      simpa only [h1,h2] using H
    have htbd := within_bound (d:=d) (b:=d-a) (by omega) ht
    have hsbd := within_bound hbd hs.1
    have hrefl := reflected_mod (n:=n) (s:=n*d-s) (m:=m) (t:=t) hd (by omega) htbd he
    have hsub : n*d-(n*d-s)=s := by omega
    rw [hsub] at hrefl
    exact hs.2 m _ ht' hrefl

theorem shortest_min_y {a b d n s m t : Nat} (ha : 0 < a) (hab : a <= b)
    (hbd : b < d) (hs : Shortest d a b n s) (ht : Within a b m t)
    (he : t%d=s%d) : n*d-s <= m*d-t := by
  have hd : 0 < d := by omega
  have H := shortest_reflect hd hab (Nat.le_of_lt hbd) hs
  have Ht := within_reflect hab (Nat.le_of_lt hbd) ht
  have he' := reflected_mod hd (within_bound (Nat.le_of_lt hbd) hs.1)
    (within_bound (Nat.le_of_lt hbd) ht) he
  exact shortest_min_x hd (by omega : d-a<d) H Ht he'

def sums (A : List Nat) : Nat -> List Nat
  | 0 => [0]
  | n+1 => ((sums A n).flatMap (fun x => A.map (fun y => x+y))).eraseDups

def S (A : List Nat) (n s : Nat) : Prop := s ∈ sums A n

def reducedAt (A : List Nat) (d n : Nat) : Prop :=
  ((sums A (n+1)).all (fun s => (sums A n).contains s || (sums A n).contains (s-d) && d <= s)) = true

theorem sums_succ {A : List Nat} {n s : Nat} :
    S A (n+1) s ↔ ∃ x, S A n x ∧ ∃ y, y ∈ A ∧ x+y=s := by
  simp [S,sums]

theorem reduced_iff {A : List Nat} {d n : Nat} :
    reducedAt A d n ↔ ∀ s, S A (n+1) s → S A n s ∨ ∃ t, S A n t ∧ t+d=s := by
  unfold reducedAt
  simp only [List.all_eq_true, Bool.or_eq_true, Bool.and_eq_true,
    List.contains_eq_mem, decide_eq_true_eq, S]
  constructor
  · intro h s hs
    rcases h s hs with h1 | ⟨h2,h3⟩
    · exact Or.inl h1
    · exact Or.inr ⟨s-d,h2,by omega⟩
  · intro h s hs
    rcases h s hs with h1 | ⟨t,ht,he⟩
    · exact Or.inl h1
    · have h2 : s-d=t := by omega
      exact Or.inr ⟨by simpa only [h2] using ht,by omega⟩

/-- For the original generators 0 and d are present; the Boolean test is
exactly equality with the pure translates, not merely one direction. -/
theorem reduction_equality {A : List Nat} {d n : Nat} (h0 : 0 ∈ A) (hd : d ∈ A) :
    reducedAt A d n ↔ ∀ s, S A (n+1) s ↔ S A n s ∨ ∃ t, S A n t ∧ t+d=s := by
  constructor
  · intro h s
    refine ⟨reduced_iff.mp h s,?_⟩
    intro hs
    rcases hs with hs | ⟨t,ht,he⟩
    · exact sums_succ.mpr ⟨s,hs,0,h0,by omega⟩
    · exact sums_succ.mpr ⟨t,ht,d,hd,he⟩
  · intro h
    exact reduced_iff.mpr (fun s => (h s).mp)

theorem reduced_propagates {A : List Nat} {d n : Nat} (h : reducedAt A d n) :
    reducedAt A d (n+1) := by
  apply reduced_iff.mpr
  intro s hs
  obtain ⟨x,hx,y,hy,hxy⟩ := sums_succ.mp hs
  rcases reduced_iff.mp h x hx with h1 | ⟨t,ht,he⟩
  · exact Or.inl (sums_succ.mpr ⟨x,h1,y,hy,hxy⟩)
  · exact Or.inr ⟨t+y,sums_succ.mpr ⟨t,ht,y,hy,rfl⟩,by omega⟩

theorem reduced_all_later {A : List Nat} {d n m : Nat} (h : reducedAt A d n)
    (hnm : n <= m) : reducedAt A d m := by
  induction m with
  | zero =>
    have he : n=0 := by omega
    simpa only [he] using h
  | succ m ih =>
    by_cases h1 : n <= m
    · exact reduced_propagates (ih h1)
    · have he : n=m+1 := by omega
      simpa only [he] using h

def ExactReduction (A : List Nat) (d n : Nat) : Prop :=
    reducedAt A d n ∧ ∀ k, k<n → ¬ reducedAt A d k

theorem exact_of_previous {A : List Nat} {d n : Nat}
    (h : reducedAt A d (n+1)) (hprev : ¬ reducedAt A d n) :
    ExactReduction A d (n+1) := by
  refine ⟨h,?_⟩
  intro k hk hkred
  exact hprev (reduced_all_later hkred (by omega))

-- Full ring-degree reduction criterion at d=7 and normalized d=11.
-- The witness missing from the prior pure-translate sumset is explicit.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem counterexample7 : reducedAt [0,4,5,7] 7 3 /\
    ¬ reducedAt [0,4,5,7] 7 2 := by unfold reducedAt; decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem counterexample11 : reducedAt [0,4,5,11] 11 4 /\
    ¬ reducedAt [0,4,5,11] 11 3 := by unfold reducedAt; decide

theorem exact7 : ExactReduction [0,4,5,7] 7 3 :=
  exact_of_previous counterexample7.1 counterexample7.2

theorem exact11 : ExactReduction [0,4,5,11] 11 4 :=
  exact_of_previous counterexample11.1 counterexample11.2

-- All-length family Apéry minimality, expressed as a mixed-radix identity.
theorem digit_cost {m q r i j l : Nat} (hm : 2 <= m)
    (he : i+j = q+m*l) : 2*q+r <= r+m*i+2*j+l := by
  have h1 := Nat.mul_le_mul_right i hm
  omega

theorem family_apery_min {m q r u v w z : Nat} (hm : 2 <= m)
    (_hq : q<m) (hr : r<m)
    (hz : z=u*(m*m)+v*(m*m+1)+w*(2*(m*m)+m))
    (he : z%(m*m)=q*m+r) :
    (2*q+r)*(m*m)+q*m+r <= z := by
  let a := m*m
  let l := (v+w*m)/a
  let i := v/m
  have hz' : z=(u+v+2*w)*a+(v+w*m) := by
    change z=u*a+v*(a+1)+w*(2*a+m) at hz
    rw [hz,Nat.mul_add v a 1,Nat.mul_one,Nat.mul_add w (2*a) m,
      <- Nat.mul_assoc w 2 a,Nat.mul_comm w 2]
    simp only [Nat.add_mul]
    omega
  have hmod : (v+w*m)%a=q*m+r := by
    change z%a=q*m+r at he
    rw [hz',Nat.mul_add_mod'] at he
    exact he
  have hl : v+w*m = q*m+r+a*l := by
    have H := Nat.mod_add_div (v+w*m) a
    rw [hmod] at H
    exact H.symm
  have hvr : v%m=r := by
    have H := congrArg (fun x : Nat => x%m) hl
    have ha : a*l=m*(m*l) := by simp [a,Nat.mul_assoc]
    rw [ha] at H
    simp only [Nat.add_mod,Nat.mul_mod_right,Nat.mul_mod_left,Nat.mod_mod,
      Nat.add_zero,Nat.zero_add] at H
    rw [Nat.mod_eq_of_lt hr] at H
    exact H
  have hv : v=r+m*i := by
    have H := Nat.mod_add_div v m
    rw [hvr] at H
    exact H.symm
  have hmul : m*(i+w)=m*(q+m*l) := by
    apply Nat.add_left_cancel (n:=r)
    calc
      r+m*(i+w)=v+w*m := by rw [hv,Nat.mul_add,Nat.mul_comm m w]; omega
      _ = q*m+r+a*l := hl
      _ = r+m*(q+m*l) := by
        rw [Nat.mul_add,Nat.mul_comm m q]
        have h1 : a*l=m*(m*l) := by simp [a,Nat.mul_assoc]
        rw [h1]
        omega
  have hie := Nat.mul_left_cancel (by omega : 0<m) hmul
  have hc := digit_cost (r:=r) hm hie
  have hcost : 2*q+r <= u+v+2*w+l := by
    rw [hv]
    omega
  have hmul2 := Nat.mul_le_mul_right a hcost
  have hz'' : z=(u+v+2*w+l)*a+q*m+r := by
    calc
      z=(u+v+2*w)*a+(v+w*m) := hz'
      _=(u+v+2*w)*a+(q*m+r+a*l) := by rw [hl]
      _=(u+v+2*w+l)*a+q*m+r := by
        rw [Nat.add_mul (u+v+2*w) l a,Nat.mul_comm l a]
        omega
  change (2*q+r)*a+q*m+r <= z
  rw [hz'']
  omega

theorem family_residue_bound {m q r : Nat} (hq : q<m) (hr : r<m) : q*m+r<m*m := by
  have H := Nat.mul_le_mul_right m (show q+1 <= m by omega)
  rw [Nat.add_mul,Nat.one_mul] at H
  omega

theorem family_apery_attained {m q r : Nat} (hq : q<m) (hr : r<m) :
    (2*q+r)*(m*m)+q*m+r = r*(m*m+1)+q*(2*(m*m)+m) ∧
    ((2*q+r)*(m*m)+q*m+r)%(m*m)=q*m+r := by
  constructor
  · rw [Nat.mul_add r (m*m) 1,Nat.mul_one,Nat.mul_add q (2*(m*m)) m,
      <- Nat.mul_assoc q 2 (m*m),Nat.mul_comm q 2,Nat.add_mul]
    omega
  · have H := family_residue_bound hq hr
    rw [Nat.add_assoc,Nat.mul_add_mod',Nat.mod_eq_of_lt H]

theorem family_apery_max {m q r : Nat} (hm : 2<=m) (hq : q<m) (hr : r<m) :
    (2*q+r)*(m*m)+q*m+r <= (3*m-2)*(m*m)-1 := by
  have H := Nat.mul_le_mul_right (m*m) (show 2*q+r<=3*m-3 by omega)
  have he : (3*m-2)*(m*m)=(3*m-3)*(m*m)+m*m := by
    have H2 : 3*m-2=(3*m-3)+1 := by omega
    rw [H2,Nat.add_mul,Nat.one_mul]
  have hb := family_residue_bound hq hr
  omega

theorem family_apery_max_attained {m : Nat} (hm : 2<=m) :
    (2*(m-1)+(m-1))*(m*m)+(m-1)*m+(m-1) = (3*m-2)*(m*m)-1 := by
  have h1 : (m-1)*m+m=m*m := by
    calc
      (m-1)*m+m=((m-1)+1)*m := by rw [Nat.add_mul,Nat.one_mul]
      _=m*m := by congr 1; omega
  have h2 : (2*(m-1)+(m-1))*(m*m)+(m*m)=(3*m-2)*(m*m) := by
    calc
      _ = ((2*(m-1)+(m-1))+1)*(m*m) := by rw [Nat.add_mul (2*(m-1)+(m-1)) 1 (m*m),Nat.one_mul]
      _ = (3*m-2)*(m*m) := by congr 1; omega
  omega

-- n>=2, a=n*n, b=a+1, d=2*a+n. The exact Frobenius value
-- (3*n-3)*a-1 yields actual ceil((F+d)/b)=3*n-1.
theorem actual_upper (m : Nat) (hm : 2 <= m) :
    (3*m-1)*(m*m)+m-1 <= (3*m-1)*(m*m+1) := by
  rw [Nat.mul_add, Nat.mul_one]
  omega

theorem actual_lower (m : Nat) (hm : 2 <= m) :
    (3*m-2)*(m*m+1) < (3*m-1)*(m*m)+m-1 := by
  have H : (3*m-2)+1=3*m-1 := by omega
  have hsq : 2*m <= m*m := by
    simpa [Nat.mul_comm] using Nat.mul_le_mul_left m hm
  have h1 : (3*m-1)*(m*m) = (3*m-2)*(m*m)+m*m := by rw [<- H,Nat.add_mul,Nat.one_mul]
  rw [Nat.mul_add, Nat.mul_one,h1]
  omega

theorem predicted_ceiling (m : Nat) (hm : 2 <= m) :
    let a := m*m
    let b := a+1
    let d := 2*a+m
    a*b < (a-1)*a+d-1 /\ (a-1)*a+d-1 <= (a+1)*b := by
  dsimp
  have ha : 1 <= m*m := by
    have H := Nat.mul_le_mul_left m hm
    omega
  have he : (m*m-1)*(m*m)+m*m = m*m*(m*m) := by
    calc
      (m*m-1)*(m*m)+m*m = ((m*m-1)+1)*(m*m) := by rw [Nat.add_mul,Nat.one_mul]
      _ = m*m*(m*m) := by congr 1; omega
  have hsq : m <= m*m := by
    have H := Nat.mul_le_mul_left m hm
    omega
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
  omega

#print axioms word_iff
#print axioms residue_step
#print axioms shortest_min_x
#print axioms shortest_ceiling
#print axioms shortest_min_y
#print axioms reflected_mod
#print axioms counterexample7
#print axioms counterexample11
#print axioms reduced_iff
#print axioms reduction_equality
#print axioms reduced_all_later
#print axioms exact7
#print axioms exact11
#print axioms family_apery_min
#print axioms family_apery_attained
#print axioms family_apery_max
#print axioms family_apery_max_attained
#print axioms actual_upper
#print axioms actual_lower
#print axioms predicted_ceiling
end LamInterval113
