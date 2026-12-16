#!/usr/bin/env python3
"""Build the exact 56-bit interval variant from the tracked base build."""
import pathlib, subprocess, sys
src=pathlib.Path(sys.argv[1]).resolve(); out=pathlib.Path(sys.argv[2]).resolve()
subprocess.run([sys.executable,str(src/'rr_boundary_build136.py'),str(src),str(out),'--bits','48','--degree','7','--group5'],check=True)
def edit(name, pairs):
 p=out/name; text=p.read_text()
 for old,new in pairs:
  assert text.count(old)==1,old
  text=text.replace(old,new)
 p.write_text(text)
edit('rr_jet_geometry136.cpp',[
 ('#include <array>','#include <array>\n#include <boost/multiprecision/cpp_int.hpp>'),
 ('using namespace std; using Z=__int128_t; using N=int64_t; using CD=complex<double>;\nconstexpr N S=N(1)<<48;', '''using namespace std; using Z=boost::multiprecision::int256_t; using N=__int128_t; using CD=complex<double>;
ostream& operator<<(ostream& o,N a){return o<<Z(a);}
istream& operator>>(istream& i,N& a){Z z;i>>z;if(z<numeric_limits<N>::min()||z>numeric_limits<N>::max())i.setstate(ios::failbit);else a=N(z);return i;}
constexpr N S=N(1)<<56;'''),
 ('struct I{','''// Exact fast paths; overflow falls back to signed 256-bit arithmetic.
N addN(N x,N y){N v;if(__builtin_add_overflow(x,y,&v))throw Wide{};return v;}
N subN(N x,N y){N v;if(__builtin_sub_overflow(x,y,&v))throw Wide{};return v;}
N fpMul(N x,N y,N d){N p;if(__builtin_mul_overflow(x,y,&p))return fl(Z(x)*y,d);N q=p/d;if(p%d<0)--q;return q;}
N cpMul(N x,N y,N d){N p;if(__builtin_mul_overflow(x,y,&p))return ce(Z(x)*y,d);N q=p/d;if(p%d>0)++q;return q;}
struct I{'''),
 ('return I(checked(Z(a.l)+b.l),checked(Z(a.h)+b.h));','return I(addN(a.l,b.l),addN(a.h,b.h));'),
 ('return I(checked(-Z(a.h)),checked(-Z(a.l)));','return I(subN(0,a.h),subN(0,a.l));'),
 ('I operator*(I a,I b){array<Z,4> v={Z(a.l)*b.l,Z(a.l)*b.h,Z(a.h)*b.l,Z(a.h)*b.h};Z l=v[0],h=v[0];for(Z x:v){l=min(l,x);h=max(h,x);}return I(fl(l,S),ce(h,S));}', '''I operator*(I a,I b){
 if(a.l>=0){if(b.l>=0)return I(fpMul(a.l,b.l,S),cpMul(a.h,b.h,S));if(b.h<=0)return I(fpMul(a.h,b.l,S),cpMul(a.l,b.h,S));return I(fpMul(a.h,b.l,S),cpMul(a.h,b.h,S));}
 if(a.h<=0)return (-a)*(-b);
 if(b.l>=0)return I(fpMul(a.l,b.h,S),cpMul(a.h,b.h,S));
 if(b.h<=0)return (-a)*(-b);
 return I(min(fpMul(a.l,b.h,S),fpMul(a.h,b.l,S)),max(cpMul(a.l,b.l,S),cpMul(a.h,b.h,S)));
}'''),
 ('return I(min(fl(Z(a.l)*S,b.l),fl(Z(a.l)*S,b.h)),max(ce(Z(a.h)*S,b.l),ce(Z(a.h)*S,b.h)));','return I(min(fpMul(a.l,S,b.l),fpMul(a.l,S,b.h)),max(cpMul(a.h,S,b.l),cpMul(a.h,S,b.h)));'),
 ('N mag(I a){return checked(max(-Z(a.l),Z(a.h)));}','N mag(I a){return max(subN(0,a.l),a.h);}'),
 ('N x=llround(c.real()*S),y=llround(c.imag()*S);','N x=N(roundl((long double)c.real()*S)),y=N(roundl((long double)c.imag()*S));'),
 ('N l1(C a){return checked(Z(mag(a.x))+mag(a.y));}','N l1(C a){return addN(mag(a.x),mag(a.y));}'),
 ('N mulup(N a,N b){return ce(Z(a)*b,S);}','N mulup(N a,N b){return cpMul(a,b,S);}'),
 ('N addu(N a,N b){return checked(Z(a)+b);}','N addu(N a,N b){return addN(a,b);}')])
edit('rr_boundary136.cpp',[('R=I::rat(495,1000)','R=I::rat(1,2)')])
edit('driver.py',[('5:.495','5:.5'),('d=delta//5','d=delta//3'),('/tmp/rr_boundary_records_','/tmp/rr_boundary_fast_records_')])
(out/'quarter_driver.py').write_text((src/'rr_boundary_quarter_driver136.py').read_text())
subprocess.run(['g++','-O3','-std=c++17',str(out/'rr_boundary136.cpp'),'-o',str(out/'check')],check=True)
