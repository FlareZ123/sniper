#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int P=1000003,D=24;
using Vec=array<int,D>;
int norm(long long x){x%=P;return x<0?x+P:x;}
int first(const Vec&v){for(int i=0;i<D;i++)if(v[i])return i;return -1;}
int main(){
 vector<int> inv(P);inv[1]=1;for(int a=2;a<P;a++)inv[a]=norm(-1LL*(P/a)*inv[P%a]);
 for(int a=1;a<P;a++)assert(norm(1LL*a*inv[a])==1);
 vector<Vec> R; long long t;
 while(cin>>t){Vec v;v[0]=norm(t);for(int i=1;i<D;i++){cin>>t;assert(cin);v[i]=norm(t);}int k=first(v);assert(k>=0);int c=inv[v[k]];for(auto &u:v)u=norm(1LL*u*c);R.push_back(v);}
 assert(R.size()==5040);sort(R.begin(),R.end());assert(unique(R.begin(),R.end())==R.end());
 int mx=0,zeros=0;vector<uint64_t> hashes;hashes.reserve(R.size()-1);
 for(size_t i=0;i<R.size();i++){
  const Vec &u=R[i];int k=first(u);hashes.clear();
  for(size_t j=0;j<R.size();j++)if(i!=j){
   Vec v;int c=R[j][k];for(int h=0;h<D;h++)v[h]=norm(R[j][h]-1LL*c*u[h]);
   int l=first(v);if(l<0){zeros++;continue;}int b=inv[v[l]];
   // Equality of quotient projective directions implies equal hash;
   // any collisions only increase the reported maximum group size.
   uint64_t H=0;for(int h=l;h<D;h++)H=H*10000019u+(uint64_t)norm(1LL*v[h]*b);
   hashes.push_back(H);
  }
  sort(hashes.begin(),hashes.end());int run=0;uint64_t prev=0;
  for(auto h:hashes){run=(run>0&&h==prev)?run+1:1;prev=h;mx=max(mx,run);}
 }
 assert(zeros==0);cout<<"N="<<R.size()<<" maximum quotient hash group="<<mx<<" (plane max <= "<<mx+1<<")\n";
 assert(mx<6);
}
