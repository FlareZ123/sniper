#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <set>
#include <vector>
using namespace std;using G=array<int,7>;
int pc(int x){return __builtin_popcount((unsigned)x);}int low(int x){return __builtin_ctz((unsigned)x);}
int canon(G g){vector<int>p;for(int d=2;d<=3;++d)for(int i=0;i<7;++i)if(pc(g[i])==d)p.push_back(i);int k=0;while(k<7&&pc(g[p[k]])==2)++k;int best=(1<<21);do{do{int c=0;for(int i=1;i<7;++i)for(int j=0;j<i;++j)c=2*c+((g[p[i]]>>p[j])&1);best=min(best,c);}while(next_permutation(p.begin()+k,p.end()));}while(next_permutation(p.begin(),p.begin()+k));return best;}
bool stable(G g){int reach=1,old=0;while(reach!=old){old=reach;for(int i=0;i<7;++i)if(reach>>i&1)reach|=g[i];}if(reach!=127)return false;int r[128]={},cl[128]={1};for(int m=1;m<128;++m){int v=low(m),s=m^(1<<v);cl[m]=cl[s]&&!(s&~g[v]);int N=s&g[v];for(int t=N;;t=(t-1)&N){if(cl[t])r[m]=max(r[m],pc(t)+r[s^t]);if(!t)break;}}if(r[127]!=3)return false;for(int i=0;i<7;++i)if(r[127^(1<<i)]!=3)return false;return true;}
int main(){set<int> want,got;G a;while(cin>>a[0]){for(int i=1;i<7;++i)cin>>a[i];assert(stable(a));assert(want.insert(canon(a)).second);}int count=0;for(int e=0;e<(1<<21);++e){G g{};int b=0;for(int i=1;i<7;++i)for(int j=0;j<i;++j,++b)if(e>>b&1){g[i]|=1<<j;g[j]|=1<<i;}bool ok=true;for(int x:g)if(pc(x)<2||pc(x)>3)ok=false;if(ok&&stable(g)){++count;got.insert(canon(g));}}assert(count==9390&&got==want&&got.size()==7);cout<<"stable labelled bases "<<count<<", canonical classes "<<got.size()<<"\n";}
