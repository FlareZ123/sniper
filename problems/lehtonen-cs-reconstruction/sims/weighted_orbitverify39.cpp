// Independent literal orbit-edge verifier for five-letter weighted pairings.
// Input: row-major 16 matrix multiplicities, number of codes, codes (decimal).
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;
struct Forest{
 vector<int> p;
 explicit Forest(int n):p(n,-1){}
 int root(int i){int j=i;while(p[j]>=0)j=p[j];while(i!=j){int k=p[i];p[i]=j;i=k;}return j;}
 void add(int i,int j){i=root(i);j=root(j);if(i==j)return;if(p[i]>p[j])swap(i,j);p[i]+=p[j];p[j]=i;}
};
int main(){
 constexpr int K=5;
 array<int,16>M;
 vector<array<int,K>>perms;array<int,K> pi{};iota(pi.begin(),pi.end(),0);
 do{perms.push_back(pi);}while(next_permutation(pi.begin(),pi.end()));
 while(cin>>M[0]){
  for(int j=1;j<16;j++)if(!(cin>>M[j]))return 2;
  vector<pair<int,int>>ws;int N=0,R=0;
  for(int j=0;j<16;j++){if(M[j]<0)return 2;for(int z=0;z<M[j];z++){ws.emplace_back(j/4+1,j%4+1);N+=j/4+1;R+=j%4+1;}}
  if(N!=R||N>90)return 2;
  int B=N+1,W=B*B*B*B;Forest F(2*W);
  size_t count;if(!(cin>>count))return 2;bool ok=true;
  for(size_t h=0;h<count;h++){
   U code;if(!(cin>>code))return 2;
   array<int,K>x{},y{};
   for(auto [a,b]:ws){int i=code%K;code/=K;x[i]+=a;y[i]+=b;}
   if(code!=0){ok=false;continue;}
   // Every permuted edge is a literal assignment obtained by relabeling slots.
   for(const auto &q:perms){int l=0,r=0;for(int i=K-2;i>=0;i--){l=l*B+x[q[i]];r=r*B+y[q[i]];}F.add(l,r+W);}
  }
  // Check every labelled composition, not merely sorted representatives.
  for(int a=0;a<=N&&ok;a++)for(int b=0;b<=N-a&&ok;b++)for(int c=0;c<=N-a-b&&ok;c++)for(int d=0;d<=N-a-b-c;d++){
   int l=a+B*(b+B*(c+B*d));if(F.root(l)!=F.root(l+W)){ok=false;break;}
  }
  cout<<(ok?"true":"false")<<"\n"<<flush;
 }
}
