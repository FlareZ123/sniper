import Lean

namespace Mycielski112

abbrev Adj (V : Type) := V → V → Prop
def Colorable {V : Type} (adj : Adj V) (k : Nat) : Prop :=
  ∃ f : V → Fin k, ∀ u v, adj u v → f u ≠ f v

def stripColor {k : Nat} (a b : Fin (k+1)) (h : b≠a) : Fin k :=
  ⟨if b.val<a.val then b.val else b.val-1, by
    have hb := b.isLt
    have ha := a.isLt
    have hne : b.val≠a.val := fun he => h (Fin.ext he)
    split <;> omega⟩

theorem strip_inj {k : Nat} (a b c : Fin (k+1)) (hb : b≠a) (hc : c≠a)
    (he : stripColor a b hb = stripColor a c hc) : b=c := by
  have h := congrArg Fin.val he
  have hb' : b.val≠a.val := fun h => hb (Fin.ext h)
  have hc' : c.val≠a.val := fun h => hc (Fin.ext h)
  apply Fin.ext
  simp only [stripColor] at h
  split at h <;> split at h <;> omega

/-- The noncolorability direction of the Mycielski construction, with
    precisely the edge hypotheses used by the recoloring argument. -/
theorem myc_pullback {V W : Type} {adj : Adj V} {madj : Adj W}
    (orig shadow : V→W) (apex : W)
    (hoo : ∀ u v,adj u v → madj (orig u) (orig v))
    (hso : ∀ u v,adj u v → madj (shadow u) (orig v))
    (hos : ∀ u v,adj u v → madj (orig u) (shadow v))
    (hsa : ∀ v,madj (shadow v) apex) (k : Nat) :
    Colorable madj (k+1) → Colorable adj k := by
  classical
  intro ⟨f,hf⟩
  let a := f apex
  let g (v : V) := if f (orig v)=a then f (shadow v) else f (orig v)
  have hg (v : V) : g v≠a := by
    unfold g; split
    · exact hf (shadow v) apex (hsa v)
    · assumption
  refine ⟨fun v => stripColor a (g v) (hg v),?_⟩
  intro u v huv he
  have hge := strip_inj a (g u) (g v) (hg u) (hg v) he
  have hoo' := hf (orig u) (orig v) (hoo u v huv)
  have hso' := hf (shadow u) (orig v) (hso u v huv)
  have hos' := hf (orig u) (shadow v) (hos u v huv)
  unfold g at hge
  split at hge <;> split at hge
  · rename_i h1 h2
    exact hoo' (h1.trans h2.symm)
  · exact hso' hge
  · exact hos' hge
  · exact hoo' hge

def myc (n : Nat) (adj : Nat→Nat→Bool) (u v : Nat) : Bool :=
  if u<n then
    if v<n then adj u v else if v<2*n then adj u (v-n) else false
  else if u<2*n then
    if v<n then adj (u-n) v else decide (v=2*n)
  else if u=2*n then decide (n≤v ∧ v<2*n) else false

def a2 (u v : Nat) : Bool := decide (u<2 ∧ v<2 ∧ u≠v)
def a5 := myc 2 a2
def a11 := myc 5 a5
def a23 := myc 11 a11

def asAdj (n : Nat) (a : Nat→Nat→Bool) : Adj (Fin n) := fun u v => a u.val v.val=true

def orig (n : Nat) (v : Fin n) : Fin (2*n+1) := ⟨v.val,by have := v.isLt; omega⟩
def shadow (n : Nat) (v : Fin n) : Fin (2*n+1) := ⟨n+v.val,by have := v.isLt; omega⟩
def apex (n : Nat) : Fin (2*n+1) := ⟨2*n,by omega⟩

theorem myc_oo {n : Nat} (a : Nat→Nat→Bool) (u v : Fin n) (h : asAdj n a u v) :
    asAdj (2*n+1) (myc n a) (orig n u) (orig n v) := by
  simpa [asAdj,myc,orig,u.isLt,v.isLt] using h

theorem myc_so {n : Nat} (a : Nat→Nat→Bool) (u v : Fin n) (h : asAdj n a u v) :
    asAdj (2*n+1) (myc n a) (shadow n u) (orig n v) := by
  have h1 : ¬ n+u.val<n := by omega
  have h2 : n+u.val<2*n := by have := u.isLt; omega
  simpa [asAdj,myc,shadow,orig,h1,h2,v.isLt] using h

theorem myc_os {n : Nat} (a : Nat→Nat→Bool) (u v : Fin n) (h : asAdj n a u v) :
    asAdj (2*n+1) (myc n a) (orig n u) (shadow n v) := by
  have h1 : ¬ n+v.val<n := by omega
  have h2 : n+v.val<2*n := by have := v.isLt; omega
  simpa [asAdj,myc,shadow,orig,h1,h2,u.isLt] using h

theorem myc_sa {n : Nat} (a : Nat→Nat→Bool) (v : Fin n) :
    asAdj (2*n+1) (myc n a) (shadow n v) (apex n) := by
  have h1 : ¬ n+v.val<n := by omega
  have h2 : n+v.val<2*n := by have := v.isLt; omega
  have h3 : ¬ 2*n<n := by omega
  simp [asAdj,myc,shadow,apex,h1,h2,h3]

theorem myc_color_pullback (n k : Nat) (a : Nat→Nat→Bool) :
    Colorable (asAdj (2*n+1) (myc n a)) (k+1) → Colorable (asAdj n a) k :=
  myc_pullback (orig n) (shadow n) (apex n) (myc_oo a) (myc_so a) (myc_os a) (myc_sa a) k

theorem a2_not_one : ¬ Colorable (asAdj 2 a2) 1 := by
  intro ⟨f,hf⟩
  have h : asAdj 2 a2 0 1 := by change a2 0 1=true; decide
  have h' := hf 0 1 h
  have he : f 0=f 1 := by apply Fin.ext; have h0 := (f 0).isLt; have h1 := (f 1).isLt; omega
  exact h' he

theorem a23_not_four : ¬ Colorable (asAdj 23 a23) 4 := by
  intro h
  have h11 : Colorable (asAdj 11 a11) 3 := myc_color_pullback 11 3 a11 h
  have h5 : Colorable (asAdj 5 a5) 2 := myc_color_pullback 5 2 a5 h11
  have h2 : Colorable (asAdj 2 a2) 1 := myc_color_pullback 2 1 a2 h5
  exact a2_not_one h2

def mycCol (n k : Nat) (f : Nat→Nat) (v : Nat) : Nat :=
  if v<n then f v else if v<2*n then f (v-n) else k

theorem c23_bound : ∀ v : Fin 23, mycCol 11 4 (mycCol 5 3 (mycCol 2 2 id)) v.val<5 := by decide

def c23 (v : Fin 23) : Fin 5 :=
  ⟨mycCol 11 4 (mycCol 5 3 (mycCol 2 2 id)) v.val,c23_bound v⟩

theorem a23_five_proper : ∀ u v : Fin 23, a23 u.val v.val=true → c23 u≠c23 v := by decide

theorem a23_five : Colorable (asAdj 23 a23) 5 := ⟨c23,a23_five_proper⟩

theorem a23_symm : ∀ u v : Fin 23, a23 u.val v.val=true → a23 v.val u.val=true := by decide

theorem a23_irrefl : ∀ v : Fin 23, a23 v.val v.val=false := by decide

def base (n x : Nat) := if x<n then x else x-n

theorem myc_apex_left (n : Nat) (a : Nat→Nat→Bool) (v : Nat) :
    myc n a (2*n) v=true → n≤v ∧ v<2*n := by
  have h1 : ¬ 2*n<n := by omega
  simp [myc,h1]

theorem myc_apex_right (n : Nat) (a : Nat→Nat→Bool) (v : Nat) :
    myc n a v (2*n)=true → n≤v ∧ v<2*n := by
  have h1 : ¬ 2*n<n := by omega
  unfold myc
  split
  · rename_i h; simp [h1]
  · split
    · rename_i h h'; simp [h1]; omega
    · split <;> simp [h1]

theorem myc_shadow_indep (n : Nat) (a : Nat→Nat→Bool) (u v : Nat)
    (hu : n≤u ∧ u<2*n) (hv : n≤v ∧ v<2*n) : myc n a u v=false := by
  have hu' : ¬u<n := by omega
  have hv' : ¬v<n := by omega
  have hv'' : v≠2*n := by omega
  simp [myc,hu',hv',hu.2,hv'']

theorem myc_base_edge (n : Nat) (a : Nat→Nat→Bool) (u v : Nat)
    (hu : u<2*n) (hv : v<2*n) : myc n a u v=true → a (base n u) (base n v)=true := by
  by_cases hu' : u<n <;> by_cases hv' : v<n <;> simp [myc,base,hu',hv',hu,hv,show v≠2*n by omega]

theorem myc_triangle (n : Nat) (a : Nat→Nat→Bool)
    (ht : ∀ u v w, u<n → v<n → w<n → a u v=true → a u w=true → a v w=true → False)
    (u v w : Nat) (hu : u<2*n+1) (hv : v<2*n+1) (hw : w<2*n+1)
    (huv : myc n a u v=true) (huw : myc n a u w=true) (hvw : myc n a v w=true) : False := by
  by_cases hu' : u=2*n
  · subst u
    have hv' := myc_apex_left n a v huv
    have hw' := myc_apex_left n a w huw
    rw [myc_shadow_indep n a v w hv' hw'] at hvw
    contradiction
  by_cases hv' : v=2*n
  · subst v
    have hu'' := myc_apex_right n a u huv
    have hw' := myc_apex_left n a w hvw
    rw [myc_shadow_indep n a u w hu'' hw'] at huw
    contradiction
  by_cases hw' : w=2*n
  · subst w
    have hu'' := myc_apex_right n a u huw
    have hv'' := myc_apex_right n a v hvw
    rw [myc_shadow_indep n a u v hu'' hv''] at huv
    contradiction
  have hb (x : Nat) (hx : x<2*n) : base n x<n := by unfold base; split <;> omega
  have hu'' : u<2*n := by omega
  have hv'' : v<2*n := by omega
  have hw'' : w<2*n := by omega
  exact ht _ _ _ (hb u hu'') (hb v hv'') (hb w hw'')
    (myc_base_edge n a u v hu'' hv'' huv)
    (myc_base_edge n a u w hu'' hw'' huw)
    (myc_base_edge n a v w hv'' hw'' hvw)

theorem a2_triangle (u v w : Nat) (hu : u<2) (hv : v<2) (hw : w<2)
    (huv : a2 u v=true) (huw : a2 u w=true) (hvw : a2 v w=true) : False := by
  simp [a2] at huv huw hvw
  omega

theorem a23_triangle_free (u v w : Fin 23) :
    a23 u.val v.val=true → a23 u.val w.val=true → a23 v.val w.val=true → False :=
  myc_triangle 11 a11 (myc_triangle 5 a5 (myc_triangle 2 a2 a2_triangle)) u.val v.val w.val u.isLt v.isLt w.isLt

def d23 (i : Fin 4) : Fin 23 := if i=0 then 0 else if i=1 then 4 else if i=2 then 10 else 22

theorem d23_inj : ∀ i j : Fin 4, d23 i=d23 j → i=j := by decide
theorem d23_dom : ∀ v : Fin 23, (∀ i : Fin 4,d23 i≠v) → ∃ i : Fin 4,a23 v.val (d23 i).val=true := by decide

/-- A direct maximum-anchor coloring proves chi <= |D|+1 for any
    triangle-free graph with a three-element dominating enumeration,
    permitting repeated anchors. -/
theorem fin3_max (p : Fin 3 → Prop) (h : ∃ i,p i) : ∃ j,p j ∧ ∀ i,p i → i.val≤j.val := by
  classical
  by_cases h2 : p 2
  · exact ⟨2,h2,fun i _ => by have := i.isLt; omega⟩
  by_cases h1 : p 1
  · refine ⟨1,h1,?_⟩
    intro i hi
    by_cases he : i=2
    · exact False.elim (h2 (he ▸ hi))
    · have hne : i.val≠2 := fun h => he (Fin.ext h)
      have := i.isLt; omega
  · obtain ⟨i,hi⟩ := h
    have he : i=0 := by
      apply Fin.ext
      have hne1 : i.val≠1 := fun h => h1 ((show i=1 from Fin.ext h) ▸ hi)
      have hne2 : i.val≠2 := fun h => h2 ((show i=2 from Fin.ext h) ▸ hi)
      have := i.isLt; omega
    refine ⟨0,he ▸ hi,?_⟩
    intro j hj
    have hne1 : j.val≠1 := fun h => h1 ((show j=1 from Fin.ext h) ▸ hj)
    have hne2 : j.val≠2 := fun h => h2 ((show j=2 from Fin.ext h) ▸ hj)
    have := j.isLt; omega

theorem dom_three_color {V : Type} (adj : Adj V) (d : Fin 3→V)
    (hs : ∀ u v,adj u v → adj v u) (hi : ∀ u,¬adj u u)
    (ht : ∀ u v w,adj u v → adj u w → adj v w → False)
    (hd : ∀ v,(∀ i,d i≠v) → ∃ i,adj v (d i)) : Colorable adj 4 := by
  classical
  let valid (v : V) (c : Fin 4) := (∃ i : Fin 3,d i=v ∧ c.val=i.val) ∨
    (∃ j : Fin 3,adj v (d j) ∧ c.val=j.val+1 ∧ ∀ i,adj v (d i) → i.val≤j.val)
  have hv (v : V) : ∃ c,valid v c := by
    by_cases h : ∃ i,d i=v
    · obtain ⟨i,hi⟩ := h
      exact ⟨⟨i.val,by have := i.isLt; omega⟩,Or.inl ⟨i,hi,rfl⟩⟩
    · obtain ⟨j,hj,hmax⟩ := fin3_max (fun i => adj v (d i)) (hd v (fun i he => h ⟨i,he⟩))
      exact ⟨⟨j.val+1,by have := j.isLt; omega⟩,Or.inr ⟨j,hj,rfl,hmax⟩⟩
  let f v := Classical.choose (hv v)
  have hf v := Classical.choose_spec (hv v)
  refine ⟨f,?_⟩
  intro u v huv he
  have hu : valid u (f u) := hf u
  have hv' : valid v (f u) := he.symm ▸ hf v
  rcases hu with ⟨i,hi',he'⟩|⟨j,hj,he',hmax⟩ <;>
    rcases hv' with ⟨l,hl,he''⟩|⟨m,hm,he'',hmax'⟩
  · have hil : i=l := Fin.ext (he'.symm.trans he'')
    have huv' : u=v := hi'.symm.trans (hil.symm ▸ hl)
    exact hi u (huv'.symm ▸ huv)
  · have hle := hmax' i (by rw [hi']; exact hs u v huv)
    omega
  · have hle := hmax l (by rw [hl]; exact huv)
    omega
  · have hjm : j=m := Fin.ext (by omega)
    exact ht u v (d j) huv hj (hjm ▸ hm)

theorem a23_no_dom3 (d : Fin 3→Fin 23)
    (hd : ∀ v,(∀ i,d i≠v) → ∃ i,asAdj 23 a23 v (d i)) : False := by
  exact a23_not_four (dom_three_color (asAdj 23 a23) d a23_symm
    (fun v h => by have hh := a23_irrefl v; unfold asAdj at h; rw [hh] at h; contradiction)
    a23_triangle_free hd)

#print axioms strip_inj
#print axioms myc_pullback
#print axioms myc_color_pullback
#print axioms a23_not_four
#print axioms a23_five
#print axioms a23_symm
#print axioms a23_irrefl
#print axioms a23_triangle_free
#print axioms d23_inj
#print axioms d23_dom
#print axioms dom_three_color
#print axioms a23_no_dom3

end Mycielski112
