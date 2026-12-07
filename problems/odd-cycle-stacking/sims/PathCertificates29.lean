import OddStackUpper29
import LastExit29

/-! Explicit finite move lists realizing the signed path recurrences. -/
namespace PathCertificates29
open LastExit29 OddStackUpper29
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

variable {V : Type} [DecidableEq V]

def edgeMoves (u v : V) (p q : Int) : List (Move V) :=
  List.replicate p.toNat (u,v) ++ List.replicate q.toNat (v,u)

theorem net_append (es fs : List (Move V)) (w : V) :
    net (es++fs) w=net es w+net fs w := by
  induction es with
  | nil => simp [net]
  | cons e es ih => simp only [List.cons_append,net,ih]; omega

theorem net_replicate (e : Move V) (n : Nat) (w : V) :
    net (List.replicate n e) w=(n:Int)*delta e w := by
  induction n with
  | zero => simp [net]
  | succ n ih => simp only [List.replicate_succ,net,ih,Int.natCast_succ,Int.add_mul,Int.one_mul]; omega

theorem edge_net (u v w : V) (p q : Int) (hp : 0≤p) (hq : 0≤q) :
    net (edgeMoves u v p q) w=(if w=v then p-2*q else 0)-(if w=u then 2*p-q else 0) := by
  unfold edgeMoves
  rw [net_append,net_replicate,net_replicate,Int.toNat_of_nonneg hp,Int.toNat_of_nonneg hq]
  by_cases hu : w=u
  · subst w; by_cases hv : u=v <;> simp [delta,hv] <;> omega
  · by_cases hv : w=v
    · subst w; simp [delta,hu] <;> omega
    · simp [delta,hu,hv] <;> omega

theorem edge_forward (u v : V) (p q : Int) (hp : 1≤p) : (u,v)∈edgeMoves u v p q := by
  apply List.mem_append_left
  apply List.mem_replicate.mpr
  constructor
  · omega
  · rfl

theorem edge_mem (u v : V) (p q : Int) (e : Move V) (he : e∈edgeMoves u v p q) :
    e=(u,v) ∨ e=(v,u) := by
  rcases List.mem_append.mp he with h|h
  · exact Or.inl (List.mem_replicate.mp h).2
  · exact Or.inr (List.mem_replicate.mp h).2

theorem edge_adj (adj : V→V→Prop) (u v : V) (p q : Int) (huv : u≠v)
    (ha : adj u v) (hb : adj v u) (e : Move V) (he : e∈edgeMoves u v p q) :
    adj e.1 e.2 ∧ e.1≠e.2 := by
  rcases edge_mem u v p q e he with h|h <;> subst e
  · exact ⟨ha,huv⟩
  · exact ⟨hb,Ne.symm huv⟩

inductive Walk (es : List (Move V)) : V→V→Prop where
  | refl (u : V) : Walk es u u
  | step {u v w : V} : (u,v)∈es → Walk es v w → Walk es u w

theorem Walk.trans {es : List (Move V)} {u v w : V} (h : Walk es u v) (h' : Walk es v w) : Walk es u w := by
  induction h with
  | refl => exact h'
  | step he hp ih => exact Walk.step he (ih h')

theorem Walk.mono {es fs : List (Move V)} {u v : V} (h : Walk es u v) (hs : es⊆fs) : Walk fs u v := by
  induction h with
  | refl => exact Walk.refl _
  | step he hp ih => exact Walk.step (hs he) ih

theorem Walk.reaches {es : List (Move V)} {u v : V} {d : Cfg V} (h : Walk es u v) (hp : 0<d v) : Reaches es d u := by
  induction h with
  | refl => exact ⟨0,PathTo.done hp⟩
  | step he hw ih => obtain ⟨k,hk⟩ := ih hp; exact ⟨k+1,PathTo.step he hk⟩

def Chain (adj : V→V→Prop) (r : V) : List V→Prop
  | [] => True
  | v::vs => adj r v ∧ adj v r ∧ Chain adj v vs

def inP (s : Int) : Int := (2*s-F s)/3
def inQ (s : Int) : Int := (s-2*F s)/3

theorem in_counts (s : Int) : 1≤inP s ∧ 0≤inQ s ∧ 2*inP s-inQ s=s ∧ inP s-2*inQ s=F s :=
  (F_specs s).2

def inMoves (c : Cfg V) (r : V) : List V→List (Move V)
  | [] => []
  | v::vs => if (c v+(vs.map c).sum)=0 then [] else
      edgeMoves v r (inP (c v+inward (vs.map c))) (inQ (c v+inward (vs.map c))) ++ inMoves c v vs

theorem in_net (c : Cfg V) (hc : ∀ v,0≤c v) (r : V) (vs : List V)
    (hn : (r::vs).Nodup) (w : V) :
    net (inMoves c r vs) w=(if w=r then inward (vs.map c) else 0)-(if w∈vs then c w else 0) := by
  induction vs generalizing r with
  | nil => simp [inMoves,net,inward]
  | cons v vs ih =>
    obtain ⟨hr,ht⟩ := List.nodup_cons.mp hn
    obtain ⟨hv,hn'⟩ := List.nodup_cons.mp ht
    have hrv : r≠v := fun h=>hr (by simp [h])
    have hr' : r∉vs := fun h=>hr (by simp [h])
    simp only [inMoves,List.map_cons,inward]
    by_cases hz : c v+(vs.map c).sum=0
    · rw [ite_eq_left hz,ite_eq_left hz]
      simp only [net,ite_self,Int.zero_sub,Int.neg_eq_zero]
      by_cases hw : w∈v::vs
      · have hm := mass_ge_member c (v::vs) (fun u _=>hc u) w hw
        simp only [mass,List.map_cons,List.sum_cons] at hm
        have hw' := hc w
        simp [hw]; omega
      · simp [hw]
    · rw [ite_eq_right hz,ite_eq_right hz,net_append]
      let s := c v+inward (vs.map c)
      obtain ⟨hp,hq,hcost,hdel⟩ := in_counts s
      rw [edge_net v r w (inP s) (inQ s) (by omega) hq,ih v ht]
      rw [hcost,hdel]
      by_cases hwr : w=r
      · subst w; simp only [ite_true,ite_eq_right hrv,ite_eq_right hr,ite_eq_right hr']; change F (c v+inward (vs.map c)) - 0 + (0 - 0) = _; omega
      · by_cases hwv : w=v
        · subst w; simp [hwr,hv,s]; omega
        · simp [hwr,hwv,List.mem_cons] <;> omega

theorem in_walk (c : Cfg V) (r : V) (vs : List V) (e : Move V)
    (he : e∈inMoves c r vs) : Walk (inMoves c r vs) e.1 r := by
  induction vs generalizing r with
  | nil => simp [inMoves] at he
  | cons v vs ih =>
    simp only [inMoves] at he ⊢
    by_cases hz : c v+(vs.map c).sum=0
    · simp [hz] at he
    · rw [ite_eq_right hz] at he ⊢
      let s := c v+inward (vs.map c)
      have hf : (v,r)∈edgeMoves v r (inP s) (inQ s)++inMoves c v vs :=
        List.mem_append_left _ (edge_forward v r _ _ (in_counts s).1)
      rcases List.mem_append.mp he with h|h
      · rcases edge_mem v r _ _ e h with h'|h' <;> subst e
        · exact Walk.step hf (Walk.refl _)
        · exact Walk.refl _
      · exact (ih v h).mono (fun _ hm=>List.mem_append_right _ hm) |>.trans (Walk.step hf (Walk.refl _))

theorem in_edges (c : Cfg V) (adj : V→V→Prop) (r : V) (vs : List V)
    (hn : (r::vs).Nodup) (ha : Chain adj r vs) : ∀ e∈inMoves c r vs,adj e.1 e.2 ∧ e.1≠e.2 := by
  induction vs generalizing r with
  | nil => simp [inMoves]
  | cons v vs ih =>
    obtain ⟨hr,ht⟩ := List.nodup_cons.mp hn
    obtain ⟨ha,hb,hc⟩ := ha
    intro e he
    simp only [inMoves] at he
    by_cases hz : c v+(vs.map c).sum=0
    · simp [hz] at he
    · rw [ite_eq_right hz] at he
      rcases List.mem_append.mp he with h|h
      · exact edge_adj adj v r _ _ (fun h=>hr (by simp [h])) hb ha e h
      · exact ih v ht hc e h

def outP (z j : Int) : Int := z+2*max 0 ((2-z)/2)+2*j
def outQ (z j : Int) : Int := max 0 ((2-z)/2)+j

theorem out_counts (z j : Int) (hj : 0≤j) :
    1≤outP z j ∧ 0≤outQ z j ∧ 2*outP z j-outQ z j=I z+3*j ∧ outP z j-2*outQ z j=z := by
  obtain ⟨_,hp,hcost⟩ := I_specs z
  have hq : 0≤max 0 ((2-z)/2) := Int.le_max_left _ _
  unfold outP outQ; omega

def outMoves (c : Cfg V) (r dst : V) : List V→Int→Int→List (Move V)
  | [],z,j => edgeMoves r dst (outP z j) (outQ z j)
  | v::vs,z,j =>
    let s := outward z (vs.map c)-c v
    edgeMoves r v (outP s j) (outQ s j) ++ outMoves c v dst vs z 0

theorem out_net (c : Cfg V) (r dst : V) (vs : List V) (z j : Int) (hj : 0≤j)
    (hn : (r::(vs++[dst])).Nodup) (w : V) :
    net (outMoves c r dst vs z j) w=(if w=dst then z else 0)-
      (if w=r then outward z (vs.map c)+3*j else 0)-(if w∈vs then c w else 0) := by
  induction vs generalizing r j with
  | nil =>
    obtain ⟨hp,hq,hcost,hdel⟩ := out_counts z j hj
    simp only [outMoves,List.map_nil,outward,List.not_mem_nil,ite_false,Int.sub_zero]
    rw [edge_net r dst w _ _ (by omega) hq,hcost,hdel]
  | cons v vs ih =>
    simp only [List.cons_append] at hn
    obtain ⟨hr,ht⟩ := List.nodup_cons.mp hn
    obtain ⟨hv,hn'⟩ := List.nodup_cons.mp ht
    have hrv : r≠v := fun h=>hr (by simp [h])
    have hrd : r≠dst := fun h=>hr (by simp [h])
    have hvd : v≠dst := fun h=>hv (by simp [h])
    have hr' : r∉vs := fun h=>hr (by simp [h])
    have hv' : v∉vs := fun h=>hv (by simp [h])
    let s := outward z (vs.map c)-c v
    obtain ⟨hp,hq,hcost,hdel⟩ := out_counts s j hj
    simp only [outMoves,List.map_cons,outward]
    rw [net_append,edge_net r v w (outP s j) (outQ s j) (by omega) hq,hcost,hdel,ih v 0 (by omega) ht]
    by_cases hwr : w=r
    · subst w
      have hh : r∉v::vs := by simp [hrv,hr']
      simp [hrv,hrd,hr',hh] <;> dsimp [s] at * <;> omega
    · by_cases hwv : w=v
      · subst w; simp [hwr,hvd,hv',s]; omega
      · simp [hwr,hwv,List.mem_cons] <;> omega

theorem out_walk (c : Cfg V) (r dst : V) (vs : List V) (z j : Int) (hj : 0≤j) :
    Walk (outMoves c r dst vs z j) r dst ∧
      ∀ e∈outMoves c r dst vs z j, Walk (outMoves c r dst vs z j) e.1 dst := by
  induction vs generalizing r j with
  | nil =>
    simp only [outMoves]
    have hf := edge_forward r dst (outP z j) (outQ z j) (out_counts z j hj).1
    refine ⟨Walk.step hf (Walk.refl _),?_⟩
    intro e he
    rcases edge_mem r dst _ _ e he with h|h <;> subst e
    · exact Walk.step hf (Walk.refl _)
    · exact Walk.refl _
  | cons v vs ih =>
    let s := outward z (vs.map c)-c v
    simp only [outMoves]
    obtain ⟨hw,he⟩ := ih v 0 (by omega)
    have hf : (r,v)∈edgeMoves r v (outP s j) (outQ s j)++outMoves c v dst vs z 0 :=
      List.mem_append_left _ (edge_forward r v _ _ (out_counts s j hj).1)
    have htail : Walk (edgeMoves r v (outP s j) (outQ s j)++outMoves c v dst vs z 0) v dst :=
      hw.mono (fun _ hm=>List.mem_append_right _ hm)
    refine ⟨Walk.step hf htail,?_⟩
    intro e hmem
    rcases List.mem_append.mp hmem with h|h
    · rcases edge_mem r v _ _ e h with h'|h' <;> subst e
      · exact Walk.step hf htail
      · exact htail
    · exact (he e h).mono (fun _ hm=>List.mem_append_right _ hm)

theorem out_edges (c : Cfg V) (adj : V→V→Prop) (r dst : V) (vs : List V) (z j : Int)
    (hn : (r::(vs++[dst])).Nodup) (ha : Chain adj r (vs++[dst])) :
    ∀ e∈outMoves c r dst vs z j,adj e.1 e.2 ∧ e.1≠e.2 := by
  induction vs generalizing r j with
  | nil =>
    obtain ⟨hr,ht⟩ := List.nodup_cons.mp hn
    obtain ⟨ha,hb,hc⟩ := ha
    exact fun e he=>edge_adj adj r dst _ _ (fun h=>hr (by simp [h])) ha hb e he
  | cons v vs ih =>
    simp only [List.cons_append] at hn ha
    obtain ⟨hr,ht⟩ := List.nodup_cons.mp hn
    obtain ⟨ha,hb,hc⟩ := ha
    intro e he
    simp only [outMoves] at he
    rcases List.mem_append.mp he with h|h
    · exact edge_adj adj r v _ _ (fun h=>hr (by simp [h])) ha hb e h
    · exact ih v 0 ht hc e h

theorem in_pos_walk (c : Cfg V) (hc : ∀ v,0≤c v) (r : V) (vs : List V) (w : V)
    (hm : w∈vs) (hp : 0<c w) : Walk (inMoves c r vs) w r := by
  induction vs generalizing r with
  | nil => simp at hm
  | cons v vs ih =>
    have hz : c v+(vs.map c).sum≠0 := by
      have h := mass_ge_member c (v::vs) (fun u _=>hc u) w hm
      simp only [mass,List.map_cons,List.sum_cons] at h; omega
    simp only [inMoves,ite_eq_right hz]
    let s := c v+inward (vs.map c)
    have hf : (v,r)∈edgeMoves v r (inP s) (inQ s)++inMoves c v vs :=
      List.mem_append_left _ (edge_forward v r _ _ (in_counts s).1)
    rcases List.mem_cons.mp hm with he|ht
    · subst w; exact Walk.step hf (Walk.refl _)
    · exact (ih v ht).mono (fun _ h=>List.mem_append_right _ h) |>.trans (Walk.step hf (Walk.refl _))

def Stackable (adj : V→V→Prop) (c : Cfg V) : Prop :=
  ∃ d,NatReach adj (toNatCfg c) d ∧ Stacked d

theorem stack_from_net (adj : V→V→Prop) (c : Cfg V) (hc : ∀ v,0≤c v)
    (es : List (Move V)) (r : V) (s : Int) (hs : 0<s)
    (hb : ∀ w,c w+net es w=if w=r then s else 0)
    (ha : ∀ e∈es,adj e.1 e.2 ∧ e.1≠e.2)
    (hw : ∀ e∈es,Walk es e.1 r) : Stackable adj c := by
  let d : Cfg V := fun w=>if w=r then s else 0
  have hd : ∀ w,0≤d w := by intro w; dsimp [d]; split <;> omega
  have he : d=balance c es := by funext w; exact (hb w).symm
  have hp : 0<d r := by simpa [d] using hs
  have hr : ∀ w∈sources es,Reaches es d w := by
    intro w h; obtain ⟨e,he,hwe⟩ := (source_mem es w).mp h
    rw [← hwe]; exact (hw e he).reaches hp
  have hex := schedule adj es c d hc hd he ha hr
  refine ⟨toNatCfg d,exec_natReach adj hex hc,r,?_,?_⟩
  · simp [toNatCfg,d]; omega
  · intro w hw; simp [toNatCfg,d,hw]

theorem two_inward_stack (adj : V→V→Prop) (c : Cfg V) (hc : ∀ v,0≤c v)
    (r : V) (L R : List V) (hn : (r::(L++R)).Nodup)
    (hcover : ∀ w,w∈r::(L++R)) (hL : Chain adj r L) (hR : Chain adj r R)
    (hs : 0<c r+inward (L.map c)+inward (R.map c)) : Stackable adj c := by
  obtain ⟨hr,ht⟩ := List.nodup_cons.mp hn
  obtain ⟨hln,hrn,hd⟩ := List.nodup_append.mp ht
  have hnL : (r::L).Nodup := List.nodup_cons.mpr ⟨fun h=>hr (List.mem_append_left _ h),hln⟩
  have hnR : (r::R).Nodup := List.nodup_cons.mpr ⟨fun h=>hr (List.mem_append_right _ h),hrn⟩
  let es := inMoves c r L++inMoves c r R
  apply stack_from_net adj c hc es r _ hs
  · intro w
    dsimp [es]; rw [net_append,in_net c hc r L hnL,in_net c hc r R hnR]
    by_cases hw : w=r
    · subst w; simp [(List.nodup_cons.mp hnL).1,(List.nodup_cons.mp hnR).1]; omega
    · have hmem : w∈L ∨ w∈R := by simpa [hw] using hcover w
      rcases hmem with h|h
      · have hh : w∉R := fun hh=>hd w h w hh rfl
        simp [hw,h,hh] <;> omega
      · have hh : w∉L := fun hh=>hd w hh w h rfl
        simp [hw,h,hh] <;> omega
  · intro e he
    rcases List.mem_append.mp he with h|h
    · exact in_edges c adj r L hnL hL e h
    · exact in_edges c adj r R hnR hR e h
  · intro e he
    rcases List.mem_append.mp he with h|h
    · exact (in_walk c r L e h).mono (fun _ hm=>List.mem_append_left _ hm)
    · exact (in_walk c r R e h).mono (fun _ hm=>List.mem_append_right _ hm)

#print axioms edge_net
#print axioms in_net
#print axioms in_walk
#print axioms in_edges
#print axioms out_net
#print axioms out_walk
#print axioms out_edges
#print axioms in_pos_walk
#print axioms stack_from_net
#print axioms two_inward_stack
end PathCertificates29
