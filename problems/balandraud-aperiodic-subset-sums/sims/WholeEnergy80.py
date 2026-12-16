from fractions import Fraction
S=10**12
with open('energy800.h','w') as f:
 f.write('static const long long energy[800] = {\n')
 for s in range(800):
  if s<97:t=S
  else:
   x=Fraction(9731**s*10000**2,10000**s*(2*s+1)*9462**2)+Fraction(3**s,4**s)
   t=(x.numerator*S+x.denominator-1)//x.denominator
  f.write(str(t)+(',\n' if s%10==9 else ','))
 f.write('};\n')
