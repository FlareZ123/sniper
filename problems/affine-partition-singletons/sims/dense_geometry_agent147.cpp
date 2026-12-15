// Independent five-time quadratic list recovery and scalar budgets at q=17.
// First three evaluation lists use affine/translation ORBITS, reducing
// the older 216000-grid normalization to 3*40^2=4800 grids.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
constexpr int P=17;
int m(int x){x%=P;return x<0?x+P:x;}
int inv(int x){x=m(x);assert(x);for(int y=1;y<P;y++)if(x*y%P==1)return y;abort();}
int choose2(int n){return n*(n-1)/2;}
int choose3(int n){return n*(n-1)*(n-2)/6;}
int bal(int k,int c){int a=k/c,b=k%c;return (c-b)*choose2(a)+b*choose2(a+1);}
int deficit(int T,int C,int r){return min(C,(T+C-1)/C)-r;}
int top3(array<int,17> A){sort(A.begin(),A.end());return A[14]+A[15]+A[16];}
using Triple=array<int,3>;
int main(){
 set<Triple> aff,trans;
 for(int a=0;a<P;a++)for(int b=a+1;b<P;b++)for(int c=b+1;c<P;c++){
  Triple v{a,b,c},bestA{17,17,17},bestT=bestA;
  for(int s=1;s<P;s++)for(int t=0;t<P;t++){
   auto w=v;for(int &x:w)x=m(s*x+t);sort(w.begin(),w.end());bestA=min(bestA,w);if(s==1)bestT=min(bestT,w);
  }
  aff.insert(bestA);trans.insert(bestT);
 }
 assert(aff.size()==3&&trans.size()==40);
 uint64_t grids=0,masks=0,tests=0;int max4=0,max5=0;
 vector<array<int,3>> factors;
 // Choose three projective evaluations 0,1,infinity, and order the
 // other two as u<v. After scaling anchor coordinates, eval(u)=x+y+z.
 for(int u=2;u<P;u++)for(int v=u+1;v<P;v++)
  factors.push_back({m((1-v)*inv(1-u)),m(v*inv(u)),m(v*(v-1)*inv(u*(u-1)))});
 assert(factors.size()==105);
 for(auto A:aff)for(auto B:trans)for(auto C:trans){
  ++grids;array<uint32_t,17> rows{};array<int,17> sizes{};array<array<int,3>,27> pts;int k=0;
  for(int x:A)for(int y:B)for(int z:C){pts[k]={x,y,z};int s=m(x+y+z);rows[s]|=1u<<k;sizes[s]++;k++;}
  max4=max(max4,top3(sizes));
  set<uint32_t> keep;
  for(int a=0;a<P;a++)for(int b=a+1;b<P;b++)for(int c=b+1;c<P;c++){
   uint32_t mask=rows[a]|rows[b]|rows[c];
   if(__builtin_popcount(mask)>=11)keep.insert(mask);
  }
  masks+=keep.size();
  for(auto f:factors){
   int v[27];for(int i=0;i<27;i++)v[i]=m(f[0]*pts[i][0]+f[1]*pts[i][1]+f[2]*pts[i][2]);
   for(uint32_t mask:keep){
    ++tests;array<int,17> n{};
    for(uint32_t q=mask;q;q&=q-1)n[v[__builtin_ctz(q)]]++;
    max5=max(max5,top3(n));assert(top3(n)<=10);
   }
  }
 }
 assert(grids==4800&&max4==19&&max5==10);
 cout<<"PASS quadratic grids="<<grids<<" masks="<<masks<<" fifth-tests="<<tests<<" max4="<<max4<<" max5="<<max5<<"\n";
 // A48 r=2: K=4..8, H<=6 => e<=2, T>=32.
 for(int K=4;K<=8;K++){
  int w=K<=6?1:K==7?5:6, b=K<=6?K-2:K==7?15:12, a=K==7?2:1;
  for(int C=2;C<=K;C++)assert(w*deficit(32,C,2)+a*bal(K,C)>=b);
  assert(17*b-a*K*(K-1)>13*w);
 }
 // 14-line all same v: K=5..9, H<=6 => T>=49.
 for(int K=5;K<=9;K++){
  int b=K<=7?K-3:3;
  for(int C=3;C<=K;C++)assert(deficit(49,C,3)+bal(K,C)>=b);
  assert(17*b-choose2(K)>13);
 }
 // 14-line coplanar H>=5: K=5..10. Any four functions
 // have at most 12 pair-collision times; high balancing strengthens T.
 for(int K=5;K<=10;K++){
  int H=min(12,K*(K-1)/bal(K,3)),T=55-H;
  int w=K<=7?1:K==8?2:K==9?3:6,b=K<=7?K-3:K==8?6:K==9?9:12;
  for(int C=3;C<=K;C++)assert(w*deficit(T,C,3)+bal(K,C)>=b);
  assert(17*b-K*(K-1)>13*w);
 }
 // rank-four 14-line high pair-incidence: each triple matches exactly one
 // projectivity with 3 or 4 high matches, each class size <=3.
 int count=0;
 for(int H=9;H<=17;H++)for(int T=38;T<=51;T++)if(H+T>=55){
  ++count;int upper=H*(272+choose2(T-34));
  if(H==9)assert(upper<180*T-5076);
  else assert(upper<choose3(H)*(2*T-57));
 }
 // 13-line all same v: K=6..12, H<=10 => T>=62.
 for(int K=6;K<=12;K++){
  int H=min(10,choose2(K)/bal(K,4)),T=72-H;
  int w=K<=8?1:K==9?2:K==10?3:K==11?4:6;
  int b=K<=8?K-4:bal(K,4);
  for(int C=4;C<=K;C++)assert(w*deficit(T,C,4)+bal(K,C)>=b);
  assert(17*b-choose2(K)>13*w);
 }
 cout<<"PASS all scalar collision and pair-incidence budgets, high-rank4 profiles="<<count<<"\n";
}
