// Normalize a nonparallel nonconcurrent triangle among bad units, r=10 one double.
#include <cstdint>
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdio>
#include <vector>
#include <map>
#include <set>
using namespace std;
constexpr int P=17,N=P*(P+1);
struct L{int a,b;};L lines[N];int inter[N][N],inv[P];uint32_t masks[N];vector<int> chosen,cand;long long nodes=0;map<int,long long> totals,extensions;set<vector<int>> sol;
void dfs(int pos){nodes++;if(chosen.size()>=5){totals[chosen.size()]++;vector<int> c=chosen;sort(c.begin(),c.end());sol.insert(c);}if(chosen.size()==9||chosen.size()+cand.size()-pos<5)return;for(int z=pos;z<(int)cand.size();z++){int i=cand[z];bool ok=true;uint32_t m=0;vector<pair<int,uint32_t>> changed;for(int j:chosen)if(inter[i][j]>=0){m|=1u<<inter[i][j];auto old=masks[j],now=old|(1u<<inter[j][i]);if(__builtin_popcount(now)>3){ok=false;break;}if(now!=old){changed.push_back({j,old});masks[j]=now;}}if(ok&&__builtin_popcount(m)<=3){masks[i]=m;chosen.push_back(i);dfs(z+1);chosen.pop_back();}for(auto [j,old]:changed)masks[j]=old;}}
long long checkgoods(const vector<int>& bad,const vector<int>& goods,vector<uint32_t>& ms,int pos,int left){if(!left)return 1;if((int)goods.size()-pos<left)return 0;long long r=0;for(int z=pos;z<=(int)goods.size()-left;z++){int i=goods[z];auto m2=ms;bool ok=true;for(int k=0;k<(int)bad.size();k++){int j=bad[k];if(inter[j][i]>=0){m2[k]|=1u<<inter[j][i];if(__builtin_popcount(m2[k])>3){ok=false;break;}}}if(ok)r+=checkgoods(bad,goods,m2,z+1,left-1);}return r;}
int main(){for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1)inv[i]=j;for(int i=0;i<N;i++)lines[i]={i/P,i%P};for(int i=0;i<N;i++)for(int j=0;j<N;j++){auto [a,b]=lines[i];auto [c,d]=lines[j];if(a==c)inter[i][j]=-1;else if(a==P)inter[i][j]=(d+P-c*b%P)%P;else if(c==P)inter[i][j]=d;else inter[i][j]=((d+P-b)*inv[(c+P-a)%P])%P;}
vector<int> tri={0,P*P,P+1};for(int i:tri)for(int j:tri)if(inter[i][j]>=0)masks[i]|=1u<<inter[i][j];array<uint32_t,3> base;for(int j=0;j<3;j++)base[j]=masks[tri[j]];
vector<uint32_t> allowed[3];for(int j=0;j<3;j++){allowed[j].push_back(base[j]);for(int x=0;x<P;x++)if(!(base[j]>>x&1))allowed[j].push_back(base[j]|(1u<<x));}
int maxcand=0;for(auto a:allowed[0])for(auto b:allowed[1])for(auto c:allowed[2]){array<uint32_t,3> s={a,b,c};cand.clear();for(int i=0;i<N;i++){if(find(tri.begin(),tri.end(),i)!=tri.end())continue;bool ok=true;for(int j=0;j<3;j++)if(inter[tri[j]][i]>=0&&!(s[j]>>inter[tri[j]][i]&1)){ok=false;break;}if(ok)cand.push_back(i);}maxcand=max(maxcand,(int)cand.size());if(cand.size()<2)continue;chosen=tri;for(int j=0;j<3;j++)masks[tri[j]]=base[j];dfs(0);}
printf("nodes %lld maxcand %d unique %zu\n",nodes,maxcand,sol.size());map<int,int> sizes;for(auto &v:sol)sizes[v.size()]++;for(auto [k,v]:sizes)printf("bad %d unique %d\n",k,v);
int sample=0;for(const auto &v:sol){int b=v.size(),g=9-b;vector<uint32_t> orig(b);for(int k=0;k<b;k++)for(int j:v)if(inter[v[k]][j]>=0)orig[k]|=1u<<inter[v[k]][j];vector<int> eligible;
for(int i=0;i<N;i++){if(find(v.begin(),v.end(),i)!=v.end())continue;bool ok=true;for(int k=0;k<b;k++)if(inter[v[k]][i]>=0&&__builtin_popcount(orig[k]|(1u<<inter[v[k]][i]))>3){ok=false;break;}if(ok)eligible.push_back(i);}
for(int d:eligible){auto ms=orig;for(int k=0;k<b;k++)if(inter[v[k]][d]>=0)ms[k]|=1u<<inter[v[k]][d];vector<int> goods;
 for(int i:eligible){if(i==d)continue;uint32_t m=0;bool ok=true;for(int k=0;k<b;k++)if(inter[i][v[k]]>=0){m|=1u<<inter[i][v[k]];if(__builtin_popcount(ms[k]|(1u<<inter[v[k]][i]))>3){ok=false;break;}}if(!ok)continue;if(inter[i][d]>=0)m|=1u<<inter[i][d];if(__builtin_popcount(m)>=6)goods.push_back(i);}
 if((int)goods.size()<g)continue;long long a=checkgoods(v,goods,ms,0,g);if(a&&sample<20){sample++;printf("EXT bad");for(int i:v)printf(" %d",i);printf(" double %d goods %zu choices %lld\n",d,goods.size(),a);}extensions[b]+=a;
}}
for(auto [k,v]:extensions){printf("extensions bad %d count %lld\n",k,v);assert(v==0);}assert(nodes==134641&&maxcand==9&&sol.size()==5772);puts("PASS zero extensions");}
