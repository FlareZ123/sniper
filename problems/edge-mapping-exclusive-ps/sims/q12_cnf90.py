from closed12_onepath90 import CNF as Base
class CNF(Base):
 def max(self,xs,k,gate=None):
  if k<0:self.add(-gate if gate else -self.T);return
  super().max(xs,k,gate)
 def min(self,xs,k,gate=None):
  if k>len(xs):self.add(-gate if gate else -self.T);return
  super().min(xs,k,gate)
 def xor(self,a,b):return self.disj(self.conj(a,-b),self.conj(-a,b))
 def lex(self,a,b):
  pref=self.T
  for x,y in zip(a,b):self.add(-pref,-x,y);pref=self.conj(pref,-self.xor(x,y))

