#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
#include <complex>
#include <cmath>
#include <algorithm>
#include <stdexcept>
using namespace std; using Z=__int128_t; using N=int64_t; using CD=complex<double>;
constexpr N S=N(1)<<44;
struct Wide{};
N checked(Z x){if(x<numeric_limits<N>::min()||x>numeric_limits<N>::max())throw Wide{};return N(x);}
N fl(Z n,Z d){assert(d>0);Z q=n/d;if(n%d<0)--q;return checked(q);}
N ce(Z n,Z d){assert(d>0);Z q=n/d;if(n%d>0)++q;return checked(q);}
struct I{N l,h;I():l(0),h(0){} I(N a,N b):l(a),h(b){assert(a<=b);}static I rat(N n,N d=1){return I(fl(Z(n)*S,d),ce(Z(n)*S,d));}bool zero()const{return l<=0&&0<=h;}N w()const{return checked(Z(h)-l);}};
I operator+(I a,I b){return I(checked(Z(a.l)+b.l),checked(Z(a.h)+b.h));}
I operator-(I a){return I(checked(-Z(a.h)),checked(-Z(a.l)));}
I operator-(I a,I b){return a+-b;}
I operator*(I a,I b){array<Z,4> v={Z(a.l)*b.l,Z(a.l)*b.h,Z(a.h)*b.l,Z(a.h)*b.h};Z l=v[0],h=v[0];for(Z x:v){l=min(l,x);h=max(h,x);}return I(fl(l,S),ce(h,S));}
I operator/(I a,I b){if(b.zero())throw Wide{};if(b.h<0)return -a/-b;return a*I(fl(Z(S)*S,b.h),ce(Z(S)*S,b.l));}
I sq(I a){Z x=Z(a.l)*a.l,y=Z(a.h)*a.h;return I(a.zero()?0:fl(min(x,y),S),ce(max(x,y),S));}
struct C{I x,y;C():x(),y(){} C(I a,I b=I()):x(a),y(b){} };
C operator+(C a,C b){return C(a.x+b.x,a.y+b.y);} C operator-(C a){return C(-a.x,-a.y);} C operator-(C a,C b){return a+-b;}
C operator*(C a,C b){return C(a.x*b.x-a.y*b.y,a.x*b.y+a.y*b.x);} C operator*(I a,C b){return C(a*b.x,a*b.y);} C operator*(C a,I b){return b*a;}
I norm2(C z){return sq(z.x)+sq(z.y);} N mag(I a){return checked(max(-Z(a.l),Z(a.h)));}
I mid(I a){N m=checked((Z(a.l)+a.h)/2);return I(m,m);} C mid(C a){return C(mid(a.x),mid(a.y));} double val(I a){return double(mid(a).l)/S;} CD val(C a){return CD(val(a.x),val(a.y));}
N rootup(Z ss){assert(ss>=0);N k=checked(Z(sqrtl((long double)ss)));while(Z(k)*k<ss)k++;while(k>0&&Z(k-1)*(k-1)>=ss)k--;return k;}
N rootlo(Z ss){N k=rootup(ss);return Z(k)*k==ss?k:k-1;}
N upnorm(C a){N x=mag(a.x),y=mag(a.y);if(x>numeric_limits<N>::max()/2||y>numeric_limits<N>::max()/2)throw Wide{};return rootup(Z(x)*x+Z(y)*y);}
N lonorm(C a){N x=a.x.zero()?0:min(mag(I(a.x.l,a.x.l)),mag(I(a.x.h,a.x.h))),y=a.y.zero()?0:min(mag(I(a.y.l,a.y.l)),mag(I(a.y.h,a.y.h)));if(x>numeric_limits<N>::max()/2||y>numeric_limits<N>::max()/2)throw Wide{};return rootlo(Z(x)*x+Z(y)*y);}
C arc(I s,int q,I r){I ss=sq(s),d=I::rat(1)+ss;C z(r*(I::rat(1)-ss)/d,r*(I::rat(2)*s)/d);for(int k=0;k<q;k++)z=C(-z.y,z.x);z.x=I(max(z.x.l,-r.h),min(z.x.h,r.h));z.y=I(max(z.y.l,-r.h),min(z.y.h,r.h));return z;}
C point(CD c){if(!isfinite(c.real())||!isfinite(c.imag())||abs(c)>1000)throw Wide{};N x=llround(c.real()*S),y=llround(c.imag()*S);return C(I(x,x),I(y,y));}
struct Full{C f,fu,fz,fq,fuu,fuz,fuq,fzz,fzq,fqq;};
// exact interval evaluation of truncated sum and derivatives.
Full evalfull(C z,C u,I a,int J){I t=I::rat(1)+a,den=I::rat(1)+a,dden=I::rat(1),d2den,qa=a,qd=I::rat(1),qdd=I::rat(1);C tz=z*t,zp(I::rat(1)),zprev(I::rat(1)),zprev2(I::rat(1));C T=u*u,U=I::rat(2)*u,UU(I::rat(2)),V,W,UV,UW,VV,VW,WW;Full f;f.f=z-u+T;f.fu=C(I::rat(-1))+U;f.fuu=UU;f.fz=C(I::rat(1));
 for(int j=2;j<J;j++){qa=qa*a;qd=qd*a;den=den+qa;dden=dden+I::rat(j)*qd;d2den=d2den+I::rat(j*(j-1))*qdd;qdd=qdd*a;zprev2=zprev;zprev=zp;zp=zp*tz;C A=(-t/den)*zp,Az=(-I::rat(j-1)*t*t/den)*zprev,Azz=j==2?C():(-I::rat((j-1)*(j-2))*t*t*t/den)*zprev2;I L=I::rat(j)/t-dden/den,L2=-I::rat(j)/sq(t)-d2den/den+sq(dden/den);C Aq=L*A,Azq=L*Az,Aqq=(sq(L)+L2)*A;
  C U0=U,T0=T,V0=V,W0=W;UU=A*(I::rat(2)*U0+u*UU);UV=Az*(T0+u*U0)+A*(V0+u*UV);UW=Aq*(T0+u*U0)+A*(W0+u*UW);VV=u*(Azz*T0+I::rat(2)*Az*V0+A*VV);VW=u*(Azq*T0+Az*W0+Aq*V0+A*VW);WW=u*(Aqq*T0+I::rat(2)*Aq*W0+A*WW);U=A*(T0+u*U0);V=Az*u*T0+A*u*V0;W=Aq*u*T0+A*u*W0;T=A*u*T0;
  f.f=f.f+T;f.fu=f.fu+U;f.fuu=f.fuu+UU;f.fz=f.fz+V;f.fq=f.fq+W;f.fuz=f.fuz+UV;f.fuq=f.fuq+UW;f.fzz=f.fzz+VV;f.fzq=f.fzq+VW;f.fqq=f.fqq+WW;
 }return f;
}
C eval(C z,C u,I a,int J){I t=I::rat(1)+a,den=t,qa=a;C tz=z*t,zp(I::rat(1)),T=u*u,f=z-u+T;for(int j=2;j<J;j++){qa=qa*a;den=den+qa;zp=zp*tz;C A=(-t/den)*zp;T=A*u*T;f=f+T;}return f;}
const int Jinner=11,Jouter=17;
const I epsI=I::rat(1,100000000),epsO=I::rat(1,1000000000),Uinner=I::rat(7,4),Uouter=I::rat(5,2),Router=I::rat(23,50);
I innerR(I q){return I::rat(19,50)+q*I::rat(1,25);} // .4 at .5, .402 at .55
bool separate(C z,C u,I q){
 try{
 if(lonorm(eval(z,u,q,Jinner))>epsI.h)return true;
 C z0=mid(z),u0=mid(u),dz=z-z0,du=u-u0;I q0=mid(q),dq=q-q0;
 auto a=evalfull(z0,u0,q0,Jinner),b=evalfull(z,u,q,Jinner);
 if(lonorm(a.f+b.fz*dz+b.fu*du+b.fq*dq)>epsI.h)return true;
 I zd(upnorm(dz),upnorm(dz)),ud(upnorm(du),upnorm(du)),qd(mag(dq),mag(dq));
 auto M=[](C a){N n=upnorm(a);return I(n,n);};
 I rem=(M(b.fzz)*sq(zd)+M(b.fuu)*sq(ud)+M(b.fqq)*sq(qd)+I::rat(2)*(M(b.fuz)*zd*ud+M(b.fzq)*zd*qd+M(b.fuq)*ud*qd))*I::rat(1,2);
 return lonorm(a.f+a.fz*dz+a.fu*du+a.fq*dq)>Z(rem.h)+epsI.h;
 }catch(Wide&){return false;}
}
struct Box{array<I,3>b;int d=0;};
uint64_t nodes=0,leaves=0;int maxdepth=0;
template<class Test>void certify(Box b,array<int,3>weights,Test test){vector<Box>todo={b};while(!todo.empty()){Box a=todo.back();todo.pop_back();nodes++;maxdepth=max(maxdepth,a.d);if(nodes%2000000==0)cerr<<"progress nodes="<<nodes<<" depth="<<maxdepth<<endl;if(test(a)){leaves++;continue;}int k=0;for(int j=1;j<3;j++)if(Z(a.b[j].w())*weights[j]>Z(a.b[k].w())*weights[k])k=j;if(a.d>=90||a.b[k].w()<2){cerr<<"UNRESOLVED sep";for(auto x:a.b)cerr<<" "<<val(x)<<" +/- "<<double(x.w())/(2*S);cerr<<endl;abort();}N m=a.b[k].l+a.b[k].w()/2;Box c=a;c.b[k].l=m;a.b[k].h=m;c.d++;a.d++;todo.push_back(a);todo.push_back(c);}}
void sep(int l,int h){I q(I::rat(l,1000).l,I::rat(h,1000).h),unit(0,S);for(int k=0;k<2;k++)for(int j=0;j<4;j++){certify(Box{{q,unit,unit}},{8,4,8},[=](Box a){auto [p,x,y]=a.b;return separate(arc(x,k,innerR(p)),arc(y,j,Uinner),p);});cout<<"PASS sep "<<k<<","<<j<<" nodes="<<nodes<<" leaves="<<leaves<<" depth="<<maxdepth<<endl;}}
void ray(int l,int h){I q(I::rat(l,1000).l,I::rat(h,1000).h);certify(Box{{q,I(0,I::rat(403,1000).h),I(I::rat(1,4).l,Uinner.h)}},{4,4,4},[](Box a){auto [p,x,y]=a.b;return separate(C(x),C(I(),y),p);});cout<<"PASS ray nodes="<<nodes<<" leaves="<<leaves<<" depth="<<maxdepth<<endl;}
pair<CD,CD> approx(double q,CD z,CD u){double t=1+q,den=t,qa=q;CD tz=t*z,zp=1,T=u*u,U=2.*u,f=z-u+T,fu=-1.+U;for(int j=2;j<Jouter;j++){qa*=q;den+=qa;zp*=tz;CD A=-t*zp/den;U=A*(T+u*U);T=A*u*T;f+=T;fu+=U;}return {f,fu};}
CD guess(I q,C z,CD u){double a=val(q);CD zz=val(z);for(int k=0;k<80;k++){auto [f,d]=approx(a,zz,u);if(abs(d)<1e-14)break;CD step=f/d;if(abs(step)>.2)step*=.2/abs(step);u-=step;if(abs(step)<1e-13)break;if(!isfinite(abs(u))||abs(u)>4)return CD(9,9);}return u;}
struct Patch{C u,z0,A,B;I q0;N d=0;C pred(I q,C z)const{return u+A*(z-z0)+B*(q-q0);}CD c(I q,C z)const{return val(pred(q,z));}};
bool glue(Patch a,Patch b,I q,C z){try{if(!a.d||!b.d)return false;C z0=mid(z);I q0=mid(q);N dist=upnorm(a.pred(q0,z0)-b.pred(q0,z0)+(a.A-b.A)*(z-z0)+(a.B-b.B)*(q-q0));return Z(dist)+a.d<3*Z(b.d)||Z(dist)+b.d<3*Z(a.d);}catch(Wide&){return false;}}
uint64_t tests=0,accepted=0,radials=0,angles=0,qs=0;N maxnorm=0,minreal=numeric_limits<N>::max(),minimag=numeric_limits<N>::max();
C expand(C a,N d){I e(-d,d);return C(a.x+e,a.y+e);}
// Centered bivariate Taylor model, normalized variables |X|,|Y|<=1.
// Coefficients are exact outward-rounded dyadic rectangles; error is a disk.
// Low-degree cancellations are retained, unlike direct interval composition.
constexpr int K=3,M=(K+1)*(K+2)/2;
constexpr auto indexes(){array<array<int,2>,M> a{};int n=0;for(int d=0;d<=K;d++)for(int j=0;j<=d;j++)a[n++]={d-j,j};return a;}
constexpr auto ij=indexes();
constexpr int ix(int i,int j){int d=i+j;return d*(d+1)/2+j;}
constexpr auto multable(){array<array<int,M>,M> a{};for(int i=0;i<M;i++)for(int j=0;j<M;j++){int k=ij[i][0]+ij[j][0],l=ij[i][1]+ij[j][1];a[i][j]=(k+l<=K)?ix(k,l):-1;}return a;}
constexpr auto tab=multable();
N l1(C a){return checked(Z(mag(a.x))+mag(a.y));}
N mulup(N a,N b){return ce(Z(a)*b,S);}
N addu(N a,N b){return checked(Z(a)+b);}
bool zzero(C a){return !a.x.l&&!a.x.h&&!a.y.l&&!a.y.h;}
struct Jet{array<C,M> a{};N rem=0;Jet(){}Jet(C c){a[0]=c;}Jet(I c):Jet(C(c)){}N norm()const{N r=rem;for(auto c:a)r=addu(r,l1(c));return r;}N pn()const{return norm()-rem;}};
Jet operator+(const Jet&a,const Jet&b){Jet r;r.rem=addu(a.rem,b.rem);for(int i=0;i<M;i++)r.a[i]=a.a[i]+b.a[i];return r;}
Jet operator-(const Jet&a){Jet r;r.rem=a.rem;for(int i=0;i<M;i++)r.a[i]=-a.a[i];return r;}
Jet operator-(const Jet&a,const Jet&b){return a+-b;}
Jet operator*(const Jet&a,const Jet&b){Jet r;array<N,M> na,nb;N pa=0,pb=0;for(int i=0;i<M;i++){na[i]=l1(a.a[i]);nb[i]=l1(b.a[i]);pa=addu(pa,na[i]);pb=addu(pb,nb[i]);}r.rem=addu(mulup(a.rem,addu(pb,b.rem)),mulup(b.rem,pa));for(int i=0;i<M;i++)if(na[i])for(int j=0;j<M;j++)if(nb[j]){int k=tab[i][j];if(k<0)r.rem=addu(r.rem,mulup(na[i],nb[j]));else r.a[k]=r.a[k]+a.a[i]*b.a[j];}return r;}
Jet operator*(I a,const Jet&b){Jet r;r.rem=mulup(mag(a),b.rem);for(int i=0;i<M;i++)r.a[i]=a*b.a[i];return r;}
Jet inverseReal(const Jet&a){assert(a.a[0].y.l==0&&a.a[0].y.h==0&&a.a[0].x.l>0);I ia=I::rat(1)/a.a[0].x;Jet b=a;b.a[0]=C();b=-ia*b;N bn=b.norm();if(bn>=S)throw Wide{};Jet one(I::rat(1)),p=one,r=one;for(int i=1;i<=K;i++){p=p*b;r=r+p;}N tail=S;for(int i=0;i<=K;i++)tail=mulup(tail,bn);r.rem=addu(r.rem,ce(Z(tail)*S,S-bn));return ia*r;}
// Cache the q-only factors -t^j/D_(j+1), retaining all Taylor terms.
#include <map>
map<pair<N,N>,array<Jet,Jouter+1>> aqcache;
const array<Jet,Jouter+1>& qfactors(I q0,N qd){auto key=make_pair(q0.l,qd);auto it=aqcache.find(key);if(it!=aqcache.end())return it->second;Jet q(q0);q.a[ix(0,1)]=C(I(qd,qd));Jet one(I::rat(1)),t=one+q,den=t,qa=q,tp=t;array<Jet,Jouter+1> a;for(int j=2;j<Jouter;j++){qa=qa*q;den=den+qa;tp=tp*t;a[j]=-tp*inverseReal(den);}return aqcache.emplace(key,a).first->second;}
struct JFull{Jet f,fu,fuu;};
JFull jetfull(C z0,C u0,C A,C B,I q0,N zd,N qd){Jet z(z0),u(u0);I zz(zd,zd),qq(qd,qd);z.a[ix(1,0)]=C(zz);u.a[ix(1,0)]=A*zz;u.a[ix(0,1)]=B*qq;auto &aq=qfactors(q0,qd);Jet T=u*u,U=I::rat(2)*u,UU(I::rat(2)),zp(I::rat(1));JFull f{z-u+T,Jet(I::rat(-1))+U,UU};for(int j=2;j<Jouter;j++){zp=zp*z;Jet a=aq[j]*zp;UU=a*(I::rat(2)*U+u*UU);U=a*(T+u*U);T=a*u*T;f.f=f.f+T;f.fu=f.fu+U;f.fuu=f.fuu+UU;}return f;}
// Absolute third-derivative majorant for the polynomial truncation; geometric
// recurrence avoids division by u. Uses actual bounding box norms, not jet disks.
N thirdbound(I q,C z,C u){I t=I::rat(1)+q,R(0,upnorm(z)),U(0,upnorm(u)),den=t+sq(q),qa=sq(q),tp=t*t,zp=R;I T=I::rat(6)*tp*R/den; // c3=t^2/D3
 I total=T;for(int j=3;j<Jouter;j++){qa=qa*q;den=den+qa;tp=tp*t;zp=zp*R;T=T*I::rat(j+1,j-2)*tp*zp*U/den;total=total+T;}return total.h;}

bool makepatch(I q,C z,CD old,Patch &p,bool poslip=false,bool inner=false){try{tests++;if(tests%10000==0)cerr<<"patch tests="<<tests<<" accepted="<<accepted<<" q="<<val(q)<<" z="<<val(z)<<endl;CD g=guess(q,z,old);if(abs(g)>2.49)return false;C u=point(g),z0=mid(z);I q0=mid(q);auto m=evalfull(z0,u,q0,Jouter);C a=mid(m.fu);N am=lonorm(a);if(am<S/100000)return false;C A=point(-val(m.fz)/val(a)),B=point(-val(m.fq)/val(a));if(upnorm(A)>100*S||upnorm(B)>100*S)return false;
 C dz=z-z0;I dq=q-q0;N zd=upnorm(dz),qd=mag(dq);C pred=u+A*dz+B*dq;if(upnorm(pred)>Uouter.l)return false;
 auto o=jetfull(z0,u,A,B,q0,zd,qd);
 N res=addu(o.f.norm(),epsO.h),diff0=(o.fu-Jet(a)).norm(),duu=o.fuu.norm();
 N d=max<N>(S>>26,ce(Z(3)*res*S,2*am));if(d>S/8)return false;
 for(int k=0;k<5&&d<=S/8;k++,d=ce(Z(3)*d,2)){C outer=expand(pred,3*d);if(upnorm(outer)>Uouter.l)continue;if(inner&&Z(upnorm(pred))+d>=Uinner.l)continue;if(poslip&&(pred.x.l<=S+d||pred.y.l<=S/20+d))continue;
  N diff=addu(addu(diff0,mulup(duu,3*d)),addu(ce(Z(mulup(thirdbound(q,z,outer),mulup(3*d,3*d))),2),epsO.h));
  if(diff<am&&Z(res)*S<Z(d)*(am-diff)){p={u,z0,A,B,q0,d};accepted++;maxnorm=max(maxnorm,checked(Z(upnorm(pred))+d));if(poslip){minreal=min(minreal,pred.x.l-d);minimag=min(minimag,pred.y.l-d);}return true;}
 }return false;}catch(Wide&){return false;}}
// Use common r interval, explicitly cover the uncertain inner radius from below.
bool radial(I q,I s,int quadrant,N lo,N hi,Patch in,Patch &out,int depth,bool first=false){radials++;bool lip=quadrant==0&&s.l==0;C z=arc(s,quadrant,I(lo,hi)),edge=arc(s,quadrant,first?innerR(q):I(lo,lo));Patch p;if(makepatch(q,z,in.c(q,mid(z)),p,lip)&&glue(in,p,q,edge)){out=p;return true;}if(depth>=15||hi-lo<2)return false;N m=lo+(hi-lo)/2;if(first&&m<innerR(q).h)return false;Patch tmp;if(!radial(q,s,quadrant,lo,m,in,tmp,depth+1,first))return false;return radial(q,s,quadrant,m,hi,tmp,out,depth+1,false);}
bool angular(I q,int quadrant,N lo,N hi,Patch in,Patch &out,int depth,bool extension){angles++;I s(lo,hi);Patch p,last;bool lip=quadrant==0&&lo==0;I r0=innerR(q);C z=arc(s,quadrant,r0),edge=arc(I(hi,hi),quadrant,r0);if(makepatch(q,z,in.c(q,mid(z)),p,lip,true)&&glue(in,p,q,edge)&&(!extension||radial(q,s,quadrant,r0.l,Router.h,p,last,0,true))){out=p;return true;}if(depth>=16||hi-lo<2)return false;N m=lo+(hi-lo)/2;Patch tmp;if(!angular(q,quadrant,m,hi,in,tmp,depth+1,extension))return false;return angular(q,quadrant,lo,m,tmp,out,depth+1,extension);}
bool slab(I q,bool ext){Patch p;I r0=innerR(q);if(!makepatch(q,C(-r0),CD(-.3,0),p,false,true)||p.pred(q,C(-r0)).x.h+p.d>=0)return false;for(int quadrant=1;quadrant>=0;quadrant--)for(int k=15;k>=0;k--){Patch t;if(!angular(q,quadrant,k*S/16,(k+1)*S/16,p,t,0,ext))return false;p=t;}return true;}
void cover(I q,int depth,bool ext){if(slab(q,ext)){qs++;cout<<"PASS q="<<double(q.l)/S<<","<<double(q.h)/S<<" tests="<<tests<<" accepted="<<accepted<<" angles="<<angles<<" radials="<<radials<<endl;return;}if(depth>=14||q.w()<2){cerr<<"UNRESOLVED q="<<double(q.l)/S<<","<<double(q.h)/S<<endl;abort();}N m=q.l+q.w()/2;cover(I(q.l,m),depth+1,ext);cover(I(m,q.h),depth+1,ext);}
int main(int argc,char**argv){string a=argc>1?argv[1]:"all";int l=argc>2?stoi(argv[2]):500,h=argc>3?stoi(argv[3]):550;assert(l>=500&&h<=550&&l<h);if(a=="sep"||a=="all")sep(l,h);if(a=="ray"||a=="all")ray(l,h);if(a=="patch"||a=="boundary"||a=="all"){for(int k=l;k<h;k+=5){I x=I::rat(k,1000),y=I::rat(min(k+5,h),1000);cover(I(x.l,y.h),0,a!="boundary");}assert(minreal>S&&minimag>I::rat(1,10).h&&maxnorm<=Uouter.l);cout<<"EXACT extrema numerator / "<<S<<": norm "<<maxnorm<<", Re "<<minreal<<", Im "<<minimag<<endl;}cout<<"ALL PASS "<<a<<endl;}
