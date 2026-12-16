import Std
namespace Agent91

def topArea (z d h e f : Int) : Int :=
 2*z*(d+h)-d*d+e*(z-d)*(z-d)-f*z*z

def bottomArea (y d h e f : Int) : Int :=
 2*y*(h+d)-d*d+f*(y-d)*(y-d)-e*y*y

theorem top_diag_diag (z d h : Int) : topArea z d h 1 1 = 2*z*h := by
 unfold topArea; grind

theorem top_diag_vertical (z d h : Int) : topArea z d h 1 0 = z*(2*h+z) := by
 unfold topArea; grind

theorem top_vertical_diag (z d h : Int) : topArea z d h 0 1 = 2*z*h-(z-d)*(z-d) := by
 unfold topArea; grind

theorem bottom_diag_diag (y d h : Int) : bottomArea y d h 1 1 = 2*y*h := by
 unfold bottomArea; grind

theorem bottom_vertical_diag (y d h : Int) : bottomArea y d h 0 1 = y*(2*h+y) := by
 unfold bottomArea; grind

theorem bottom_diag_vertical (y d h : Int) : bottomArea y d h 1 0 = 2*y*h-(y-d)*(y-d) := by
 unfold bottomArea; grind

theorem paired_residual (n y d dnext h : Int) :
 bottomArea y dnext h 0 0 - topArea (n-y) d h 0 0 =
 2*(2*y-n)*(d+h)+(dnext-d)*(2*y-d-dnext) := by
 unfold bottomArea topArea; grind

theorem upper_forbidden (n y h z d e f g : Int)
 (hz : z = n-y) (hy : 2*y-n >= g) (hg : 1 <= g) (hh : 1 <= h)
 (_hd : 0 <= d) (hdz : d <= z) (he : e = 0 ∨ e = 1)
 (hbot : 2*y*h <= f) :
 f-topArea z d h e 1 >= 2*g := by
 have hgap : g <= y-z := by omega
 have hm := Int.mul_le_mul_of_nonneg_right hgap (by omega : 0 <= h)
 have hn := Int.mul_le_mul_of_nonneg_left hh (by omega : 0 <= g)
 rw [Int.sub_mul] at hm
 simp at hn
 have hbase : 2*g <= f-2*z*h := by grind
 rcases he with he | he
 · subst e
   rw [top_vertical_diag]
   have hsq := Int.mul_nonneg (show 0 <= z-d by omega) (show 0 <= z-d by omega)
   omega
 · subst e
   rw [top_diag_diag]
   exact hbase

theorem lower_forbidden (n y h z d e f g : Int)
 (hz : z = n-y) (hy : n-2*y >= g) (hg : 1 <= g) (hh : 1 <= h)
 (_hd : 0 <= d) (hdy : d <= y) (he : e = 0 ∨ e = 1)
 (htop : 2*z*h <= f) :
 f-bottomArea y d h 1 e >= 2*g := by
 have hgap : g <= z-y := by omega
 have hm := Int.mul_le_mul_of_nonneg_right hgap (by omega : 0 <= h)
 have hn := Int.mul_le_mul_of_nonneg_left hh (by omega : 0 <= g)
 rw [Int.sub_mul] at hm
 simp at hn
 have hbase : 2*g <= f-2*y*h := by grind
 rcases he with he | he
 · subst e
   rw [bottom_diag_vertical]
   have hsq := Int.mul_nonneg (show 0 <= y-d by omega) (show 0 <= y-d by omega)
   omega
 · subst e
   rw [bottom_diag_diag]
   exact hbase

#print axioms top_diag_diag
#print axioms top_diag_vertical
#print axioms top_vertical_diag
#print axioms bottom_diag_diag
#print axioms bottom_vertical_diag
#print axioms bottom_diag_vertical
#print axioms paired_residual
#print axioms upper_forbidden
#print axioms lower_forbidden
end Agent91
