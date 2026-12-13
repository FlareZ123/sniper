// Root-free certified scalar Taylor winding for the ordinary Fisk m=9 row.
// MPFR directed endpoints, rational positive Gram majorant, Riccati power sums.
// A77 central-node identity and analytic endpoint sectors are dependencies.
#include <gmp.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <chrono>
#include <limits>
#include <vector>
#include <utility>
#if __has_include(<mpfr.h>)
#include <mpfr.h>
#else
// Public MPFR 4.x x86-64 ABI, for the header-less sandbox.
using mpfr_rnd_t=int;
constexpr int MPFR_RNDN=0,MPFR_RNDU=2,MPFR_RNDD=3;
extern "C" {
 typedef long mpfr_prec_t; typedef long mpfr_exp_t; typedef int mpfr_sign_t;
 typedef struct {mpfr_prec_t _mpfr_prec;mpfr_sign_t _mpfr_sign;mpfr_exp_t _mpfr_exp;mp_limb_t *_mpfr_d;} mpfr_t[1];
 void mpfr_init2(mpfr_t,mpfr_prec_t); void mpfr_clear(mpfr_t);
 int mpfr_set(mpfr_t,const void*,int); int mpfr_set_d(mpfr_t,double,int); int mpfr_set_si(mpfr_t,long,int);
 int mpfr_add(mpfr_t,const void*,const void*,int); int mpfr_sub(mpfr_t,const void*,const void*,int);
 int mpfr_mul(mpfr_t,const void*,const void*,int); int mpfr_div(mpfr_t,const void*,const void*,int);
 int mpfr_mul_si(mpfr_t,const void*,long,int); int mpfr_div_ui(mpfr_t,const void*,unsigned long,int);
 int mpfr_mul_2si(mpfr_t,const void*,long,int); int mpfr_neg(mpfr_t,const void*,int);
 int mpfr_sqrt(mpfr_t,const void*,int); int mpfr_abs(mpfr_t,const void*,int);
 int mpfr_cmp(const void*,const void*); int mpfr_cmp_si(const void*,long); int mpfr_number_p(const void*);
 double mpfr_get_d(const void*,int); void mpfr_swap(mpfr_t,mpfr_t);
}
#endif
using namespace std;
constexpr auto DN=MPFR_RNDD,UP=MPFR_RNDU,NN=MPFR_RNDN;
static int prec=192;
struct I {
 mpfr_t l,h;
 I(){mpfr_init2(l,prec);mpfr_init2(h,prec);mpfr_set_si(l,0,DN);mpfr_set_si(h,0,UP);}
 explicit I(long x):I(){mpfr_set_si(l,x,DN);mpfr_set_si(h,x,UP);}
 static I dy(double x){assert(isfinite(x));I a;mpfr_set_d(a.l,x,DN);mpfr_set_d(a.h,x,UP);return a;}
 I(const I&a):I(){mpfr_set(l,a.l,DN);mpfr_set(h,a.h,UP);}
 I(I&&a)noexcept:I(){mpfr_swap(l,a.l);mpfr_swap(h,a.h);}
 I& operator=(const I&a){if(this!=&a){mpfr_set(l,a.l,DN);mpfr_set(h,a.h,UP);}return *this;}
 I& operator=(I&&a)noexcept{mpfr_swap(l,a.l);mpfr_swap(h,a.h);return *this;}
 ~I(){mpfr_clear(l);mpfr_clear(h);}
 bool pos()const{return mpfr_cmp_si(l,0)>0;}
 bool nonneg()const{return mpfr_cmp_si(l,0)>=0;}
 bool nonpos()const{return mpfr_cmp_si(h,0)<=0;}
 bool ok()const{return mpfr_number_p(l)&&mpfr_number_p(h)&&mpfr_cmp(l,h)<=0;}
 I mid()const{I a;mpfr_add(a.l,l,h,NN);mpfr_mul_2si(a.l,a.l,-1,NN);mpfr_set(a.h,a.l,NN);return a;}
 double lower()const{return mpfr_get_d(l,DN);} double upper()const{return mpfr_get_d(h,UP);}
};
I operator+(const I&a,const I&b){I c;mpfr_add(c.l,a.l,b.l,DN);mpfr_add(c.h,a.h,b.h,UP);return c;}
I operator-(const I&a,const I&b){I c;mpfr_sub(c.l,a.l,b.h,DN);mpfr_sub(c.h,a.h,b.l,UP);return c;}
I operator-(const I&a){I c;mpfr_neg(c.l,a.h,DN);mpfr_neg(c.h,a.l,UP);return c;}
I operator*(const I&a,const I&b){I c;
 if(a.nonneg()){
  if(b.nonneg()){mpfr_mul(c.l,a.l,b.l,DN);mpfr_mul(c.h,a.h,b.h,UP);}
  else if(b.nonpos()){mpfr_mul(c.l,a.h,b.l,DN);mpfr_mul(c.h,a.l,b.h,UP);}
  else{mpfr_mul(c.l,a.h,b.l,DN);mpfr_mul(c.h,a.h,b.h,UP);}
 }else if(a.nonpos()){
  if(b.nonneg()){mpfr_mul(c.l,a.l,b.h,DN);mpfr_mul(c.h,a.h,b.l,UP);}
  else if(b.nonpos()){mpfr_mul(c.l,a.h,b.h,DN);mpfr_mul(c.h,a.l,b.l,UP);}
  else{mpfr_mul(c.l,a.l,b.h,DN);mpfr_mul(c.h,a.l,b.l,UP);}
 }else if(b.nonneg()){mpfr_mul(c.l,a.l,b.h,DN);mpfr_mul(c.h,a.h,b.h,UP);}
 else if(b.nonpos()){mpfr_mul(c.l,a.h,b.l,DN);mpfr_mul(c.h,a.l,b.l,UP);}
 else{I t;mpfr_mul(c.l,a.l,b.h,DN);mpfr_mul(t.l,a.h,b.l,DN);if(mpfr_cmp(t.l,c.l)<0)mpfr_set(c.l,t.l,DN);mpfr_mul(c.h,a.l,b.l,UP);mpfr_mul(t.h,a.h,b.h,UP);if(mpfr_cmp(t.h,c.h)>0)mpfr_set(c.h,t.h,UP);}
 return c;
}
I operator*(long b,const I&a){I c;mpfr_mul_si(c.l,b>=0?a.l:a.h,b,DN);mpfr_mul_si(c.h,b>=0?a.h:a.l,b,UP);return c;}
I operator*(const I&a,long b){return b*a;}
I operator/(const I&a,unsigned long b){assert(b);I c;mpfr_div_ui(c.l,a.l,b,DN);mpfr_div_ui(c.h,a.h,b,UP);return c;}
I inv(const I&a){assert(a.pos()||mpfr_cmp_si(a.h,0)<0);I c,one(1);mpfr_div(c.l,one.l,a.h,DN);mpfr_div(c.h,one.h,a.l,UP);return c;}
I operator/(const I&a,const I&b){return a*inv(b);}
I sq(const I&a){I c;if(a.nonneg()){mpfr_mul(c.l,a.l,a.l,DN);mpfr_mul(c.h,a.h,a.h,UP);}else if(a.nonpos()){mpfr_mul(c.l,a.h,a.h,DN);mpfr_mul(c.h,a.l,a.l,UP);}else{I t;mpfr_mul(c.h,a.l,a.l,UP);mpfr_mul(t.h,a.h,a.h,UP);if(mpfr_cmp(t.h,c.h)>0)mpfr_set(c.h,t.h,UP);}return c;}
I ab(const I&a){if(a.nonneg())return a;if(a.nonpos())return -a;I c,t;mpfr_neg(c.h,a.l,UP);if(mpfr_cmp(a.h,c.h)>0)mpfr_set(c.h,a.h,UP);return c;}
I rt(const I&a){assert(mpfr_cmp_si(a.h,0)>=0);I c;if(a.nonneg())mpfr_sqrt(c.l,a.l,DN);mpfr_sqrt(c.h,a.h,UP);return c;}
I sym(const I&a){assert(a.nonneg());I c;mpfr_neg(c.l,a.h,DN);mpfr_set(c.h,a.h,UP);return c;}
I upperpoint(const I&a){I c;mpfr_set(c.l,a.h,DN);mpfr_set(c.h,a.h,UP);return c;}
I powI(I a,int n){I r(1);for(;n;n/=2){if(n%2)r=r*a;if(n>1)a=a*a;}return r;}
struct Z{I r,i;};
Z zi(long n=0){return {I(0),I(n)};} Z zr(long n=0){return {I(n),I(0)};}
Z operator+(const Z&a,const Z&b){return {a.r+b.r,a.i+b.i};}
Z operator-(const Z&a,const Z&b){return {a.r-b.r,a.i-b.i};}
Z operator-(const Z&a){return {-a.r,-a.i};}
Z operator*(const Z&a,const Z&b){return {a.r*b.r-a.i*b.i,a.r*b.i+a.i*b.r};}
Z operator*(const I&a,const Z&b){return {a*b.r,a*b.i};}
Z operator*(long a,const Z&b){return {a*b.r,a*b.i};}
Z operator/(const Z&a,unsigned long b){return {a.r/b,a.i/b};}
I norm2(const Z&a){return sq(a.r)+sq(a.i);} I mag(const Z&a){return rt(norm2(a));}
Z rot(Z a,int p){p=(p%4+4)%4;switch(p){case 0:return a;case 1:return {-a.i,a.r};case 2:return -a;default:return {a.i,-a.r};}}
Z powZ(Z a,int n){Z r=zr(1);for(;n;n/=2){if(n%2)r=r*a;if(n>1)a=a*a;}return r;}
long choose(int n,int k){if(k<0||k>n)return 0;long r=1;for(int j=1;j<=k;j++){r=r*(n-j+1)/j;}return r;}
// Finite positive Stieltjes fraction: actual tails at X=iY lie in quadrant I.
// Truncated fraction evaluated using disk propagation, not interval widening.
// At fixed h=2/(2N+9), coefficient c_even=(N-r)h, c_odd=(N+9+r)h.
Z wpoint(int N,double Y,const I& h,bool&ok){
 // Heuristic K selection is checked by explicit outward product below.
 int K=2*N; double lg=0;
 for(int j=0;j<K;j++){lg+=log2(2*Y)-2*log2(9.+j);if(lg+log2(2*Y/(10.+j))<-prec-16){K=j+1;break;}}
 I YI=I::dy(Y),rad(0);Z t=zr();
 for(int j=K-1;j>=0;j--){
  I a=(j%2?N+9+j/2:N-j/2)*h*YI;
  I d=I(9+j)+t.r, mm=sq(d)+sq(t.i), M=rt(mm);
  I gap=M-rad;if(!gap.pos()){ok=false;return zr();}
  Z v{a*t.i/mm,a*d/mm};Z c{v.r.mid(),v.i.mid()};
  I err=ab(v.r-c.r)+ab(v.i-c.i);
  rad=upperpoint(a*rad/(M*gap)+err);t=std::move(c);
 }
 if(K<2*N){I b=2*YI/(9+K);for(int j=0;j<K;j++)b=b*(2*YI)/static_cast<unsigned long>((9+j)*(9+j));rad=upperpoint(rad+b);}
 I err=sym(rad);return {t.r+err,t.i+err};
}
// Exact power sums from the Riccati ODE: G_j=(-1)^j sum_i (i/(v_i+i))^(j+1).
vector<Z> powers(int N,double Y,const I&h,int P,bool&ok){
 vector<Z> G(P);G[0]=wpoint(N,Y,h,ok);if(!ok)return G;Z B{I(0),I::dy(Y)*h};
 vector<Z> C(P);
 for(int j=0;j<P-1;j++){
  Z c=zr();for(int l=0;l<=j/2;l++)c=c+((2*l==j)?1:2)*(G[l]*G[j-l]);C[j]=std::move(c);
  Z a=(j==0?N*B:zr())-(zr(9+j)+B)*G[j]-C[j];
  if(j)a=a-B*G[j-1]-C[j-1];G[j+1]=a/unsigned(j+1);
 }
 return G;
}
using Poly=vector<Z>;
Poly padd(const Poly&a,const Poly&b,bool minus=false){Poly c(a.size());for(size_t j=0;j<c.size();j++)c[j]=minus?a[j]-b[j]:a[j]+b[j];return c;}
Poly pmul(const Poly&a,const Poly&b){Poly c(a.size());for(size_t j=0;j<c.size();j++){Z s=zr();for(size_t k=0;k<=j;k++)s=s+a[k]*b[j-k];c[j]=std::move(s);}return c;}
// Hankel 4x4 determinant via Desnanot-Jacobi-free subset DP (no pivot or division).
Poly detjet(const array<Poly,7>&H,const I& atom){int P=H[0].size();array<Poly,16>D;D[0]=Poly(P);D[0][0]=zr(1);
 for(int mask=1;mask<16;mask++){int r=__builtin_popcount(unsigned(mask))-1;D[mask]=Poly(P);for(int j=0;j<4;j++)if(mask&(1<<j)){
  Poly a=H[r+j];if(r==3&&j==3)a[0].r=a[0].r+atom;
  bool minus=__builtin_popcount(unsigned(mask>>(j+1)))%2;D[mask]=padd(D[mask],pmul(D[mask^(1<<j)],a),minus);
 }}return std::move(D[15]);}
// Rational absolute-weight Gram upper bound: for q=v*v+1, q^(-9/2)
// <= (q^(-4)+q^(-5))/2. Determinant monotonicity follows by Cauchy-Binet.
I absGram(const vector<Z>&G,const I&atom){
 static constexpr long coeff4[7][4]={{0,-4,-8,-8},{-4,-4,0,8},{0,4,8,-8},{4,4,-16,8},{0,-20,24,-8},{-20,44,-32,8},{64,-76,40,-8}};
 static constexpr long coeff5[7][5]={{0,-10,-20,-24,-16},{-10,-10,-4,8,16},{0,6,12,8,-16},{6,6,-4,-24,16},{0,-10,-20,40,-16},{-10,-10,60,-56,16},{0,70,-116,72,-16}};
 array<I,7> H;for(int a=1;a<=7;a++){Z z4=zr(),z5=zr();for(int j=1;j<=4;j++)z4=z4+((j%2?1:-1)*coeff4[a-1][j-1])*G[j-1];for(int j=1;j<=5;j++)z5=z5+((j%2?1:-1)*coeff5[a-1][j-1])*G[j-1];H[a-1]=(rot(std::move(z4),a).r/64+rot(std::move(z5),a).r/256)/2;}
 // Exact real 4x4 determinant, subset DP.
 array<I,16>D;D[0]=I(1);for(int mask=1;mask<16;mask++){int r=__builtin_popcount(unsigned(mask))-1;for(int j=0;j<4;j++)if(mask&(1<<j)){
 I a=H[r+j];if(r==3&&j==3)a=a+atom;I term=D[mask^(1<<j)]*a;
 D[mask]=__builtin_popcount(unsigned(mask>>(j+1)))%2?D[mask]-term:D[mask]+term;
 }}return D[15];
}
// The phase of Q: M9=(35+nu*x)^18(x+C)^18. All omitted factors are positive.
Z multQ(int N,double lo,double hi){I Y;mpfr_set_d(Y.l,lo,DN);mpfr_set_d(Y.h,hi,UP);I z=Y/static_cast<unsigned long>((2L*N+9)*(2L*N+9));I a=I(35)/(I(35)+Y),b=I(1)/(I(1)+z);Z m1{a,I(1)-a},m2{b,I(1)-b};return powZ(m1,18)*powZ(m2,18);}
struct Taylor{Poly D;I A;double center;bool ok;};
Taylor make(int N,double Y,int P){I h=I(2)/unsigned(2*N+9),atom(0);bool ok=true;auto G=powers(N,Y,h,9+P,ok);if(!ok)return {Poly(),I(),Y,false};
 array<Poly,7> H;for(int a=1;a<=7;a++){H[a-1]=Poly(P+1);for(int d=0;d<=P;d++){
 Z s=zr();for(int l=0;l<=a;l++)s=s+choose(a,l)*G[9+d-a+l-1];
 H[a-1][d]=((a%2?-1:1)*choose(8+d,d))*rot(std::move(s),a-9);
 }}
 auto D=detjet(H,atom);auto A=absGram(G,atom);if(!A.ok()||mpfr_cmp_si(A.h,0)<=0)return {Poly(),I(),Y,false};return {std::move(D),upperpoint(A),Y,true};}
// Evaluate whole centered frequency interval using determinant Taylor polynomial,
// then add a rigorous remainder of all subset weights.
int enclose(int N,const Taylor&t,double lo,double hi,double& margin){if(!t.ok)return -1;I center=I::dy(t.center),delta;mpfr_set_d(delta.l,lo,DN);mpfr_set_d(delta.h,hi,UP);delta=delta/center-I(1);I r=upperpoint(ab(delta));int P=int(t.D.size())-1;I den=I(1)-r*(36+P+1)/unsigned(P+2);if(!den.pos())return -1;I err=t.A*choose(36+P,P+1)*powI(r,P+1)/den;
 Z s=t.D[P];for(int j=P-1;j>=0;j--)s=t.D[j]+delta*s;I pad=sym(upperpoint(err));s.r=s.r+pad;s.i=s.i+pad;
 s=s*multQ(N,lo,hi);if(!s.r.ok()||!s.i.ok())return -1;
 array<I,4> v{s.r,s.i,-s.r,-s.i};int best=0;for(int j=1;j<4;j++)if(mpfr_cmp(v[j].l,v[best].l)>0)best=j;
 if(!v[best].pos())return -1;margin=v[best].lower();return best;
}
struct Stats{uint64_t leaves=0,splits=0,evals=0;int depth=0;double worst=numeric_limits<double>::infinity();};
int run(int N,int P,double lo,double hi,Stats& st){struct Box{double a,b;int d;};vector<Box>todo{{lo,hi,0}};double end=lo;int axis=0,turns=0;
 while(!todo.empty()){auto b=todo.back();todo.pop_back();double mid=(b.a+b.b)*.5;int a=-1;double margin=0;
 // Never make an expensive Taylor jet for a box violating the remainder ratio.
 if((b.b-b.a)/(b.b+b.a)<double(P+2)/(37+P)){
  auto t=make(N,mid,P);st.evals++;a=enclose(N,t,b.a,b.b,margin);
 }
 if(a>=0){assert(b.a==end);int d=(a-axis+4)%4;if(d==2){fprintf(stderr,"opposite sectors N %d Y %.17g\n",N,end);return 2;}turns+=d==3?-1:d;axis=a;end=b.b;st.leaves++;st.depth=max(st.depth,b.d);st.worst=min(st.worst,margin);}
 else{if(b.d>=50||mid<=b.a||mid>=b.b){fprintf(stderr,"FAIL N %d Y %.17g %.17g bits %d\n",N,b.a,b.b,prec);return 3;}st.splits++;todo.push_back({mid,b.b,b.d+1});todo.push_back({b.a,mid,b.d+1});}
 }
 assert(end==hi&&st.leaves==st.splits+1);int d=(4-axis)%4;if(d==2){fprintf(stderr,"wrong terminal sector N %d\n",N);return 4;}turns+=d==3?-1:d;assert(turns%4==0);if(turns){fprintf(stderr,"NONZERO N %d winding %d\n",N,turns/4);return 5;}return 0;
}
int main(int argc,char**argv){int A=argc>1?atoi(argv[1]):8,B=argc>2?atoi(argv[2]):A;prec=argc>3?atoi(argv[3]):192;int P=argc>4?atoi(argv[4]):8;assert(A>=8&&B>=A&&B<=4000&&prec>=80&&P>=2&&P<=12);auto start=chrono::steady_clock::now();uint64_t leaves=0,evals=0;
 for(int N=A;N<=B;N++){double hi=N>=296?8100:16.*(2*N+9)*(2*N+9);Stats st;int code=run(N,P,1,hi,st);if(code)return code;leaves+=st.leaves;evals+=st.evals;printf("PASS N=%d Y=[1,%.0f] bits=%d P=%d leaves=%llu splits=%llu evals=%llu depth=%d margin=%.6g zero winding time=%.2f\n",N,hi,prec,P,(unsigned long long)st.leaves,(unsigned long long)st.splits,(unsigned long long)st.evals,st.depth,st.worst,chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stdout);}
 printf("ALL PASS N=%d..%d leaves=%llu evals=%llu time=%.2f\n",A,B,(unsigned long long)leaves,(unsigned long long)evals,chrono::duration<double>(chrono::steady_clock::now()-start).count());
}
