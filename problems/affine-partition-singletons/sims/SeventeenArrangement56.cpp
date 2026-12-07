// Exact F17 bad-family geometry: g++ -O3 -std=c++17
#include <cstdint>
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdio>
#include <vector>
#include <map>
using namespace std;
constexpr int P=17,N=P*(P+1);
struct L{int a,b;};L lines[N];int inter[N][N];
int inv[P];uint32_t masks[N];vector<int> chosen,cand;long long nodes=0;map<int,long long> totals; map<vector<int>,int> sol;
void dfs(int pos){nodes++;if(chosen.size()>=7){totals[chosen.size()]++;vector<int> c=chosen;sort(c.begin(),c.end());sol[c]++;}if(chosen.size()==10||chosen.size()+cand.size()-pos<7)return;for(int z=pos;z<(int)cand.size();z++){int i=cand[z];bool ok=true;uint32_t m=0;vector<pair<int,uint32_t>> changed;for(int j:chosen)if(inter[i][j]>=0){m|=1u<<inter[i][j];auto old=masks[j],now=old|(1u<<inter[j][i]);if(__builtin_popcount(now)>3){ok=false;break;}if(now!=old){changed.push_back({j,old});masks[j]=now;}}if(ok&&__builtin_popcount(m)<=3){masks[i]=m;chosen.push_back(i);dfs(z+1);chosen.pop_back();}for(auto [j,old]:changed)masks[j]=old;}}
int main(){for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1)inv[i]=j;for(int i=0;i<N;i++)lines[i]={i/P,i%P};for(int i=0;i<N;i++)for(int j=0;j<N;j++){auto [a,b]=lines[i];auto [c,d]=lines[j];if(a==c)inter[i][j]=-1;else if(a==P)inter[i][j]=(d+P-c*b%P)%P;else if(c==P)inter[i][j]=d;else inter[i][j]=((d+P-b)*inv[(c+P-a)%P])%P;}
vector<int> tri={0,P*P,P+1};for(int i:tri)for(int j:tri)if(inter[i][j]>=0)masks[i]|=1u<<inter[i][j];array<uint32_t,3> base;for(int j=0;j<3;j++)base[j]=masks[tri[j]];
vector<uint32_t> allowed[3];for(int j=0;j<3;j++){allowed[j].push_back(base[j]);for(int x=0;x<P;x++)if(!(base[j]>>x&1))allowed[j].push_back(base[j]|(1u<<x));}
int maxcand=0;for(auto a:allowed[0])for(auto b:allowed[1])for(auto c:allowed[2]){array<uint32_t,3> s={a,b,c};cand.clear();for(int i=0;i<N;i++){if(find(tri.begin(),tri.end(),i)!=tri.end())continue;bool ok=true;for(int j=0;j<3;j++)if(inter[tri[j]][i]>=0&&!(s[j]>>inter[tri[j]][i]&1)){ok=false;break;}if(ok)cand.push_back(i);}maxcand=max(maxcand,(int)cand.size());if(cand.size()<4)continue;chosen=tri;for(int j=0;j<3;j++)masks[tri[j]]=base[j];dfs(0);}
assert(nodes==115019&&maxcand==9&&sol.size()==738&&totals[7]==3939&&totals[8]==39&&totals.size()==2);
for(auto [v,n]:sol){int b=v.size(),g=10-b;vector<int> eligible;uint32_t orig[N]={};for(int i:v)for(int j:v)if(inter[i][j]>=0)orig[i]|=1u<<inter[i][j];for(int i=0;i<N;i++){if(find(v.begin(),v.end(),i)!=v.end())continue;uint32_t m=0;bool ok=true;for(int j:v)if(inter[i][j]>=0){m|=1u<<inter[i][j];if(__builtin_popcount(orig[j]|(1u<<inter[j][i]))>3){ok=false;break;}}if(ok&&__builtin_popcount(m)>=7)eligible.push_back(i);}assert((int)eligible.size()<g);}
printf("F17 GEOMETRY PASS: 115019 nodes, 738 distinct bad arrangements, zero extensions\n");}
