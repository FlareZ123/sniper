import Std

-- A missing cut lies inside a binary vertex. Adjacent missing cuts are impossible.
def Independent (d : Int → Bool) : Prop := ∀ x, d x = true → d (x+1) = false

def bad (d : Int → Bool) (m : Int) : Bool := d (m-1) && d (m+1)

def Vertex (d : Int → Bool) (x y : Int) : Prop :=
  d x = false ∧ d y = false ∧
  (y=x+1 ∨ (y=x+2 ∧ d (x+1)=true))

theorem badIndependent (d : Int → Bool) (hd : Independent d) : Independent (bad d) := by
  intro x hx
  simp only [bad,Bool.and_eq_true] at hx
  have h := hd (x-1) hx.1
  have h' : d x = false := by simpa using h
  unfold bad
  have e : x+1-1=x := by omega
  rw [e,h']; rfl

theorem evenTileCenter (d : Int → Bool) (hd : Independent d) (m : Int)
    (hbad : bad d m = false) : ∃ x y, Vertex d x y ∧ m-1≤x ∧ y≤m+1 := by
  cases hm : d m with
  | true =>
    have hp : d (m-1) = false := by
      cases h : d (m-1)
      · rfl
      · have hh := hd (m-1) h
        have e : m-1+1=m := by omega
        rw [e,hm] at hh
        contradiction
    have hn := hd m hm
    refine ⟨m-1,m+1,⟨hp,hn,Or.inr ⟨by omega,?_⟩⟩,by omega,by omega⟩
    have e : m-1+1=m := by omega
    rw [e,hm]
  | false =>
    cases hp : d (m-1) with
    | false => exact ⟨m-1,m,⟨hp,hm,Or.inl (by omega)⟩,by omega,by omega⟩
    | true =>
      have hn : d (m+1)=false := by simpa [bad,hp] using hbad
      exact ⟨m,m+1,⟨hm,hn,Or.inl (by omega)⟩,by omega,by omega⟩

theorem shortTileCenter (d : Int → Bool) (hd : Independent d) (m : Int) :
    ∃ x y, Vertex d x y ∧ m-2≤x ∧ y≤m+1 := by
  cases hb : bad d m with
  | false =>
    obtain ⟨x,y,h,hx,hy⟩ := evenTileCenter d hd m hb
    exact ⟨x,y,h,by omega,hy⟩
  | true =>
    simp only [bad,Bool.and_eq_true] at hb
    have h0 := hd (m-1) hb.1
    have e : m-1+1=m := by omega
    rw [e] at h0
    have hm2 : d (m-2)=false := by
      cases ht : d (m-2)
      · rfl
      · have hh := hd (m-2) ht
        have e' : m-2+1=m-1 := by omega
        rw [e',hb.1] at hh
        contradiction
    refine ⟨m-2,m,⟨hm2,h0,Or.inr ⟨by omega,?_⟩⟩,by omega,by omega⟩
    have e' : m-2+1=m-1 := by omega
    rw [e',hb.1]

-- Departure distances to the leftmost/rightmost intersected vertices.
theorem evenTileCosts (a r x y leftEnd rightStart : Int)
    (hx : a+r-1 ≤ x) (hy : y≤a+r+1)
    (hl : a+1≤leftEnd) (hr : rightStart≤a+2*r-1) :
    y-leftEnd≤r ∧ rightStart-x≤r := by omega

theorem shortTileCosts (a r x y leftEnd rightStart : Int)
    (hx : a+r-2 ≤ x) (hy : y≤a+r+1)
    (hl : a+1≤leftEnd) (hr : rightStart≤a+2*r-2) :
    y-leftEnd≤r ∧ rightStart-x≤r := by omega

-- All queried midpoints have odd affine slope, and their offsets lie in [-1,K-1].
-- At sufficiently large l, distinct slope bands are disjoint and nonadjacent.
theorem midpointBands (m n l K a b : Int) (hmn : m+2≤n)
    (_hK : 0≤K) (hl : K+2≤l)
    (ha : -1≤a ∧ a≤K-1) (hb : -1≤b ∧ b≤K-1) :
    m*l+a+2 ≤ n*l+b := by
  have h := Int.mul_le_mul_of_nonneg_right hmn (by omega : 0≤l)
  rw [Int.add_mul] at h
  omega

#print axioms badIndependent
#print axioms evenTileCenter
#print axioms shortTileCenter
#print axioms evenTileCosts
#print axioms shortTileCosts
#print axioms midpointBands
