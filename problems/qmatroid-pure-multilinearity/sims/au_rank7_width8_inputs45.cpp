#define A45_NO_GENERAL_MAIN
#include "au_rank7_width8_all_geometry45.cpp"
// Generate ALL projected dual pencils and ALL relative scalar-label orbits,
// without importing the earlier capacity/two-space/partial-spread census.
vector<pair<int,int>> goodAB[16];int aa[16],bb[16];vector<array<int,8>> duals;
bool independent(int z,int a,int b,int c){int v[4]={z,a,b,c},mask=0;for(int i=1;i<16;i++){int x=0;for(int j=0;j<4;j++)if(i>>j&1)x^=v[j];mask|=1<<x;}return mask==65534;}
int lastC(int z,int a,int b){return fm(fpower(8,14),z^fm(2,a)^fm(4,b));}
void extend(int k){if(k==4){array<int,8> v;for(int j=0;j<4;j++){v[j]=aa[1<<j];v[4+j]=bb[1<<j];}duals.push_back(v);return;}int n=1<<k;for(auto [a,b]:goodAB[n]){bool ok=1;for(int x=0;x<n;x++){int z=n+x,u=a^aa[x],v=b^bb[x];if(!independent(z,u,v,lastC(z,u,v))){ok=0;break;}}if(!ok)continue;for(int x=0;x<n;x++){aa[n+x]=a^aa[x];bb[n+x]=b^bb[x];}extend(k+1);}}
using Tau=array<int,16>;
Tau tauTransform(const Tau&t,int a,int i,int j){Tau v;for(int p=0;p<16;p++)v[p]=fpower(fm(t[fm(a,fpower(p,1<<i))],fpower(t[a],14)),1<<j);return v;}
int main(){init();for(int z=1;z<16;z++)for(int a=0;a<16;a++)for(int b=0;b<16;b++)if(independent(z,a,b,lastC(z,a,b)))goodAB[z].push_back({a,b});extend(0);assert(duals.size()==2723);set<Tau> all,done;for(M t:G)if(ev[t][1]==1){Tau v;copy(ev[t],ev[t]+16,v.begin());all.insert(v);}assert(all.size()==1344);int ai=0;for(const Tau&t:all)if(!done.count(t)){set<Tau> orbit;for(int a=1;a<16;a++)for(int i=0;i<4;i++)for(int j=0;j<4;j++)orbit.insert(tauTransform(t,a,i,j));for(auto&v:orbit){assert(all.count(v));done.insert(v);}ai++;for(size_t z=0;z<duals.size();z++){cout<<"SURV align="<<ai<<" l="<<z<<" cols=";for(int x:duals[z])cout<<x<<",";cout<<"\n";}cout<<"ALIGN "<<ai<<" orbit="<<orbit.size()<<" columns="<<t[1]<<","<<t[2]<<","<<t[4]<<","<<t[8]<<"\n";}assert(ai==9&&all==done);}
