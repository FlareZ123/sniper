from pathlib import Path
from functools import lru_cache
import ctypes
lib=ctypes.CDLL(str(Path(__file__).with_name('phase_fast.so')))
fn=lib.phase_ok_fast
fn.argtypes=[ctypes.POINTER(ctypes.c_char_p),ctypes.c_int,ctypes.c_int,ctypes.c_int];fn.restype=ctypes.c_int
@lru_cache(120000)
def input_functional(C,m):
 c=(ctypes.c_char_p*len(C))(*(w.encode('ascii') for w in C))
 return bool(fn(c,len(C),m,0))
def phase_ok(C,m,orientation='row'):
 if orientation=='column':C=[w[::-1] for w in C]
 return input_functional(tuple(sorted(C)),m)
