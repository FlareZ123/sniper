
import LuckyLeading43
set_option linter.unusedSimpArgs false
namespace LuckyGrammar43
open LuckyCanonical43 LuckyPath43 LuckyFactor43 LuckyReduction43 LuckyNecessity43 LuckyLeading43
open LuckyGap43 (Color Reach)
open Mark

def WH (w : CWord) (f : Factors) (i : Nat) : Int :=
  weight (w.take (plen f i))

structure Decomp (w : CWord) (f : Factors) : Prop where
  dyck : ∀ i, Dyck (f i)
  support : Supported (cntU w) (fun i => numL (f i))
  joined : proj w=join f 0 (2*cntU w)
  invariant : Threshold (fun i => numL (f i)) (WH w f)

theorem cntU_A (pre suf : CWord) : cntU (pre++[Color.L,Color.H]++suf)=cntU (pre++suf) := by
  simp [cntU]
theorem cntU_B (pre mid suf : CWord) :
    cntU (pre++[Color.U]++mid++[Color.H,Color.H]++suf)=cntU (pre++[Color.H]++mid++suf)+1 := by
  simp only [cntU_append]
  have hH : cntU [Color.H]=0 := by decide
  have hU : cntU [Color.U]=1 := by decide
  have hHH : cntU [Color.H,Color.H]=0 := by decide
  rw [hH,hU,hHH]
  omega

theorem reach_start_positive {w : CWord} {f : Factors} (hr : Reach w)
    (hn : w≠[]) (hd : Decomp w f) : 0<numL (f 0) := by
  cases w with
  | nil => contradiction
  | cons c w =>
    have hc := LuckyGap43.first_symbol_lucky hr
    subst c
    exact start_positive f _ (hd.dyck 0) (by simpa [proj,mark] using hd.joined.symm)

theorem decF_inc_sizes (f : Factors) (a : Nat) (x y : Word)
    (hf : f a=x++y) :
    ∀ i, numL (decF f a (x++[L,X]++y) i)=inc (fun i => numL (f i)) a i := by
  intro i
  by_cases he : i=a
  · subst i
    simp [decF,inc,hf,numL_append,numL]
    omega
  · simp [decF,inc,he]

theorem decomp_A (pre suf : CWord) {f : Factors}
    (hn : Color.H∉pre) (hr : Reach (pre++suf)) (hd : Decomp (pre++suf) f) :
    ∃ g, Decomp (pre++[Color.L,Color.H]++suf) g := by
  let old := pre++suf
  let new := pre++[Color.L,Color.H]++suf
  let n := 2*cntU old
  have hold : join f 0 n=proj pre++proj suf := by
    simpa [old,n] using hd.joined.symm
  obtain ⟨a,k,x,y,hak,hf,hp,hq⟩ := locate_gap f 0 n (proj pre) (proj suf) hold
  simp only [Nat.zero_add] at hf hq
  let g := decF f a (x++[L,X]++y)
  have hgdyck : ∀ i, Dyck (g i) := decF_dyck hd.dyck (dyck_insert_peak (hd.dyck a) x y hf)
  have hgsz : ∀ i, numL (g i)=inc (fun i => numL (f i)) a i := decF_inc_sizes f a x y hf
  have hcnt : cntU new=cntU old := cntU_A pre suf
  have hgjoin : proj new=join g 0 n := by
    rw [← hak,show g=decF f a (x++[L,X]++y) by rfl,join_decF]
    change proj (pre++[Color.L,Color.H]++suf)=_
    simp only [proj_append,hp,hq]
    have he : proj [Color.L,Color.H]=[L,X] := rfl
    rw [he]
    simp [List.append_assoc]
  have hgs : Supported (cntU new) (fun i => numL (g i)) := by
    intro i hi
    have hia : i≠a := by rw [hcnt] at hi; dsimp [n] at hak; omega
    change numL (g i)=0
    simp only [hgsz,inc,ite_eq_right hia]
    apply hd.support
    rwa [hcnt] at hi
  have hnewJoin : proj new=join g 0 (2*cntU new) := by
    rw [hcnt]
    exact hgjoin
  refine ⟨g,hgdyck,hgs,hnewJoin,?_⟩
  have hinv := hd.invariant
  change Threshold (fun i => numL (g i)) (WH new g)
  have heq : (fun i => numL (g i))=inc (fun i => numL (f i)) a := funext hgsz
  rw [heq]
  by_cases hnold : old=[]
  · have hn0 : n=0 := by simp [n,hnold,cntU]
    have ha0 : a=0 := by omega
    intro r j h0 hfirst hro hrj hjo hj hne
    have hjp : 0<j := by have hp := hfirst.1; omega
    have hjne : j≠a := by omega
    have hz : numL (f j)=0 := hd.support j (by
      change 2*cntU old<j
      rw [hnold]
      simpa [cntU] using hjp)
    simp [inc,hjne,hz] at hj
  · have hs0 := reach_start_positive hr hnold hd
    apply threshold_A hs0 hinv
    · intro i
      have hb := locate_bounds f a (proj pre) x y hp hf
      rw [proj_length] at hb
      by_cases hi : i≤a
      · have hpl := decF_plen_left f a (x++[L,X]++y) i hi
        have hle : plen f i≤pre.length := Nat.le_trans (plen_mono f hi) hb.1
        unfold WH
        rw [show g=decF f a (x++[L,X]++y) by rfl,hpl]
        rw [weight_A_left pre suf hle]
        exact Int.le_refl _
      · have hpl := decF_plen_right f a (x++[L,X]++y)
          (by simp [hf]; omega) i (by omega)
        have hle : pre.length≤plen f i := by
          have hm := plen_mono f (i:=a+1) (j:=i) (by omega)
          omega
        unfold WH
        rw [show g=decF f a (x++[L,X]++y) by rfl,hpl]
        rw [weight_A_right pre suf hle]
        exact Int.le_refl _
    · intro ha
      have hb := locate_bounds f a (proj pre) x y hp hf
      rw [proj_length] at hb
      have hpl := decF_plen_left f a (x++[L,X]++y) a (by omega)
      have hlow := plen_lower f a hs0 (hd.dyck 0) ha
      unfold WH
      rw [show g=decF f a (x++[L,X]++y) by rfl,hpl]
      change (a:Int)+2≤weight ((pre++[Color.L,Color.H]++suf).take (plen f a))
      rw [List.append_assoc,List.take_append_of_le_length hb.1]
      have hnf : Color.H∉pre.take (plen f a) := by
        intro hm
        exact hn (List.mem_of_mem_take hm)
      rw [weight_Hfree _ hnf,List.length_take,Nat.min_eq_left hb.1]
      omega

theorem decomp_B (pre mid suf : CWord) {f : Factors}
    (hn : Color.H∉pre) (hr : Reach (pre++[Color.H]++mid++suf))
    (hd : Decomp (pre++[Color.H]++mid++suf) f) :
    ∃ g, Decomp (pre++[Color.U]++mid++[Color.H,Color.H]++suf) g := by
  let old := pre++[Color.H]++mid++suf
  let new := pre++[Color.U]++mid++[Color.H,Color.H]++suf
  let n := 2*cntU old
  let p := proj (pre++[Color.H]++mid)
  let q := proj suf
  have hold : join f 0 n=p++q := by
    change join f 0 n=proj (pre++[Color.H]++mid)++proj suf
    rw [← proj_append]
    exact hd.joined.symm
  obtain ⟨a,k,u,v,hak,hf,hp,hq⟩ := locate_gap f 0 n p q hold
  simp only [Nat.zero_add] at hf hq
  obtain ⟨x,y,z,hx,hy,hz,hxyz,hshape,hprefix⟩ :=
    dyck_split_two (hd.dyck a) u v hf
  let g := splitF f a x y z
  have hgdyck : ∀ i, Dyck (g i) := splitF_dyck f hd.dyck a x y z hx hy hz
  have hgsz : ∀ i, numL (g i)=split3 (fun i => numL (f i)) a (numL x) (numL y) (numL z) i :=
    splitF_sizes f a x y z
  have hcnt : cntU new=cntU old+1 := cntU_B pre mid suf
  have hnproj : proj new=p++[X,X]++q := by
    simp only [new,p,q,proj_append]
    rfl
  have hgjoin : proj new=join g 0 (n+2) := by
    rw [show n+2=a+2+k by omega,show g=splitF f a x y z by rfl,splitF_join,
      hnproj,hp,hq]
    have he := congrArg (fun w => preJoin f 0 a++w++tailJoin f a k) hxyz
    simpa [List.append_assoc] using he
  have hgs : Supported (cntU new) (fun i => numL (g i)) := by
    intro i hi
    have hib : a+2<i := by rw [hcnt] at hi; dsimp [n] at hak; omega
    change numL (g i)=0
    rw [show g=splitF f a x y z by rfl,splitF_gt _ _ _ _ _ _ hib]
    apply hd.support
    change 2*cntU old<i-2
    rw [hcnt] at hi
    omega
  have hnewJoin : proj new=join g 0 (2*cntU new) := by
    rw [hcnt,show 2*(cntU old+1)=n+2 by dsimp [n]; omega]
    exact hgjoin
  refine ⟨g,hgdyck,hgs,hnewJoin,?_⟩
  have hsum : numL x+numL y+numL z=numL (f a) := by
    have he := congrArg numL hxyz
    simp only [numL_append,numL] at he
    rw [hf,numL_append]
    omega
  have hsumlen : x.length+y.length+z.length=(f a).length := by
    have he := congrArg List.length hxyz
    simp at he
    rw [hf,List.length_append]
    omega
  have hshape' : numL x=0 → numL y=0 := by
    intro h
    rw [hshape (dyck_zero hx h)]
    rfl
  have hgs' : ∀ i, n+2<i → numL (g i)=0 := by
    intro i hi
    apply hgs
    rw [hcnt]
    dsimp [n] at hi
    omega
  have hfirst := firstOddStable_B hd.dyck hgdyck hgs' pre mid suf
    (Reach.B pre mid suf hn hr) hd.joined hgjoin
  have hgs_eq : (fun i => numL (g i))=
      split3 (fun i => numL (f i)) a (numL x) (numL y) (numL z) := funext hgsz
  have hfirst' : FirstOddStable (fun i => numL (f i))
      (split3 (fun i => numL (f i)) a (numL x) (numL y) (numL z)) := by
    rwa [← hgs_eq]
  change Threshold (fun i => numL (g i)) (WH new g)
  rw [hgs_eq]
  apply threshold_B hd.invariant hsum hshape' hfirst'
  · intro i hi
    have hb := locate_bounds f a p u v hp hf
    have hle : plen f i≤(pre++[Color.H]++mid).length := by
      have hm := plen_mono f hi
      dsimp [p] at hb
      rw [proj_length] at hb
      omega
    unfold WH
    rw [show g=splitF f a x y z by rfl,splitF_plen_left f a x y z i hi]
    exact weight_B_left pre mid suf hle
  · intro i hi
    by_cases hie : i=a+2
    · subst i
      have hb := locate_bounds f a p u v hp hf
      have hpa : plen f a≤(pre++[Color.H]++mid).length := by
        dsimp [p] at hb
        rw [proj_length] at hb
        exact hb.1
      have hnewle : (pre++[Color.H]++mid).length≤plen g (a+2) := by
        rw [show g=splitF f a x y z by rfl,splitF_plen_two]
        have hplen := congrArg List.length hp
        simp only [List.length_append] at hplen
        dsimp [p] at hplen
        rw [proj_length] at hplen
        dsimp [plen]
        omega
      have hu := cntU_B_middle pre mid suf hpa hnewle
      have hia : a≤n := by omega
      have hig : a+2≤n+2 := by omega
      unfold WH
      rw [show a+2-2=a by omega,weight_identity,weight_identity,proj_take,proj_take]
      change height ((proj old).take (plen f a))+2*(cntU (old.take (plen f a)):Int)≤
        height ((proj new).take (plen g (a+2)))+2*(cntU (new.take (plen g (a+2))):Int)
      have hfo : proj old=join f 0 n := hd.joined
      rw [hfo,hgjoin,preJoin_take f hia,preJoin_take g hig,
        preJoin_height f hd.dyck,preJoin_height g hgdyck]
      change cntU (old.take (plen f a))+1≤cntU (new.take (plen g (a+2))) at hu
      omega
    · have hpl := splitF_plen_right f a x y z hsumlen i (by omega)
      have hb := locate_bounds f a p u v hp hf
      have hle : (pre++[Color.H]++mid).length≤plen f (i-2) := by
        have hm := plen_mono f (i:=a+1) (j:=i-2) (by omega)
        dsimp [p] at hb
        rw [proj_length] at hb
        omega
      unfold WH
      rw [show g=splitF f a x y z by rfl,hpl]
      rw [weight_B_right pre mid suf hle]
      exact Int.le_refl _

theorem reach_decomposition {w : CWord} (hr : Reach w) :
    ∃ f, Decomp w f := by
  induction hr with
  | empty =>
    refine ⟨fun _ => [],fun _ => Dyck.nil,?_,rfl,?_⟩
    · intro i hi
      rfl
    · intro r j h0
      simp [numL] at h0
  | A pre suf hn hr ih =>
    obtain ⟨f,hd⟩ := ih
    exact decomp_A pre suf hn hr hd
  | B pre mid suf hn hr ih =>
    obtain ⟨f,hd⟩ := ih
    exact decomp_B pre mid suf hn hr hd

theorem reach_necessary_exists {w : CWord} (hr : Reach w) (hn : w≠[]) :
    ∃ f, (∀ i, Dyck (f i)) ∧ Supported (cntU w) (fun i => numL (f i)) ∧
      proj w=join f 0 (2*cntU w) ∧ Good (cntU w) (fun i => numL (f i)) := by
  obtain ⟨f,hd⟩ := reach_decomposition hr
  refine ⟨f,hd.dyck,hd.support,hd.joined,?_⟩
  exact threshold_good hd.support (reach_start_positive hr hn hd) hd.invariant
    (fun j hj => height_upper hd.joined hd.dyck hj)

#print axioms reach_decomposition
#print axioms reach_necessary_exists
-- The separator following a shorter Dyck factor would give negative
-- height inside a longer Dyck factor. Thus every factor is unique.
theorem join_unique (f g : Factors) (a b n : Nat)
    (hf : ∀ i, Dyck (f i)) (hg : ∀ i, Dyck (g i))
    (h : join f a n=join g b n) :
    ∀ i, i≤n → f (a+i)=g (b+i) := by
  induction n generalizing a b with
  | zero =>
    intro i hi
    have he : i=0 := by omega
    subst i
    simpa [join] using h
  | succ n ih =>
    have he : f a++([X]++join f (a+1) n)=g b++([X]++join g (b+1) n) := by
      simpa [join,List.append_assoc] using h
    have hl : (f a).length=(g b).length := by
      rcases Nat.lt_trichotomy (f a).length (g b).length with hlt|heq|hlt
      · have he' : g b++([X]++join g (b+1) n)=(f a++[X])++join f (a+1) n := by
          simpa [List.append_assoc] using he.symm
        obtain ⟨t,ht,_⟩ := split_append_left (g b) ([X]++join g (b+1) n)
          (f a++[X]) (join f (a+1) n) he' (by simp; omega)
        have hneg := dyck_prefix_nonnegative (hg b) (f a++[X]) t ht
        rw [height_append,dyck_height (hf a)] at hneg
        have hx : height [X] = -1 := by decide
        omega
      · exact heq
      · have he' : f a++([X]++join f (a+1) n)=(g b++[X])++join g (b+1) n := by
          simpa [List.append_assoc] using he
        obtain ⟨t,ht,_⟩ := split_append_left (f a) ([X]++join f (a+1) n)
          (g b++[X]) (join g (b+1) n) he' (by simp; omega)
        have hneg := dyck_prefix_nonnegative (hf a) (g b++[X]) t ht
        rw [height_append,dyck_height (hg b)] at hneg
        have hx : height [X] = -1 := by decide
        omega
    obtain ⟨t,ht,ht'⟩ := split_append_left (f a) ([X]++join f (a+1) n)
      (g b) ([X]++join g (b+1) n) he (by omega)
    have htn : t=[] := by
      have hh := congrArg List.length ht
      simp only [List.length_append] at hh
      exact List.length_eq_zero_iff.mp (by omega)
    subst t
    have hfg : f a=g b := by simpa using ht
    have htail : join f (a+1) n=join g (b+1) n := by simpa using ht'.symm
    intro i hi
    cases i with
    | zero => simpa using hfg
    | succ i =>
      simpa [show a+(i+1)=a+1+i by omega,show b+(i+1)=b+1+i by omega]
        using ih (a+1) (b+1) htail i (by omega)

theorem proj_paint (e : Nat) (w : Word) : proj (paint e w)=w := by
  induction w generalizing e with
  | nil => rfl
  | cons c w ih =>
    cases c with
    | L =>
      change L::proj (paint e w)=L::w
      rw [ih]
    | X =>
      cases e with
      | zero =>
        change X::proj (paint 0 w)=X::w
        rw [ih]
      | succ e =>
        change X::proj (paint e w)=X::w
        rw [ih]

-- Full criterion for every supplied Dyck decomposition, not just
-- an existential choice of factors.
theorem grammar_iff (e : Nat) (f : Factors)
    (hd : ∀ i, Dyck (f i)) (hs : Supported e (fun i => numL (f i)))
    (hne : join f 0 (2*e)≠[]) :
    (∃ w, Reach w ∧ proj w=join f 0 (2*e)) ↔ Good e (fun i => numL (f i)) := by
  constructor
  · intro h
    obtain ⟨w,hr,hproj⟩ := h
    have hw : w≠[] := by
      intro he
      subst w
      exact hne hproj.symm
    obtain ⟨g,hg,hsg,hgjoin,hgood⟩ := reach_necessary_exists hr hw
    have hbal := reach_balance hr
    rw [hproj,join_height f hd] at hbal
    have he : cntU w=e := by omega
    rw [he] at hsg hgjoin hgood
    have hsame : ∀ i, f i=g i := by
      intro i
      by_cases hi : i≤2*e
      · simpa using join_unique f g 0 0 (2*e) hd hg (hproj.symm.trans hgjoin) i hi
      · rw [dyck_zero (hd i) (hs i (by omega)),dyck_zero (hg i) (hsg i (by omega))]
    have hsize : (fun i => numL (f i))=(fun i => numL (g i)) := by
      funext i
      rw [hsame i]
    rwa [hsize]
  · intro hg
    exact ⟨paint e (join f 0 (2*e)),all_order_sufficient e f hd hs hg,proj_paint _ _⟩

-- Arbitrary colored histories admit the canonical painting of their
-- projection. This is the strong normal-form consequence.
theorem arbitrary_to_canonical {w : CWord} (hr : Reach w) :
    Reach (paint (cntU w) (proj w)) := by
  by_cases hn : w=[]
  · subst w
    exact Reach.empty
  · obtain ⟨f,hd,hs,hjoin,hg⟩ := reach_necessary_exists hr hn
    rw [hjoin]
    exact all_order_sufficient (cntU w) f hd hs hg

#print axioms join_unique
#print axioms grammar_iff
#print axioms arbitrary_to_canonical

end LuckyGrammar43
