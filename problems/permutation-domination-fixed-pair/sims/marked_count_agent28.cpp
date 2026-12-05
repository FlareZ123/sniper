#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;
int main(int argc,char**argv){
 int N=argc>1?stoi(argv[1]):9;
 assert(N>=1 && N<=10);
 for(int n=1;n<=N;++n){
  int z=1<<n, all=z-1;
  vector<int> p(n), pos(n), cov(z), adj(n);
  vector<U>D(z),A(z),C(z),P(z),M(z);
  vector<vector<U>> W(z,vector<U>(n+1)),K(z,vector<U>(n+1));
  U tot=0; iota(p.begin(),p.end(),0);
  do {
   ++tot; for(int i=0;i<n;++i)pos[p[i]]=i;
   int uni=0,comps=1; int mx=-1;
   for(int i=0;i<n;++i){
    int a=1<<i;
    for(int j=0;j<n;++j)if((i<j&&pos[i]>pos[j])||(j<i&&pos[j]>pos[i]))a|=1<<j;
    adj[i]=a;uni+=(a==all);
    mx=max(mx,p[i]); if(i<n-1&&mx==i)++comps;
   }
   for(int s=1;s<z;++s){
    int i=__builtin_ctz(s);cov[s]=cov[s&(s-1)]|adj[i];
    if(cov[s]!=all)continue;
    ++D[s]; ++W[s][uni]; ++K[s][comps]; if(uni)continue;
    ++A[s]; if(comps==1)++C[s];
    if(__builtin_popcount(s)==2){int j=__builtin_ctz(s&(s-1));if(pos[i]<pos[j])++P[s];else ++M[s];}
   }
  }while(next_permutation(p.begin(),p.end()));
  for(int s=1;s<z;++s){cout<<n<<' '<<s<<' '<<D[s]<<' '<<A[s]<<' '<<C[s]<<' '<<P[s]<<' '<<M[s]; for(U x:W[s])cout<<' '<<x; for(U x:K[s])cout<<' '<<x; cout<<'\n';}
  cerr<<"n="<<n<<" permutations="<<tot<<" masks="<<z-1<<'\n';
 }
}
