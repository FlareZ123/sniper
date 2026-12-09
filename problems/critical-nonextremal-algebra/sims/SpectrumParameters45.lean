import SpectrumEvenCritical45
open Lean.Grind DimensionSpectrum45 SpectrumFourier45 SpectrumSignature45 SpectrumCoordinates45 SpectrumEvenCritical45
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
namespace SpectrumParameters45
variable {F I : Type} [Field F] [DecidableEq F] [DecidableEq I]

-- Rootless a+s+s^2 over a finite characteristic-two field.  The map
-- s -> s+s^2 takes the same value at 0 and 1, so its image is covered by
-- the strictly shorter list of nonzero inputs.
theorem rootless_exists (ls : List F) (hl : unitsList ls) (h2 : (2:F)=0) :
    ∃ a : F, ∀ s : F, a+s+s*s≠0 := by
  let all := (0:F)::ls
  let bad := ls.map (fun s=> -s-s*s)
  have hn : all.Nodup := List.nodup_cons.mpr ⟨fun h=>(hl.2 0).mp h rfl,hl.1⟩
  have hlen : bad.length<all.length := by simp [bad,all]
  obtain ⟨a,ha,hbad⟩ := exists_outside all bad hn hlen
  refine ⟨a,?_⟩
  intro s h
  apply hbad
  by_cases hs : s=0
  · have h1 := (hl.2 1).mpr (Ne.symm (Field.zero_ne_one (α:=F)))
    apply List.mem_map.mpr
    exact ⟨1,h1,by grind⟩
  · apply List.mem_map.mpr
    exact ⟨s,(hl.2 s).mpr hs,by grind⟩

-- Any list of at least two distinct indices can receive nonzero weights
-- of sum zero in characteristic two, as long as a third field element
-- distinct from zero and one exists. Pair off, with one triple if needed.
@[elab_as_elim] theorem list_twoStep {A : Type} {P : List A → Prop}
    (nil : P []) (singleton : ∀ a, P [a])
    (cons_cons : ∀ a b l, P l → P (a::b::l)) : ∀ l, P l
  | [] => nil
  | [a] => singleton a
  | a::b::l => cons_cons a b l (list_twoStep nil singleton cons_cons l)

theorem zero_sum_weights (l : List I) (hn : l.Nodup) (hlen : 2≤l.length)
    (h2 : (2:F)=0) (c : F) (hc0 : c≠0) (hc1 : c≠1) :
    ∃ f : I → F, (∀ j∈l, f j≠0) ∧ total l f=0 := by
  induction l using list_twoStep with
  | nil => simp at hlen
  | singleton a => simp at hlen
  | cons_cons a b l ih =>
    have hna := (List.nodup_cons.mp hn).1
    have hnb := (List.nodup_cons.mp (List.nodup_cons.mp hn).2).1
    have hnl := (List.nodup_cons.mp (List.nodup_cons.mp hn).2).2
    have hab : a≠b := by intro h; apply hna; simp [h]
    by_cases hshort : l.length<2
    · cases l with
      | nil =>
        refine ⟨fun _=>1,?_,?_⟩
        · intro j hj; exact Ne.symm Field.zero_ne_one
        · simp only [total_cons,total,List.map_nil,List.sum_nil]; grind
      | cons d l =>
        have hlen0 : l.length=0 := by simp at hshort; omega
        have he : l=[] := List.eq_nil_of_length_eq_zero hlen0
        subst l
        have had : a≠d := by intro h; apply hna; simp [h]
        have hbd : b≠d := by intro h; apply hnb; simp [h]
        let f := fun j=>if j=a then (1:F) else if j=b then c else 1+c
        have hfa : f a=1 := by simp [f]
        have hfb : f b=c := by simp [f,Ne.symm hab]
        have hfd : f d=1+c := by simp [f,Ne.symm had,Ne.symm hbd]
        refine ⟨f,?_,?_⟩
        · intro j hj
          simp only [List.mem_cons,List.mem_nil_iff,or_false] at hj
          rcases hj with h|h|h <;> subst j <;> grind [Field.zero_ne_one]
        · rw [total_cons,total_cons,total_cons,hfa,hfb,hfd]
          change 1+(c+(1+c+0))=0
          grind
    · have hlenl : 2≤l.length := by omega
      obtain ⟨g,hg,hgs⟩ := ih hnl hlenl
      let f := fun j=>if j=a ∨ j=b then (1:F) else g j
      have hfa : f a=1 := by simp [f]
      have hfb : f b=1 := by simp [f]
      have htail : ∀ j∈l, f j=g j := by
        intro j hj
        have hja : j≠a := by intro h; subst j; exact hna (by simp [hj])
        have hjb : j≠b := by intro h; subst j; exact hnb hj
        simp [f,hja,hjb]
      refine ⟨f,?_,?_⟩
      · intro j hj
        rcases List.mem_cons.mp hj with h|h
        · subst j; rw [hfa]; exact Ne.symm Field.zero_ne_one
        · rcases List.mem_cons.mp h with h|h
          · subst j; rw [hfb]; exact Ne.symm Field.zero_ne_one
          · rw [htail j h]; exact hg j h
      · rw [total_cons,total_cons,hfa,hfb,total_congr l f g htail,hgs]; grind

theorem pow_nonzero (x : F) (h : x≠0) (n : Nat) : x^n≠0 := by
  induction n with
  | zero => rw [Semiring.pow_zero]; exact Ne.symm Field.zero_ne_one
  | succ n ih => rw [Semiring.pow_succ]; grind

-- All cyclic moments can be made nonzero simultaneously. For the last
-- weight, residue zero already succeeds; the remaining n-1 forbidden
-- values cannot exhaust the n nonzero field elements.
theorem moment_weights_exists (ls : List F) (l : List I) (t : I → F)
    (hl : unitsList ls) (hn : l.Nodup) (hlen : 3≤l.length)
    (ht : ∀ j∈l, t j≠0) (h2 : (2:F)=0) (c : F) (hc0 : c≠0) (hc1 : c≠1) :
    ∃ C : I → F, (∀ j∈l, C j≠0) ∧ ∀ d<ls.length, moment l t C d≠0 := by
  cases l with
  | nil => simp at hlen
  | cons j l =>
    have hjl := (List.nodup_cons.mp hn).1
    have hnl := (List.nodup_cons.mp hn).2
    have hlenl : 2≤l.length := by simp at hlen; omega
    obtain ⟨g,hg,hgs⟩ := zero_sum_weights l hnl hlenl h2 c hc0 hc1
    let bad := (List.range (ls.length-1)).map (fun d=> -(moment l t g (d+1))/((t j)^(d+1)))
    have hpos := units_pos ls hl
    have hbad : bad.length<ls.length := by simp [bad]; omega
    obtain ⟨b,hb,hbnot⟩ := exists_outside ls bad hl.1 hbad
    have hb0 := (hl.2 b).mp hb
    let C := fun i=>if i=j then b else g i
    have hCj : C j=b := by simp [C]
    have hCl : ∀ i∈l, C i=g i := by
      intro i hi
      have hne : i≠j := by intro h; subst i; exact hjl hi
      simp [C,hne]
    have he : ∀ d, moment (j::l) t C d=b*(t j)^d+moment l t g d := by
      intro d
      unfold moment
      rw [total_cons,hCj]
      congr 1
      apply total_congr
      intro i hi
      rw [hCl i hi]
    refine ⟨C,?_,?_⟩
    · intro i hi
      rcases List.mem_cons.mp hi with h|h
      · subst i; rw [hCj]; exact hb0
      · rw [hCl i h]; exact hg i h
    · intro d hd
      rw [he]
      by_cases hd0 : d=0
      · subst d
        have hgm : moment l t g 0=0 := by
          unfold moment
          calc
            _ = total l g := by apply total_congr; intro i hi; rw [Semiring.pow_zero]; grind
            _ = 0 := hgs
        rw [hgm,Semiring.pow_zero]
        grind
      · intro h
        have htd := pow_nonzero (t j) (ht j (by simp)) d
        have hcancel := Field.mul_inv_cancel htd
        have hh : b= -(moment l t g d)/((t j)^d) := by rw [Field.div_eq_mul_inv]; grind
        apply hbnot
        apply List.mem_map.mpr
        have hdl : d-1<ls.length-1 := by omega
        have hds : d-1+1=d := by omega
        refine ⟨d-1,List.mem_range.mpr hdl,?_⟩
        rw [hds,←hh]

-- A two-scale choice from a proper subgroup: no cyclicity theorem is
-- needed in the algebra construction once t has a proper power orbit.
theorem two_weights (n : Nat) (t c : F) (ht : t≠0) (hc : c≠0)
    (h : ∀ d<n, t^d≠c) (h2 : (2:F)=0) : ∀ d<n, t^d+c≠0 := by
  intro d hd he
  exact h d hd (by grind)

#print axioms rootless_exists
#print axioms zero_sum_weights
#print axioms moment_weights_exists
#print axioms two_weights
end SpectrumParameters45
