import Std
namespace Reserve26

structure Laws (G : Type) [Add G] [Neg G] [Zero G] : Prop where
  assoc : forall a b c : G, (a+b)+c = a+(b+c)
  comm : forall a b : G, a+b=b+a
  zero_add : forall a : G, 0+a=a
  add_zero : forall a : G, a+0=a
  neg_add : forall a : G, -a+a=0
  add_neg : forall a : G, a+ -a=0

variable {G : Type} [Add G] [Neg G] [Zero G]

theorem exchange (g : Laws G) (a b u v : G) :
    (a+u)+(b+v)=(a+b)+(u+v) := by
  calc
    (a+u)+(b+v) = a+(u+(b+v)) := g.assoc _ _ _
    _ = a+((u+b)+v) := by rw [g.assoc]
    _ = a+((b+u)+v) := by rw [g.comm u b]
    _ = a+(b+(u+v)) := by rw [g.assoc]
    _ = (a+b)+(u+v) := (g.assoc _ _ _).symm

theorem opposite_coset (g : Laws G) (a u : G) :
    (a+u)+(-a+u)=u+u := by
  rw [exchange g, g.add_neg, g.zero_add]

theorem quarter_coset (g : Laws G) (c t u : G) (h : c+t = -c) :
    (c+u)+(t+u) = -c+(u+u) := by rw [exchange g, h]

theorem good_six_lift (g : Laws G) (x y z u : G)
    (h : (x+y)+z=0) :
    ((x+u)+(y+u))+(z+ -(u+u))=0 := by
  rw [exchange g x y u u, exchange g (x+y) z (u+u) (-(u+u)), h, g.zero_add, g.add_neg]

/-- A symbolic six-coset packet system; two center tags are doubled. -/
def centerTag (j : Fin 6) : Bool := j.val == 2 || j.val == 5

def place {K : Type} (double : K -> K) (p : Fin 6 × K) : Fin 6 × K :=
  (p.1, if centerTag p.1 then double p.2 else p.2)

theorem place_left_inverse {K : Type} (double half : K -> K)
    (h : forall u, half (double u) = u) (p : Fin 6 × K) :
    place half (place double p) = p := by
  rcases p with ⟨j,u⟩
  cases hc : centerTag j <;> simp [place,hc,h]

theorem place_injective {K : Type} (double half : K -> K)
    (h : forall u, half (double u) = u) (p q : Fin 6 × K)
    (he : place double p = place double q) : p=q := by
  have hh := congrArg (place half) he
  rwa [place_left_inverse double half h, place_left_inverse double half h] at hh

theorem place_surjective {K : Type} (double half : K -> K)
    (h : forall u, double (half u) = u) (p : Fin 6 × K) :
    Exists fun q => place double q = p := by
  exact ⟨place half p, place_left_inverse half double h p⟩

/-- With odd kernel order h, one can select an odd number from the
    first family and either one or h from the second. -/
theorem reserve_counts (h k : Nat) (hh : h%2=1)
    (hk : k%2=0) (lo : 2<=k) (hi : k<=2*h) :
    Exists fun a => Exists fun b => a%2=1 /\ 1<=a /\ a<=h /\
      (b=1 \/ b=h) /\ a+b=k := by
  by_cases hc : k<=h+1
  · exact ⟨k-1,1,by omega,by omega,by omega,Or.inl rfl,by omega⟩
  · exact ⟨k-h,h,by omega,by omega,by omega,Or.inr rfl,by omega⟩

theorem add_outside_counts (h L k : Nat) (hh : h%2=1)
    (hk : k%2=0) (lo : 2<=k) (hi : k<=2*(h+L)) :
    Exists fun a => Exists fun j => a%2=0 /\ 2<=a /\ a<=2*h /\
      j<=L /\ a+2*j=k := by
  by_cases hc : k<=2*h
  · exact ⟨k,0,hk,lo,hc,by omega,by omega⟩
  · exact ⟨2*h,(k-2*h)/2,by omega,by omega,by omega,by omega,by omega⟩

theorem cyclic_budget (m : Nat) (hm : 4<=m) :
    let a := (2*m-3)/3
    let h := m-a
    1<=a /\ 1<=h /\ h<=2*a+1 /\ 3*a+2<=2*m-1 := by
  dsimp
  omega

theorem cyclic_hook_range (m : Nat) (hm : 5<=m) :
    let a := (2*m-3)/3
    let h := m-a
    2<=a /\ 1<=h /\ h<=2*a := by
  dsimp
  omega

theorem pad_budget (n k j : Nat) (hn : n=6*j+4) (hk : k%2=0)
    (_lo : 2<=k) (hi : 3*k<=n) : k<=2*j := by omega

theorem cyclic_max (m k : Nat) (hm : 2<=m) (hk : k%2=0)
    (_lo : 2<=k) (hi : 3*k<=4*m) :
    k<=2*((2*m-3)/3+1) := by omega

#print axioms exchange
#print axioms opposite_coset
#print axioms quarter_coset
#print axioms good_six_lift
#print axioms place_left_inverse
#print axioms place_injective
#print axioms place_surjective
#print axioms reserve_counts
#print axioms add_outside_counts
#print axioms cyclic_budget
#print axioms cyclic_hook_range
#print axioms pad_budget
#print axioms cyclic_max
end Reserve26
