import GridWellSplitting24
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace GadgetGrid24
open GridWellSplitting24

-- A clean cross gives a component containing strictly over half ALL cells,
-- not merely half the undeleted cells.
theorem intact_giant (m n : Nat) (D : List V) (f : V → Nat)
    (hD : D.Nodup) (hsub : D ⊆ grid m n)
    (hm : D.length<m) (hn : D.length<n) (hnontriv : 2≤m*n) (he : EdgeConstant m n D f) :
    ∃ k, m*n+2 ≤ 2*(colorClass (residual m n D) f k).length := by
  obtain ⟨r,hr,hclearR⟩ := clean_row D m hm
  obtain ⟨c,hc,hclearC⟩ := clean_col D n hn
  let k := f (r,c)
  let R := residual m n D
  let T := badClass R f k
  have hnodup : T.Nodup := filter_nodup _ _ (filter_nodup _ _ (grid_nodup m n))
  have bp : ∀ x∈T, ∃ u v, u∈D ∧ v∈D ∧ radial r v<radial r u ∧ x=(u.1,v.2) := by
    intro x hx
    rcases x with ⟨i,j⟩
    have ht := List.mem_filter.mp hx
    have hR := List.mem_filter.mp ht.1
    have hgrid := (mem_grid m n i j).mp hR.1
    have hnot : (i,j)∉D := by simpa using hR.2
    have hdiff : f (i,j)≠f (r,c) := by simpa [k] using ht.2
    obtain ⟨a,b,ha,hb,hba,hbb⟩ := grid_blockers m n D f r c i j hr hc hgrid.1 hgrid.2 hclearR hclearC he hnot hdiff
    exact ⟨(i,a),(b,j),ha,hb,oriented_blockers r i b a j hbb,rfl⟩
  have cnt := double_injection D T r hnodup bp
  have hR := residual_length m n D hD hsub
  have part := filter_partition R (fun x => f x==k)
  change (colorClass R f k).length + T.length = R.length at part
  have hlen : R.length=m*n-D.length := hR
  have hprod : (D.length+1)*(D.length+1)≤m*n := Nat.mul_le_mul (by omega) (by omega)
  have hq : D.length*(D.length-1)+2*D.length+2 ≤ m*n := by
    cases hsz : D.length with
    | zero => simp; exact hnontriv
    | succ q =>
      simp only [hsz,Nat.add_sub_cancel] at hprod ⊢
      simp [Nat.add_mul,Nat.mul_add,Nat.mul_comm] at hprod ⊢
      omega
  have hDle : D.length≤m*n := by
    have h := hD.length_le_of_subset hsub
    rwa [grid_length] at h
  refine ⟨k,?_⟩
  change m*n+2 ≤ 2*(colorClass R f k).length
  omega

abbrev Port := V × Nat

def expand (w : Nat) (xs : List V) : List Port :=
  xs.flatMap fun x => (List.range w).map fun p => (x,p)

theorem expand_mem (w : Nat) (xs : List V) (x : V) (p : Nat) :
    (x,p) ∈ expand w xs ↔ x∈xs ∧ p<w := by
  simp [expand,List.mem_flatMap,List.mem_map,Prod.mk.injEq,List.mem_range]

theorem expand_length (w : Nat) (xs : List V) : (expand w xs).length=xs.length*w := by
  unfold expand
  rw [List.length_flatMap]
  simp only [List.length_map,List.length_range]
  exact sum_constant xs w

theorem expand_nodup (w : Nat) (xs : List V) (h : xs.Nodup) : (expand w xs).Nodup := by
  induction xs with
  | nil => simp [expand]
  | cons x xs ih =>
    obtain ⟨hx,hn⟩ := List.nodup_cons.mp h
    unfold expand
    rw [List.flatMap_cons,List.nodup_append]
    refine ⟨nodup_map_of_inj _ _ List.nodup_range (fun a _ b _ he => congrArg Prod.snd he),ih hn,?_⟩
    intro a ha b hb he
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp ha
    subst b
    change (x,p)∈expand w xs at hb
    exact hx ((expand_mem w xs x p).mp hb).1

-- All undeleted connected gadgets admit one component label per intact cell.
-- At least one undeleted edge between intact adjacent cells forces equal labels.
-- These are exactly the graph-theoretic hypotheses for the uniform-gadget lemma.
def intact_labels (m n w : Nat) (D : List V) (S : List Port) (f : V → Nat) (F : Port → Nat) : Prop :=
    (∀ x∈grid m n, x∉D → ∀ p<w, (x,p)∉S ∧ F (x,p)=f x) ∧
    EdgeConstant m n D f

def port_residual (m n w : Nat) (S : List Port) : List Port :=
  (expand w (grid m n)).filter fun x => decide (x∉S)

def port_class (R : List Port) (F : Port → Nat) (k : Nat) : List Port :=
  R.filter fun x => F x==k

theorem uniform_gadget_giant (m n w : Nat) (D : List V) (S : List Port)
    (f : V → Nat) (F : Port → Nat) (hw : 0<w)
    (hD : D.Nodup) (hsub : D ⊆ grid m n)
    (hsize : D.length≤S.length) (hm : S.length<m) (hn : S.length<n) (hnontriv : 2≤m*n)
    (he : intact_labels m n w D S f F) :
    ∃ k, (m*n*w-S.length+1)/2 < (port_class (port_residual m n w S) F k).length := by
  obtain ⟨k,hk⟩ := intact_giant m n D f hD hsub (by omega) (by omega) hnontriv he.2
  let X := colorClass (residual m n D) f k
  have hnodup : X.Nodup := filter_nodup _ _ (filter_nodup _ _ (grid_nodup m n))
  have hsub' : expand w X ⊆ port_class (port_residual m n w S) F k := by
    intro y hy
    rcases y with ⟨x,p⟩
    obtain ⟨hx,hp⟩ := (expand_mem w X x p).mp hy
    obtain ⟨hres,hlabel⟩ := List.mem_filter.mp hx
    obtain ⟨hgrid,hnot'⟩ := List.mem_filter.mp hres
    have hnot : x∉D := by simpa using hnot'
    have hlabel' : f x=k := by simpa using hlabel
    have prop := he.1 x hgrid hnot p hp
    apply List.mem_filter.mpr
    constructor
    · apply List.mem_filter.mpr
      exact ⟨(expand_mem w (grid m n) x p).mpr ⟨hgrid,hp⟩,by simp [prop.1]⟩
    · simp [prop.2,hlabel']
  have hlen := (expand_nodup w X hnodup).length_le_of_subset hsub'
  rw [expand_length] at hlen
  have hmul := Nat.mul_le_mul_right w hk
  change (m*n+2)*w ≤ (2*X.length)*w at hmul
  rw [Nat.add_mul,Nat.mul_assoc 2] at hmul
  refine ⟨k,?_⟩
  omega

-- Four ports per cell, each port linked cyclically to its two neighbors.
-- N,E,S,W are numbered 0,1,2,3. Opposite ports share the external grid link.
def valid (L : Nat) (x : Port) : Prop := x.1.1<L ∧ x.1.2<L ∧ x.2<4

def sameCell (x y : Port) : Bool := x.1 == y.1

def cycleEdge (x y : Port) : Bool := sameCell x y && ((x.2+1)%4==y.2 || (y.2+1)%4==x.2)

def pairIndex (a : Nat) : Nat := if a%2==0 then a+1 else a-1

def mate (L : Nat) (x : Port) : Port :=
  let i := x.1.1; let j := x.1.2
  match x.2 with
  | 0 => if i==0 then ((i,pairIndex j),0) else ((i-1,j),2)
  | 1 => if j+1==L then ((pairIndex i,j),1) else ((i,j+1),3)
  | 2 => if i+1==L then ((i,pairIndex j),2) else ((i+1,j),0)
  | _ => if j==0 then ((pairIndex i,j),3) else ((i,j-1),1)

def portColor (x : Port) : Nat := (x.1.1+x.1.2+x.2)%2

def graphCertificate (L : Nat) : Bool :=
  (expand 4 (grid L L)).all fun x =>
    let y := mate L x
    (decide (y.1.1<L ∧ y.1.2<L ∧ y.2<4)) && (mate L y == x) && !(sameCell x y) && (portColor x != portColor y) &&
    (List.range 4).all fun p =>
      if cycleEdge x (x.1,p) then portColor x != portColor (x.1,p) else true

theorem graph6_certificate : graphCertificate 6=true := by decide

theorem graph8_certificate : graphCertificate 8=true := by decide

def damaged (L : Nat) (S : List Port) : List V :=
  (grid L L).filter fun x => S.any (fun y => y.1==x)

theorem damaged_mem (L : Nat) (S : List Port) (x : V) :
    x∈damaged L S ↔ x∈grid L L ∧ ∃ y∈S, y.1=x := by
  simp [damaged,List.mem_filter,List.any_eq_true]

theorem damaged_count (L : Nat) (S : List Port) : (damaged L S).length≤S.length := by
  classical
  let D := damaged L S
  have hn : D.Nodup := filter_nodup _ _ (grid_nodup L L)
  have existsPort : ∀ x∈D, ∃ y∈S, y.1=x := fun x hx => ((damaged_mem L S x).mp hx).2
  let choosePort : V → Port := fun x => if h : x∈D then Classical.choose (existsPort x h) else ((0,0),0)
  have spec : ∀ x∈D, choosePort x∈S ∧ (choosePort x).1=x := by
    intro x hx
    simp only [choosePort,dite_eq_left hx]
    exact Classical.choose_spec (existsPort x hx)
  have hmap := nodup_map_of_inj D choosePort hn (fun a ha b hb he => by
    rw [←(spec a ha).2,←(spec b hb).2,he])
  have sub : D.map choosePort ⊆ S := by
    intro x hx
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
    exact (spec y hy).1
  have h := hmap.length_le_of_subset sub
  simpa [D] using h

def Adj (L : Nat) (x y : Port) : Bool := cycleEdge x y || mate L x == y

def PortEdgeConstant (L : Nat) (S : List Port) (F : Port → Nat) : Prop :=
    ∀ x y, x∈expand 4 (grid L L) → y∈expand 4 (grid L L) →
      x∉S → y∉S → Adj L x y=true → F x=F y

theorem concrete_intact (L : Nat) (S : List Port) (F : Port → Nat)
    (he : PortEdgeConstant L S F) :
    intact_labels L L 4 (damaged L S) S (fun x => F (x,0)) F := by
  have clear : ∀ x∈grid L L, x∉damaged L S → ∀ p : Nat, (x,p)∉S := by
    intro x hx hn p hs
    exact hn ((damaged_mem L S x).mpr ⟨hx,(x,p),hs,rfl⟩)
  have labels : ∀ x∈grid L L, x∉damaged L S → ∀ p<4, F (x,p)=F (x,0) := by
    intro x hx hd p hp
    have step : ∀ a<3, F (x,a)=F (x,a+1) := by
      intro a ha
      apply he (x,a) (x,a+1) ((expand_mem 4 _ x a).mpr ⟨hx,by omega⟩)
        ((expand_mem 4 _ x (a+1)).mpr ⟨hx,by omega⟩) (clear x hx hd a) (clear x hx hd (a+1))
      have hmod : (a+1)%4=a+1 := Nat.mod_eq_of_lt (by omega)
      simp [Adj,cycleEdge,sameCell,hmod]
    symm
    apply interval_const (fun k => F (x,k)) 0 p (by omega)
    intro a ha hb
    exact step a (by omega)
  constructor
  · intro x hx hd p hp
    exact ⟨clear x hx hd p,labels x hx hd p hp⟩
  · constructor
    · intro i j hi hj ha hb
      have h1 := (mem_grid L L i j).mpr ⟨hi,by omega⟩
      have h2 := (mem_grid L L i (j+1)).mpr ⟨hi,hj⟩
      have hj' : j+1 ≠ L := by omega
      have link : Adj L ((i,j),1) ((i,j+1),3)=true := by simp [Adj,mate,hj']
      have h := he ((i,j),1) ((i,j+1),3) ((expand_mem 4 _ (i,j) 1).mpr ⟨h1,by decide⟩)
        ((expand_mem 4 _ (i,j+1) 3).mpr ⟨h2,by decide⟩) (clear _ h1 ha 1) (clear _ h2 hb 3) link
      exact (labels _ h1 ha 1 (by decide)).symm.trans (h.trans (labels _ h2 hb 3 (by decide)))
    · intro i j hi hj ha hb
      have h1 := (mem_grid L L i j).mpr ⟨by omega,hj⟩
      have h2 := (mem_grid L L (i+1) j).mpr ⟨hi,hj⟩
      have hi' : i+1 ≠ L := by omega
      have link : Adj L ((i,j),2) ((i+1,j),0)=true := by simp [Adj,mate,hi']
      have h := he ((i,j),2) ((i+1,j),0) ((expand_mem 4 _ (i,j) 2).mpr ⟨h1,by decide⟩)
        ((expand_mem 4 _ (i+1,j) 0).mpr ⟨h2,by decide⟩) (clear _ h1 ha 2) (clear _ h2 hb 0) link
      exact (labels _ h1 ha 2 (by decide)).symm.trans h

theorem cubic_grid_lower (L : Nat) (S : List Port) (F : Port → Nat)
    (hL : 2≤L) (hs : S.length<L) (he : PortEdgeConstant L S F) :
    ∃ k, (L*L*4-S.length+1)/2 < (port_class (port_residual L L 4 S) F k).length := by
  have hD : (damaged L S).Nodup := filter_nodup _ _ (grid_nodup L L)
  have sub : damaged L S ⊆ grid L L := fun x hx => ((damaged_mem L S x).mp hx).1
  have hmul := Nat.mul_le_mul hL hL
  exact uniform_gadget_giant L L 4 (damaged L S) S (fun x => F (x,0)) F (by decide)
    hD sub (damaged_count L S) hs hs (by omega) (concrete_intact L S F he)

#print axioms intact_giant
#print axioms uniform_gadget_giant
#print axioms graph6_certificate
#print axioms graph8_certificate
#print axioms damaged_count
#print axioms concrete_intact
#print axioms cubic_grid_lower
end GadgetGrid24
