import Std.Tactic

namespace Leaf55

def NN (a b c d e f k : Int) : Prop := 0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ c ∧ 0 ≤ d ∧ 0 ≤ e ∧ 0 ≤ f ∧ 0 ≤ k

-- Counts of ad,bd,cd,ace,af,bcf,df, respectively.
def Pack (a b c d e f k t : Int) : Prop :=
  ∃ i j l x z y m : Int,
    0 ≤ i ∧ 0 ≤ j ∧ 0 ≤ l ∧ 0 ≤ x ∧ 0 ≤ z ∧ 0 ≤ y ∧ 0 ≤ m ∧
    i+j+l+x+z+y+m=k ∧ j+l≤t ∧
    i+x+z≤a ∧ j+y≤b ∧ l+x+y≤c ∧ i+j+l+m≤d ∧ x≤e ∧ z+y+m≤f

def BCuts (a b c d e f k : Int) : Prop :=
  let p := max 0 (k-f-d)
  let q := max 0 (k-a-d)
  let u := min a e
  let v := min f b
  let t := max 0 (2*k-a-d-f)
  a+f≥k ∧ p≤u ∧ q≤v ∧ max (p+q) t≤min c k ∧ t≤u+v

def ICuts (a b c d e f k : Int) : Prop :=
  let n := max 0 (k-d)
  let x := max 0 (n-f)
  let y := max 0 (n-a)
  x≤e ∧ y≤b ∧ x+y≤c ∧ x+y≤n ∧ a+b+c+f≥k+n+y

theorem triangle (a d f n : Int) (ha : 0≤a) (hd : 0≤d) (hf : 0≤f) (hn : 0≤n)
    (h1 : n≤a+d) (h2 : n≤a+f) (h3 : n≤d+f) (h4 : 2*n≤a+d+f) :
    ∃ i z m : Int, 0≤i ∧ 0≤z ∧ 0≤m ∧ i+z+m=n ∧ i+z≤a ∧ i+m≤d ∧ z+m≤f := by
  let i := max 0 (n-f)
  let z := max 0 (n-d)
  let m := n-i-z
  refine ⟨i,z,m,?_⟩
  dsimp [i,z,m]
  omega

theorem fourAlloc (a b c f n : Int) (ha : 0≤a) (hb : 0≤b) (hc : 0≤c) (hf : 0≤f)
    (hn : 0≤n) (hs : n≤a+b+c+f) :
    ∃ i j l m : Int, 0≤i ∧ 0≤j ∧ 0≤l ∧ 0≤m ∧ i+j+l+m=n ∧ i≤a ∧ j≤b ∧ l≤c ∧ m≤f := by
  let i := min a n
  let j := min b (n-i)
  let l := min c (n-i-j)
  let m := n-i-j-l
  refine ⟨i,j,l,m,?_⟩
  dsimp [i,j,l,m]
  omega

theorem B_equiv (a b c d e f k : Int) (h : NN a b c d e f k) :
    Pack a b c d e f k 0 ↔ BCuts a b c d e f k := by
  rcases h with ⟨ha,hb,hc,hd,he,hf,hk⟩
  constructor
  · rintro ⟨i,j,l,x,z,y,m,hi,hj,hl,hx,hz,hy,hm,hs,ht,h1,h2,h3,h4,h5,h6⟩
    dsimp [BCuts]
    omega
  · intro h
    dsimp [BCuts] at h
    let p := max 0 (k-f-d)
    let q := max 0 (k-a-d)
    let u := min a e
    let v := min f b
    let t := max 0 (2*k-a-d-f)
    change a+f≥k ∧ p≤u ∧ q≤v ∧ max (p+q) t≤min c k ∧ t≤u+v at h
    rcases h with ⟨h0,hp,hq,hc',ht⟩
    let w := max (p+q) t
    let x := min u (w-q)
    let y := w-x
    have hbnd : 0≤x ∧ p≤x ∧ x≤u ∧ 0≤y ∧ q≤y ∧ y≤v ∧ x+y≤c ∧ x+y≤k ∧ t≤x+y := by
      dsimp [x,y,w]
      omega
    obtain ⟨hxn,hxp,hxu,hyn,hyq,hyv,hxyc,hxyk,hxyt⟩ := hbnd
    obtain ⟨i,z,m,hi,hz,hm,hs,h1,h4,h6⟩ := triangle (a-x) d (f-y) (k-x-y)
      (by dsimp [u] at hxu; omega) hd (by dsimp [v] at hyv; omega) (by omega)
      (by dsimp [q] at hyq; omega) (by omega) (by dsimp [p] at hxp; omega)
      (by dsimp [t] at hxyt; omega)
    refine ⟨i,0,0,x,z,y,m,?_⟩
    dsimp [u] at hxu
    dsimp [v] at hyv
    omega

theorem I_equiv (a b c d e f k : Int) (h : NN a b c d e f k) :
    Pack a b c d e f k k ↔ ICuts a b c d e f k := by
  rcases h with ⟨ha,hb,hc,hd,he,hf,hk⟩
  constructor
  · rintro ⟨i,j,l,x,z,y,m,hi,hj,hl,hx,hz,hy,hm,hs,ht,h1,h2,h3,h4,h5,h6⟩
    dsimp [ICuts]
    omega
  · intro h
    dsimp [ICuts] at h
    let n := max 0 (k-d)
    let x := max 0 (n-f)
    let y := max 0 (n-a)
    let z := n-x-y
    change x≤e ∧ y≤b ∧ x+y≤c ∧ x+y≤n ∧ a+b+c+f≥k+n+y at h
    rcases h with ⟨hxe,hyb,hxyc,hxyn,hS⟩
    obtain ⟨i,j,l,m,hi,hj,hl,hm,hs,h1,h2,h3,h6⟩ := fourAlloc (a-x-z) (b-y) (c-x-y) (f-y-z) (k-n)
      (by dsimp [z,y]; omega) (by omega) (by omega) (by dsimp [z,x]; omega)
      (by dsimp [n]; omega) (by dsimp [z]; omega)
    refine ⟨i,j,l,x,z,y,m,?_⟩
    have hn : 0≤n ∧ n≤k ∧ k-n≤d := by dsimp [n]; omega
    have hx : 0≤x := by dsimp [x]; omega
    have hy : 0≤y := by dsimp [y]; omega
    dsimp [z] at *
    omega

def AllOldIncrements (P : Int → Int → Int → Int → Int → Int → Prop)
    (a b c d e f : Int) : Prop :=
  P (a+1) b c d e f ∧ P a (b+1) c d e f ∧ P a b (c+1) d e f ∧
  P a b c (d+1) e f ∧ P a b c d (e+1) f ∧ P a b c d e (f+1)

theorem B_noSocle (a b c d e f k : Int) (h : NN a b c d e f k)
    (inc : AllOldIncrements (fun a b c d e f => Pack a b c d e f k 0) a b c d e f) :
    Pack a b c d e f k 0 := by
  apply (B_equiv a b c d e f k h).2
  rcases h with ⟨ha,hb,hc,hd,he,hf,hk⟩
  rcases inc with ⟨ia,ib,ic,id,ie,iff⟩
  have b' := (B_equiv a (b+1) c d e f k (by unfold NN; omega)).1 ib
  have c' := (B_equiv a b (c+1) d e f k (by unfold NN; omega)).1 ic
  have e' := (B_equiv a b c d (e+1) f k (by unfold NN; omega)).1 ie
  dsimp [BCuts] at *
  exact ⟨b'.1, b'.2.1, e'.2.2.1, b'.2.2.2.1, c'.2.2.2.2⟩

theorem I_noSocle (a b c d e f k : Int) (h : NN a b c d e f k)
    (inc : AllOldIncrements (fun a b c d e f => Pack a b c d e f k k) a b c d e f) :
    Pack a b c d e f k k := by
  apply (I_equiv a b c d e f k h).2
  rcases h with ⟨ha,hb,hc,hd,he,hf,hk⟩
  rcases inc with ⟨ia,ib,ic,id,ie,iff⟩
  have b' := (I_equiv a (b+1) c d e f k (by unfold NN; omega)).1 ib
  have e' := (I_equiv a b c d (e+1) f k (by unfold NN; omega)).1 ie
  dsimp [ICuts] at *
  exact ⟨b'.1,e'.2.1,b'.2.2.1,b'.2.2.2.1,e'.2.2.2.2⟩

theorem mixedWitness : ¬ Pack 1 1 1 2 0 1 3 1 ∧
    AllOldIncrements (fun a b c d e f => Pack a b c d e f 3 1) 1 1 1 2 0 1 ∧
    Pack 1 1 1 2 0 1 3 2 := by
  refine ⟨?_,?_,?_⟩
  · rintro ⟨i,j,l,x,z,y,m,h⟩
    omega
  · unfold AllOldIncrements
    refine ⟨⟨2,0,0,0,0,1,0,by omega⟩,
      ⟨1,1,0,0,0,1,0,by omega⟩,
      ⟨1,0,1,0,0,1,0,by omega⟩,
      ⟨1,1,0,0,0,0,1,by omega⟩,
      ⟨0,1,0,1,0,0,1,by omega⟩,
      ⟨1,0,0,0,0,1,1,by omega⟩⟩
  · exact ⟨0,1,1,0,1,0,0,by omega⟩

theorem allWitness (k : Int) (hk : k≥3) :
    ¬ Pack (k-2) 1 1 (k-1) 0 1 k 1 ∧
    AllOldIncrements (fun a b c d e f => Pack a b c d e f k 1) (k-2) 1 1 (k-1) 0 1 ∧
    Pack (k-2) 1 1 (k-1) 0 1 k 2 := by
  refine ⟨?_,?_,?_⟩
  · rintro ⟨i,j,l,x,z,y,m,h⟩
    omega
  · unfold AllOldIncrements
    refine ⟨⟨k-1,0,0,0,0,1,0,by omega⟩,
      ⟨k-2,1,0,0,0,1,0,by omega⟩,
      ⟨k-2,0,1,0,0,1,0,by omega⟩,
      ⟨k-2,1,0,0,0,0,1,by omega⟩,
      ⟨k-3,1,0,1,0,0,1,by omega⟩,
      ⟨k-2,0,0,0,0,1,1,by omega⟩⟩
  · exact ⟨k-3,1,1,0,1,0,0,by omega⟩

#print axioms allWitness
#print axioms B_equiv
#print axioms I_equiv
#print axioms B_noSocle
#print axioms I_noSocle
#print axioms mixedWitness
end Leaf55
