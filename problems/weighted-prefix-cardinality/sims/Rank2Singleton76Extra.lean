import Rank2Singleton76

namespace Rank2Singleton76

def aab : Entry := ⟨2, [], 0⟩
def baa : Entry := ⟨0, [], 2⟩
def aba : Entry := ⟨1, [], 1⟩
def bab : Entry := ⟨0, [1], 0⟩
def abb : Entry := ⟨1, [0], 0⟩
def bridge2 (k : Nat) : Entry := ⟨0, zeros k ++ [2,0], 0⟩

 theorem right_same {C gs l r ws l' r' ws'}
     (h : Real C gs l r ws) (h' : Real C gs l' r' ws') (he : ws=ws') : r=r' := by
  obtain ⟨w,pre,hw,hr,hws,hp⟩ := real_last h
  obtain ⟨w',pre',hw',hr',hws',hp'⟩ := real_last h'
  have he' : pre++[w]=pre'++[w'] := hws.symm.trans (he.trans hws')
  rw [hr,hr',(List.append_singleton_inj.mp he').2]

 theorem right_unique {C gs l r ws l' r' ws'} (un : Unique C)
     (h : Real C gs l r ws) (h' : Real C gs l' r' ws') : r=r' :=
  right_same h h' (un h h')

 theorem replace_tail_suffix {C gs l r ws w pre suf v}
     (hw : C v) (hv : v.left = w.left) (hg : v.gaps = w.gaps ++ suf)
     (h : Real C gs l r ws) (hws : ws = pre ++ [w]) :
     Real C (gs ++ suf) l v.right (pre ++ [v]) := by
  induction h generalizing pre with
  | @one u hu =>
    cases pre with
    | nil => simp at hws; subst u; simpa [hg,hv] using Real.one hw
    | cons p ps => simp at hws
  | @cons u xs a b us k hu hx hj ih =>
    cases pre with
    | nil => simp at hws; exact False.elim (real_nonempty hx hws.2)
    | cons p ps =>
      simp only [List.cons_append,List.cons.injEq] at hws
      obtain ⟨rfl,he⟩ := hws
      simpa [List.append_assoc] using Real.cons hu (ih he) hj

 theorem bridge2_eq {w : Entry} {k : Nat} (bd : w.rank≤2)
     (hg : w.gaps=zeros k++[2,0]) : w=bridge2 k := by
  have hr := rank_gap2 bd (xs:=zeros k) (ys:=[0]) hg
  cases w
  simp [bridge2] at *
  exact ⟨hr.1,hg,hr.2.1⟩

 theorem singleton_b_entry {C w} (un : Unique C) (hw : C w) (hg : w.gaps=[])
     {v : Entry} (hv : C v) (hvg : v.gaps=[]) : w=v := by
  have h1 : Real C [] w.left w.right [w] := by simpa [hg] using Real.one hw
  have h2 : Real C [] v.left v.right [v] := by simpa [hvg] using Real.one hv
  simpa using un h1 h2

/-- The exceptional low histogram x1=0,x2=2 forces the one-b word
    to be aab or baa: aba and bab have two different realizations of the
    same two-gap core (aba,bab versus bab,aba). -/
 theorem no_aba_bab {C} (un : Unique C) (h1 : C aba) (h2 : C bab) : False := by
  have ha : Real C [] 1 1 [aba] := Real.one h1
  have hb : Real C [1] 0 0 [bab] := Real.one h2
  have hl : Real C [1,1] 1 0 [aba,bab] := real_append ha hb (g:=1) (by decide)
  have hr : Real C [1,1] 0 1 [bab,aba] := real_append hb ha (g:=1) (by decide)
  have he := un hl hr
  exact (by decide : aba ≠ bab) (List.cons.inj he).1

/-- When b^2 has the rank-one realization abb and b has rank two,
    every sufficiently low literal b^k aa forces b^k aa bb. -/
 theorem low_bridge2 {C e} (bd : Bounded C) (un : Unique C) (full : FullBelow C e)
     (habb : C abb) (hb1 : C aab ∨ C baa) (k : Nat) (hk : k+3<e)
     (ht : C (tail2 k)) : C (bridge2 k) := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    obtain ⟨l,r,ws,h⟩ := full (zeros k++[2,0]) (by simp; omega)
    obtain ⟨w,pre,hw,hr,hws,hp⟩ := real_last h
    rcases hp with ⟨hn,hg,hl⟩ | ⟨ps,pr,g,hpre,hjoin,hg⟩
    · have he := bridge2_eq (bd _ hw) hg.symm
      simpa [he] using hw
    · rcases List.eq_nil_or_concat w.gaps with hnil | ⟨zs,j,hz⟩
      · rw [hnil] at hg
        have hs : zeros k++[2]=ps ∧ (0:Nat)=g := by
          apply List.append_singleton_inj.mp
          simpa [List.append_assoc] using hg
        have hpre' : Real C (zeros k++[2]) l pr pre := by simpa [hs.1] using hpre
        rcases hb1 with h1|h1
        · have hw1 := singleton_b_entry un hw hnil h1 rfl
          rw [hw1,← hs.2] at hjoin
          simp [aab] at hjoin
        · have hw1 := singleton_b_entry un hw hnil h1 rfl
          have ht' : Real C (zeros k) 0 2 [tail2 k] := Real.one ht
          have hb' : Real C [] 0 2 [baa] := Real.one h1
          have hj : Real C (zeros k++[2]) 0 2 [tail2 k,baa] := real_append ht' hb' (g:=2) (by decide)
          have hpr := right_unique un hpre' hj
          omega
      · have hz' : w.gaps=zs++[j] := by simpa using hz
        rw [hz'] at hg
        have hs : zeros k++[2]=ps++g::zs ∧ (0:Nat)=j := by
          apply List.append_singleton_inj.mp
          simpa [List.append_assoc] using hg
        rcases List.eq_nil_or_concat zs with hznil | ⟨ys,i,hy⟩
        · rw [hznil] at hs hz'
          have hss : zeros k=ps ∧ (2:Nat)=g := List.append_singleton_inj.mp hs.1
          have hwg : w.gaps=[0] := by simpa [← hs.2] using hz'
          have hw' : Real C [0] w.left w.right [w] := by simpa [hwg] using Real.one hw
          have habb' : Real C [0] 1 0 [abb] := Real.one habb
          have hwe : w=abb := by simpa using un hw' habb'
          have hpre' : Real C (zeros k) l pr pre := by simpa [hss.1] using hpre
          have ht' : Real C (zeros k) 0 2 [tail2 k] := Real.one ht
          have hpr := right_unique un hpre' ht'
          rw [hpr,hwe,← hss.2] at hjoin
          simp [abb] at hjoin
        · have hy' : zs=ys++[i] := by simpa using hy
          rw [hy'] at hs
          have hsplit : zeros k=ps++g::ys ∧ (2:Nat)=i := by
            apply List.append_singleton_inj.mp
            simpa [List.append_assoc] using hs.1
          have hsum : ps.sum+g+ys.sum=0 := by
            have hh := congrArg List.sum hsplit.1
            simp [List.sum_append] at hh
            omega
          have hys : ys=zeros ys.length := sum_zero_replicate (by omega)
          let d := ys.length
          have hdk : d<k := by
            have hh := congrArg List.length hsplit.1
            simp at hh
            omega
          have hwg : w.gaps=zeros d++[2,0] := by
            rw [hz',hy',← hsplit.2,← hs.2,hys]
            simp [List.append_assoc,d]
          have hwe := bridge2_eq (bd _ hw) hwg
          have hwb : C (bridge2 d) := by simpa [hwe] using hw
          obtain ⟨dl,dr,dws,hd⟩ := full (zeros d) (by simp; omega)
          have hdr : dr=2 := by
            have hb := real_right_le bd hd
            by_cases hh : dr=2
            · exact hh
            · exfalso
              have ha : Real C [0] 1 0 [abb] := Real.one habb
              have hj : Real C (zeros d++[2,0]) dl 0 (dws++[abb]) := real_append hd ha (g:=2) (by omega)
              have hs : Real C (zeros d++[2,0]) 0 0 [bridge2 d] := Real.one hwb
              exact append_non_single (real_nonempty hd) (un hj hs)
          obtain ⟨v,dpre,hv,hvr,hdws,hdp⟩ := real_last hd
          have hvt : v=tail2 v.gaps.length := rank_tail2 (bd _ hv) (by omega)
          let c := v.gaps.length
          have htc : C (tail2 c) := by change C (tail2 v.gaps.length); rw [← hvt]; exact hv
          have htd : C (tail2 d) := by
            rcases hdp with ⟨hn,hzg,hlg⟩ | ⟨dps,dpr,dg,hdpre,hdjoin,hdg⟩
            · have hcd : c=d := by
                have hh := congrArg List.length hzg
                simp [c] at *
                omega
              simpa [hcd] using htc
            · have hcd : c<d := by
                have hh := congrArg List.length hdg
                simp at hh
                dsimp [c]
                omega
              have hbc : C (bridge2 c) := ih c (by omega) (by omega) htc
              have hleft : (bridge2 c).left=v.left := by rw [hvt]; rfl
              have hgap : (bridge2 c).gaps=v.gaps++[2,0] := by rw [hvt]; rfl
              have hj := replace_tail_suffix hbc hleft hgap hd hdws
              have hs : Real C (zeros d++[2,0]) 0 0 [bridge2 d] := Real.one hwb
              exact False.elim (append_non_single (real_nonempty hdpre) (un hj hs))
          have hpr : pr=0 := by omega
          have ht' : Real C (zeros d) 0 2 [tail2 d] := Real.one htd
          have hj := real_append hpre ht' (g:=g) (by omega)
          have hc : ps++g::zeros d=zeros k := by rw [← hys,← hsplit.1]
          rw [hc] at hj
          have hs : Real C (zeros k) 0 2 [tail2 k] := Real.one ht
          exact False.elim (append_non_single (real_nonempty hpre) (un hj hs))

/-- A rank-two word crossing a gap of two after a right-zero marker
    cannot have a low all-b right subcore. -/
 theorem cross_high {C e w marker ys} (bd : Bounded C) (un : Unique C)
     (full : FullBelow C e) (hm : C marker) (hmr : marker.right=0)
     (hw : C w) (hg : w.gaps=marker.gaps++2::ys) :
     w.left=0 ∧ w.right=0 ∧ ys=zeros ys.length ∧ e≤ys.length+1 := by
  have hshape := rank_gap2 (bd _ hw) hg
  refine ⟨hshape.1,hshape.2.1,hshape.2.2.2,?_⟩
  by_cases hh : ys.length+1<e
  · exfalso
    obtain ⟨l,r,ws,h⟩ := full ys hh
    have hb := real_left_le bd h
    have hj := real_append (Real.one hm) h (g:=2) (by omega)
    have hs : Real C (marker.gaps++2::ys) w.left w.right [w] := by simpa [hg] using Real.one hw
    have he := un hj hs
    simp at he
    exact real_nonempty h he.2
  · omega

 theorem missing_head_cross {C gs l r ws} (hm : Missing C gs)
     (h : Real C (2::gs) l r ws) :
     ∃ w post ys, C w ∧ ws=w::post ∧ w.gaps=2::ys := by
  obtain ⟨w,post,hw,hl,hws,hp⟩ := real_head h
  rcases hp with ⟨hpost,hg,hr⟩ | ⟨qs,ql,g,hpost,hj,hg⟩
  · exact ⟨w,post,gs,hw,hws,hg.symm⟩
  · rcases List.append_eq_cons_iff.mp hg.symm with ⟨hn,he⟩ | ⟨ys,hy,he⟩
    · have he' : g=2 ∧ qs=gs := List.cons.inj he
      exact False.elim (hm ⟨ql,r,post,by simpa [he'.2] using hpost⟩)
    · exact ⟨w,post,ys,hw,hws,hy⟩

/-- A represented left extension by bb and a gap of two starts either with
    one high crossing word, or with aab followed by such a word. -/
 theorem missing_left2_structure {C e gs l r ws} (bd : Bounded C) (un : Unique C)
     (full : FullBelow C e) (habb : C abb) (hb1 : C aab ∨ C baa)
     (hm : Missing C gs) (h : Real C (0::2::gs) l r ws) :
     (∃ w post d, ws=w::post ∧ w.gaps=0::2::zeros d ∧ w.right=0 ∧ e≤d+1) ∨
     (∃ w post d, ws=aab::w::post ∧ w.gaps=2::zeros d ∧ w.right=0 ∧ e≤d+1) := by
  obtain ⟨w,post,hw,hl,hws,hp⟩ := real_head h
  rcases hp with ⟨hpost,hg,hr⟩ | ⟨qs,ql,g,hpost,hj,hg⟩
  · have hs : w.gaps=abb.gaps++2::gs := hg.symm
    have hc := cross_high bd un full habb rfl hw hs
    left
    exact ⟨w,post,gs.length,hws,hs.trans (congrArg (fun q => abb.gaps++2::q) hc.2.2.1),hc.2.1,hc.2.2.2⟩
  · rcases List.append_eq_cons_iff.mp hg.symm with ⟨hn,he⟩ | ⟨ys,hy,he⟩
    · have hq := List.cons.inj he
      have hp' : Real C (2::gs) ql r post := by simpa [hq.2] using hpost
      have haab : C aab ∧ w=aab := by
        rcases hb1 with h1|h1
        · exact ⟨h1,singleton_b_entry un hw hn h1 rfl⟩
        · have hw1 := singleton_b_entry un hw hn h1 rfl
          rw [hw1,hq.1] at hj
          simp [baa] at hj
      obtain ⟨v,tail,zs,hv,hpost',hvg⟩ := missing_head_cross hm hp'
      have hs : v.gaps=aab.gaps++2::zs := hvg
      have hc := cross_high bd un full haab.1 rfl hv hs
      right
      exact ⟨v,tail,zs.length,by rw [hws,haab.2,hpost'],hvg.trans (congrArg (List.cons 2) hc.2.2.1),hc.2.1,hc.2.2.2⟩
    · rcases List.append_eq_cons_iff.mp he.symm with ⟨hn,he'⟩ | ⟨zs,hz,hz'⟩
      · have hq := List.cons.inj he'
        exact False.elim (hm ⟨ql,r,post,by simpa [hq.2] using hpost⟩)
      · have hs : w.gaps=abb.gaps++2::zs := by rw [hy,hz]; rfl
        have hc := cross_high bd un full habb rfl hw hs
        left
        exact ⟨w,post,zs.length,hws,hs.trans (congrArg (fun q => abb.gaps++2::q) hc.2.2.1),hc.2.1,hc.2.2.2⟩

 theorem bcount_mem_le (xs : List Entry) {v : Entry} (hm : v∈xs) :
     v.bcount ≤ (xs.map Entry.bcount).sum := by
  induction xs with
  | nil => simp at hm
  | cons w ws ih =>
    simp only [List.mem_cons] at hm
    simp only [List.map_cons,List.sum_cons]
    rcases hm with rfl|hm
    · omega
    · have h := ih hm; omega

 theorem last_after_cross {xs post pre : List Entry} {w v : Entry}
     (he : xs++w::post=pre++[v]) (hw : w.right=0) (hv : v.right=2) : v∈post := by
  rcases List.eq_nil_or_concat post with hn|⟨ys,u,hy⟩
  · rw [hn] at he
    have hh := (List.append_singleton_inj.mp he).2
    rw [hh] at hw
    omega
  · have hy' : post=ys++[u] := by simpa using hy
    rw [hy'] at he
    have hh : (xs++w::ys)++[u]=pre++[v] := by simpa [List.append_assoc] using he
    have huv := (List.append_singleton_inj.mp hh).2
    rw [hy',huv]
    simp

 theorem left2_high_prefix {C e gs l r ws} (bd : Bounded C) (un : Unique C)
     (full : FullBelow C e) (habb : C abb) (hb1 : C aab ∨ C baa)
     (hm : Missing C gs) (h : Real C (0::2::gs) l r ws) :
     ∃ pfx w post first rest,
       ws=pfx++w::post ∧ ws=first::rest ∧ first≠abb ∧ w.right=0 ∧
       e+2 ≤ (pfx.map Entry.bcount).sum+w.bcount := by
  rcases missing_left2_structure bd un full habb hb1 hm h with h1|h2
  · obtain ⟨w,post,d,hws,hg,hr,hd⟩ := h1
    have hne : w≠abb := by intro he; rw [he] at hg; simp [abb] at hg
    refine ⟨[],w,post,w,post,hws,hws,hne,hr,?_⟩
    simp [Entry.bcount,hg]
    omega
  · obtain ⟨w,post,d,hws,hg,hr,hd⟩ := h2
    refine ⟨[aab],w,post,aab,w::post,hws,hws,by decide,hr,?_⟩
    simp [Entry.bcount,aab,hg]
    omega

/-- Exact two-b rescue, needed only for the exceptional low histogram.
    Appending or prepending bb with a gap of two preserves a missing core
    in at least one direction, in the first-deficit window. -/
 theorem missing_rescue2 {C e gs} (bd : Bounded C) (un : Unique C)
     (full : FullBelow C e) (habb : C abb) (hb1 : C aab ∨ C baa)
     (hm : Missing C gs) (hwindow : gs.length+3<2*e) :
     Missing C (0::2::gs) ∨ Missing C (gs++[2,0]) := by
  classical
  by_cases hL : Missing C (0::2::gs)
  · exact Or.inl hL
  · right
    intro hR
    obtain ⟨rl,rr,rws,hr⟩ := hR
    have ex : ∃ l r ws, Real C (0::2::gs) l r ws := by simpa [Missing] using hL
    obtain ⟨ll,lr,lws,hl⟩ := ex
    obtain ⟨pfx,w,post,first,rest,hwlist,hfirstlist,hne,hwright,hhigh⟩ :=
      left2_high_prefix bd un full habb hb1 hm hl
    have ha : Real C [0] 1 0 [abb] := Real.one habb
    have hrl := real_left_le bd hr
    have hfirst : Real C ((0::2::gs)++[2,0]) 1 rr (abb::rws) := real_append ha hr (g:=2) (by omega)
    have hbound := real_right_le bd hl
    by_cases hs : lr≤1
    · have hsecond : Real C ((0::2::gs)++[2,0]) ll 0 (lws++[abb]) := real_append hl ha (g:=2) (by omega)
      have he := un hsecond hfirst
      rw [hfirstlist,List.cons_append] at he
      exact hne (List.cons.inj he).1
    · obtain ⟨v,pre,hv,hvr,hvlist,hvp⟩ := real_last hl
      have htwo : v.right=2 := by omega
      have hmem := last_after_cross (hwlist.symm.trans hvlist) hwright htwo
      have hbudget := bcount_mem_le post hmem
      have hbc := bcount_real hl
      rw [hwlist] at hbc
      simp only [List.map_append,List.map_cons,List.sum_append,List.sum_cons,List.length_cons] at hbc
      have hk : v.gaps.length+3<e := by change v.gaps.length+1 ≤ (post.map Entry.bcount).sum at hbudget; omega
      have hvt : v=tail2 v.gaps.length := rank_tail2 (bd _ hv) htwo
      let k := v.gaps.length
      have htc : C (tail2 k) := by change C (tail2 v.gaps.length); rw [← hvt]; exact hv
      have hb : C (bridge2 k) := low_bridge2 bd un full habb hb1 k hk htc
      have hleft : (bridge2 k).left=v.left := by rw [hvt]; rfl
      have hgap : (bridge2 k).gaps=v.gaps++[2,0] := by rw [hvt]; rfl
      have hsecond := replace_tail_suffix hb hleft hgap hl hvlist
      have hsecond' : Real C ((0::2::gs)++[2,0]) ll 0 (pre++[bridge2 k]) := hsecond
      have hconf := un hsecond' hfirst
      cases pre with
      | nil =>
        have hlength := congrArg List.length (hwlist.symm.trans hvlist)
        simp at hlength
        have hpost : post≠[] := by intro hn; rw [hn] at hmem; simp at hmem
        have hz : post.length≠0 := by intro he; exact hpost (List.eq_nil_of_length_eq_zero he)
        omega
      | cons p ps =>
        have he : first::rest=p::(ps++[v]) := hfirstlist.symm.trans hvlist
        exact hne ((List.cons.inj he).1.trans (List.cons.inj hconf).1)

 theorem literal_missing_rescue2 {C e gs} (bd : Bounded C) (hud : LiteralUD C)
     (full : FullBelow C e) (habb : C abb) (hb1 : C aab ∨ C baa)
     (hm : Missing C gs) (hw : gs.length+3<2*e) :
     Missing C (0::2::gs) ∨ Missing C (gs++[2,0]) :=
  missing_rescue2 bd (unique_of_literalUD hud) full habb hb1 hm hw

def bbare : Entry := ⟨0, [], 0⟩
def ba : Entry := ⟨0, [], 1⟩
def bba : Entry := ⟨0, [0], 1⟩

 theorem one_b_exists {C e} (full : FullBelow C e) (he : 1<e) :
     ∃ w, C w ∧ w.gaps=[] := by
  obtain ⟨l,r,ws,h⟩ := full [] he
  obtain ⟨w,post,hw,hl,hws,hp⟩ := real_head h
  rcases hp with ⟨hn,hg,hr⟩ | ⟨qs,ql,g,hpost,hj,hg⟩
  · exact ⟨w,hw,hg.symm⟩
  · have hh := congrArg List.length hg
    simp at hh

 theorem rank1_b2_shape {w : Entry} (hr : w.rank=1) (hb : w.bcount=2) :
     w=abb ∨ w=bba ∨ w=bab := by
  cases w with
  | mk l gs r =>
    unfold Entry.rank at hr
    unfold Entry.bcount at hb
    simp only [Entry.left,Entry.gaps,Entry.right] at hr hb
    cases gs with
    | nil => simp at hb
    | cons g gs =>
      have hn : gs=[] := List.eq_nil_of_length_eq_zero (by
        change (g::gs).length+1=2 at hb
        simp only [List.length_cons] at hb
        omega)
      subst gs
      simp at hr
      by_cases hg : g=0
      · subst g
        by_cases hl : l=1
        · left
          have hr0 : r=0 := by omega
          subst l; subst r; rfl
        · right; left
          have hl0 : l=0 := by omega
          have hr1 : r=1 := by omega
          subst l; subst r; rfl
      · right; right
        have hg1 : g=1 := by omega
        have hl0 : l=0 := by omega
        have hr0 : r=0 := by omega
        subst g; subst l; subst r; rfl

 theorem rank1_b2_two {C u v} (un : Unique C) (hu : C u) (hv : C v) (hne : u≠v)
     (hur : u.rank=1) (hvr : v.rank=1) (hub : u.bcount=2) (hvb : v.bcount=2) :
     C bab ∧ (C abb ∨ C bba) := by
  have hno : ¬(C abb ∧ C bba) := by
    intro h
    have hl : Real C [0] 1 0 [abb] := Real.one h.1
    have hr : Real C [0] 0 1 [bba] := Real.one h.2
    exact (by decide : abb≠bba) (List.cons.inj (un hl hr)).1
  rcases rank1_b2_shape hur hub with rfl|rfl|rfl <;>
    rcases rank1_b2_shape hvr hvb with rfl|rfl|rfl
  all_goals first | contradiction | exact False.elim (hno ⟨hu,hv⟩) | exact False.elim (hno ⟨hv,hu⟩) | exact ⟨hu,Or.inl hv⟩ | exact ⟨hu,Or.inr hv⟩ | exact ⟨hv,Or.inl hu⟩ | exact ⟨hv,Or.inr hu⟩

 theorem exceptional_b1 {C e} (bd : Bounded C) (un : Unique C)
     (full : FullBelow C e) (he : 1<e) (hn : ¬C bbare)
     (hno1 : ∀ w, C w → w.bcount=1 → w.rank≠1)
     (hbab : C bab) : C aab ∨ C baa := by
  obtain ⟨w,hw,hg⟩ := one_b_exists full he
  have hb : w.bcount=1 := by simp [Entry.bcount,hg]
  have hnr := hno1 w hw hb
  have hr := bd w hw
  cases w with
  | mk l gs r =>
    simp at hg
    subst gs
    simp [Entry.rank] at hr hnr
    by_cases h0 : l+r=0
    · have hl : l=0 := by omega
      have hr0 : r=0 := by omega
      subst l; subst r; exact False.elim (hn hw)
    · have h2 : l+r=2 := by omega
      by_cases hl : l=0
      · right
        have hr0 : r=2 := by omega
        subst l; subst r; exact hw
      · by_cases hl1 : l=1
        · have hr1 : r=1 := by omega
          subst l; subst r; exact False.elim (no_aba_bab un hw hbab)
        · left
          have hl2 : l=2 := by omega
          have hr0 : r=0 := by omega
          subst l; subst r; exact hw

/-- Coefficients of (1-z)^2(1-2z)/(1-3z). -/
def Lker : Nat → Int
  | 0 => 1
  | 1 => -1
  | 2 => 2
  | n+3 => 4*3^n

/-- Coefficients of (1-z)^3/(1-3z). -/
def Tker : Nat → Int
  | 0 => 1
  | 1 => 0
  | 2 => 3
  | n+3 => 8*3^n

def shift2 (f : Nat→Int) (n : Nat) : Int := shift (shift f) n

def exceptional (U : Nat→Int) : Int := if U 1=1 ∧ U 2=0 then 1 else 0

def curvature (X : Nat→Int) : Nat→Int
  | 0 => 0
  | n+1 => X n-X (n+1)

 theorem pow3_ge_one (n : Nat) : (1:Int)≤3^n := by
  induction n with
  | zero => decide
  | succ n ih => rw [Int.pow_succ]; omega

 theorem Jker_ge_one (n : Nat) : 1≤Jker n := by
  cases n with
  | zero => decide
  | succ n =>
    cases n with
    | zero => decide
    | succ n => have h:=pow3_ge_one n; change 1≤4*3^n; omega

 theorem Bker_ge_degree (n : Nat) : (n:Int)+2≤Bker (n+2) := by
  change (n:Int)+2≤2*(3:Int)^n
  induction n with
  | zero => decide
  | succ n ih => rw [Int.pow_succ]; omega

/-- Correct all-b compensation: rank-one histogram x_s may exceed one,
    but each degree s>=1 has at most s distinct rank-one cores. -/
 theorem compensated_zero_general {X : Nat→Int} {n : Nat}
     (h0 : X 0=1) (hx : ∀ i, 1≤i → i≤n → 0≤X i ∧ X i≤(i:Int)) :
     0≤Bker n+curvature X n := by
  cases n with
  | zero => simp [Bker,curvature]
  | succ n =>
    cases n with
    | zero =>
      have h := hx 1 (by omega) (by omega)
      simp [Bker,curvature,h0]
      omega
    | succ n =>
      have h := Bker_ge_degree n
      have h1 := hx (n+1) (by omega) (by omega)
      have h2 := hx (n+2) (by omega) (by omega)
      change 0≤Bker (n+2)+ (X (n+1)-X (n+2))
      omega

 theorem Lker_ge_four (n : Nat) (hn : 3≤n) : 4≤Lker n := by
  cases n with
  | zero => omega
  | succ n =>
    cases n with
    | zero => omega
    | succ n =>
      cases n with
      | zero => omega
      | succ n => have h:=pow3_ge_one n; change 4≤4*3^n; omega

 theorem Tker_nonneg (n : Nat) : 0≤Tker n := by
  cases n with
  | zero => decide
  | succ n =>
    cases n with
    | zero => decide
    | succ n =>
      cases n with
      | zero => decide
      | succ n => exact Int.mul_nonneg (by decide) (Int.pow_nonneg (by decide))

 def lowerL (U : Nat→Int) (n : Nat) : Int :=
   ((List.range n).map (fun i => Lker (n+2-i)*U i)).sum

 theorem convL_split (U : Nat→Int) (n : Nat) :
     conv Lker U (n+2)=lowerL U n+2*U n-U (n+1)+U (n+2) := by
  unfold conv lowerL
  rw [@List.range_succ (n+2),@List.range_succ (n+1),@List.range_succ n]
  simp only [List.map_append,List.map_cons,List.map_nil,List.sum_append,List.sum_cons,List.sum_nil,
    Int.add_zero,Nat.sub_self]
  have h1 : n+2-(n+1)=1 := by omega
  have h2 : n+2-n=2 := by omega
  rw [h1,h2]
  simp [Lker]
  omega

 theorem lowerL_nonneg {U : Nat→Int} {n : Nat} (hu : ∀ i≤n, 0≤U i) : 0≤lowerL U n := by
  apply sum_nonneg_int
  intro x hx
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hx
  have hi' := List.mem_range.mp hi
  have hL := Lker_ge_four (n+2-i) (by omega)
  exact Int.mul_nonneg (by omega) (hu i (by omega))

 theorem sum_ge_member_int (xs : List Int) {v : Int} (hm : v∈xs)
     (hn : ∀ x∈xs, 0≤x) : v≤xs.sum := by
  induction xs with
  | nil => simp at hm
  | cons a as ih =>
    simp only [List.mem_cons] at hm
    simp only [List.sum_cons]
    rcases hm with rfl|hm
    · have h := sum_nonneg_int as (by intro x hx; exact hn x (by simp [hx])); omega
    · have h := ih hm (by intro x hx; exact hn x (by simp [hx]))
      have ha := hn a (by simp)
      omega

 theorem lowerL_large {U : Nat→Int} {n : Nat} (hn : 2≤n) (h1 : U 1=1)
     (hu : ∀ i≤n, 0≤U i) : 4≤lowerL U n := by
  let xs := (List.range n).map (fun i=>Lker (n+2-i)*U i)
  have hm : Lker (n+2-1)*U 1∈xs := by
    apply List.mem_map.mpr
    exact ⟨1,List.mem_range.mpr (by omega),rfl⟩
  have hp : ∀ x∈xs, 0≤x := by
    intro x hx
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hx
    have hi' := List.mem_range.mp hi
    have hL := Lker_ge_four (n+2-i) (by omega)
    exact Int.mul_nonneg (by omega) (hu i (by omega))
  have h := sum_ge_member_int xs hm hp
  have hL := Lker_ge_four (n+2-1) (by omega)
  rw [h1,Int.mul_one] at h
  exact Int.le_trans hL h

/-- The actual rank-one kernel permits an exceptional second-degree loss.
    The first rescue pays z J when x1=1; the second rescue pays z^2 J
    exactly when U1[1]=1,U1[2]=0 (x1=0,x2=2). -/
 theorem compensated_one_general {U : Nat→Int} {n : Nat}
     (h0 : U 0=0) (h1 : 0≤U 1 ∧ U 1≤1)
     (hu : ∀ i≤n, 0≤U i) (hstep : ∀ i, i+1≤n → U (i+1)≤U i+1) :
     0≤Aker n+conv Lker U n+(1-U 1)*shift Jker n+exceptional U*shift2 Jker n := by
  have hex : 0≤exceptional U := by unfold exceptional; split <;> decide
  have hs2 : 0≤shift2 Jker n := by
    cases n with
    | zero => decide
    | succ n => cases n with | zero => decide | succ n => exact Jker_nonneg n
  have hm2 := Int.mul_nonneg hex hs2
  cases n with
  | zero => simp [Aker,conv,Lker,h0,shift,shift2]
  | succ n =>
    cases n with
    | zero => simp [Aker,conv,Lker,h0,shift,shift2,Jker,List.range_succ]; omega
    | succ n =>
      cases n with
      | zero =>
        rw [show (0+1+1:Nat)=2 by decide,convL_split U 0]
        simp [Aker,lowerL,h0,shift,shift2,Jker,exceptional]
        have h2 := hu 2 (by omega)
        split <;> omega
      | succ n =>
        -- Degree n+3: the raw convolution is at worst -1.
        have hU1 := hu (n+1) (by omega)
        have hU2 := hu (n+3) (by omega)
        have hst := hstep (n+1) (by omega)
        have hl := lowerL_nonneg (U:=U) (n:=n+1) (fun i hi=>hu i (by omega))
        change 0≤0+conv Lker U (n+1+2)+(1-U 1)*Jker (n+2)+exceptional U*Jker (n+1)
        rw [convL_split U (n+1)]
        have hpos := Int.mul_nonneg hex (Jker_nonneg (n+1))
        have hlow : -1≤lowerL U (n+1)+2*U (n+1)-U (n+1+1)+U (n+1+2) := by
          have hh : U (n+1+2)=U (n+3) := by congr 1 <;> omega
          rw [hh]
          omega
        by_cases hU : U 1=0
        · have hJ:=Jker_ge_one (n+2)
          rw [hU]
          simp only [Int.sub_zero,Int.one_mul]
          omega
        · have hUone : U 1=1 := by omega
          have hm : 0≤(1-U 1)*Jker (n+2) := Int.mul_nonneg (by omega) (Jker_nonneg (n+2))
          cases n with
          | zero =>
            have hU2' := hstep 1 (by omega)
            change U 2≤U 1+1 at hU2'
            change 0≤0+(lowerL U 1+2*U 1-U 2+U 3)+(1-U 1)*Jker 2+exceptional U*Jker 1
            have hl0 := lowerL_nonneg (U:=U) (n:=1) (fun i hi=>hu i (by omega))
            have hu3 := hu 3 (by omega)
            have hm0 := Int.mul_nonneg (show 0≤1-U 1 by omega) (Jker_nonneg 2)
            have hp0 := Int.mul_nonneg hex (Jker_nonneg 1)
            omega
          | succ n =>
            have hlarge := lowerL_large (U:=U) (n:=n+1+1) (by omega) hUone (fun i hi=>hu i (by omega))
            have hs' := hstep (n+1+1) (by omega)
            have hn' := hu (n+1+1) (by omega)
            have hn'' := hu (n+1+1+2) (by omega)
            omega

 theorem compensated_two_general {U : Nat→Int} {n : Nat} (hu : ∀ i≤n, 0≤U i) :
     0≤Bker n+conv Tker U n :=
  Int.add_nonneg (Bker_nonneg n) (conv_nonneg (fun i _=>Tker_nonneg i) hu)

#print axioms low_bridge2
#print axioms no_aba_bab
#print axioms literal_missing_rescue2
#print axioms rank1_b2_two
#print axioms exceptional_b1
#print axioms compensated_zero_general
#print axioms compensated_one_general
#print axioms compensated_two_general

end Rank2Singleton76
