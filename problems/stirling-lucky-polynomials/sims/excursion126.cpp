#include <bits/stdc++.h>
using namespace std;
using u128=__uint128_t;
const int N=15;
struct Poly{array<u128,N+1> p{};};
string out(u128 x){if(!x)return"0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):12;assert(maxn>=1&&maxn<=N); vector<unordered_map<uint32_t,Poly>> D(maxn+2),E(maxn+2);D[1][1].p[1]=1; // ternary digits multiplicity of each rank
uint32_t pow3[N+1];pow3[0]=1;for(int i=1;i<=N;i++)pow3[i]=pow3[i-1]*3;
for(int b=1;b<=maxn;b++){
 Poly result;size_t nstates=0;
 for(int h=b;h>=1;h--){nstates+=D[h].size();
  for(auto &[key,P]:D[h]){
   int M=0;uint32_t z=key;while(z){z/=3;M++;} assert(M>=1&&M<=b);
   uint32_t down=key-pow3[M-1];
   Poly& Q=(h==1?result:D[h-1][down]);
   for(int k=1;k<=b;k++)Q.p[k]+=P.p[k];
   if(b==maxn)continue;
   for(int r=1;r<=b+1;r++){
    uint32_t low=key%pow3[r-1],hi=key/pow3[r-1];
    uint32_t nk=low+hi*pow3[r]+2*pow3[r-1];
    int lucky=r>M;
    int mx=max(r,M+(M>=r));nk-=pow3[mx-1];
    auto &R=E[h+1][nk];for(int k=1;k<=b;k++)R.p[k+lucky]+=P.p[k];
   }
  }
  unordered_map<uint32_t,Poly>().swap(D[h]);
 }
 cerr<<"b="<<b<<" states="<<nstates<<"\n";
 cout<<b;for(int k=1;k<=b;k++)cout<<","<<out(result.p[k]);cout<<endl;
 D.swap(E);
}
}
