#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;
using U=unsigned;
struct Result{int z,zir,ZIR,upper;bool pair;};
Result analyze(const vector<U>& N){
 int n=N.size();U all=(1u<<n)-1;array<U,256>C{};
 for(int s=all;s>=0;--s){C[s]=s;U b=s;while(b){U bit=b&-b;b-=bit;U w=N[__builtin_ctz(bit)]&~s;if(w && !(w&(w-1))){C[s]=C[s|w];break;}}}
 auto irr=[&](U s){U b=s;while(b){U bit=b&-b;b-=bit;if(C[s^bit]&bit)return false;}return true;};
 Result r{n,n,0,0,false};
 for(U s=0;s<=all;s++)if(C[s]==all)r.z=min(r.z,__builtin_popcount(s));
 if(r.z<3)return r;
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){
  U s=(1u<<a)|(1u<<b);if(!irr(s))continue;bool maximal=true;U t=all^s;
  while(t){U bit=t&-t;t-=bit;if(irr(s|bit)){maximal=false;break;}}
  if(maximal)r.pair=true;
 }
 if(!r.pair)return r;
 for(U s=0;s<=all;s++)if(irr(s)){int k=__builtin_popcount(s);r.ZIR=max(r.ZIR,k);if(C[s]==all)r.upper=max(r.upper,k);bool maximal=true;U t=all^s;while(t){U bit=t&-t;t-=bit;if(irr(s|bit)){maximal=false;break;}}if(maximal)r.zir=min(r.zir,k);}
 assert(r.zir==2);return r;
}
void run(int n){vector<pair<int,int>> E;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)E.emplace_back(u,v);uint64_t total=0,pairs=0,tight=0;int maxgap=-1;U all=(1u<<n)-1;
 for(U mask=0;mask<(1u<<E.size());mask++){
  vector<U>N(n);U b=mask;while(b){U bit=b&-b;b-=bit;auto [u,v]=E[__builtin_ctz(bit)];N[u]|=1u<<v;N[v]|=1u<<u;}
  bool okay=true;for(U x:N)if(__builtin_popcount(x)<2){okay=false;break;}if(!okay)continue;
  U reach=1;while(true){U r=reach,t=reach;while(t){U bit=t&-t;t-=bit;r|=N[__builtin_ctz(bit)];}if(r==reach)break;reach=r;}if(reach!=all)continue;
  total++;Result r=analyze(N);if(!r.pair)continue;pairs++;maxgap=max(maxgap,r.ZIR-r.z);if(r.ZIR==r.z+1)tight++;if(r.ZIR>r.z+1){cerr<<"FAIL n="<<n<<" mask="<<mask<<" Z="<<r.z<<" ZIR="<<r.ZIR<<" upper="<<r.upper<<"\n";abort();}
 }
 cout<<"n="<<n<<" connected min degree>=2="<<total<<" maximal pairs Z>=3="<<pairs<<" tight="<<tight<<" maxgap="<<maxgap<<endl;
}
int main(){for(int n=3;n<=7;n++)run(n);for(int l=1;l<=2;l++){
 int n=6+l;vector<U>N(n);auto add=[&](int a,int b){N[a]|=1u<<b;N[b]|=1u<<a;};add(0,1);add(1,2);add(2,0);add(3,4);add(4,5);add(5,3);int p=0;for(int i=6;i<n;i++){add(p,i);p=i;}add(p,3);Result r=analyze(N);cout<<"barbell l="<<l<<" Z="<<r.z<<" zir="<<r.zir<<" ZIR="<<r.ZIR<<" upper="<<r.upper<<" maximalpair="<<r.pair<<endl;if(r.pair)assert(r.ZIR<=r.z+1);}
}
