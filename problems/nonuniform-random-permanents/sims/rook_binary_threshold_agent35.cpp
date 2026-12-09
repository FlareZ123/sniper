#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <random>
using namespace std;
int p,n,N,mask[16],pop[1<<10],powers[12];
long long trials;
vector<uint64_t> witness;
int num_seen;
void check(){
 int D[1<<10]={}, E[1<<10];D[0]=1;
 uint64_t board=0;
 for(int i=0;i<n;++i){
  board|=uint64_t(mask[i])<<(n*i);
  for(int j=0;j<N;++j)E[j]=D[j];
  for(int j=0;j<N;++j)if(D[j]){
   unsigned m=mask[i]&(~j);
   while(m){unsigned b=m&-m;E[j|b]+=D[j];m^=b;}
  }
  for(int j=0;j<N;++j)D[j]=E[j]%p;
 }
 int c[16]={};
 for(int j=0;j<N;++j)if(n-pop[j]<p)c[n-pop[j]]+=D[j];
 int key=0;for(int j=0;j<p;++j)key+=(c[j]%p)*powers[j];
 ++trials;
 if(witness[key]==UINT64_MAX){witness[key]=board;++num_seen;}
}
void dfs(int i,int low){
 if(i==n){check();return;}
 for(int j=low;j<N;++j){mask[i]=j;dfs(i+1,j);if(num_seen==(int)witness.size())return;}
}
int main(int argc,char** argv){
 if(argc<2)return 1;
 p=atoi(argv[1]);n=argc>2?atoi(argv[2]):p;
 if(n<1||n>7||p<2||p>7)return 1;
 N=1<<n;
 powers[0]=1;for(int i=1;i<=p;++i)powers[i]=powers[i-1]*p;
 for(int i=0;i<N;++i)pop[i]=__builtin_popcount((unsigned)i);
 witness.assign(powers[p],UINT64_MAX);
 if(argc>3){mt19937_64 rng(35001202);long long limit=atoll(argv[3]);for(long long j=0;j<limit&&num_seen<(int)witness.size();++j){for(int i=0;i<n;++i)mask[i]=rng()&(N-1);check();}}
 else dfs(0,0);
 cout<<"p="<<p<<" n="<<n<<" seen="<<num_seen<<"/"<<witness.size()<<" trials="<<trials<<"\n";
 if(num_seen==(int)witness.size()){
  uint64_t h=14695981039346656037ull;
  for(uint64_t a:witness) {for(int j=0;j<8;++j){h^=a&255;h*=1099511628211ull;a>>=8;}}
  cout<<"FNV64(witness LE64)="<<hex<<h<<dec<<"\n";
 }else {int c=0;for(int i=0;i<(int)witness.size()&&c<20;++i)if(witness[i]==UINT64_MAX){cout<<i<<" ";++c;}cout<<"\n";}
}
