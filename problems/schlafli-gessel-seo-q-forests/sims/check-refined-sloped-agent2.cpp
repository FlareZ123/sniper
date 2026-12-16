// Continuous near-unit q-SGS extension to 1867/2000 using a refined sloped contour.
// Compile beside check-equilibrium-near-unit-agent2.cpp with MPFR/GMP.
#define main equilibrium_87_main
#include "check-equilibrium-near-unit-agent2.cpp"
#undef main
#include <string>
namespace slope {
static const int ZK[]={9300,9310,9320,9330,9335};
static const int TK[]={-2163,-2170,-2185,-2202,-2217};
static I T(I z,int k){return rat(TK[k],1000)+rat(10*(TK[k+1]-TK[k]),ZK[k+1]-ZK[k])*(z-rat(ZK[k],10000));}
static I cutoff(I z,int k){return T(z,k)-rat(3,500);}
static I right(I z){return rat(136,1000)-rat(11,10)*(z-rat(87,100));}
static int segment(int n,int den){for(int k=0;k<4;k++)if(10000LL*n<=1LL*ZK[k+1]*den)return k;assert(false);return 0;}
static I stable(I z,I t,I v,I B,I E){I d=E-1;return logi(1+d/(1+B))+t*B*d/((1+B)*(B+E))+v*E/(B+E);}
static I edge(I z,int k){I t=cutoff(z,k),v=rat(3,500);return stable(z,t,v,z*expi(-t),expi(v));}
static I diff(I z,int k,I v,I B,I E){return stable(z,T(z,k),v,B,E);}
static I tail(){return expi(rat(11,4)-16);}
// Certified table evaluation used only to accelerate the monotone root sums.
// Grid abscissae are exact binary rationals. Convex chords bound exp above;
// convex tangent lines bound asin below on [0,1/sqrt(2)]. All table entries
// themselves are MPFR-directed. There is no assumption about libm accuracy.
static vector<double> etab,atab,dtab;
static constexpr int EL=-16*4096, EH=4*4096;
static void build_tables(){
 if(!etab.empty())return;
 for(int j=EL;j<=EH;j++)etab.push_back(expi(I(ldexp(double(j),-12))).h);
 for(int j=0;j<=11600;j++){
  double y=ldexp(double(j),-14);atab.push_back(asini(I(y)).l);
  dtab.push_back((1/sqrti(1-sq(I(y)))).l);
 }
}
static double exp_upper(double x){
 int j=int(floor(ldexp(x,12)));assert(j>=EL&&j<EH);
 I f=(I(x)-I(ldexp(double(j),-12)))*4096;
 return ((1-f)*I(etab[j-EL])+f*I(etab[j-EL+1])).h;
}
static double asin_upper(double x){
 assert(x>=0&&x<=1);if(x==1)return (PI/2).h;
 double y=sqrti((1-I(x))/2).l;assert(y>=0);
 int j=int(floor(ldexp(y,14)));assert(j>=0&&j<=11600);
 I lower=I(atab[j])+I(dtab[j])*(I(y)-I(ldexp(double(j),-14)));
 return (PI/2-2*I(lower.l)).h;
}
static double root_integrand_upper(I t,I v,I B,I E){
 I d=E-1,delta=B*d/((1+B)*(B+E)),lv=E/(B+E);
 I exponent=-(t*delta+v*lv)/2;
 double x=(sqrti((1+B)/(B+E))*I(exp_upper(exponent.h))).h;
 return asin_upper(min(1.,x));
}
static void root(int slab){
 build_tables();
 // z partitions in units of 1/100000, using smaller steps near the turning point.
 const int lo[]={93000,93100,93200,93300},hi[]={93100,93200,93300,93350},step[]={2,2,1,1};
 vector<I> vs,Es,hs;
 auto grid=[&](int a,int b,int den){for(int j=a;j<b;j++){I v=rat(j,den);vs.push_back(v);Es.push_back(expi(v));hs.push_back(rat(1,den));}};
 grid(0,100000,20000);grid(5000,10000,1000);grid(1000,1600,100);
 double worst=-1e9;
 for(int i=lo[slab];i<hi[slab];i+=step[slab]){
  int k=segment(i+step[slab],100000); I zl=rat(i,100000),zh=rat(i+step[slab],100000),Tz=T(zl,k),B=zh*expi(-Tz);
  I sum=hs[0]*PI/2;
  for(size_t j=1;j<vs.size();j++){
   sum=sum+hs[j]*I(root_integrand_upper(Tz,vs[j],B,Es[j]));
  }
  I H=T(zl,k)+(2/PI)*sum+tail();worst=max(worst,H.h);assert(H.h<-0.00003);
 }
 int k=segment(hi[slab],100000);I eg=edge(rat(hi[slab],100000),k);assert(eg.l>0.000005);
 cout<<"root slab "<<slab<<": "<<(hi[slab]-lo[slab])/step[slab]<<" z intervals, "<<vs.size()<<" v cells, H upper "<<worst<<" edge lower "<<eg.l<<endl;
}
static vector<double> qs;
static vector<I> us,du;
static void potential(int slab){
 const int zlo[]={9300,9310,9320,9330},zhi[]={9310,9320,9330,9335};
 I zl=rat(zlo[slab],10000),zh=rat(zhi[slab],10000);
 int kl=segment(zlo[slab],10000),kh=segment(zhi[slab],10000);
 vector<I> vs,ve,dv;
 auto vg=[&](int a,int b,int den){for(int j=a;j<b;j++){vs.push_back(rat(j,den));ve.push_back(rat(j+1,den));dv.push_back(rat(1,den));}};
 vg(0,2000,5000);vg(400,2000,1000);vg(400,3200,200);
 const int NVT=vs.size();vector<double> bl(NVT),bh(NVT);I BL=zl*expi(-T(zl,kl)),BH=zh*expi(-T(zh,kh));
 for(int j=0;j<NVT;j++){
  I v0=vs[j],v1=ve[j];
  bl[j]=j==0?0:max(0.,(expi(diff(zh,kh,v0,BH,expi(v0)))-1).l);
  bh[j]=(expi(diff(zl,kl,v1,BL,expi(v1)))-1).h;
  assert(bl[j]>=0&&bh[j]>=bl[j]);
 }
 double delta=edge(zh,kh).l;qs.clear();us.clear();du.clear();
 auto ug=[&](int a,int b,int den){for(int j=a;j<b;j++){us.push_back(rat(j,den));du.push_back(rat(1,den));}};
 ug(0,100,100000);ug(10,100,10000);ug(10,100,1000);ug(20,600,200);us.push_back(I(3));
 for(size_t i=0;i<us.size();i++){
  double c=sqrti(1-expi(-I(delta)-us[i])).l;assert(c>0&&c<1);
  I sum=0;
  for(int j=0;j<NVT;j++){
   double b=max(bl[j],min(c,bh[j]));I v=atani((1-I(c))*sqrti(I(b))/(I(b)+I(c)));sum=sum+dv[j]*I(v.h);
  }
  double val=((2/PI)*sum+tail()).h;if(i)val=min(val,qs.back());qs.push_back(val);
 }
 assert(qs.back()<right(zh).l);assert(qs.front()<(-cutoff(zl,kl)).l-0.005);
 cout<<"potential slab "<<slab<<": Q0<="<<qs.front()<<", Q3<="<<qs.back()<<endl;
}
static I penalty(double alpha){assert(alpha>qs.back()); I sum=0;for(size_t i=0;i<du.size()&&qs[i]>alpha;i++)sum=sum+du[i]*I(up(qs[i]-alpha));return sum;}
static I height(I x){return rat(3,20)+rat(27,20)*x;}
static I U(I z,I x,int k){I t=cutoff(z,k),a=right(z);return t+(-a-t)*x;}
static void global_constants(){
 I z=rat(1867,2000),tm=cutoff(z,3),w=z*expi(-tm),r=w/(1+w);
 assert((2+tm*r).l>0); // strict convexity throughout t>=cutoff
 // d_z(v) decreases in z, T>-2.22, l0 >= 1/(1+zmax exp(-Tmin));
 // (|T|-1)(1-2l0)<1 supplies the strengthened monotonicity check.
 I TT=T(z,3),l=1/(1+z*expi(-TT));assert(((-TT-1)*(1-2*l)).h<1);
 // phi'' decreases in z on moving negative edge and increases in t.
 assert(((-tm)*(2*r-1)).h<2);assert((-tm).h<3);
 I zc=rat(10,11),wm=zc*expi(right(zc));assert(wm.h<.998);
 assert((right(rat(87,100))*rat(15,28)).h<.25);
 assert((right(rat(87,100))*logi(I(999))/sq(rat(14,5))).h<.25);
 assert(tani(rat(7,5)).h<6&&tani(I(1)).h<2);
 cout<<"global constants: convexity, monotonicity and right w upper "<<wm.h<<endl;
}
// Vertical bound on every interval up to the moving contour height.
static bool vertical_cell(I z,I x,int k,double &worst){
 I t=U(z,x,k); double Amax=-t.l;
 // r is increasing in z and -t. The -t and r worst bounds may be treated independently.
 I w=I(z.h)*expi(I(Amax)),r=(w-1)/(w+1),H=height(x)/2;
 if((2*cosi(I(H.h))-I(Amax)*r).l<=0)return false;
 assert(r.l>0);I kk=1-sq(r);
 // uniform h grid with the final endpoint H; upper bound via monotone factors.
 const int N=160;double loc=-1e9;
 for(int j=0;j<N;j++){
  I hl=I(H.h)*rat(j,N),hr=I(H.h)*rat(j+1,N),sc=(j==0?I(1):sq(sini(hl)/hl));
  I v=kk*sq(sini(hr)),f=-logi(1-v)/v;
  I b=-rat(1,2)+I(Amax)*kk*sc*f/8+atani(r*tani(hr))/(2*hr);
  if(b.h>=-0.00005)return false;loc=max(loc,b.h);
 }
 worst=max(worst,loc);return true;
}
static I D(I z,I t,I u,I y){I A=-t,w=z*expi(-u),WA=z*expi(A),RA=WA/(1+WA),LA=logi(1+WA),cy=cosi(y),sy=sini(y);
 I den=1+2*w*cy+sq(w),ang=atani(w*sy/(1+w*cy));return sq(u+A)-sq(y)+u*(logi(den)/2-LA)-A*(u+A)*RA+y*ang;}
static I G(I z,I t,I u){I A=-t,w=z*expi(-u),WA=z*expi(A),RA=WA/(1+WA);return sq(u+A)+u*(logi(1+w)-logi(1+WA))-A*(u+A)*RA;}
static void contour(int slab){
 const int zlo[]={9300,9310,9320,9330},zhi[]={9310,9320,9330,9335};
 int vcount=0,dcount=0,gcount=0,depth=0;double vw=-1e9,dw=-1e9,gw=-1e9;
 for(int k=0;k<4;k++)if(ZK[k]>=zlo[slab]&&ZK[k+1]<=zhi[slab]){
  I z=I(rat(ZK[k],10000).l,rat(ZK[k+1],10000).h);
  vector<Box> todo={{z,I(0,1),0}};
  while(!todo.empty()){
   Box b=todo.back();todo.pop_back();
   if(vertical_cell(b.z,b.x,k,vw)){vcount++;continue;}assert(b.depth<40);
   if((b.z.h-b.z.l)*20>(b.x.h-b.x.l)){auto [l,h]=split(b.z);todo.push_back({l,b.x,b.depth+1});todo.push_back({h,b.x,b.depth+1});}
   else{auto [l,h]=split(b.x);todo.push_back({b.z,l,b.depth+1});todo.push_back({b.z,h,b.depth+1});}
  }
  todo={{z,I(0,1),0}};
  while(!todo.empty()){
   Box b=todo.back();todo.pop_back();I t=cutoff(b.z,k),u=U(b.z,b.x,k),a=right(b.z);
   u=I(max(u.l,t.l),min(u.h,-a.l));
   // Near the left endpoint the direct enclosure has cancellation. If the
   // penalty is zero and the whole strip is sufficiently close, bound D
   // by its exact vertical value at u=t plus the integrated u derivative.
   I y=height(b.x),w=b.z*expi(-u),cy=cosi(y),sy=sini(y),den=1+2*w*cy+sq(w);
   I rr=(w*cy+sq(w))/den,ri=-w*sy/den,theta=atani(w*sy/(1+w*cy));
   I pr=2*u+logi(den)/2-u*rr+y*ri,pi=2*y-theta-u*ri-y*rr;
   I w0=b.z*expi(-t),r0=w0/(1+w0),p0=2*t+logi(1+w0)-t*r0;
   I tt=rat(10*(TK[k+1]-TK[k]),ZK[k+1]-ZK[k]),uz=tt*(1-b.x)+rat(11,10)*b.x;
   I dz=(u*rr-y*ri-t*r0)/b.z+(pr-p0)*uz-(u-t)*(r0/b.z*(1-t*(1-r0))+(1-r0)*(2+t*r0)*tt);
   I dx=(pr-p0)*(-a-t)-pi*rat(27,20);
   I zm((b.z.l+b.z.h)/2),xm((b.x.l+b.x.h)/2);
   I central=D(zm,cutoff(zm,k),U(zm,xm,k),height(xm))+dz*(b.z-zm)+dx*(b.x-xm);
   I val=central+penalty(-u.h);
   if(val.h<-.000001){dcount++;dw=max(dw,val.h);depth=max(depth,b.depth);continue;}
   assert(b.depth<48);
   if((b.z.h-b.z.l)*100>(b.x.h-b.x.l)){auto [l,h]=split(b.z);todo.push_back({l,b.x,b.depth+1});todo.push_back({h,b.x,b.depth+1});}
   else{auto [l,h]=split(b.x);todo.push_back({b.z,l,b.depth+1});todo.push_back({b.z,h,b.depth+1});}
  }
  vector<I> zz={z};
  while(!zz.empty()){
   I v=zz.back();zz.pop_back();I a=right(v),val=G(v,cutoff(v,k),-a)+penalty(a.l);
   if(val.h<.99){gcount++;gw=max(gw,val.h);continue;}auto [l,h]=split(v);zz.push_back(l);zz.push_back(h);
  }
 }
 cout<<"contour slab "<<slab<<": vertical "<<vcount<<" boxes upper "<<vw<<", sloped "<<dcount<<" boxes depth "<<depth<<" upper "<<dw<<", ray tail "<<gcount<<" upper "<<gw<<endl;
}
}
int main(int argc,char**argv){assert(fegetround()==FE_TONEAREST);cout<<setprecision(12);slope::global_constants();if(argc!=3){cerr<<"usage: check root|contour 0..3\n";return 2;}int i=atoi(argv[2]);assert(i>=0&&i<4);if(string(argv[1])=="root")slope::root(i);else if(string(argv[1])=="contour"){slope::potential(i);slope::contour(i);}else return 2;cout<<"PASS "<<argv[1]<<" slab "<<i<<endl;}
