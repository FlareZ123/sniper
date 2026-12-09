#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using U128=__uint128_t;
struct Solver {
 int m,T; vector<int> supp, mult; vector<vector<pair<int,int>>> delta;
 vector<int> bal; vector<U128> cover;
 uint64_t supports=0,gapfree=0,weights=0,poly=0,matched=0,nonneg=0,negative=0,reducible=0;
 vector<vector<pair<int,int>>> pfactors;
 vector<int> multiplicity;
 Solver(int mm,int lim):m(mm),T(lim/mm),delta(m+1),bal(m+1),cover(m+1) {
  for(int j=1;j<=m;j++)for(int i=1;i<=m;i++) {
   int d=(m+j)%i==0; if(d) cover[j]|=U128(1)<<(i-1);
   int x=d-(j%i==0);if(x)delta[j].push_back({i,x});
  }
  // Positive factor patterns: one-cycles, two-cycles, and three-cycles
  // of distinct indices admitting a divisibility matching.
  for(int a=1;a<=m;a++)if(m%a==0)pfactors.push_back({{a,1}});
  for(int a=1;a<=m;a++)for(int b=a+1;b<=m;b++)
   if((m+b)%a==0&&(m+a)%b==0)pfactors.push_back({{a,1},{b,1}});
  for(int a=1;a<=m;a++)for(int b=a+1;b<=m;b++)for(int c=b+1;c<=m;c++)
   if(((m+b)%a==0&&(m+c)%b==0&&(m+a)%c==0)||((m+c)%a==0&&(m+a)%b==0&&(m+b)%c==0))
    pfactors.push_back({{a,1},{b,1},{c,1}});
 }
 bool coin(){vector<char> can(2*m+1);can[0]=1;for(int j:supp)for(int h=j;h<=2*m;h++)can[h]|=can[h-j];for(int j:supp)if(!can[m+j])return false;return true;}
 bool matching(int total) {
  vector<int> vals; for(int i=0;i<(int)supp.size();i++)for(int k=0;k<mult[i];k++) vals.push_back(supp[i]);
  vector<int> owner(total,-1),seen(total,-1);
  auto augment=[&](auto&& self,int u,int tick)->bool {
   for(int v=0;v<total;v++)if(seen[v]!=tick && (m+vals[v])%vals[u]==0){seen[v]=tick;if(owner[v]<0||self(self,owner[v],tick)){owner[v]=u;return true;}}
   return false;
  };
  for(int i=0;i<total;i++)if(!augment(augment,i,i))return false;
  return true;
 }
 void test(int total){
  ++weights; for(int i=2;i<=m;i++)if(bal[i]<0)return; ++poly;
  // Removing a positive factor preserves the support when every used multiplicity
  // exceeds its removed count. If the remaining cyclotomic multiplicities are
  // nonnegative, this excludes the vector from being a minimum-degree negative.
  for(auto &f:pfactors){
   bool ok=true; for(auto [j,k]:f)if(multiplicity[j]<=k){ok=false;break;}
   if(!ok)continue;
   for(auto [j,k]:f)for(auto [i,d]:delta[j])bal[i]-=k*d;
   for(auto [j,k]:f)for(auto [i,d]:delta[j])if(bal[i]<0)ok=false;
   for(auto [j,k]:f)for(auto [i,d]:delta[j])bal[i]+=k*d;
   if(ok){++reducible;return;}
  }
  if(matching(total)){++matched;return;}
  int degree=m*total,H=degree/2;
  vector<cpp_int> p(H+1);p[0]=1;
  for(int i=0;i<(int)supp.size();i++)for(int k=0;k<mult[i];k++)for(int h=supp[i];h<=H;h++)p[h]+=p[h-supp[i]];
  for(int i=0;i<(int)supp.size();i++)for(int k=0;k<mult[i];k++)for(int h=H;h>=m+supp[i];h--)p[h]-=p[h-m-supp[i]];
  for(int h=0;h<=H;h++)if(p[h]<0){++negative;cout<<"NEG deg="<<degree<<" m="<<m<<" a=";for(int i=0;i<(int)supp.size();i++)cout<<supp[i]<<":"<<mult[i]<<",";cout<<" q^"<<h<<"="<<p[h]<<"\n";return;}
  ++nonneg;
 }
 void counts(int idx,int left,int total){
  if(idx==(int)supp.size()){test(total);return;}
  int j=supp[idx], bound=left-((int)supp.size()-idx-1);
  for(int k=1;k<=bound;k++){
   mult[idx]=k;multiplicity[j]=k;for(auto [i,d]:delta[j])bal[i]+=d;
   counts(idx+1,left-k,total+k);
  }
  for(auto [i,d]:delta[j])bal[i]-=bound*d;
  multiplicity[j]=0;
 }
 void visit(){
  ++supports; if(!coin())return; ++gapfree;
  mult.resize(supp.size());counts(0,T,0);
 }
 void dfs(int start,int remaining,U128 S,U128 C,U128 future){
  if((S&~(C|future))!=0)return;
  if(supp.size()>=2&&(S&~C)==0)visit();
  if(!remaining)return;
  for(int j=start;j<=m;j++){
   U128 bit=U128(1)<<(j-1);
   U128 nex=C|cover[j];
   if(((S|bit)&~(nex|suffix[j+1]))!=0)continue;
   supp.push_back(j);dfs(j+1,remaining-1,S|bit,nex,suffix[j+1]);supp.pop_back();
  }
 }
 vector<U128> suffix;
 void run(){multiplicity.resize(m+1);suffix.resize(m+2);for(int i=m;i>=1;i--)suffix[i]=suffix[i+1]|cover[i];dfs(1,min(T,m),0,0,suffix[1]);
  cout<<"m="<<m<<" T="<<T<<" support="<<supports<<" gapfree="<<gapfree<<" weights="<<weights<<" poly="<<poly<<" reducible="<<reducible<<" matched="<<matched<<" unmatched_nonneg="<<nonneg<<" negative="<<negative<<endl;
 }
};
int main(int argc,char**argv){int limit=argc>1?atoi(argv[1]):210, lo=argc>2?atoi(argv[2]):2, hi=argc>3?atoi(argv[3]):limit/2;assert(limit<=256);assert(hi<=128);for(int m=lo;m<=hi;m++){Solver s(m,limit);s.run();}}
