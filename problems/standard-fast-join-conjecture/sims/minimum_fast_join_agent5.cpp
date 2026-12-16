// Agent 5: exact induced-P4 census for fixed ordinary propagation time one.
// C++17; g++ -O3 -std=c++17 minimum_fast_join_agent5.cpp -o check && ./check
#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
using namespace std;
using Mask=uint32_t;
int n,k;
array<Mask,12> adj;
array<int,8> pat;
array<vector<Mask>,8> choices;
uint64_t support_pass,option_pass,symmetric_count,one_round_count;

// Sequential deletion recurrence, independently test each (target,source).
bool property(const vector<int>& scope){
 int q=scope.size(),size=1<<q;
 vector<Mask> sets(size);
 vector<unsigned char> forceable(size);
 forceable[0]=1;
 for(int s=1;s<size;s++){
  int low=s&-s,t=__builtin_ctz(low);
  sets[s]=sets[s-low]|(1u<<scope[t]);
  Mask W=sets[s];bool any=false,every=true;
  for(int z=s;z;z&=z-1){
   int bit=z&-z,v=scope[__builtin_ctz(bit)];bool witness=false;
   for(int u=0;u<n;u++)if(!(W&(1u<<u))&&(adj[u]&W)==(1u<<v)){witness=true;break;}
   every&=witness;any|=witness&&forceable[s^bit];
  }
  forceable[s]=any;
  if(any&&!every)return false;
 }
 return true;
}
void rec(int i){
 if(i==k){
  symmetric_count++;
  cout<<"symmetric rows:";
  for(int u=0;u<n;u++)cout<<' '<<adj[u];
  cout<<'\n';
  vector<int> scope;for(int u=0;u<n;u++)scope.push_back(u);
  if(property(scope))one_round_count++;
  return;
 }
 for(Mask r:choices[i]){
  bool ok=true;
  for(int j=0;j<i;j++)
   if(bool(r&(1u<<j))!=bool(adj[j+4]&(1u<<(i+4)))){ok=false;break;}
  if(!ok)continue;
  adj[i+4]=pat[i]|(r<<4);
  rec(i+1);
 }
}
void fill(){
 adj={2,5,10,4};
 for(int i=0;i<k;i++){
  adj[i+4]=pat[i];
  for(int j=0;j<4;j++)if(pat[i]&(1<<j))adj[j]|=1u<<(i+4);
 }
 if(!property({0,1,2,3}))return;
 ++support_pass;
 for(int i=0;i<k;i++){
  choices[i].clear();
  for(Mask r=0;r<(1u<<k);r++){
   if(r&(1u<<i))continue;
   for(int j=0;j<k;j++)
    adj[j+4]=pat[j]|((r&(1u<<j))?(1u<<(i+4)):0);
   adj[i+4]=pat[i]|(r<<4);
   if(property({0,1,2,3,i+4}))choices[i].push_back(r);
  }
  if(choices[i].empty())return;
 }
 ++option_pass;
 rec(0);
}
void gen(int i,int p){
 if(i==k){fill();return;}
 for(;p<16;p++){pat[i]=p;gen(i+1,p);}
}
int main(){
 for(n=4;n<=12;n++){
  k=n-4;support_pass=option_pass=symmetric_count=one_round_count=0;
  gen(0,0);
  cout<<n<<" "<<support_pass<<" "<<option_pass<<" "<<symmetric_count<<" "<<one_round_count<<endl;
 }
}
