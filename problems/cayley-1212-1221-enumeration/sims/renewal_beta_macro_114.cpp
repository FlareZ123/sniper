// Exact fixed-point lower certificate for the beta-weighted macro bound.
// g++ -O3 -std=c++17 renewal_beta_macro_114.cpp -o check && ./check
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
struct Cell{I b0,b1,q0,q1;int depth;};
int main(){init();std::vector<Cell> todo{{0,S,9*S/64,S,0}};uint64_t cells=0,passed=0;int maxdepth=0;I mingap=S;
 while(!todo.empty()){
  auto c=todo.back();todo.pop_back();cells++;maxdepth=std::max(maxdepth,c.depth);
  // D decreases when A or B increases, and increases when q increases.
  I D=lowerD(2*(S-c.b0),2*c.b1,c.q0);
  // d(b,q)=(b+q)/(6*(b+(1-b)*q)), increasing in b and q.
  W den=6*(W(c.b1)*S+W(S-c.b1)*c.q1);
  W num=W(S)*S*(c.b1+c.q1);
  if(W(D)*den>=num){passed++;mingap=std::min(mingap,D-ceildiv(num,den));continue;}
  // Dyadic subdivision. Finite maximum depth is part of the certificate.
  if(c.depth>=32){std::cerr<<"FAILED "<<c.b0<<' '<<c.b1<<' '<<c.q0<<' '<<c.q1<<' '<<D<<'\n';return 1;}
  // Split longer coordinate (q variation is comparable to b variation).
  if(c.b1-c.b0>=c.q1-c.q0){I m=(c.b0+c.b1)/2;assert(c.b0<m && m<c.b1);
   todo.push_back({c.b0,m,c.q0,c.q1,c.depth+1});todo.push_back({m,c.b1,c.q0,c.q1,c.depth+1});}
  else{I m=(c.q0+c.q1)/2;assert(c.q0<m && m<c.q1);
   todo.push_back({c.b0,c.b1,c.q0,m,c.depth+1});todo.push_back({c.b0,c.b1,m,c.q1,c.depth+1});}
 }
 // Uniform strict radius reserve at q=1.
 std::vector<std::pair<I,I>> btodo{{0,S}};uint64_t bpasses=0;I bmingap=S;
 while(!btodo.empty()){auto [b0,b1]=btodo.back();btodo.pop_back();
  I D=lowerD(2*(S-b0),2*b1,S);
  // scaled target (1+b1/S)/6+1/50
  I target=ceildiv(W(25)*(S+b1)+3*S,150);
  if(D>=target){bpasses++;bmingap=std::min(bmingap,D-target);continue;}
  I m=(b0+b1)/2;assert(b0<m && m<b1);assert(b1-b0>=S/65536);
  btodo.push_back({b0,m});btodo.push_back({m,b1});
 }
 std::cout<<"PASS q=1 reserve leaves="<<bpasses<<" min_integer_gap="<<bmingap<<'\n';
 std::cout<<"PASS cells="<<cells<<" leaves="<<passed<<" maxdepth="<<maxdepth<<" min_integer_gap="<<mingap<<" scale="<<S<<'\n';
}
