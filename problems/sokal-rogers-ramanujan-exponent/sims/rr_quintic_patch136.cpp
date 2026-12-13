// Exact patch continuation of Sokal's leading root on a half-annulus.
// Floating point Newton only proposes centers. All accepting tests are dyadic.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
#include <complex>
#include <cmath>
#include <algorithm>
using namespace std; using Z=__int128_t; using N=int64_t; using CD=complex<double>;
constexpr N S=N(1)<<42;
N checked(Z x){assert(x>=numeric_limits<N>::min()&&x<=numeric_limits<N>::max());return N(x);}
N fl(Z n,Z d){assert(d>0);Z q=n/d;if(n%d<0)--q;return checked(q);}
N ce(Z n,Z d){assert(d>0);Z q=n/d;if(n%d>0)++q;return checked(q);}
struct I{N l,h;I():l(0),h(0){} I(N a,N b):l(a),h(b){assert(a<=b);}static I rat(N n,N d=1){return I(fl(Z(n)*S,d),ce(Z(n)*S,d));}bool zero()const{return l<=0&&0<=h;}N w()const{return h-l;}};
I operator+(I a,I b){return I(checked(Z(a.l)+b.l),checked(Z(a.h)+b.h));}
I operator-(I a){return I(checked(-Z(a.h)),checked(-Z(a.l)));}
I operator-(I a,I b){return a+-b;}
I operator*(I a,I b){array<Z,4> v={Z(a.l)*b.l,Z(a.l)*b.h,Z(a.h)*b.l,Z(a.h)*b.h};Z l=v[0],h=v[0];for(Z x:v){l=min(l,x);h=max(h,x);}return I(fl(l,S),ce(h,S));}
I operator/(I a,I b){assert(b.l>0||b.h<0);if(b.h<0)return -a/-b;return a*I(fl(Z(S)*S,b.h),ce(Z(S)*S,b.l));}
I sq(I a){Z x=Z(a.l)*a.l,y=Z(a.h)*a.h;return I(a.zero()?0:fl(min(x,y),S),ce(max(x,y),S));}
struct C{I x,y;C():x(),y(){} C(I a,I b=I()):x(a),y(b){} };
C operator+(C a,C b){return C(a.x+b.x,a.y+b.y);} C operator-(C a){return C(-a.x,-a.y);} C operator-(C a,C b){return a+-b;}
C operator*(C a,C b){return C(a.x*b.x-a.y*b.y,a.x*b.y+a.y*b.x);} C operator*(I a,C b){return C(a*b.x,a*b.y);} C operator*(C a,I b){return b*a;}
I norm2(C z){return sq(z.x)+sq(z.y);} N mag(I a){assert(a.l!=numeric_limits<N>::min()&&a.h!=numeric_limits<N>::min());return max(abs(a.l),abs(a.h));} N mag(C a){return checked(Z(mag(a.x))+mag(a.y));}
I mid(I a){N m=a.l+a.w()/2;return I(m,m);} C mid(C a){return C(mid(a.x),mid(a.y));} double val(I a){return double(mid(a).l)/S;} CD val(C a){return CD(val(a.x),val(a.y));}
C arc(I s,int q,I r){I ss=sq(s),d=I::rat(1)+ss;C z(r*(I::rat(1)-ss)/d,r*(I::rat(2)*s)/d);for(int k=0;k<q;k++)z=C(-z.y,z.x);z.x=I(max(z.x.l,-r.h),min(z.x.h,r.h));z.y=I(max(z.y.l,-r.h),min(z.y.h,r.h));return z;}
constexpr int J=15;
struct Full{C f,fu,fz,fq,fuu,fuz,fuq,fzz,fzq,fqq;};
// Term recurrence and all first and second partial derivatives of the truncation.
Full evalfull(C z,C u,I a){I t=I::rat(1)+a,den=I::rat(1)+a,dden=I::rat(1),d2den,qa=a,qd=I::rat(1),qdd=I::rat(1);C tz=z*t,zp(I::rat(1)),zprev(I::rat(1)),zprev2(I::rat(1));C T=u*u,U=I::rat(2)*u,UU(I::rat(2)),V,W,UV,UW,VV,VW,WW;Full f;f.f=z-u+T;f.fu=C(I::rat(-1))+U;f.fuu=UU;f.fz=C(I::rat(1));
 for(int j=2;j<J;j++){qa=qa*a;qd=qd*a;den=den+qa;dden=dden+I::rat(j)*qd;d2den=d2den+I::rat(j*(j-1))*qdd;qdd=qdd*a;zprev2=zprev;zprev=zp;zp=zp*tz;C A=(-t/den)*zp,Az=(-I::rat(j-1)*t*t/den)*zprev,Azz=j==2?C():(-I::rat((j-1)*(j-2))*t*t*t/den)*zprev2;I L=I::rat(j)/t-dden/den,L2=-I::rat(j)/sq(t)-d2den/den+sq(dden/den);C Aq=L*A,Azq=L*Az,Aqq=(sq(L)+L2)*A;
  C U0=U,T0=T,V0=V,W0=W;UU=A*(I::rat(2)*U0+u*UU);UV=Az*(T0+u*U0)+A*(V0+u*UV);UW=Aq*(T0+u*U0)+A*(W0+u*UW);VV=u*(Azz*T0+I::rat(2)*Az*V0+A*VV);VW=u*(Azq*T0+Az*W0+Aq*V0+A*VW);WW=u*(Aqq*T0+I::rat(2)*Aq*W0+A*WW);U=A*(T0+u*U0);V=Az*u*T0+A*u*V0;W=Aq*u*T0+A*u*W0;T=A*u*T0;
  f.f=f.f+T;f.fu=f.fu+U;f.fuu=f.fuu+UU;f.fz=f.fz+V;f.fq=f.fq+W;f.fuz=f.fuz+UV;f.fuq=f.fuq+UW;f.fzz=f.fzz+VV;f.fzq=f.fzq+VW;f.fqq=f.fqq+WW;
 }return f;
}
pair<CD,CD> approx(double q,CD z,CD u){double t=1+q,den=1+q,qa=q;CD tz=t*z,zp=1,T=u*u,U=2.*u,f=z-u+T,fu=-1.+U;for(int j=2;j<J;j++){qa*=q;den+=qa;zp*=tz;CD A=-t*zp/den;U=A*(T+u*U);T=A*u*T;f+=T;fu+=U;}return {f,fu};}
CD guess(I q,C z,CD u){double a=val(q);CD zz=val(z);for(int k=0;k<50;k++){auto [f,d]=approx(a,zz,u);if(abs(d)<1e-14)break;CD step=f/d;if(abs(step)>.2)step*=.2/abs(step);u-=step;if(abs(step)<1e-13)break;if(!isfinite(abs(u))||abs(u)>4)return CD(9,9);}return u;}
// Euclidean bounds; floating point only proposes a dyadic integer, then
// exact square comparisons correct it. Input magnitudes are bounded int64.
N upnorm(C a){Z ss=Z(mag(a.x))*mag(a.x)+Z(mag(a.y))*mag(a.y);N k=checked(Z(hypotl((long double)mag(a.x),(long double)mag(a.y))));while(Z(k)*k<ss)k++;while(k>0&&Z(k-1)*(k-1)>=ss)k--;return k;}
N lonorm(C a){mag(a.x);mag(a.y);N x=a.x.zero()?0:min(abs(a.x.l),abs(a.x.h)),y=a.y.zero()?0:min(abs(a.y.l),abs(a.y.h));Z ss=Z(x)*x+Z(y)*y;N k=checked(Z(hypotl((long double)x,(long double)y)));while(Z(k)*k>ss)k--;while(Z(k+1)*(k+1)<=ss)k++;return k;}
C point(CD c){N x=llround(c.real()*S),y=llround(c.imag()*S);return C(I(x,x),I(y,y));}
struct Patch{C u,z0,A,B;I q0;N d=0;C pred(I q,C z)const{return u+A*(z-z0)+B*(q-q0);}CD c(I q,C z)const{return val(pred(q,z));}};
bool glue(Patch a,Patch b,I q,C z){if(!a.d||!b.d)return false;C z0=mid(z);I q0=mid(q);N dist=upnorm(a.pred(q0,z0)-b.pred(q0,z0)+(a.A-b.A)*(z-z0)+(a.B-b.B)*(q-q0));return dist+a.d<3*b.d||dist+b.d<3*a.d;}
const I eps=I::rat(1,1000000000),r0=I::rat(159,400),r1=I::rat(23,50); // .3975 -> .46
const I Umax=I::rat(5,2);
uint64_t tests=0,accepted=0,radials=0,angles=0,qs=0;N maxnorm=0,minreal=numeric_limits<N>::max(),minimag=numeric_limits<N>::max();
C expand(C a,N d){I e(-d,d);return C(a.x+e,a.y+e);}
bool makepatch(I q,C z,CD old,Patch &p,bool poslip=false){tests++;if(tests%10000==0)cerr<<"DEBUG tests="<<tests<<" accepted="<<accepted<<" q="<<val(q)<<" z="<<val(z)<<" widths="<<z.x.w()/double(S)<<","<<z.y.w()/double(S)<<endl;CD g=guess(q,z,old);if(abs(g)>2.49)return false;C u=point(g),z0=mid(z);I q0=mid(q);auto m=evalfull(z0,u,q0);C a=mid(m.fu);N am=lonorm(a);if(am<S/100000)return false;C A=point(-val(m.fz)/val(a)),B=point(-val(m.fq)/val(a));if(upnorm(A)>100*S||upnorm(B)>100*S)return false;
 C dz=z-z0;I dq=q-q0;N zd=upnorm(dz),qd=mag(dq);C pred=u+A*dz+B*dq;if(upnorm(pred)>Umax.l)return false;
 auto o=evalfull(z,pred,q);C hzz=o.fzz+I::rat(2)*A*o.fuz+A*A*o.fuu,hzq=o.fzq+B*o.fuz+A*o.fuq+A*B*o.fuu,hqq=o.fqq+I::rat(2)*B*o.fuq+B*B*o.fuu;
 // Exact Taylor remainder, with the mixed term counted twice before /2.
 I iz(zd,zd),iq(qd,qd);I rem=(I(upnorm(hzz),upnorm(hzz))*sq(iz)+I::rat(2)*I(upnorm(hzq),upnorm(hzq))*iz*iq+I(upnorm(hqq),upnorm(hqq))*sq(iq))*I::rat(1,2);
 N res=checked(Z(upnorm(m.f+(m.fz+A*m.fu)*dz+(m.fq+B*m.fu)*dq))+rem.h+eps.h);
 N d=max<N>(S>>24,ce(Z(3)*res*S,2*am));if(d>S/8)return false;
 for(int k=0;k<5&&d<=S/8;k++,d=ce(Z(3)*d,2)){C outer=expand(pred,3*d);if(upnorm(outer)>Umax.l)continue;if(poslip&&(pred.x.l<=S+d||pred.y.l<=3*S/20+d))continue;
  auto w=evalfull(z,outer,q);N diff=checked(Z(upnorm(m.fu-a+(w.fuz+A*w.fuu)*dz+(w.fuq+B*w.fuu)*dq))+ce(Z(upnorm(w.fuu))*3*d,S)+eps.h);
  if(diff<am&&Z(res)*S<Z(d)*(am-diff)){p={u,z0,A,B,q0,d};accepted++;maxnorm=max(maxnorm,upnorm(pred)+d);if(poslip){minreal=min(minreal,pred.x.l-d);minimag=min(minimag,pred.y.l-d);}return true;}
 }return false;
}
bool radial(I q,I s,int quadrant,N lo,N hi,Patch in,Patch &out,int depth){radials++;bool lip=quadrant==0&&s.l==0;C z=arc(s,quadrant,I(lo,hi)),edge=arc(s,quadrant,I(lo,lo));Patch p;if(makepatch(q,z,in.c(q,mid(z)),p,lip)&&glue(in,p,q,edge)){out=p;return true;}if(depth>=8||hi-lo<2)return false;N m=lo+(hi-lo)/2;Patch tmp;if(!radial(q,s,quadrant,lo,m,in,tmp,depth+1))return false;return radial(q,s,quadrant,m,hi,tmp,out,depth+1);}
bool angular(I q,int quadrant,N lo,N hi,Patch in,Patch &out,int depth){angles++;I s(lo,hi);Patch p,last;bool lip=quadrant==0&&lo==0;C z=arc(s,quadrant,r0),edge=arc(I(hi,hi),quadrant,r0);if(makepatch(q,z,in.c(q,mid(z)),p,lip)&&glue(in,p,q,edge)&&radial(q,s,quadrant,r0.l,r1.h,p,last,0)){out=p;return true;}if(depth>=10||hi-lo<2)return false;N m=lo+(hi-lo)/2;Patch tmp;if(!angular(q,quadrant,m,hi,in,tmp,depth+1))return false;return angular(q,quadrant,lo,m,tmp,out,depth+1);}
bool slab(I q){Patch p;if(!makepatch(q,C(-r0),CD(-.3,0),p)||p.pred(q,C(-r0)).x.h+p.d>=0||upnorm(p.pred(q,C(-r0)))+p.d>=I::rat(7,4).l)return false;for(int quadrant=1;quadrant>=0;quadrant--)for(int k=15;k>=0;k--){Patch t;if(!angular(q,quadrant,k*S/16,(k+1)*S/16,p,t,0))return false;p=t;}return true;}
void cover(I q,int depth){if(slab(q)){qs++;cout<<"PASS q="<<double(q.l)/S<<","<<double(q.h)/S<<" tests="<<tests<<" accepted="<<accepted<<" angles="<<angles<<" radials="<<radials<<endl;return;}if(depth>=10||q.w()<2){cerr<<"UNRESOLVED q="<<double(q.l)/S<<","<<double(q.h)/S<<endl;abort();}N m=q.l+q.w()/2;cover(I(q.l,m),depth+1);cover(I(m,q.h),depth+1);}
int main(int argc,char**argv){int a=argc>1?stoi(argv[1]):400,b=argc>2?stoi(argv[2]):500;assert(400<=a&&a<b&&b<=500);for(int k=a;k<b;k+=5){I x=I::rat(k,1000),y=I::rat(min(k+5,b),1000);cover(I(x.l,y.h),0);}assert(minreal>S&&minimag>=I::rat(3,20).l&&maxnorm<=I::rat(5,2).l);cout<<"EXACT extrema numerator / "<<S<<": norm "<<maxnorm<<", Re "<<minreal<<", Im "<<minimag<<endl;cout<<"ALL PASS slabs="<<qs<<" maxnorm="<<double(maxnorm)/S<<" lip minRe="<<double(minreal)/S<<" lip minIm="<<double(minimag)/S<<endl;}
