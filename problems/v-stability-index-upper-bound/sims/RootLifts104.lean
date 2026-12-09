import Std

/- Pure arithmetic model of degree-minimal socles for three variables.
   All exponent membership is literal equal-degree generator representation.
   The residue-lattice determinant bridge is explained analytically in the manuscript. -/
namespace RootLifts104
abbrev Vec := Fin 3 → Nat
abbrev Counts := Fin 3 → Nat × Nat

def sum3 (a : Vec) : Nat := a 0 + a 1 + a 2
def max3 (a : Vec) : Nat := max (a 0) (max (a 1) (a 2))
def delta (i j : Fin 3) : Nat := if i=j then 1 else 0

theorem fin3_cases (i : Fin 3) : i=0 ∨ i=1 ∨ i=2 := by
  rcases i with ⟨i,hi⟩
  have hh : i=0 ∨ i=1 ∨ i=2 := by omega
  rcases hh with h|h|h <;> subst i
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr rfl)

theorem sum3_mono {a b : Vec} (h : ∀ j, a j ≤ b j) : sum3 a ≤ sum3 b := by
  unfold sum3
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  omega

theorem sum3_delta (i : Fin 3) : sum3 (delta i) = 1 := by
  rcases fin3_cases i with h|h|h <;> subst i <;> decide

theorem sum3_add (a b : Vec) :
    sum3 (fun j => a j + b j) = sum3 a + sum3 b := by
  simp only [sum3]
  omega

theorem sum3_scale (c : Nat) (a : Vec) :
    sum3 (fun j => c*a j) = c*sum3 a := by
  simp [sum3,Nat.mul_add]

theorem max3_ge (a : Vec) (i : Fin 3) : a i ≤ max3 a := by
  rcases fin3_cases i with h|h|h <;> subst i <;> unfold max3
  · exact Nat.le_max_left _ _
  · exact Nat.le_trans (Nat.le_max_left _ _) (Nat.le_max_right _ _)
  · exact Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_right _ _)

theorem max3_le {a : Vec} {m : Nat} (h : ∀ i, a i ≤ m) : max3 a ≤ m := by
  exact Nat.max_le.mpr ⟨h 0, Nat.max_le.mpr ⟨h 1,h 2⟩⟩

theorem max3_attained (a : Vec) : ∃ i, max3 a = a i := by
  unfold max3
  by_cases h : a 1 ≤ a 2
  · rw [Nat.max_eq_right h]
    by_cases h' : a 0 ≤ a 2
    · exact ⟨2,Nat.max_eq_right h'⟩
    · exact ⟨0,Nat.max_eq_left (by omega)⟩
  · rw [Nat.max_eq_left (show a 2 ≤ a 1 by omega)]
    by_cases h' : a 0 ≤ a 1
    · exact ⟨1,Nat.max_eq_right h'⟩
    · exact ⟨0,Nat.max_eq_left (by omega)⟩

theorem delta_le_one (i j : Fin 3) : delta i j ≤ 1 := by
  unfold delta
  split <;> omega

theorem offdiag (j : Fin 3) : ∃ i, delta i j=0 := by
  rcases fin3_cases j with h|h|h <;> subst j
  · exact ⟨1,by decide⟩
  · exact ⟨0,by decide⟩
  · exact ⟨0,by decide⟩

def mixed (u v : Vec) (s t : Nat) : Vec := fun j => s*u j+t*v j

theorem sum3_mixed {d : Nat} {u v : Vec} (hu : sum3 u=d) (hv : sum3 v=d)
    (s t : Nat) : sum3 (mixed u v s t) = d*(s+t) := by
  unfold mixed
  rw [sum3_add,sum3_scale,sum3_scale,hu,hv,Nat.mul_add,Nat.mul_comm s d,Nat.mul_comm t d]

def Rep (d : Nat) (u v : Vec) (k : Nat) (a : Vec) : Prop :=
  ∃ s t : Nat, ∃ p : Vec, s+t+sum3 p=k ∧ ∀ j, a j=mixed u v s t j+d*p j

theorem rep_degree {d k : Nat} {u v a : Vec} (hu : sum3 u=d) (hv : sum3 v=d)
    (h : Rep d u v k a) : sum3 a=d*k := by
  obtain ⟨s,t,p,hk,ha⟩ := h
  have ha' : a = fun j => mixed u v s t j + d*p j := funext ha
  rw [ha',sum3_add,sum3_scale,sum3_mixed hu hv,← Nat.mul_add,hk]

def Socle0 (d : Nat) (u v : Vec) (k : Nat) (a : Vec) : Prop :=
  sum3 a+1=d*k ∧ ∀ i, Rep d u v k (fun j => a j+delta i j)

def req (u v : Vec) (h : Counts) (i j : Fin 3) : Nat :=
  mixed u v (h i).1 (h i).2 j + (1-delta i j)

def Aligned (d : Nat) (u v : Vec) (h : Counts) : Prop :=
  ∀ i i' j, req u v h i j % d = req u v h i' j % d

def env (u v : Vec) (h : Counts) : Vec :=
  fun j => max3 (fun i => req u v h i j)

def witness (u v : Vec) (h : Counts) : Vec := fun j => env u v h j-1

theorem env_pos (u v : Vec) (h : Counts) (j : Fin 3) : 1≤env u v h j := by
  obtain ⟨i,hi⟩ := offdiag j
  have hh := max3_ge (fun i => req u v h i j) i
  unfold req at hh
  rw [hi] at hh
  exact Nat.le_trans (by omega : 1≤mixed u v (h i).1 (h i).2 j + (1-0)) hh

theorem env_mod {d : Nat} {u v : Vec} {h : Counts} (ha : Aligned d u v h)
    (i j : Fin 3) : env u v h j % d = req u v h i j % d := by
  obtain ⟨i',hi'⟩ := max3_attained (fun i => req u v h i j)
  unfold env
  rw [hi']
  exact ha i' i j

theorem mod_eq_difference {d a b : Nat} (hle : a≤b) (hmod : a%d=b%d) :
    ∃ p, b=a+d*p := by
  have hdiv : a/d≤b/d := Nat.div_le_div_right hle
  refine ⟨b/d-a/d,?_⟩
  have ha := Nat.mod_add_div a d
  have hb := Nat.mod_add_div b d
  rw [Nat.mul_sub_left_distrib]
  have hmul := Nat.mul_le_mul_left d hdiv
  omega

theorem aligned_rep {d : Nat} {u v : Vec} {h : Counts} (ha : Aligned d u v h)
    (i : Fin 3) : ∃ p : Vec, ∀ j,
    witness u v h j+delta i j=mixed u v (h i).1 (h i).2 j+d*p j := by
  have hex : ∀ j, ∃ p, env u v h j=req u v h i j+d*p := by
    intro j
    apply mod_eq_difference (max3_ge (fun i => req u v h i j) i)
    exact (env_mod ha i j).symm
  let p : Vec := fun j => Classical.choose (hex j)
  refine ⟨p,?_⟩
  intro j
  have he := Classical.choose_spec (hex j)
  have he' : env u v h j=req u v h i j+d*p j := he
  have hp := env_pos u v h j
  have hd := delta_le_one i j
  unfold witness req at *
  omega

theorem aligned_to_socle {d : Nat} {u v : Vec} {h : Counts}
    (hd : 0<d) (hu : sum3 u=d) (hv : sum3 v=d) (ha : Aligned d u v h) :
    ∃ k, Socle0 d u v k (witness u v h) := by
  have hp := aligned_rep ha (0:Fin 3)
  obtain ⟨p,hp⟩ := hp
  let k := (h 0).1+(h 0).2+sum3 p
  have hr : Rep d u v k (fun j => witness u v h j+delta 0 j) :=
    ⟨(h 0).1,(h 0).2,p,rfl,hp⟩
  have hs := rep_degree hu hv hr
  rw [sum3_add,sum3_delta] at hs
  refine ⟨k,hs,?_⟩
  intro i
  obtain ⟨p',hp'⟩ := aligned_rep ha i
  let k' := (h i).1+(h i).2+sum3 p'
  have hr' : Rep d u v k' (fun j => witness u v h j+delta i j) :=
    ⟨(h i).1,(h i).2,p',rfl,hp'⟩
  have hs' := rep_degree hu hv hr'
  rw [sum3_add,sum3_delta] at hs'
  have hk : k'=k := Nat.mul_left_cancel hd (hs'.symm.trans hs)
  rw [← hk]
  exact hr'

theorem envelope_bound {d : Nat} {u v : Vec} {h : Counts} {S T k : Nat}
    (hd : 2≤d) (hu : sum3 u=d) (hv : sum3 v=d)
    (hS : ∀ i,(h i).1≤S) (hT : ∀ i,(h i).2≤T)
    (hs : Socle0 d u v k (witness u v h)) : k≤S+T := by
  have hh : ∀ j, witness u v h j ≤ mixed u v S T j := by
    intro j
    have hm : env u v h j ≤ mixed u v S T j+1 := by
      apply max3_le
      intro i
      unfold req mixed
      have h1 := Nat.mul_le_mul_right (u j) (hS i)
      have h2 := Nat.mul_le_mul_right (v j) (hT i)
      omega
    unfold witness
    omega
  have hsum := sum3_mono hh
  rw [sum3_mixed hu hv] at hsum
  have he := hs.1
  by_cases hn : k≤S+T
  · exact hn
  · have hlt : S+T+1≤k := by omega
    have hmul := Nat.mul_le_mul_left d hlt
    rw [Nat.mul_add,Nat.mul_one] at hmul
    omega

theorem mod_mul_add_eq {d s t u v p : Nat} :
    (s%d*u+t%d*v+d*p)%d=(s*u+t*v)%d := by
  rw [Nat.add_mul_mod_self_left]
  rw [Nat.add_mod (s%d*u) (t%d*v), Nat.mul_mod (s%d) u,
    Nat.mul_mod (t%d) v, Nat.mod_mod,Nat.mod_mod]
  rw [Nat.add_mod (s*u) (t*v),Nat.mul_mod s u,Nat.mul_mod t v]

theorem rep_reduced {d k : Nat} {u v a : Vec} (hd : 0<d)
    (h : Rep d u v k a) :
    ∃ s t : Nat, s<d ∧ t<d ∧
      ∀ j, mixed u v s t j≤a j ∧ mixed u v s t j%d=a j%d := by
  obtain ⟨s,t,p,hk,ha⟩ := h
  refine ⟨s%d,t%d,Nat.mod_lt _ hd,Nat.mod_lt _ hd,?_⟩
  intro j
  rw [ha j]
  unfold mixed
  constructor
  · have h1 := Nat.mul_le_mul_right (u j) (Nat.mod_le s d)
    have h2 := Nat.mul_le_mul_right (v j) (Nat.mod_le t d)
    omega
  · rw [Nat.add_mul_mod_self_left]
    simpa using (mod_mul_add_eq (d:=d) (s:=s) (t:=t) (u:=u j) (v:=v j) (p:=0))

theorem socle_to_aligned {d k : Nat} {u v a : Vec} (hd : 0<d)
    (hs : Socle0 d u v k a) :
    ∃ h : Counts, (∀ i,(h i).1<d ∧ (h i).2<d) ∧ Aligned d u v h ∧
      ∀ j,witness u v h j≤a j := by
  have he : ∀ i, ∃ st : Nat×Nat, st.1<d ∧ st.2<d ∧
      ∀ j, mixed u v st.1 st.2 j≤a j+delta i j ∧
           mixed u v st.1 st.2 j%d=(a j+delta i j)%d := by
    intro i
    obtain ⟨s,t,h1,h2,h3⟩ := rep_reduced hd (hs.2 i)
    exact ⟨(s,t),h1,h2,h3⟩
  let h : Counts := fun i => Classical.choose (he i)
  have hp : ∀ i, (h i).1<d ∧ (h i).2<d ∧ ∀ j,
      mixed u v (h i).1 (h i).2 j≤a j+delta i j ∧
      mixed u v (h i).1 (h i).2 j%d=(a j+delta i j)%d := fun i => Classical.choose_spec (he i)
  have hreq : ∀ i j, req u v h i j%d=(a j+1)%d := by
    intro i j
    unfold req
    rw [Nat.add_mod, (hp i).2.2 j |>.2, ← Nat.add_mod]
    have hdelta := delta_le_one i j
    congr 1
    omega
  refine ⟨h,fun i=>⟨(hp i).1,(hp i).2.1⟩,fun i i' j=>(hreq i j).trans (hreq i' j).symm,?_⟩
  intro j
  have hh : env u v h j≤a j+1 := by
    apply max3_le
    intro i
    unfold req
    have hc := (hp i).2.2 j |>.1
    have hdelta := delta_le_one i j
    omega
  unfold witness
  omega

theorem onset_exact {d k : Nat} {u v a : Vec} (hd : 0<d) (hu : sum3 u=d) (hv : sum3 v=d)
    (hs : Socle0 d u v k a) :
    ∃ h : Counts, (∀ i,(h i).1<d ∧ (h i).2<d) ∧ Aligned d u v h ∧
      ∃ k', k'≤k ∧ Socle0 d u v k' (witness u v h) := by
  obtain ⟨h,hbox,ha,hdom⟩ := socle_to_aligned hd hs
  obtain ⟨k',hs'⟩ := aligned_to_socle hd hu hv ha
  have hsum := sum3_mono hdom
  have he := hs.1
  have he' := hs'.1
  have hmul : d*k'≤d*k := by omega
  exact ⟨h,hbox,ha,k',Nat.le_of_mul_le_mul_left hmul hd,hs'⟩

theorem mod_shift_up {d a b : Nat} (hab : b≤a) (ha : a<d) :
    (a+(d-b))%d=a-b := by
  have hb : b≤d := by omega
  have he : a+(d-b)=(a-b)+d := by omega
  rw [he,Nat.add_mod_right,Nat.mod_eq_of_lt (by omega)]

theorem mod_shift_down {d a b : Nat} (hab : a<b) (hb : b≤d) :
    (a+(d-b))%d=a+(d-b) :=
  Nat.mod_eq_of_lt (by omega)

theorem arc_sorted {d x y z : Nat} (hxy : x≤y) (hyz : y≤z) (hz : z<d) :
    ∃ t, (x+t)%d≤2*d/3 ∧ (y+t)%d≤2*d/3 ∧ (z+t)%d≤2*d/3 := by
  let g1 := y-x
  let g2 := z-y
  let g3 := d+x-z
  have hg : g1+g2+g3=d := by dsimp [g1,g2,g3]; omega
  by_cases h1 : g2≤g1 ∧ g3≤g1
  · refine ⟨d-y,?_⟩
    have hg1 : d-g1≤2*d/3 := by omega
    have hx : x<y := by dsimp [g1,g2,g3] at *; omega
    rw [mod_shift_down hx (by omega),mod_shift_up (Nat.le_refl y) (by omega),
      mod_shift_up hyz hz]
    dsimp [g1] at hg1
    omega
  · by_cases h2 : g1≤g2 ∧ g3≤g2
    · refine ⟨d-z,?_⟩
      have hg2 : d-g2≤2*d/3 := by omega
      have hy : y<z := by dsimp [g1,g2,g3] at *; omega
      rw [mod_shift_down (by omega : x<z) (by omega),mod_shift_down hy (by omega),
        mod_shift_up (Nat.le_refl z) hz]
      dsimp [g2] at hg2
      omega
    · have h3 : g1≤g3 ∧ g2≤g3 := by omega
      have hg3 : d-g3≤2*d/3 := by omega
      refine ⟨d-x,?_⟩
      rw [mod_shift_up (Nat.le_refl x) (by omega),mod_shift_up hxy (by omega),
        mod_shift_up (by omega : x≤z) hz]
      dsimp [g3] at hg3
      omega

theorem arc_three {d x y z : Nat} (hx : x<d) (hy : y<d) (hz : z<d) :
    ∃ t, (x+t)%d≤2*d/3 ∧ (y+t)%d≤2*d/3 ∧ (z+t)%d≤2*d/3 := by
  by_cases hxy : x≤y
  · by_cases hyz : y≤z
    · exact arc_sorted hxy hyz hz
    · by_cases hxz : x≤z
      · obtain ⟨t,h1,h2,h3⟩ := arc_sorted hxz (by omega : z≤y) hy
        exact ⟨t,h1,h3,h2⟩
      · obtain ⟨t,h1,h2,h3⟩ := arc_sorted (by omega : z≤x) hxy hy
        exact ⟨t,h2,h3,h1⟩
  · by_cases hxz : x≤z
    · obtain ⟨t,h1,h2,h3⟩ := arc_sorted (by omega : y≤x) hxz hz
      exact ⟨t,h2,h1,h3⟩
    · by_cases hyz : y≤z
      · obtain ⟨t,h1,h2,h3⟩ := arc_sorted hyz (by omega : z≤x) hx
        exact ⟨t,h3,h1,h2⟩
      · obtain ⟨t,h1,h2,h3⟩ := arc_sorted (by omega : z≤y) (by omega : y≤x) hx
        exact ⟨t,h3,h2,h1⟩

def translate (d : Nat) (h : Counts) (s t : Nat) : Counts :=
  fun i => (( (h i).1+s)%d, ((h i).2+t)%d)

theorem mod_sum_reduce {d a b c e f : Nat} :
    (a%d*b+c%d*e+f)%d=(a*b+c*e+f)%d := by
  rw [Nat.add_mod (a%d*b+c%d*e) f,Nat.add_mod (a%d*b) (c%d*e),
    Nat.mul_mod (a%d) b,Nat.mul_mod (c%d) e,Nat.mod_mod,Nat.mod_mod]
  rw [Nat.add_mod (a*b+c*e) f,Nat.add_mod (a*b) (c*e),Nat.mul_mod a b,Nat.mul_mod c e]

theorem req_translate (d : Nat) (u v : Vec) (h : Counts) (s t : Nat) (i j : Fin 3) :
    req u v (translate d h s t) i j % d =
       (req u v h i j + s*u j+t*v j)%d := by
  unfold req mixed translate
  simp only
  rw [mod_sum_reduce,Nat.add_mul,Nat.add_mul]
  congr 1
  omega

theorem translate_aligned {d : Nat} {u v : Vec} {h : Counts} (ha : Aligned d u v h)
    (s t : Nat) : Aligned d u v (translate d h s t) := by
  intro i i' j
  rw [req_translate,req_translate]
  rw [Nat.add_mod (req u v h i j+s*u j) (t*v j),
    Nat.add_mod (req u v h i j) (s*u j),ha i i' j,
    ← Nat.add_mod (req u v h i' j) (s*u j),← Nat.add_mod]

theorem compress_triple {d : Nat} {h : Counts}
    (hbox : ∀ i,(h i).1<d ∧ (h i).2<d) :
    ∃ s t, ∀ i, (translate d h s t i).1≤2*d/3 ∧ (translate d h s t i).2≤2*d/3 := by
  obtain ⟨s,hs0,hs1,hs2⟩ := arc_three (hbox 0).1 (hbox 1).1 (hbox 2).1
  obtain ⟨t,ht0,ht1,ht2⟩ := arc_three (hbox 0).2 (hbox 1).2 (hbox 2).2
  refine ⟨s,t,?_⟩
  intro i
  rcases fin3_cases i with he|he|he <;> subst i
  · exact ⟨hs0,ht0⟩
  · exact ⟨hs1,ht1⟩
  · exact ⟨hs2,ht2⟩

theorem root_arc_bound {d : Nat} {u v : Vec} {h : Counts}
    (hd : 2≤d) (hu : sum3 u=d) (hv : sum3 v=d)
    (hbox : ∀ i,(h i).1<d ∧ (h i).2<d) (ha : Aligned d u v h) :
    ∃ k a, 1≤k ∧ k≤2*(2*d/3) ∧ Socle0 d u v k a := by
  obtain ⟨s,t,hst⟩ := compress_triple hbox
  obtain ⟨k,hs⟩ := aligned_to_socle (by omega : 0<d) hu hv (translate_aligned ha s t)
  have hk := envelope_bound hd hu hv (fun i=>(hst i).1) (fun i=>(hst i).2) hs
  have he := hs.1
  have hkpos : 1≤k := by
    by_cases hz : k=0
    · simp [hz] at he
    · omega
  exact ⟨k,witness u v (translate d h s t),hkpos,by omega,hs⟩

theorem root_arc_from_any_socle {d k : Nat} {u v a : Vec}
    (hd : 2≤d) (hu : sum3 u=d) (hv : sum3 v=d) (hs : Socle0 d u v k a) :
    ∃ k' a', 1≤k' ∧ k'≤2*(2*d/3) ∧ Socle0 d u v k' a' := by
  obtain ⟨h,hbox,ha,_⟩ := socle_to_aligned (by omega : 0<d) hs
  exact root_arc_bound hd hu hv hbox ha

theorem socle0_persist {d k : Nat} {u v a : Vec} (hs : Socle0 d u v k a) :
    Socle0 d u v (k+1) (fun j => a j+d*delta 0 j) := by
  constructor
  · rw [sum3_add,sum3_scale,sum3_delta,Nat.mul_one,Nat.mul_add,Nat.mul_one]
    have h := hs.1
    omega
  · intro i
    obtain ⟨s,t,p,hk,hp⟩ := hs.2 i
    refine ⟨s,t,fun j=>p j+delta 0 j,?_ ,?_⟩
    · rw [sum3_add,sum3_delta]
      omega
    · intro j
      change a j+d*delta 0 j+delta i j = mixed u v s t j+d*(p j+delta 0 j)
      rw [Nat.mul_add]
      have h := hp j
      change a j+delta i j = mixed u v s t j+d*p j at h
      omega

#print axioms RootLifts104.rep_degree
#print axioms RootLifts104.aligned_rep
#print axioms RootLifts104.aligned_to_socle
#print axioms RootLifts104.envelope_bound
#print axioms RootLifts104.socle_to_aligned
#print axioms RootLifts104.onset_exact
#print axioms RootLifts104.arc_sorted
#print axioms RootLifts104.arc_three
#print axioms RootLifts104.translate_aligned
#print axioms RootLifts104.compress_triple
#print axioms RootLifts104.root_arc_bound
#print axioms RootLifts104.root_arc_from_any_socle
#print axioms RootLifts104.socle0_persist
end RootLifts104
