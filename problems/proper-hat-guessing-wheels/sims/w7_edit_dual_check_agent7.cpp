// Standalone exact checker for weighted residual pair-world edit-cost certificates.
// Does not use LP, SAT, projected DP, or the residual generator.
// Build: g++ -O3 -std=c++17 -Wall -Wextra checkedit.cpp -o checkedit
// Run: ./checkedit fullmin.cert [min112.cert ...]
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using I=int64_t;
constexpr int N=7,Q=8;
// A110 literal seed (w7_eight_near_agent110.py, blob 6c15327ba51c726bfc974d15f5cd0545899f3853).
const string seed[N]={"6666636666765455472526677233664723444472346646234","6666742666364375257526665622634374453437436665652","6656325644544166561557612121637333374777456666343","6766632716771161166117117711611161177777356166642","7455354645631174527116161111616111177277726366636","4322333511531141124115115311411241153222224322333","5555444511113141111413363331212223221233313422232"};
void require(bool p,const char*s){if(!p)throw runtime_error(s);}
int sg(int i,int h,int a,int b){require(a!=h&&b!=h,"illegal view");return (seed[i][7*((a^h)-1)+(b^h)-1]-'0')^h;}
struct Edge{int h,k,x;I weight;};
I W[N][Q][Q][Q][Q][Q]{};
I solve(const string& filename){
 for(auto& site:W)for(auto& a:site)for(auto& b:a)for(auto& x:b)for(auto& h:x)fill(begin(h),end(h),0);
 ifstream f(filename);int mask,n;I scale;require(bool(f>>mask>>n>>scale),"bad header");require(mask>0&&mask<128&&n>0,"bad mask/count");
 int sites=0;for(int i=0;i<N;i++)sites+=(mask>>i)&1;require(scale>0&&scale<1000000000000LL,"bad scale");
 I sum=0;for(int r=0;r<n;r++){
  I m;int h,k;string z;require(bool(f>>m>>h>>k>>z),"bad certificate entry");require(m>0&&h>=0&&h<k&&k<Q&&z.size()==N,"bad entry");require(sum<1000000000000LL-m,"weight bound");sum+=m;
  int w[N];for(int j=0;j<N;j++){w[j]=z[j]-'0';require(w[j]>=0&&w[j]<Q&&w[j]!=h&&w[j]!=k,"bad word");}
  for(int j=0;j<N;j++){
   int a=w[(j+N-1)%N],b=w[(j+1)%N],x=w[j];require(a!=x&&b!=x,"improper word");
   if(!(mask>>j&1)){require(sg(j,h,a,b)!=x&&sg(j,k,a,b)!=x,"fixed site hits");continue;}
   // One representative of every local view orbit. All eight XOR translates
   // of the literal word are required, so each actual view receives this weight
   // under its own palette translation a -> 0. No strategy symmetry is assumed.
   int u=h^a,v=k^a;if(u>v)swap(u,v);W[j][0][b^a][x^a][u][v]+=m;
  }
 }
 string extra;require(!(f>>extra),"extra certificate input");
 I upper=0;uint64_t totalAssignments=0;
 cout<<filename<<" mask "<<mask<<" witnesses "<<n<<" normalized sum "<<sum<<'\n';
 for(int i=0;i<N;i++)if(mask>>i&1)for(int b=0;b<Q;b++){
  vector<int> H;for(int h=0;h<Q;h++)if(h!=0&&h!=b)H.push_back(h);
  vector<Edge> edges;for(int x:H)for(int h:H)for(int k:H)if(h<k&&W[i][0][b][x][h][k]){require(h!=x&&k!=x,"bad demand");edges.push_back({h,k,x,W[i][0][b][x][h][k]});}
  int g[Q]{};I mx=numeric_limits<I>::min();uint64_t assignments=0;
  // Brute force every legal local table; independent of optimization DP.
  auto go=[&](auto&&self,size_t j)->void{
   if(j==H.size()){
    ++assignments;I c=0;for(int h:H)if(g[h]!=sg(i,h,0,b))c-=scale;for(const auto&e:edges)if(g[e.h]==e.x||g[e.k]==e.x)c+=e.weight;mx=max(mx,c);return;
   }
   int h=H[j];for(int x:H)if(x!=h){g[h]=x;self(self,j+1);}
  };go(go,0);I expected=1;for(size_t j=0;j<H.size();j++)expected*=H.size()-1;require(assignments==uint64_t(expected),"incomplete assignments");upper+=mx;totalAssignments+=assignments;
  cout<<"view "<<i<<' '<<b<<" demands "<<edges.size()<<" max "<<mx<<" assignments "<<assignments<<'\n';
 }
 cout<<"normalized sum "<<sum<<" upper "<<upper<<" gap "<<sum-upper<<" scale "<<scale<<" tables "<<totalAssignments<<'\n';
 require(sum>=upper,"negative bound");I bound=(8*(sum-upper)+scale-1)/scale;cout<<"MINIMUM LITERAL EDITS >= "<<bound<<"\n";return bound;
}
int main(int argc,char**argv){try{require(argc>=2,"certificate required");for(int j=1;j<argc;j++)solve(argv[j]);}catch(const exception&e){cerr<<"REJECT: "<<e.what()<<'\n';return 1;}return 0;}
