// Uniform certificate for explicit aspect pair, using pinned A75 family source.
#define main ordinary_family_main
#include "ellipse_likelihood75_family.cpp"
#undef main

I atan_small(I z) {
 if(z.l<0 || z.h>=1) throw runtime_error("atan domain");
 I s(0),p=z,z2=sq(z);
 for(int k=0;k<32;++k) { I t=p/I(2*k+1); s=k%2?s-t:s+t;p=p*z2; }
 return I(s.l,(s+p/I(65)).h);
}
void print_box(const char* name,I v){printf("%s=[%a,%a] decimal=[%.17g,%.17g]\n",name,v.l,v.h,v.l,v.h);}
struct RatHull { long long lo,hi,den; };
// Every integer below is exactly representable in binary64. Comparing
// against the inward rounded rational endpoints proves membership in
// the exact rational boxes used by ScaledLR90.lean, not a decimal printout.
bool contained(I v, RatHull b){
 return (I(double(b.lo))/I(double(b.den))).h<=v.l &&
        v.h<=(I(double(b.hi))/I(double(b.den))).l;
}
const array<RatHull,8> positiveHulls{{
 {-621949,-621758,1000000},{5562406,5564953,1000000},
 {-45172121,-45122874,1000000},{-412743,-412177,1000000},
 {-53767,-44175,1000000},{128529,128532,1000000},
 {542130,542132,1000000},{332419,332423,1000000}}};
const array<RatHull,8> negativeHulls{{
 {-4977797,-4971759,1000000000},{60638580,60697363,1000000000},
 {-588463903,-587555382,1000000000},{-24456057,-24420120,1000000000},
 {187840774,188308299,1000000000},{451654743,451657699,1000000000},
 {831325344,831327812,1000000000},{817956954,817960603,1000000000}}};
int main(int argc,char**argv){
 if(fegetround()!=FE_TONEAREST)throw runtime_error("rounding mode");
 int n=argc>1?atoi(argv[1]):1024;
 if(n<256||n>16384||(n&(n-1)))return 2;
 double h0=7./64,delta=0x1p-24,rad=16*delta;
 I H(h0-delta,h0+delta), C=I(6.25)*H;
 auto o=solve(n,H);
 printf("slab n=%d rho=%.17g E=%.17g\n",n,o.rho,o.E);print_box("H",H);
 bool pass=true;
 for(double x:{1./4,47./64}) {
  bool wantpos=x==1./4;
  for(int side:{-1,1}){
   I X(side<0?x-rad:x,side>0?x+rad:x),r=rt(C),z=r*X,A=atan_small(z),den=I(1)+C*sq(X);
   I d=den*A/(I(2)*r),dx=I(.5)+z*A,j=r*A+C*X/den;
   int i=int(x*n)+(side<0?-1:0);
   if(X.l<o.xx[i].l||X.h>o.xx[i].h)throw runtime_error("X crosses source cell");
   I P=prebox(o,i,X),W=wbox(o,i,X);
   print_box("X",X);print_box("P",P);print_box("W",W);
   if(P.l<=0){puts("NOT CERTIFIED ACTIVE");pass=false;continue;}
   Der p=deriv<3>(o,X,P,W,true);
   I N=numerator(p),M=N+d*(p.q*p.qxx-sq(p.qx))+dx*p.q*p.qx+j*sq(p.q);
   print_box("q",p.q);print_box("qx",p.qx);print_box("qxx",p.qxx);print_box("w",p.w);print_box("wx",p.wx);
   print_box("d",d);print_box("dx",dx);print_box("j",j);
   print_box("ordinary",N);print_box("scaled",M);
   array<I,8> vals{p.q,p.qx,p.qxx,p.w,p.wx,d,dx,j};
   const auto& hulls=wantpos?positiveHulls:negativeHulls;
   bool bridge=true;for(int k=0;k<8;++k)bridge=bridge&&contained(vals[k],hulls[k]);
   printf("%s rational Lean input hulls\n",bridge?"PASS":"FAIL");
   pass=pass&&bridge&&p.q.h<0&&(wantpos?M.l>0:M.h<0);
  }
 }
 printf("%s explicit scaled LR reversal\n",pass?"PASS":"FAIL");
 return pass?0:1;
}
