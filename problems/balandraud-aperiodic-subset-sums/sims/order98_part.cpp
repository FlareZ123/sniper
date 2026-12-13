#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <numeric>
using namespace std;
constexpr int Q=14,P=7,M=98,INF=10000;
using Vec=array<int,Q>;
int F(int m){return 1+(m+1)*(m+1)/4;}
long long masks=0,partpay=0,subpay=0,dpay=0,proper=0,res=0,pairpay=0;long long hist[20]{};
bool pay(Vec n){int m=accumulate(n.begin(),n.end(),0),target=F(m);vector<int> ls;for(int j=0;j<Q;j++)if(n[j])ls.push_back(j);int N=ls.size(),all=(1<<N)-1;vector<Vec>E(all+1);vector<int>H(all+1),len(all+1),B(all+1),g(all+1);E[0].fill(INF);E[0][0]=0;H[0]=1;g[0]=Q;
 for(int s=1;s<=all;s++){int b=__builtin_ctz((unsigned)s),j=ls[b],r=s^(1<<b),k=n[j];len[s]=len[r]+k;g[s]=gcd(g[r],j);H[s]=H[r]+(j==0?(k+1)*(k+1)/4:k*k/4);if(j==0)E[s]=E[r];else{E[s].fill(INF);for(int y=0;y<Q;y++)if(E[r][y]<INF)for(int c=0;c<=k;c++){int z=(y+j*c)%Q;E[s][z]=min(E[s][z],E[r][y]+k*k/4-c*(k-c));}}
  int lower=0,proj=0;for(int e:E[s])if(e<INF){lower+=min(P,H[s]-e);proj++;}if(lower==P*Q/g[s]){proper++;return true;}
  if(s<all){B[s]=max(lower,F(len[s]));if(B[s]>=P*Q/g[s]||B[s]*g[s]>=target){subpay++;return true;}}
  else{B[s]=lower;int z=0;for(int y=0;y<7;y++)z+=max(7,min(P,H[s]-E[s][y])+min(P,H[s]-E[s][y+7]));if(z>=target){pairpay++;return true;}}
 }
 for(int s=1;s<all;s+=2){if(B[s]+B[all^s]-1>=target){partpay++;return true;}}
 vector<int>D=B;for(int s=1;s<=all;s++){if(s==all)D[s]=B[s];int b=s&-s;for(int t=(s-1)&s;t;t=(t-1)&s)if(t&b){D[s]=max(D[s],D[t]+D[s^t]-1);}if(s<all&&D[s]*g[s]>=target){dpay++;return true;}}
 if(D[all]>=target){dpay++;return true;}return false;
}
int main(){Vec n;while(cin>>n[0]){for(int j=1;j<Q;j++)cin>>n[j];masks++;if(!pay(n)){res++;hist[accumulate(n.begin(),n.end(),0)]++;for(int j=0;j<Q;j++)cout<<n[j]<<(j+1==Q?'\n':' ');}}cerr<<"masks="<<masks<<" proper="<<proper<<" subgroup="<<subpay<<" pair="<<pairpay<<" bipartition="<<partpay<<" DP="<<dpay<<" residual="<<res<<"\n";for(int m=13;m<=19;m++)cerr<<m<<" "<<hist[m]<<"\n";}
