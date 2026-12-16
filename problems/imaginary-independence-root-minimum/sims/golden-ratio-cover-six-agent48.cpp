// Exact, standalone verifier: g++ -O3 -std=c++17 golden-ratio-cover-six-agent48.cpp -o check && ./check
// All arithmetic is integer (Boost multiprecision). No floating-point LP dependency.
#include <boost/multiprecision/cpp_int.hpp>
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=boost::multiprecision::cpp_int;
using V=array<I,4>;
using W=array<long long,4>;
using ll=long long;
I absI(I x){return x<0?-x:x;}
V mul(const V& a,const V& b){array<I,7> c{};for(int i=0;i<4;i++)for(int j=0;j<4;j++)c[i+j]+=a[i]*b[j];for(int i=6;i>=4;i--){c[i-2]-=3*c[i];c[i-4]-=c[i];}return {c[0],c[1],c[2],c[3]};}
I dot(const W&w,const V&v){I z=0;for(int j=0;j<4;j++)z+=w[j]*v[j];return z;}
int C(int n,int k){if(k<0||k>n)return 0;int x=1;for(int i=1;i<=k;i++)x=x*(n-i+1)/i;return x;}
I P[211];V raw[7][211];
W ell={100000,89339,-193820,-218215};
constexpr ll SCALE=1000000000;
ll tab[7][36][211];
const W weights[]={
 {6470633957LL,-1448242462LL,-10000000000LL,831983067LL},
 {7136297657LL,-6311579820LL,-10000000000LL,10000000000LL},
 {4772174962LL,-3699655859LL,-10000000000LL,10000000000LL},
 {7252685180LL,-5614497064LL,-10000000000LL,10000000000LL},
 {10000000000LL,-983382209LL,-7960340735LL,148582600LL},
 {10000000000LL,8152251608LL,-5025017870LL,-10000000000LL}};
I wmin[6][7][36][55];
int deg[6],sz[64],mx[64],su[64];ll val[64];
ll tested=0,passed=0,star[6]={},final_survivors=0;
void last_case(){
 vector<pair<int,int>> col;
 for(int s=1;s<=6;s++)for(int a=6;a<=6*s;a++)col.emplace_back(s,a);
 vector<vector<I>> M;vector<I>b;
 I D=P[54];
 auto add=[&](vector<I>v,I rhs){M.push_back(v);b.push_back(rhs);};
 auto eq=[&](vector<I>v,I rhs){add(v,rhs);for(I&x:v)x=-x;add(v,-rhs);};
 add(vector<I>(col.size(),D),63*D);
 for(int j=0;j<4;j++){vector<I> v;for(auto [s,a]:col)v.push_back(raw[s][a][j]*P[54-a]);eq(v,j==0?-D:I(0));}
 for(int s=1;s<=6;s++){vector<I>v;for(auto [t,a]:col)v.push_back(t==s?D:I(0));eq(v,D*C(6,s));}
 for(int s=2;s<=6;s++)for(int a=6;a<=6*s;a++){vector<I>v;for(auto [t,j]:col)v.push_back(D*(s*(t==s&&j<=a)-(7-s)*(t==s-1&&j<=a)));add(v,0);}
 const pair<int,ll> ray[]={{0,6},{1,394886},{4,497965},{12,5188},{27,40030},{28,17418},{29,10337},{33,6068},{38,1394},{39,2332},{40,4521},{42,2397},{43,4249},{44,4467},{49,1341},{50,435},{54,473},{55,702},{56,684},{57,214},{64,629},{65,1152},{66,1329},{68,38},{72,49},{75,23},{76,165},{77,223},{78,188},{92,173},{93,395},{94,354},{103,17},{104,59},{105,73},{107,8},{115,29}};
 I rhs=0;vector<I> v(col.size());
 for(auto [i,w]:ray){assert(i>=0&&i<(int)M.size()&&w>0);rhs+=w*b[i];for(size_t j=0;j<col.size();j++)v[j]+=w*M[i][j];}
 assert(rhs==-472328*D);for(auto&x:v)assert(x>=0);
 cout<<"exceptional uniform-six case: exact Farkas rhs / D = "<<rhs/D<<"\n";
}
void separate(int c,int leaves){
 passed++;star[__builtin_popcount((unsigned)leaves)]++;
 int total=0;for(int d:deg)total+=d;assert(total<=54);
 for(int i=0;i<6;i++){
  I z=weights[i][0]*P[54];
  for(int m=1;m<64;m++)if(!((m&(1<<c))&&(m&leaves)))z+=wmin[i][sz[m]][mx[m]][su[m]];
  if(z>0)return;
 }
 assert(leaves==0);for(int d:deg)assert(d==6);final_survivors++;
}
void rec(int i,int low){
 if(i<6){for(int a=low;a<=35;a++){deg[i]=a;rec(i+1,a);}return;}
 tested++;ll sum=SCALE,base=SCALE;
 for(int m=1;m<64;m++){
  int l=__builtin_ctz((unsigned)m),o=m&(m-1);mx[m]=max(deg[l],mx[o]);su[m]=deg[l]+su[o];
  val[m]=tab[sz[m]][mx[m]][su[m]];sum+=val[m];base+=sz[m]==1?val[m]:min(0LL,val[m]);
 }
 if(base>0)return;
 if(sum<=0)separate(0,0);
 for(int c=0;c<6;c++){
  if(c&&deg[c]==deg[c-1])continue;
  int rest=63^(1<<c);
  for(int leaves=rest;leaves;leaves=(leaves-1)&rest){
   ll z=sum;
   for(int m=1;m<64;m++)if((m&(1<<c))&&(m&leaves))z-=val[m];
   if(z<=0)separate(c,leaves);
  }
 }
}
int main(){
 P[0]=1;for(int a=1;a<=210;a++)P[a]=5*P[a-1];V x={0,1,0,0},inv={4,-4,1,-1},p={1,0,0,0};
 assert((mul(inv,V{1,1,0,0})==V{5,0,0,0}));
 // raw[s][a] = 5^a*x^s*(1+x)^(-a) in the quartic quotient.
 for(int s=1;s<=6;s++){p=mul(p,x);raw[s][0]=p;for(int a=1;a<=210;a++)raw[s][a]=mul(raw[s][a-1],inv);}
 // Infinity-norm contraction of multiplication by inv^20 / 5^20.
 array<V,4> cc;
 for(int j=0;j<4;j++){V v{};v[j]=1;for(int k=0;k<20;k++)v=mul(v,inv);cc[j]=v;}
 for(int j=0;j<4;j++){I z=0;for(int i=0;i<4;i++)z+=absI(cc[i][j]);assert(z<P[20]);}
 I D=P[120],den=100000*D;array<I,7>b{},B{};
 ll wn=0;for(ll w:ell)wn+=w<0?-w:w;
 for(int s=1;s<=6;s++)for(int a=s;a<120;a++){
  I z=-dot(ell,raw[s][a])*P[120-a];if(z>b[s])b[s]=z;if(a>=36&&z>B[s])B[s]=z;
  if(a>=100){I ma=0;for(auto&v:raw[s][a])if(absI(v)>ma)ma=absI(v);I t=wn*ma*P[120-a];if(t>b[s])b[s]=t;if(t>B[s])B[s]=t;}
 }
 I margin=den;for(int s=1;s<=5;s++)margin-=C(5,s)*b[s];assert(margin>0);
 // No induced cover containing two disjoint edges or a triangle at cover size 6.
 for(auto profile:{array<int,5>{6,13,12,4,0},array<int,5>{6,12,10,3,0}}){I m=den;for(int s=1;s<=5;s++)m-=profile[s-1]*b[s];assert(m>0);}
 for(int s=1;s<=6;s++)margin-=C(5,s-1)*B[s];assert(margin>0);
 cout<<"cover <=5, non-star cover-six, and cover-six degree >=36: exact positive margins\n";
 // Lower bounds rounded down in units 10^-9. A lower bound never certifies a false exclusion.
 for(int s=1;s<=6;s++)for(int a=1;a<=35;a++){
  ll z=1000000000000LL;
  for(int b0=1;b0<=210;b0++){
   if(b0>=max(a,s)){I num=dot(ell,raw[s][b0])*SCALE,d=100000*P[b0];I q=num/d;if(num<0&&num%d!=0)q--;z=min(z,q.convert_to<ll>());}
   tab[s][a][b0]=z;
  }
 }
 for(int i=0;i<6;i++)for(int s=1;s<=6;s++)for(int a=1;a<=35;a++){
  I z=P[54]*1000000000000LL;
  for(int b0=1;b0<=54;b0++){
   if(b0>=max(a,s)){I q=dot(weights[i],raw[s][b0])*P[54-b0];if(q<z)z=q;}
   wmin[i][s][a][b0]=z;
  }
 }
 for(int m=1;m<64;m++)sz[m]=__builtin_popcount((unsigned)m);
 rec(0,1);
 assert(tested==3838380&&passed==8539&&final_survivors==1);
 const ll expected[]={1387,5256,1211,554,120,11};for(int t=0;t<6;t++)assert(star[t]==expected[t]);
 cout<<tested<<" sorted degree sextuples, "<<passed<<" first-stage star profiles, "<<final_survivors<<" exceptional profile\n";
 last_case();cout<<"PASS: every graph with the golden-ratio imaginary independence root has minimum vertex cover >=7\n";
}
