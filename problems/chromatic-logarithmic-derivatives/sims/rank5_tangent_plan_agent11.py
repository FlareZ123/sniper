"""Generate the exact Agent11 tangent verifier for M=49 or 50.
Only exact integer inequalities accept a graph. The plans are proposals.
"""
from pathlib import Path
from fractions import Fraction as F
from math import ceil
import sys
M=int(sys.argv[1])
plans={
 49:[(2874,3087,54),(3087,3197,59),(3197,3286,63),(3286,3392,67),(3392,3594,74),(3594,3742,80)],
 50:[(2884,3095,55),(3095,3200,61),(3200,3283,64),(3283,3378,68),(3378,3540,74),(3540,3751,82)],
}
p=plans[M];d=M-5;Q=4096
assert p[0][0]=={49:2874,50:2884}[M] and p[-1][1]=={49:3742,50:3751}[M]
assert all(a<b and (i==0 or p[i-1][1]==a) for i,(a,b,t) in enumerate(p))
rows=[]
for a,b,t in p:
 for z in [a,b]:
  row=[ceil((1<<22)*F(z,Q)**j*((j-F(t,4))**2+j-d-F(Q*Q,(Q-a)**2))) if j<=d else 0 for j in range(64)]
  assert all(-2**31<=u<2**31 for u in row)
  rows.append(row)
merged=[rows[0]]+[[max(a,b) for a,b in zip(rows[i],rows[i+1])] for i in range(1,len(rows)-1,2)]+[rows[-1]]
s=Path('rank5_narrow_agent11.cpp').read_text();i=s.index('I ex(Jet x)')
def arr(name,A):return f'alignas(64) static const int {name}[{len(A)}][64]={{\n'+',\n'.join('{'+','.join(map(str,row))+'}' for row in A)+'\n};\n'
s=s[:i]+arr('tangentW',merged)+(arr('tangentSeparate',rows) if M==50 else '')+'''I dot(const int*w){auto sum=_mm512_setzero_si512();for(int j=0;j<MAX;j+=16)sum=_mm512_add_epi64(sum,mul32(_mm512_load_si512(h+j),_mm512_load_si512(w+j)));return _mm512_reduce_add_epi64(sum);}
uint64_t tpass=0;
'''+('''bool tangent_fast(){for(auto &w:tangentW)if(dot(w)>=0)return false;return true;}
''' if M==49 else '''bool tangent_fast(){for(int r=0;r<7;r++){if(dot(tangentW[r])>=0){if(r==0||r==6||dot(tangentSeparate[2*r-1])>=0||dot(tangentSeparate[2*r])>=0)return false;}}return true;}
''')+s[i:]
s=s.replace('if(interval(a,b,jet(a),jet(b),0)){++passed;return;}',f'if(M=={M}&&tangent_fast()){{++passed;++tpass;return;}}if(interval(a,b,jet(a),jet(b),0)){{++passed;return;}}')
s=s.replace('d=M-5;seen=','d=M-5;tpass=0;seen=')
s=s.replace('fflush(stdout);}}','printf("TANGENT %llu\\n",(unsigned long long)tpass);fflush(stdout);}}')
Path(f'rank5_tangent{M}_agent11.cpp').write_text(s)
