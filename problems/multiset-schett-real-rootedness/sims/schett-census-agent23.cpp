#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <algorithm>
#include <atomic>
#include <cmath>
#include <iomanip>
#include <string>
#include <boost/multiprecision/cpp_int.hpp>
#include <omp.h>
using namespace std;
using U=__uint128_t;
using W=boost::multiprecision::uint256_t;
constexpr int MAX=26;
constexpr int S=(MAX+2)*(MAX+2)/4;
struct State{int a,b,c;};
struct Edge{int dst;uint64_t w;};
using Poly=array<U,S>;
struct Task{vector<int> comp;int n;Poly f;};
vector<State> states[MAX+1];
int id[MAX+1][MAX+2][MAX+2];
vector<Edge> edges[MAX+1][MAX+1][S];
uint64_t cb[2*MAX+3][2*MAX+3];
int lim=24;
struct Stats{array<uint64_t,MAX+1> comps{},slices{},ratios{},fail{};uint64_t zeros=0;};
vector<Task> tasks;
uint64_t C(int n,int r){return (n>=0&&r>=0&&r<=n)?cb[n][r]:0;}
uint64_t kernel(int a,int b,int c,int u,int v,int w){
 int A=a+v+w,B=b+u+w,D=c+u+v;
 uint64_t x=C(A,u),y=C(B,v),z=C(D,w),i=C(A-1,u-1),j=C(B-1,v-1),k=C(D-1,w-1);
 uint64_t plus=x*y*z,minus=i*j*z+i*y*k+x*j*k+2*i*j*k;
 if(plus<minus) abort();return plus-minus;
}
void setup(){
 for(int n=0;n<=2*MAX+2;n++){cb[n][0]=cb[n][n]=1;for(int r=1;r<n;r++)cb[n][r]=cb[n-1][r-1]+cb[n-1][r];}
 for(int n=0;n<=lim;n++){
  for(int a=0;a<=MAX+1;a++)for(int b=0;b<=MAX+1;b++)id[n][a][b]=-1;
  if(n==0){states[0].push_back({1,0,0});id[0][1][0]=0;continue;}
  for(int h=1;h<=(n+1)/2;h++){int a=n+1-2*h;for(int b=n%2;b<=2*h-n%2;b+=2){id[n][a][b]=states[n].size();states[n].push_back({a,b,2*h-b});}}
  if(states[n].size()>S)abort();
 }
 for(int n=0;n<lim;n++)for(int k=1;n+k<=lim;k++)for(int i=0;i<(int)states[n].size();i++){
  auto [a,b,c]=states[n][i];for(int u=0;u<=k;u++)for(int v=0;v<=k-u;v++){int w=k-u-v;
   int A=a+k-2*u,B=b+k-2*v,D=c+k-2*w;
   uint64_t m=kernel(a,b,c,u,v,w);if(!m)continue;
   if(A<0||B<0||D<0||id[n+k][A][B]<0)abort();edges[n][k][i].push_back({id[n+k][A][B],m});
  }
 }
}
Poly extend(const Poly& f,int n,int k){Poly g{};for(int i=0;i<(int)states[n].size();i++)if(f[i])for(auto e:edges[n][k][i])g[e.dst]+=f[i]*e.w;return g;}
string dec(U x){if(!x)return "0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
void check(const Poly& f,int n,const vector<int>& comp,Stats& st){
 st.comps[n]++;
 U expected=1;int N=0;for(int k:comp){expected=expected*C(N+2*k,k)*(N+1)/(N+k+1);N+=k;}
 U total=0;for(int i=0;i<(int)states[n].size();i++)total+=f[i];if(total!=expected)abort();
 for(int h=1;h<=(n+1)/2;h++){
  int a=n+1-2*h,d=h-n%2;array<U,MAX+1> gamma{};
  for(int j=0;j<=d;j++)if(f[id[n][a][n%2+2*j]]!=f[id[n][a][n%2+2*(d-j)]])abort();
  for(int j=0;j<=d/2;j++){
   U x=f[id[n][a][n%2+2*j]];for(int k=0;k<j;k++){U term=gamma[k]*C(d-2*k,j-k);if(x<term)abort();x-=term;}gamma[j]=x;if(!x)st.zeros++;
  }
  st.slices[n]++;
  bool failure=false;
  for(int j=1;j<d/2;j++){st.ratios[n]++;if(W(gamma[j])*W(gamma[j])<=4*W(gamma[j-1])*W(gamma[j+1])){failure=true;st.fail[n]++;}}
  if(failure){
   #pragma omp critical
   {cout<<"FAIL comp=";for(int k:comp)cout<<k<<",";cout<<" h="<<h<<" gamma=";for(int j=0;j<=d/2;j++)cout<<dec(gamma[j])<<",";cout<<"\n";}
  }
 }
}
void dfs(const Poly& f,int n,vector<int>& comp,Stats& st){check(f,n,comp,st);for(int k=1;n+k<=lim;k++){auto g=extend(f,n,k);comp.push_back(k);dfs(g,n+k,comp,st);comp.pop_back();}}
void seed(const Poly& f,int n,vector<int>& comp,Stats& st){if(n>=6){tasks.push_back({comp,n,f});return;}if(n)check(f,n,comp,st);for(int k=1;n+k<=lim;k++){auto g=extend(f,n,k);comp.push_back(k);seed(g,n+k,comp,st);comp.pop_back();}}
int main(int argc,char**argv){if(argc>1)lim=stoi(argv[1]);if(lim>MAX||lim<1)return 2;setup();Poly root{};root[0]=1;vector<int> comp;Stats totals;seed(root,0,comp,totals);atomic<unsigned> done{0};
 #pragma omp parallel
 {Stats local;
 #pragma omp for schedule(dynamic)
 for(size_t t=0;t<tasks.size();t++){auto& task=tasks[t];dfs(task.f,task.n,task.comp,local);unsigned d=++done;if(d%100==0){
   #pragma omp critical
   {cerr<<"tasks "<<d<<"/"<<tasks.size()<<"\n";}
 }}
 #pragma omp critical
 {for(int n=1;n<=lim;n++){totals.comps[n]+=local.comps[n];totals.slices[n]+=local.slices[n];totals.ratios[n]+=local.ratios[n];totals.fail[n]+=local.fail[n];}totals.zeros+=local.zeros;}
 }
 cout<<"n compositions slices gamma_inequalities failures\n";for(int n=1;n<=lim;n++){if(totals.comps[n]!=(1ULL<<(n-1)))abort();cout<<n<<" "<<totals.comps[n]<<" "<<totals.slices[n]<<" "<<totals.ratios[n]<<" "<<totals.fail[n]<<"\n";}cout<<"zero gamma coefficients: "<<totals.zeros<<"\n";
}
