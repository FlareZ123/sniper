// g++ -O3 -std=c++17 minimum-census-agent68.cpp -o census && ./census
#include <array>
#include <cassert>
#include <cstdio>
#include <vector>
using namespace std;using Mask=unsigned;
int n,r,D,L,R;Mask U;vector<Mask> aa,pred,rows,valid,allr;
long long tested,nored,survive;bool bip;
int pc(Mask x){return __builtin_popcount(x);}int ctz(Mask x){return __builtin_ctz(x);}
Mask reach(Mask s){if(!s)return 0;Mask f=s&-s,t=f;while(f){Mask b=f&-f;f^=b;Mask k=aa[ctz(b)]&s&~t;t|=k;f|=k;}return t;}
bool compge(Mask s,int k){while(pc(s)>=k){Mask t=reach(s);if(pc(t)>=k)return true;s^=t;}return false;}
bool longcycle(){for(Mask s=1;s<=U;++s){if(pc(s)<=r+2)continue;bool cyc=true;for(Mask t=s;t;t&=t-1){int v=ctz(t);if(pc(aa[v]&s)!=2){cyc=false;break;}}if(cyc&&reach(s)==s)return true;}return false;}
bool gap(){for(Mask s:allr){if(reach(s)!=s)continue;Mask t=s;for(Mask u=s;u;u&=u-1)t|=aa[ctz(u)];if(compge(U^t,r))return true;}return false;}
void check(){++tested;if(reach(U)!=U)return;for(int v=0;v<n;++v)if(!compge(U&~((1u<<v)|aa[v]),r))return;++nored;if(!gap()&&!longcycle())++survive;}
void posets(int i){if(i==n){check();return;}Mask W=(1u<<i)-1,available=W;for(int j=0;j<i;++j)if(pc(aa[j])==D)available^=1u<<j;
 for(Mask s=available;;s=(s-1)&available){if(pc(s)<=D){bool down=true;for(Mask t=s;t;t&=t-1)if(pred[ctz(t)]&~s){down=false;break;}if(down){pred[i]=aa[i]=s;for(Mask t=s;t;t&=t-1)aa[ctz(t)]|=1u<<i;posets(i+1);for(Mask t=s;t;t&=t-1)aa[ctz(t)]^=1u<<i;}}
 if(!s)break;}aa[i]=pred[i]=0;}
void rowdfs(int i,int first,array<int,16>&deg){if(i==L){for(int j=0;j<R;++j)if(!deg[j])return;aa.assign(n,0);for(int x=0;x<L;++x){aa[x]=rows[x]<<L;for(Mask t=rows[x];t;t&=t-1)aa[L+ctz(t)]|=1u<<x;}check();return;}
 for(int k=first;k<(int)valid.size();++k){Mask s=valid[k];bool ok=true;for(Mask t=s;t;t&=t-1)if(deg[ctz(t)]>=D){ok=false;break;}if(!ok)continue;rows.push_back(s);for(Mask t=s;t;t&=t-1)++deg[ctz(t)];rowdfs(i+1,k,deg);for(Mask t=s;t;t&=t-1)--deg[ctz(t)];rows.pop_back();}}
void init(int N,int RR){n=N;r=RR;D=n-r-1;U=(1u<<n)-1;aa.assign(n,0);pred.assign(n,0);allr.clear();for(Mask s=1;s<=U;++s)if(pc(s)==r)allr.push_back(s);tested=nored=survive=0;}
void report(){printf("n=%d r=%d tested=%lld noReducer=%lld survivors=%lld\n",n,r,tested,nored,survive);assert(survive==0);}
int main(){init(7,3);posets(0);report();assert(tested==24322&&nored==572);
 init(8,3);posets(0);report();assert(tested==1004886&&nored==64916);
 init(9,5);for(L=2;L<=n/2;++L){R=n-L;valid.clear();for(Mask s=1;s<(1u<<R);++s)if(pc(s)<=D)valid.push_back(s);array<int,16>deg{};rowdfs(0,0,deg);}report();assert(tested==10465&&nored==90);}
