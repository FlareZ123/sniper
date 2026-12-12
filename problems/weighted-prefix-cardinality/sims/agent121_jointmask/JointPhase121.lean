import Std

namespace JointPhase121
abbrev Word := List Bool
abbrev Code := Word → Prop
abbrev Factors := List Word

def Good (C : Code) (u : Factors) : Prop := ∀ w ∈ u, C w
def UD (C : Code) : Prop := ∀ u v : Factors, Good C u → Good C v → u.flatten = v.flatten → u = v

def Witness (C : Code) (s : Word) : Prop :=
  ∃ u v : Factors, Good C u ∧ Good C v ∧ u ≠ [] ∧ v ≠ [] ∧
  u.head? ≠ v.head? ∧ u.flatten = v.flatten ++ s

def run (n : Nat) : Word := List.replicate n false

theorem run_add (a b : Nat) : run (a+b) = run a ++ run b := by
  simp [run, List.replicate_append_replicate]

theorem good_append {C : Code} {u v : Factors} (hu : Good C u) (hv : Good C v) : Good C (u++v) := by
  intro w h
  simp only [List.mem_append] at h
  exact h.elim (hu w) (hv w)

theorem head_append {u v : Factors} (hu : u ≠ []) : (u++v).head? = u.head? := by
  cases u <;> simp_all

theorem witness_not_empty {C : Code} (h : UD C) : ¬ Witness C [] := by
  intro hs
  obtain ⟨u,v,hu,hv,_,_,hne,eq⟩ := hs
  exact hne (congrArg List.head? (h u v hu hv (by simpa using eq)))

-- Cancel a residual against a marker or another codeword. Both witnesses
-- retain distinct first factors.
theorem witness_step {C : Code} {s w t : Word} (h : Witness C s) (hw : C w)
    (eq : s = w++t ∨ w = s++t) : Witness C t := by
  obtain ⟨u,v,hu,hv,un,vn,heads,es⟩ := h
  have hw' : Good C [w] := by simpa [Good] using hw
  have vne : v++[w] ≠ [] := by simp
  rcases eq with e | e
  · refine ⟨u,v++[w],hu,good_append hv hw',un,vne,?_,?_⟩
    · rw [head_append vn]; exact heads
    · simp [List.flatten_append, es, e, List.append_assoc]
  · refine ⟨v++[w],u,good_append hv hw',hu,vne,un,?_,?_⟩
    · rw [head_append vn]; exact Ne.symm heads
    · simp [List.flatten_append, es, e, List.append_assoc]

-- Positive pure-axis residuals reduce modulo the marker; zero remainder
-- is impossible, and the complementary nonzero residue is reachable.
theorem residue_reduce {C : Code} {m n : Nat} (hm : 0 < m) (hc : C (run m))
    (hn : Witness C (run n)) : Witness C (run (n % m)) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hlt : n < m
    · simpa [Nat.mod_eq_of_lt hlt] using hn
    · have hle : m ≤ n := by omega
      have he : run n = run m ++ run (n-m) := by
        rw [← run_add, Nat.add_sub_of_le hle]
      have hn' := witness_step hn hc (Or.inl he)
      have hi := ih (n-m) (by omega) hn'
      have eq : (n-m) % m = n % m := (Nat.mod_eq_sub_mod hle).symm
      simpa [eq] using hi

theorem residue_nonzero {C : Code} {m n : Nat} (hu : UD C) (hm : 0 < m)
    (hc : C (run m)) (hn : Witness C (run n)) : 0 < n % m := by
  have h := residue_reduce hm hc hn
  by_cases hnz : 0 < n % m
  · exact hnz
  · have he : n % m = 0 := by omega
    exact False.elim (witness_not_empty hu (by simpa [he,run] using h))

theorem residue_complement {C : Code} {m n : Nat} (hm : 0 < m)
    (hc : C (run m)) (hn : Witness C (run n)) : Witness C (run (m - n % m)) := by
  have hr := residue_reduce hm hc hn
  have he : run m = run (n % m) ++ run (m - n % m) := by
    rw [← run_add, Nat.add_sub_of_le (Nat.le_of_lt (Nat.mod_lt n hm))]
  exact witness_step hr hc (Or.inr he)

def pads (m p : Nat) : Factors := List.replicate p (run m)

theorem pads_good {C : Code} {m p : Nat} (hm : C (run m)) : Good C (pads m p) := by
  intro w hw
  have he : w = run m := List.eq_of_mem_replicate (by simpa [pads] using hw)
  exact he.symm ▸ hm

theorem pads_flatten (m p : Nat) : (pads m p).flatten = run (m*p) := by
  induction p with
  | zero => simp [pads,run]
  | succ p ih =>
    simp only [pads,List.replicate_succ,List.flatten_cons,Nat.mul_succ]
    change run m ++ (pads m p).flatten = run (m*p+m)
    rw [ih, ← run_add, Nat.add_comm]

-- If l and l'+d are congruent, enough whole marker copies make their
-- exact difference d. This avoids signed-integer alignment assumptions.
theorem align (m l l' d : Nat) (he : l % m = (l'+d) % m) :
    ∃ p q, m*p+l = d+(m*q+l') := by
  refine ⟨(l'+d)/m,l/m,?_⟩
  have h1 := Nat.mod_add_div l m
  have h2 := Nat.mod_add_div (l'+d) m
  omega

-- Transfer a nonzero leading difference by prepending the two residual
-- witnesses. The resulting signed terminal difference is itself witnessed.
theorem endpoint_transfer {C : Code} {u v : Factors} {l l' r r' d : Nat} {core : Word}
    (hu : Good C u) (hv : Good C v)
    (eu : u.flatten = run l ++ core ++ run r)
    (ev : v.flatten = run l' ++ core ++ run r')
    (hd : Witness C (run d)) (hl : l = d+l') :
    Witness C (run (max r r' - min r r')) := by
  obtain ⟨x,y,hx,hy,xn,yn,heads,ex⟩ := hd
  have hpre : y.flatten ++ run l ++ core = x.flatten ++ run l' ++ core := by
    rw [ex,hl,run_add]
    simp [List.append_assoc]
  have eU : (y++u).flatten = (y.flatten++run l++core)++run r := by
    simp [List.flatten_append,eu,List.append_assoc]
  have eV : (x++v).flatten = (y.flatten++run l++core)++run r' := by
    rw [List.flatten_append,ev]
    calc
      x.flatten ++ (run l' ++ core ++ run r') = (x.flatten ++ run l' ++ core) ++ run r' := by simp [List.append_assoc]
      _ = (y.flatten ++ run l ++ core) ++ run r' := by rw [hpre]
  by_cases hr : r' ≤ r
  · have eq : run r = run r' ++ run (r-r') := by rw [← run_add, Nat.add_sub_of_le hr]
    refine ⟨y++u,x++v,good_append hy hu,good_append hx hv,by simp [yn],by simp [xn],?_,?_⟩
    · rw [head_append yn,head_append xn]; exact Ne.symm heads
    · rw [eU,eV, Nat.max_eq_left hr, Nat.min_eq_right hr,eq]
      simp [List.append_assoc]
  · have hr' : r ≤ r' := by omega
    have eq : run r' = run r ++ run (r'-r) := by rw [← run_add, Nat.add_sub_of_le hr']
    refine ⟨x++v,y++u,good_append hx hv,good_append hy hu,by simp [xn],by simp [yn],?_,?_⟩
    · rw [head_append xn,head_append yn]; exact heads
    · rw [eU,eV,Nat.max_eq_right hr',Nat.min_eq_left hr',eq]
      simp [List.append_assoc]

-- Main cyclic phase rule for nonzero reachable leading phase differences.
-- No bounds on original exterior run lengths or list lengths are needed.
theorem phase_transfer {C : Code} {u v : Factors} {m l l' r r' d : Nat} {core : Word}
    (hc : C (run m)) (hm : 0 < m) (hu : Good C u) (hv : Good C v)
    (eu : u.flatten = run l ++ core ++ run r)
    (ev : v.flatten = run l' ++ core ++ run r')
    (hd : Witness C (run d)) (hl : l % m = (l'+d) % m) :
    Witness C (run ((max r r' - min r r') % m)) := by
  obtain ⟨p,q,hpq⟩ := align m l l' d hl
  have eU : (pads m p ++ u).flatten = run (m*p+l) ++ core ++ run r := by
    simp [List.flatten_append,pads_flatten,eu,run_add,List.append_assoc]
  have eV : (pads m q ++ v).flatten = run (m*q+l') ++ core ++ run r' := by
    simp [List.flatten_append,pads_flatten,ev,run_add,List.append_assoc]
  have ht := endpoint_transfer (good_append (pads_good hc) hu) (good_append (pads_good hc) hv) eU eV hd hpq
  exact residue_reduce hm hc ht

-- Cancel common leading factor identities until the first different factor.
def Separated (u v : Factors) : Prop := (∀ t, u ≠ v++t) ∧ (∀ t, v ≠ u++t)

theorem separated_symm {u v : Factors} (h : Separated u v) : Separated v u := ⟨h.2,h.1⟩

theorem separated_witness {C : Code} {u v : Factors} {s : Word}
    (hu : Good C u) (hv : Good C v) (hs : Separated u v)
    (he : u.flatten = v.flatten++s) : Witness C s := by
  induction u generalizing v with
  | nil => exact False.elim (hs.2 v (by simp))
  | cons w u ih =>
    cases v with
    | nil => exact False.elim (hs.1 (w::u) (by simp))
    | cons z v =>
      by_cases hwz : w = z
      · subst z
        have hs' : Separated u v := by
          constructor
          · intro t h
            apply hs.1 t
            simp [h]
          · intro t h
            apply hs.2 t
            simp [h]
        have he' : u.flatten = v.flatten++s := by
          apply List.append_cancel_left (as := w)
          simpa [List.flatten_cons,List.append_assoc] using he
        exact ih (fun a ha => hu a (List.mem_cons_of_mem _ ha))
          (fun a ha => hv a (List.mem_cons_of_mem _ ha)) hs' he'
      · exact ⟨w::u,z::v,hu,hv,by simp,by simp,by simpa using hwz,he⟩

theorem pads_cancel {m p q : Nat} {u v : Factors}
    (hu : u.head? ≠ some (run m)) (hv : v.head? ≠ some (run m))
    (he : pads m p ++ u = pads m q ++ v) : u=v := by
  induction p generalizing q with
  | zero =>
    cases q with
    | zero => simpa [pads] using he
    | succ q =>
      have h := congrArg List.head? he
      exact False.elim (hu (by simpa [pads,List.replicate_succ] using h))
  | succ p ih =>
    cases q with
    | zero =>
      have h := congrArg List.head? he.symm
      exact False.elim (hv (by simpa [pads,List.replicate_succ] using h))
    | succ q =>
      apply ih
      simpa [pads,List.replicate_succ] using he

-- A normalized nonempty list ends in a nonmarker factor. If two padded
-- lists have a common literal prefix and only pure-axis suffixes, neither
-- can extend the other by additional factors, unless they are identical.
theorem no_factor_extension {C : Code} {m r r' : Nat} {u v t : Factors} {pre : Word}
    (only : ∀ w, C w → w = run m ∨ true ∈ w)
    (hu : Good C u) (lastu : u.getLast? ≠ some (run m))
    (eu : u.flatten = pre++run r) (ev : v.flatten = pre++run r')
    (he : u=v++t) : t=[] := by
  have er : run r = run r'++t.flatten := by
    apply List.append_cancel_left (as := pre)
    rw [← eu, he, List.flatten_append,ev,List.append_assoc]
  by_cases hn : t=[]
  · exact hn
  · have hn' : ¬ true ∈ t.flatten := by
      intro h
      have hm : true ∈ run r := by rw [er]; exact List.mem_append_right _ h
      simp [run,List.mem_replicate] at hm
    have allm : ∀ w ∈ t, w=run m := by
      intro w hw
      have hcw := hu w (he ▸ List.mem_append_right v hw)
      rcases only w hcw with h|h
      · exact h
      · exact False.elim (hn' (List.mem_flatten.mpr ⟨w,hw,h⟩))
    have htlast : t.getLast? = some (run m) := by
      have ht := allm (t.getLast hn) (List.getLast_mem hn)
      simpa [List.getLast?_eq_some_iff] using (show ∃ ys, t=ys++[run m] from by
        refine ⟨t.dropLast,?_⟩
        rw [← ht]
        exact (List.dropLast_concat_getLast hn).symm)
    have ht := congrArg List.getLast? he
    rw [List.getLast?_append,htlast] at ht
    exact False.elim (lastu (by simpa using ht))

-- Equal leading phases for distinct normalized lists. The assumptions
-- record the first/last nonmarker condition and uniqueness of pure words.
theorem phase_equal {C : Code} {u v : Factors} {m l l' r r' : Nat} {core : Word}
    (hc : C (run m)) (hm : 0 < m) (hu : Good C u) (hv : Good C v)
    (only : ∀ w, C w → w=run m ∨ true∈w)
    (un : u≠[]) (vn : v≠[]) (hne : u≠v)
    (hfu : u.head?≠some (run m)) (hfv : v.head?≠some (run m))
    (hlu : u.getLast?≠some (run m)) (hlv : v.getLast?≠some (run m))
    (eu : u.flatten = run l++core++run r)
    (ev : v.flatten = run l'++core++run r')
    (hl : l%m=l'%m) : Witness C (run ((max r r'-min r r')%m)) := by
  obtain ⟨p,q,hpq⟩ := align m l l' 0 (by simpa using hl)
  let U := pads m p++u
  let V := pads m q++v
  let pre := run (m*p+l)++core
  have hU : Good C U := good_append (pads_good hc) hu
  have hV : Good C V := good_append (pads_good hc) hv
  have eU : U.flatten=pre++run r := by simp [U,pre,List.flatten_append,pads_flatten,eu,run_add,List.append_assoc]
  have eV : V.flatten=pre++run r' := by
    have h : m*p+l=m*q+l' := by omega
    simp [V,pre,h,List.flatten_append,pads_flatten,ev,run_add,List.append_assoc]
  have lu : U.getLast?≠some (run m) := by
    have h : u.getLast?≠none := by simpa [List.getLast?_eq_none_iff] using un
    simp only [U,List.getLast?_append]
    cases hh : u.getLast? with
    | none => exact False.elim (h hh)
    | some w => simpa [hh] using hlu
  have lv : V.getLast?≠some (run m) := by
    have h : v.getLast?≠none := by simpa [List.getLast?_eq_none_iff] using vn
    simp only [V,List.getLast?_append]
    cases hh : v.getLast? with
    | none => exact False.elim (h hh)
    | some w => simpa [hh] using hlv
  have hs : Separated U V := by
    constructor
    · intro t he
      have ht := no_factor_extension only hU lu eU eV he
      have he' : U=V := by simpa [ht] using he
      exact hne (pads_cancel hfu hfv he')
    · intro t he
      have ht := no_factor_extension only hV lv eV eU he
      have he' : V=U := by simpa [ht] using he
      exact hne (pads_cancel hfu hfv he'.symm)
  apply residue_reduce hm hc
  by_cases hr : r'≤r
  · apply separated_witness hU hV hs
    rw [eU,eV,Nat.max_eq_left hr,Nat.min_eq_right hr]
    have he : run r=run r'++run (r-r') := by rw [← run_add,Nat.add_sub_of_le hr]
    simp [he,pre,List.append_assoc]
  · have hr' : r≤r' := by omega
    apply separated_witness hV hU (separated_symm hs)
    rw [eU,eV,Nat.max_eq_right hr',Nat.min_eq_left hr']
    have he : run r'=run r++run (r'-r) := by rw [← run_add,Nat.add_sub_of_le hr']
    simp [he,pre,List.append_assoc]

#print axioms separated_witness
#print axioms pads_cancel
#print axioms no_factor_extension
#print axioms phase_equal
#print axioms residue_reduce
#print axioms residue_nonzero
#print axioms residue_complement
#print axioms align
#print axioms endpoint_transfer
#print axioms phase_transfer
end JointPhase121
