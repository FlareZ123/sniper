#include <algorithm>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
// For n(n-1) not dividing k, nonvanishing is the prior Curtis--Lidon Murcia
// theorem (Rivera arXiv:2611.38356v2, Theorem 1.4). The nontrivial support
// cases remaining after this established theorem are checked modulo MOD.
const uint64_t MOD=1000000007;
vector<int> primes, exps;
vector<int> choice;
int N;
uint64_t profiles=0,mod_candidates=0;
vector<vector<uint64_t>> ff;
void check(uint64_t mask){
  ++profiles;
  uint64_t missing=(~mask)&((uint64_t(1)<<(N+1))-1);missing&=~uint64_t(1);
  uint64_t reach=1;
  for(int n=0;n<=N;n++)if((reach>>n)&1)reach|=missing<<n;
  uint64_t candidates=(reach|(reach<<1))&mask&(mask<<1)&~uint64_t(3);
  candidates&=((uint64_t(1)<<(N+1))-1);
  if(!candidates)return;
  vector<bool> allowed(N+1);
  vector<uint64_t> t(N+1); t[0]=1;
  for(int i=1;i<=N;i++) allowed[i]=((mask>>i)&1);
  for(int n=1;n<=N;n++){
    uint64_t s=0;
    for(int l=1;l<=n;l++){
      if(allowed[l]){
        uint64_t term=(ff[n][l]*t[n-l])%MOD;
        if(l%2) s=(s+term)%MOD; else s=(s+MOD-term)%MOD;
      }
    }
    t[n]=s;
    if(n>=2 && s==0 && ((candidates>>n)&1)){
      ++mod_candidates;
      cout<<"CANDIDATE n="<<n<<" mask="<<mask<<" factors=";
      for(int i=0;i<(int)primes.size();i++)if(choice[i])cout<<primes[i]<<"^"<<choice[i]<<"*";
      cout<<"\n";
    }
  }
}
void generate(int i,uint64_t mask){
  if(i==(int)primes.size()){check(mask);return;}
  uint64_t v=primes[i];
  for(int a=0;a<=exps[i];a++){
    choice[i]=a;uint64_t nextmask=mask;
    for(int l=v;l<=N;l+=v)nextmask&=~(uint64_t(1)<<l);
    if(primes[i]!=2||a>=1)generate(i+1,nextmask);
    v*=primes[i];
  }
}
int main(int argc,char**argv){
  N=argc>1?stoi(argv[1]):40;
  if(N<2 || N>62){cerr<<"Require 2<=N<=62 for the 64-bit support representation\n";return 2;}
  ff=vector<vector<uint64_t>>(N+1,vector<uint64_t>(N+1));
  for(int n=1;n<=N;n++){ff[n][1]=1;for(int l=2;l<=n;l++)ff[n][l]=ff[n][l-1]*(n-l+1)%MOD;}
  for(int p=2;p<=N;p++){
    bool prime=true;for(int d=2;d*d<=p;d++)if(p%d==0)prime=false;
    if(!prime)continue;
    int a=0;uint64_t v=1;while(v<=uint64_t(N/p)){v*=p;a++;}
    primes.push_back(p);exps.push_back(a);
  }
  choice.resize(primes.size());
  generate(0,(uint64_t(1)<<(N+1))-1);
  cout<<"N="<<N<<" profiles="<<profiles<<" mod_candidates="<<mod_candidates<<"\n";
  return mod_candidates ? 1 : 0;
}
