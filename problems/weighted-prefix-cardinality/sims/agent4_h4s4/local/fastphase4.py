from pathlib import Path
from functools import lru_cache
import ctypes
lib=ctypes.CDLL(str(Path(__file__).with_name('libfastphase4.so')))
fn=lib.phase_ok_fast
fn.argtypes=[ctypes.POINTER(ctypes.c_char_p),ctypes.c_int,ctypes.c_int,ctypes.c_int];fn.restype=ctypes.c_int
@lru_cache(120000)
def _phase(C,m):
 c=(ctypes.c_char_p*len(C))(*(w.encode('ascii') for w in C))
 return bool(fn(c,len(C),m,0))
def phase(C,m=2):return _phase(tuple(sorted(C)),m)
