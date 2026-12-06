import PaletteCut38
import Lean

namespace PalettePerm38
open PaletteGraphModel38 PaletteFinite38 PaletteObstructions38 PaletteCut38

-- A color-preserving permutation of the host V, not necessarily a graph
-- automorphism. It can transport arbitrary isolate selections.
structure ColorPerm {V C : Type} (col : V→C) where
  f : V→V
  g : V→V
  left : ∀ x, g (f x)=x
  right : ∀ x, f (g x)=x
  color : ∀ x, col (f x)=col x

def ColorPerm.symm {V C : Type} {col : V→C} (p : ColorPerm col) : ColorPerm col where
  f:=p.g
  g:=p.f
  left:=p.right
  right:=p.left
  color x := by rw [←p.color (p.g x),p.right]

theorem ColorPerm.inj {V C : Type} {col : V→C} (p : ColorPerm col) {x y : V} (h : p.f x=p.f y) : x=y := by
  simpa only [p.left] using congrArg p.g h

-- A finite color-preserving partial injection extends to a permutation of
-- the full host by transpositions of equally colored vertices.
theorem extendColorPerm {V C : Type} (col : V→C) (L : List V) (hd : L.Nodup)
    (f : V→V) (hi : ∀ x∈L, ∀ y∈L, f x=f y → x=y)
    (hc : ∀ x∈L, col (f x)=col x) :
    ∃ p : ColorPerm col, ∀ x∈L, p.f x=f x := by
  induction L with
  | nil => exact ⟨⟨id,id,fun _ => rfl,fun _ => rfl,fun _ => rfl⟩,by simp⟩
  | cons a L ih =>
    obtain ⟨ha,hL⟩ := List.nodup_cons.mp hd
    obtain ⟨p,hp⟩ := ih hL
      (fun x hx y hy => hi x (List.mem_cons_of_mem _ hx) y (List.mem_cons_of_mem _ hy))
      (fun x hx => hc x (List.mem_cons_of_mem _ hx))
    have he : col (p.f a)=col (f a) := (p.color a).trans (hc a (by simp)).symm
    let q : ColorPerm col := {
      f:=fun x => swap (p.f a) (f a) (p.f x),
      g:=fun x => p.g (swap (p.f a) (f a) x),
      left:=by intro x; rw [swap_involutive,p.left],
      right:=by intro x; rw [p.right,swap_involutive],
      color:=by intro x; rw [swap_color _ he,p.color]}
    refine ⟨q,?_⟩
    intro x hx
    rcases List.mem_cons.mp hx with rfl|hx
    · exact swap_left (p.f x) (f x)
    · have h1 : p.f x≠p.f a := fun h => ha (p.inj h ▸ hx)
      have h2 : p.f x≠f a := fun h => ha (hi x (List.mem_cons_of_mem _ hx) a (by simp) ((hp x hx).symm.trans h) ▸ hx)
      change swap (p.f a) (f a) (p.f x)=f x
      rw [swap_fixed h1 h2,hp x hx]

-- All selected vertices of two core copies have a color-preserving
-- matching, regardless of which isomorphism witnesses are chosen.
noncomputable def coreMatching {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    {S T : Subgraph G} (ws : CopyWitness F.core G S) (wt : CopyWitness F.core G T)
    (x : V) : V := by
  classical
  exact if h : S.verts x then wt.map (Classical.choose ((ws.image x).mp h)) else x

theorem coreMatching_at {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    {S T : Subgraph G} (ws : CopyWitness F.core G S) (wt : CopyWitness F.core G T)
    (u : CoreVertex F) : coreMatching ws wt (ws.map u)=wt.map u := by
  classical
  unfold coreMatching
  split
  · rename_i h
    congr 1
    exact ws.inj _ _ (Classical.choose_spec ((ws.image (ws.map u)).mp h))
  · rename_i h; exact False.elim (h ((ws.image _).mpr ⟨u,rfl⟩))

theorem coreMatching_inj {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    {S T : Subgraph G} (ws : CopyWitness F.core G S) (wt : CopyWitness F.core G T)
    {x y : V} (hx : S.verts x) (hy : S.verts y)
    (h : coreMatching ws wt x=coreMatching ws wt y) : x=y := by
  obtain ⟨u,hu⟩ := (ws.image x).mp hx
  obtain ⟨v,hv⟩ := (ws.image y).mp hy
  rw [←hu,←hv,coreMatching_at,coreMatching_at] at h
  rw [←hu,←hv,wt.inj _ _ h]

theorem coreMatching_color {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    {S T : Subgraph G} (ws : CopyWitness F.core G S) (wt : CopyWitness F.core G T)
    (x : V) (hx : S.verts x) : G.vertexColor (coreMatching ws wt x)=G.vertexColor x := by
  obtain ⟨u,hu⟩ := (ws.image x).mp hx
  rw [←hu,coreMatching_at,wt.color,ws.color]

theorem coreMatching_mem {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    {S T : Subgraph G} (ws : CopyWitness F.core G S) (wt : CopyWitness F.core G T)
    (x : V) (hx : S.verts x) : T.verts (coreMatching ws wt x) := by
  obtain ⟨u,hu⟩ := (ws.image x).mp hx
  rw [←hu,coreMatching_at]
  exact (wt.image _).mpr ⟨u,rfl⟩

theorem match_core_sets {k : Kind} {U C : Type} {n : Nat} {F : Graph k U C} {G : Graph k (Fin n) C}
    {S T : Subgraph G} (ws : CopyWitness F.core G S) (wt : CopyWitness F.core G T) :
    ∃ p : ColorPerm G.vertexColor, ∀ x, S.verts x ↔ T.verts (p.f x) := by
  classical
  let L := (List.finRange n).filter (fun x => decide (S.verts x))
  have hL : ∀ x, x∈L ↔ S.verts x := by intro x; simp [L,List.mem_finRange]
  have hnd : L.Nodup := List.filter_sublist.nodup (List.nodup_finRange n)
  obtain ⟨p,hp⟩ := extendColorPerm G.vertexColor L hnd (coreMatching ws wt)
    (fun x hx y hy => coreMatching_inj ws wt ((hL x).mp hx) ((hL y).mp hy))
    (fun x hx => coreMatching_color ws wt x ((hL x).mp hx))
  refine ⟨p,?_⟩
  intro x
  constructor
  · intro hx; rw [hp x ((hL x).mpr hx)]; exact coreMatching_mem ws wt x hx
  · intro hx
    obtain ⟨u,hu⟩ := (wt.image _).mp hx
    have hs : S.verts (ws.map u) := (ws.image _).mpr ⟨u,rfl⟩
    have he : p.f (ws.map u)=p.f x := by rw [hp _ ((hL _).mpr hs),coreMatching_at,hu]
    exact p.inj he ▸ hs

-- The same matching can prescribe a distinguished missing vertex, as
-- long as its target is also absent from the other core and has its color.
theorem match_core_sets_marked {k : Kind} {U C : Type} {n : Nat} {F : Graph k U C} {G : Graph k (Fin n) C}
    {S T : Subgraph G} (ws : CopyWitness F.core G S) (wt : CopyWitness F.core G T)
    (x y : Fin n) (hx : ¬S.verts x) (hy : ¬T.verts y) (hc : G.vertexColor x=G.vertexColor y) :
    ∃ p : ColorPerm G.vertexColor, (∀ z, S.verts z ↔ T.verts (p.f z)) ∧ p.f x=y := by
  classical
  let L := (List.finRange n).filter (fun z => decide (S.verts z))
  have hL : ∀ z, z∈L ↔ S.verts z := by intro z; simp [L,List.mem_finRange]
  have hnd : L.Nodup := List.filter_sublist.nodup (List.nodup_finRange n)
  let f : Fin n→Fin n := fun z => if z=x then y else coreMatching ws wt z
  have hf : ∀ z, S.verts z → f z=coreMatching ws wt z := by
    intro z hz; have hn : z≠x := fun e => hx (e ▸ hz); simp [f,hn]
  have hfx : f x=y := by simp [f]
  have hn : (x::L).Nodup := List.nodup_cons.mpr ⟨fun h => hx ((hL _).mp h),hnd⟩
  have hi : ∀ z∈x::L, ∀ w∈x::L, f z=f w → z=w := by
    intro z hz w hw he
    rcases List.mem_cons.mp hz with hz0|hzL
    · rcases List.mem_cons.mp hw with hw0|hwL
      · exact hz0.trans hw0.symm
      · rw [hz0,hfx,hf w ((hL w).mp hwL)] at he
        exact False.elim (hy (he.symm ▸ coreMatching_mem ws wt w ((hL w).mp hwL)))
    · rcases List.mem_cons.mp hw with hw0|hwL
      · rw [hw0,hfx,hf z ((hL z).mp hzL)] at he
        exact False.elim (hy (he ▸ coreMatching_mem ws wt z ((hL z).mp hzL)))
      · rw [hf z ((hL z).mp hzL),hf w ((hL w).mp hwL)] at he
        exact coreMatching_inj ws wt ((hL z).mp hzL) ((hL w).mp hwL) he
  have hcol : ∀ z∈x::L, G.vertexColor (f z)=G.vertexColor z := by
    intro z hz; rcases List.mem_cons.mp hz with rfl|hz
    · rw [hfx]; exact hc.symm
    · rw [hf z ((hL z).mp hz)]; exact coreMatching_color ws wt z ((hL z).mp hz)
  obtain ⟨p,hp⟩ := extendColorPerm G.vertexColor (x::L) hn f hi hcol
  have hp' : ∀ z, S.verts z → p.f z=coreMatching ws wt z := by
    intro z hz; rw [hp z (List.mem_cons_of_mem _ ((hL z).mpr hz)),hf z hz]
  refine ⟨p,?_,by rw [hp x (by simp),hfx]⟩
  intro z
  constructor
  · intro hz; rw [hp' z hz]; exact coreMatching_mem ws wt z hz
  · intro hz
    obtain ⟨u,hu⟩ := (wt.image _).mp hz
    have hs : S.verts (ws.map u) := (ws.image _).mpr ⟨u,rfl⟩
    have he : p.f (ws.map u)=p.f z := by rw [hp' _ hs,coreMatching_at,hu]
    exact p.inj he ▸ hs

-- Isolate choices transport by the inverse predicate; the selected edge
-- set of the destination core is already fixed independently.
def transportSet {V C : Type} {col : V→C} (p : ColorPerm col) (I : V→Prop) : V→Prop := fun x => I (p.g x)

theorem transportSet_symm {V C : Type} {col : V→C} (p : ColorPerm col) (I : V→Prop) :
    transportSet p.symm (transportSet p I)=I := by
  funext x; change I (p.g (p.f x))=I x; rw [p.left]

theorem transportSet_symm' {V C : Type} {col : V→C} (p : ColorPerm col) (I : V→Prop) :
    transportSet p (transportSet p.symm I)=I := by
  funext x; change I (p.f (p.g x))=I x; rw [p.right]

theorem transportPlacement {k : Kind} {U V C : Type} {F : Graph k U C} {G : Graph k V C}
    {S T : Subgraph G} {I : V→Prop} (z : Placement F S I) (p : ColorPerm G.vertexColor)
    (hp : ∀ x, S.verts x ↔ T.verts (p.f x)) : Nonempty (Placement F T (transportSet p I)) := by
  refine ⟨{map:=fun u => p.f (z.map u),inj:=?_,image:=?_,disjoint:=?_,color:=?_}⟩
  · intro u v he; exact z.inj u v (p.inj he)
  · intro x
    change I (p.g x) ↔ ∃ u, p.f (z.map u)=x
    rw [z.image]
    constructor
    · rintro ⟨u,hu⟩; exact ⟨u,by rw [hu,p.right]⟩
    · rintro ⟨u,hu⟩; exact ⟨u,by rw [←hu,p.left]⟩
  · intro x hI hT
    have hs : S.verts (p.g x) := (hp _).mpr (by rw [p.right]; exact hT)
    exact z.disjoint _ hI hs
  · intro u; rw [p.color,z.color]

theorem core_match_inverse {k : Kind} {V C : Type} {G : Graph k V C} {S T : Subgraph G}
    (p : ColorPerm G.vertexColor) (hp : ∀ x, S.verts x ↔ T.verts (p.f x)) :
    ∀ x, T.verts x ↔ S.verts (p.symm.f x) := by
  intro x
  have h := (hp (p.g x)).symm
  rw [p.right] at h
  exact h

#print axioms extendColorPerm
#print axioms match_core_sets
#print axioms match_core_sets_marked
#print axioms transportPlacement
end PalettePerm38
