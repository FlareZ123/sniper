from profile_literal_replay import *
fn=ct.CDLL('./sp_hyper.so').sp_hyper
fn.argtypes=[ct.c_int,ct.c_int,ct.POINTER(ct.c_int),ct.POINTER(ct.c_int),ct.c_int,ct.POINTER(ct.c_int),ct.c_int,ct.POINTER(ct.c_int),ct.POINTER(ct.c_double),ct.POINTER(ct.c_uint64),ct.POINTER(ct.c_uint64),ct.c_int,ct.c_int,ct.POINTER(ct.c_uint64)]

def sp_cuts(E,F,V,R,N,x,Q,tries=12,maxout=32):
 n=len(V);fs=list(range(E.f))+[E.f+i for i in F];vs=[E.f+i for i in V];arr=lambda z:(ct.c_uint64*4)(*[z>>(64*i)&((1<<64)-1) for i in range(4)])
 out=(ct.c_uint64*(maxout*4))();x=np.clip(x[:n],0.,1.)
 k=fn(E.n,E.ns,E.ini,E.tr,len(fs),(ct.c_int*len(fs))(*fs),n,(ct.c_int*n)(*vs),(ct.c_double*n)(*x),arr(R),arr(N),tries,maxout,out)
 for i in range(k):
  mask=sum(int(out[4*i+j])<<(64*j) for j in range(4));supp=list(bits(mask));assert supp and max(supp)<n
  # The C++ predecessor support is a necessary conflict. Independently
  # re-close the small support to check it, then minimize it if useful.
  S=[V[j] for j in supp];assert E.build(F+S,[],R,N,pairs=False) is None
  for j in supp[:]:
   S1=[V[t] for t in supp if t!=j]
   if E.build(F+S1,[],R,N,pairs=False) is None:supp.remove(j)
  assert supp
  addrow(Q,[(j,1) for j in supp],len(supp)-1)
 return k
