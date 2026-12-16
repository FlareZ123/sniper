// Exact restricted-growth enumeration of five-colourings of ragged grid prefixes.
// C++17; requires width-three-conflict-agent4.hpp from the same directory.
#include "width-three-conflict-agent4.hpp"
#include <cassert>
struct CheckW : Check {
 explicit CheckW(const string& s,int W):Check(s){
  fill(deg.begin(),deg.end(),0);
  for(int i=0;i<n;i++)for(int j:{i-W,i+W,i%W?i-1:-1,i%W<W-1?i+1:-1})
   if(j>=0&&j<n)adj[i][deg[i]++]=j;
 }
};
struct Run {
 int W,N; vector<uint64_t> counts; uint64_t tests=0; string w;
 Run(int width,int n):W(width),N(n),counts(n+1){}
 void rec(int m){
  int v=w.size();++counts[v];if(v==N)return;
  for(int c=0;c<=min(4,m);c++){
   char s='0'+c;
   if((v%W&&w[v-1]==s)||(v>=W&&w[v-W]==s))continue;
   w+=s;tests++;CheckW ck(w,W);if(!ck.bad(v))rec(max(m,c+1));w.pop_back();
  }
 }
 void replay(const vector<uint64_t>& expected,uint64_t attempts,const string& witness){
  assert(witness.size()==size_t(W*((N-1)/W)));
  CheckW ck(witness,W); assert(!ck.bad(0));
  rec(0);assert(counts==expected);assert(tests==attempts);assert(counts.back()==0);
  cout<<"width "<<W<<" tested "<<tests<<" proper extensions; accepted counts:";
  for(auto a:counts)cout<<" "<<a;
  cout<<"\nvalidated witness "<<witness<<"\n";
 }
};
int main(){
 Run(5,40).replay({1,1,1,2,4,12,39,97,191,382,722,2293,3692,4628,4653,4889,13201,17045,14186,9755,5676,14275,13760,8359,3544,1780,4468,3661,1968,709,332,746,539,261,78,24,47,28,18,2,0},451954,"01021203100424113402241433203110402");
 Run(6,41).replay({1,1,1,2,4,12,39,138,352,699,1300,2293,4148,13061,20352,22986,21157,16870,15268,40776,48395,35578,19634,8579,4192,10175,9316,4799,1855,709,332,746,498,256,79,26,8,16,15,4,1,0},1005574,"010232203420040212121343314031101323");
 cout<<"PASS\n";
}
