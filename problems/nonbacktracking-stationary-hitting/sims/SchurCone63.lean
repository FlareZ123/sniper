import Lean

-- Denominator-cleared rational arithmetic; matrix steps are proved in prose.
example : (221*136400-1513*3960 : Int)*(1781790*13+2*15*95693)
    -3960*136400*95693*13 < 0 := by decide
example : ((1781790*221*2*136400*13 : Int)-2*3960*136400*95693*13)*34 +
    (15*221*2*136400*95693-1781790*1513*3960*13)*48 -
    15*1513*3960*95693*68 < 0 := by decide
