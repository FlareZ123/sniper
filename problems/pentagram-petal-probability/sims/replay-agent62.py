#!/usr/bin/env python3
"""Independent trigonometry replay of a pinned candidate, using MPFR 4.2.

This changes only sinpt/cospt and the initialization of the rounding mode.
The adaptive integration, root-bracket signs, partition coverage, derivative
recurrence and exact dyadic final sum are the candidate's existing machinery.
"""
from pathlib import Path
import hashlib
import sys

source = Path(sys.argv[1])
target = Path(sys.argv[2])
raw = source.read_bytes()
assert hashlib.sha1(b'blob ' + str(len(raw)).encode() + b'\0' + raw).hexdigest() == '57dfb8a112173b4eb486e41e7659db693fc58655'
s = raw.decode('utf-8')
s = s.replace('#include <algorithm>', '#include <algorithm>\n#include <mpfr.h>\n#include <cfenv>', 1)
a = s.index('inline I sinpt(double t){')
b = s.index('inline I sinpi(I t)', a)
s = s[:a] + r'''// MPFR 4.2 correctly rounds sin(pi*t) and cos(pi*t) directly.
// A binary64 t is exactly representable at precision 80. The second
// conversion to binary64 has the same outward direction, including
// subnormal values. All MPFR objects are thread-local to each call.
inline I trigpoint62(double t, bool sine){
  mpfr_t x, l, h;
  mpfr_init2(x,80); mpfr_init2(l,80); mpfr_init2(h,80);
  mpfr_set_d(x,t,MPFR_RNDN);
  if(sine){mpfr_sinpi(l,x,MPFR_RNDD);mpfr_sinpi(h,x,MPFR_RNDU);}
  else {mpfr_cospi(l,x,MPFR_RNDD);mpfr_cospi(h,x,MPFR_RNDU);}
  double lo=mpfr_get_d(l,MPFR_RNDD),hi=mpfr_get_d(h,MPFR_RNDU);
  mpfr_clear(x);mpfr_clear(l);mpfr_clear(h);
  assert(isfinite(lo)&&isfinite(hi)&&lo<=hi);
  return sine?clip01({lo,hi}):I(max(-1.,lo),min(1.,hi));
}
inline I sinpt(double t){return trigpoint62(t,true);}
inline I cospt(double t){return trigpoint62(t,false);}
''' + s[b:]
marker = ' inittrig();assert(numeric_limits<double>::is_iec559&&numeric_limits<double>::digits==53);'
assert s.count(marker) == 1
s = s.replace(marker, ' assert(fesetround(FE_TONEAREST)==0);\n printf("MPFR backend %s\\n",mpfr_get_version());\n' + marker)
target.write_text(s)
print('Pinned source verified; generated independent MPFR trigonometry backend:', target)
