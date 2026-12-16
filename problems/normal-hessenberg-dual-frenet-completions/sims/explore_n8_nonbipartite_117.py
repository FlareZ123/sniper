import sympy as s
x,T,h=s.symbols('x T h',real=True)
K=3+(2+x)*T
A=(1+T)/(1-x)
Z=-(h*(1+x)*(1+T)*T+x*(1-x))/K
W=A*(Z+h*T)
S=Z+x*W
B=h*A+W
V=((1-S)*T-W)/A
F=s.factor(s.together(S*(B+1)+h*T*A))
G=s.factor(s.together(W-x*(1+S)-B*V-T*Z))
H=s.factor(s.together(B*B*V+h*T*T+S*S-W*W-h+1))
for name,v in [('W',W),('S',S),('B',B),('V',V),('F',F),('G',G),('H',H)]: print(name,s.factor(v))
