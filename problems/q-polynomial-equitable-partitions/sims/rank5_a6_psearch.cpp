#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;using ll=long long;using A=array<int,8>;
struct Spec{A a;ll d1,d3;};
int main(int argc,char**argv){ifstream f(argv[1]);vector<Spec>S;A a;while(f>>a[0]){for(int j=1;j<8;j++)f>>a[j];ll d1=1,d3=1;for(int j=2;j<=5;j++)d1*=a[1]-a[j];for(int j:{5,6,7})d3*=a[3]-a[j];S.push_back({a,abs(d1),abs(d3)});}ifstream g(argv[2]);ofstream out(argv[3]);ll m,delta,B,U;array<ll,5>aa,bb;aa[0]=0;aa[1]=1;bb[0]=bb[1]=1;array<int,6>y;
 uint64_t shapes=0,loops=0,coprime=0,lcmpass=0,normpass=0,pairs=0;
 while(g>>m>>delta>>B>>U){for(int i=2;i<5;i++)g>>aa[i]>>bb[i];for(int& x:y)g>>x;shapes++;vector<int>cs;ll maxM=0;for(int j=0;j<(int)S.size();j++)if(delta*S[j].d3%m==0){cs.push_back(j);maxM=max(maxM,6*S[j].d1);}assert(B*B<=2*maxM&&(B+1)*(B+1)>2*maxM);
  for(ll u=1;u<=U;u++)for(ll v=1;v*aa[4]<u*bb[4];v++){
   loops++;if(gcd(u,v)!=1)continue;coprime++;
   array<ll,5>D;for(int i=0;i<5;i++){D[i]=u*bb[i]-v*aa[i];assert(D[i]>0);}ll Lmax=B*D[4]/bb[4],L=1;bool ok=true;
   for(int i=0;i<5;i++){ll r=D[i]/gcd(D[i],bb[i]);ll z=L/gcd(L,r);if(z>Lmax/r){ok=false;break;}L=z*r;}
   if(!ok)continue;lcmpass++;array<ll,6>q{};ll sum=0,sq=0,gq=0;for(int i=0;i<5;i++){assert(L*bb[i]%D[i]==0);q[i+1]=L*bb[i]/D[i];sum+=q[i+1];sq+=q[i+1]*q[i+1];gq=gcd(gq,q[i+1]);}assert(gq==1&&q[5]<=B);ll d=gcd(6LL,sum),M=(36*sq-6*sum*sum)/(d*d);ll dp=6/d;assert((36*sq-6*sum*sum)%(d*d)==0);if(M>maxM)continue;bool pass=false;
   for(int j:cs)if(dp*S[j].d1%M==0){if(!pass)normpass++,pass=true;pairs++;out<<j<<' '<<M<<' '<<m;for(ll x:q)out<<' '<<(6*x-sum)/d;out<<'\n';}
  }
 }
 cerr<<"shapes "<<shapes<<" loops "<<loops<<" coprime "<<coprime<<" lcm "<<lcmpass<<" norm "<<normpass<<" pairs "<<pairs<<"\n";
}
