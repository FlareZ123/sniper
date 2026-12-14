import Std

namespace ForcedCoreAccounting39

/-- Residual-closure incidence accounting, in integer form. -/
theorem residual_accounting
    (u n1 n2 x eps delta : Int)
    (h : 2 * (u + n2 - x) = eps - delta - n1)
    (hbound : 0 <= u + n2 - x)
    (heps : 0 <= eps) (heps1 : eps <= 1)
    (hdelta : 1 <= delta) (hn1 : 0 <= n1) :
    eps = 1 /\ delta = 1 /\ n1 = 0 /\ u + n2 = x := by
  have hrhs : 0 <= eps - delta - n1 := by omega
  have hzero : eps - delta - n1 = 0 := by omega
  have hsum : u + n2 - x = 0 := by omega
  omega

/-- For a full selection, the even nonnegative defect is at most one. -/
theorem full_selection_accounting
    (u n1 n2 x eps : Int)
    (h : 2 * (u + n2 - x) = eps - n1)
    (hbound : 0 <= u + n2 - x)
    (heps : 0 <= eps) (heps1 : eps <= 1)
    (hn1 : 0 <= n1) :
    u + n2 = x /\ eps = n1 := by
  have hzero : eps - n1 = 0 := by omega
  have hsum : u + n2 - x = 0 := by omega
  omega

end ForcedCoreAccounting39
