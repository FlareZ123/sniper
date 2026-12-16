import Std

namespace ForestEndpointEven74

-- All-even geometry, and the first-order expansion through S+H-g.
theorem prefix_window (S H B1 B g : Nat)
    (hT : S+H=B1+B) (h1 : H<B1) (h2 : B1<B)
    (h3 : B<=2*H+g) (hg : 0<g) (hH : g<=H) :
    B<S ∧ S+H-g<2*S ∧ S+H-g<H+2*B1 := by omega

-- When B<=2H-g only the single inner factors and 2*B1 can
-- contribute below S+B. All mixed first-order products are later.
theorem deep_window (S H B1 B g : Nat)
    (hT : S+H=B1+B) (h1 : H<B1) (h2 : B1<B)
    (h3 : B+g<=2*H) (hg : 0<g) :
    S+B<2*S ∧ S+B<H+B1+B ∧ S+B<H+2*B ∧
      S+B<H+3*B1 ∧ S+B<H+S+B1 := by omega
theorem correction_margins (a b u v H S B1 B M c : Nat)
    (hH : H=u+v) (hS : S=a+b) (hu : u<b)
    (hv : b+v<B1) (hB : B1<B) (hm : M=S+B+c) (hc : 0<c) :
    S<M-(b+v) ∧ S<M-S+a ∧ S<M-B+b ∧
      B<M-(a+u) ∧ S+B<M+b ∧ B<M+a := by omega

-- No second negative-moment term reaches the deeper window.
theorem negative_second (B B1 S H g m : Nat)
    (hT : S+H=B1+B) (hB : B1<B) (h2 : B+g<=2*H)
    (hg : 0<g) (hm : B<m) : S+B<H+2*m := by omega

-- If the first odd coefficient is h=d+g, all even correction
-- terms and all repeated residue digits occur beyond the window.
theorem carry_window (S H g h d W e : Nat)
    (hg : 0<g) (hH : g<=H) (hh : h=d+g) (hd : H<d)
    (hs : S<=h+g) (hw : W<=S+H-g) (he : H+g<e) :
    W<=h+H ∧ W<h+d ∧ W<e+d := by omega
theorem deep_carry_window (H g h d W e : Nat)
    (hh : h=d+g) (hd : H<d) (hw : W<=h+H) (he : H+g<e) :
    W<h+d ∧ W<e+d := by omega

-- The cluster interval (3g,14g) has length 11g, larger than
-- the total lengths of the two competitor clusters, two short
-- denominator clusters, and the required digit cluster.
theorem cluster_budget (g : Nat) (hg : 0<g) :
    3*g+3*g+g+g+2*g < 14*g-3*g := by omega
theorem long_prefix (H g : Nat) (hg : 0<g) (hH : 16*g<=H) :
    14*g<H-g := by omega
theorem small_extension_bound (r f I : Nat)
    (hr : r<=15) (hf : 5<=f) (hI : I=r+4) : I<=4*f := by omega
theorem order17 : 2^8 % 17 = 1 ∧
    2^1 % 17 ≠ 1 ∧ 2^2 % 17 ≠ 1 ∧ 2^3 % 17 ≠ 1 ∧
    2^4 % 17 ≠ 1 ∧ 2^5 % 17 ≠ 1 ∧ 2^6 % 17 ≠ 1 ∧
    2^7 % 17 ≠ 1 := by decide

-- The isolated r=4, f=1 rational cell has primitive total mass 47.
theorem r4_mass (g b c B1 B S M : Nat)
    (hb : 4*b=5*g) (hc : 4*c=5*g) (hB1 : 2*B1=9*g)
    (hB : B=5*g) (hS : 2*S=11*g) (hM : M=S+B+c) :
    g%4=0 ∧ 4*M=47*g := by omega

theorem r5_radical (g S B c M d : Nat)
    (hs : S=8*g) (hb : B=7*g) (hc : c=11*g)
    (hm : M=S+B+c) (hd : M=2*d) : d=13*g := by omega

theorem r6_radical (g S B c M d : Nat)
    (hs : S=11*g) (hb : B=9*g) (hc : c=16*g)
    (hm : M=S+B+c) (hd : M=2*d) : d=18*g := by omega

#print axioms prefix_window
#print axioms deep_window
#print axioms correction_margins
#print axioms negative_second
#print axioms carry_window
#print axioms deep_carry_window
#print axioms cluster_budget
#print axioms long_prefix
#print axioms small_extension_bound
#print axioms order17
#print axioms r4_mass
#print axioms r5_radical
#print axioms r6_radical
end ForestEndpointEven74
