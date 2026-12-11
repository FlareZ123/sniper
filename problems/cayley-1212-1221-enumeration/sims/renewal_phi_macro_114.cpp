// Exact fixed-point lower certificate for the quartic-prior macro bound.
// g++ -O3 -std=c++17 renewal_phi_macro_114.cpp -o check && ./check
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using I=int64_t; using W=__int128_t;
constexpr I S=I(1)<<36, N=4096, T=4096; // t_j=j^2/T, j<=256
I mul(I a,I b){return I(W(a)*b/S);} // nonnegative floors
I ceildiv(W a,W b){assert(b>0);return I(a>=0?(a+b-1)/b:a/b);}
// 2 atanh(z), truncated with every nonnegative operation rounded down.
I logratio(I a,I b){assert(a>=b && a<=2*b);I z=I(W(S)*(a-b)/(a+b));I z2=mul(z,z),p=z,sum=0;
 for(int k=0;k<24;k++){sum+=p/(2*k+1);p=mul(p,z2);}return 2*sum;}
I H[N];
void init(){I ln2=logratio(2,1);H[0]=0;for(I j=1;j<N;j++){
 I b=N-j,k=0;while(2*b<=N){b*=2;k++;}
 H[j]=k*ln2+logratio(N,b)-S*j/N;
 assert(H[j]>=H[j-1]);}}
// g_q(x)=1-w where H(w)+q*w=x. Inputs scaled; x rounded UP, q exact.
// The tangent at any w=j/N is a lower bound, even if the table search
// chooses a nonoptimal j. H[j] is a proved lower bound on H(j/N).
I glower(I q,I x){auto h=[&](I j){return H[j]+I(W(q)*j/N);};
 I lo=0,hi=N;while(hi-lo>1){I m=(lo+hi)/2;if(h(m)<=x)lo=m;else hi=m;}
 I best=0;for(I j=std::max<I>(1,lo);j<=std::min<I>(N-1,lo+1);j++){
 W den=W(q)*N+W(S-q)*j;W num=W(N-j)*S*(x-h(j));
 I v=S*(N-j)/N-ceildiv(num,den);best=std::max(best,v);}
 assert(best<=S);return best;}
// D(A,B,q)=int_0^infty g_0(A*t)*g_q(B*t) dt. Both factors are
// log-convex; their product is convex. Midpoints give a LOWER integral.
I lowerD(I A,I B,I q){I sum=0;for(I j=0;j<256;j++){
 I mt=j*j+(j+1)*(j+1),len=2*j+1;
 I x=ceildiv(W(A)*mt,2*T),y=ceildiv(W(B)*mt,2*T);
 I v=mul(glower(0,x),glower(q,y));sum+=I(W(v)*len/T);
 }return sum;}
// Interval arithmetic, all endpoints scaled by S, signed.
struct IV{I lo,hi;};
I floordiv(W a,W b){assert(b>0);return -ceildiv(-a,b);}
IV point(I a){return {a,a};}
IV rat(I a,I b){return {floordiv(W(a)*S,b),ceildiv(W(a)*S,b)};}
IV add(IV a,IV b){return {a.lo+b.lo,a.hi+b.hi};}
IV sub(IV a,IV b){return {a.lo-b.hi,a.hi-b.lo};}
IV times(IV a,IV b){W v[]={W(a.lo)*b.lo,W(a.lo)*b.hi,W(a.hi)*b.lo,W(a.hi)*b.hi};return {floordiv(*std::min_element(v,v+4),S),ceildiv(*std::max_element(v,v+4),S)};}
IV sq(IV a){I lo=a.lo<=0&&a.hi>=0?0:std::min(std::abs(a.lo),std::abs(a.hi)),hi=std::max(std::abs(a.lo),std::abs(a.hi));return {floordiv(W(lo)*lo,S),ceildiv(W(hi)*hi,S)};}
IV phi(IV x){IV y=sq(x);return add(sub(point(S),times(rat(3,10),y)),times(rat(1,5),sq(y)));}
IV scale2(IV x){return {2*x.lo,2*x.hi};}
IV bratio(I b,I q){W den=W(b)*S+W(S-b)*q;assert(den>0);return {floordiv(W(b)*S*S,den),ceildiv(W(b)*S*S,den)};}
IV qratio(I b,I q){W den=W(b)*S+W(S-b)*q;assert(den>0);return {floordiv(W(q)*S*S,den),ceildiv(W(q)*S*S,den)};}
IV dratio(I b,I q){W den=W(b)*S+W(S-b)*q;assert(den>0);return {floordiv(W(b+q)*S*S,den),ceildiv(W(b+q)*S*S,den)};}
// b in [b0,b1], q in [q0,q1]. d=b+(1-b)q, c=b/d, r=q/d.
// T = [phi(b)(b+q)/d + 2b(1-b)r^2(x+y)(3/10-(x^2+y^2)/5)]/6.
I target(I b0,I b1,I q0,I q1){
 IV x{2*b0-S,2*b1-S};
 IV cc{bratio(b0,q1).lo,bratio(b1,q0).hi};IV y=sub(scale2(cc),point(S));
 IV r{qratio(b1,q0).lo,qratio(b0,q1).hi};
 IV d{dratio(b0,q0).lo,dratio(b1,q1).hi};
 IV one_minus_x2=sub(point(S),sq(x)); // 4b(1-b)
 IV t1=times(times(rat(1,2),one_minus_x2),sq(r));
 IV t2a=sub(rat(3,10),times(rat(1,5),add(sq(x),sq(y))));
 IV corr=times(t1,times(add(x,y),t2a));
 return ceildiv(add(times(phi(x),d),corr).hi,6);
}
struct Cell{I b0,b1,q0,q1;int depth;};
int main(){init();std::vector<Cell> todo{{0,S,5*S/64,S,0}};uint64_t cells=0,passed=0;int maxdepth=0;I mingap=S;
 while(!todo.empty()){
  auto c=todo.back();todo.pop_back();cells++;maxdepth=std::max(maxdepth,c.depth);
  I D=lowerD(2*(S-c.b0),2*c.b1,c.q0),Tg=target(c.b0,c.b1,c.q0,c.q1);
  if(D>=Tg){passed++;mingap=std::min(mingap,D-Tg);continue;}
  if(c.depth>=40){std::cerr<<"FAILED "<<c.b0<<' '<<c.b1<<' '<<c.q0<<' '<<c.q1<<' '<<D<<' '<<Tg<<'\n';return 1;}
  if(c.b1-c.b0>=c.q1-c.q0){I m=(c.b0+c.b1)/2;assert(c.b0<m && m<c.b1);
   todo.push_back({c.b0,m,c.q0,c.q1,c.depth+1});todo.push_back({m,c.b1,c.q0,c.q1,c.depth+1});}
  else{I m=(c.q0+c.q1)/2;assert(c.q0<m && m<c.q1);
   todo.push_back({c.b0,c.b1,c.q0,m,c.depth+1});todo.push_back({c.b0,c.b1,m,c.q1,c.depth+1});}
 }
 std::cout<<"PASS quartic macro cells="<<cells<<" leaves="<<passed<<" maxdepth="<<maxdepth<<" min_integer_gap="<<mingap<<" scale="<<S<<'\n';
 // R(A,B)/(1+a(b)) >= 178/1000. At q=1, target above equals
 // phi(b)(1+a(b))/6, so just multiply it by 6*178/1000.
 std::vector<std::pair<I,I>> btodo{{0,S}};uint64_t bpasses=0;I bmingap=S;
 while(!btodo.empty()){
  auto [b0,b1]=btodo.back();btodo.pop_back();I D=lowerD(2*(S-b0),2*b1,S);
  I Tg=ceildiv(W(1068)*target(b0,b1,S,S),1000);
  if(D>=Tg){bpasses++;bmingap=std::min(bmingap,D-Tg);continue;}
  I m=(b0+b1)/2;assert(b0<m && m<b1);assert(b1-b0>=S/65536);btodo.push_back({b0,m});btodo.push_back({m,b1});
 }
 std::cout<<"PASS quartic radius leaves="<<bpasses<<" min_integer_gap="<<bmingap<<'\n';
 // A normalized weight below 1/10 can be increased to 1/10.
 I endpoint=lowerD(ceildiv(S,10),4*S,S);assert(W(endpoint)*1000>=W(178)*S);
 std::cout<<"PASS endpoint radius lower="<<endpoint<<" / "<<S<<'\n';
}
