#include <array>
#include <vector>
#include <iostream>
#include <cassert>
#include <algorithm>
#include <numeric>
using namespace std;
using I=long long;
struct Row { I den; vector<I> a; I c; int ord, last; };
struct Case {
 int id,d,r; vector<Row> R; vector<vector<int>> group; vector<int>x;
 array<array<int,11>,2> rem{{{1,3,5,6,5,3,1,0,0,0,0},{1,4,9,15,20,22,20,15,9,4,1}}};
 long long nodes=0, s4=0, full=0;
 bool exact(int j,int &v) {const auto &w=R[j];I u=w.c;for(int k=0;k<=w.last;k++)u+=w.a[k]*x[k];if(u%w.den)return false;u/=w.den;if(u<0 || u>(w.ord?10:6))return false;v=(int)u;return true;}
 bool bound(int j,int depth) {const auto&w=R[j];I lo=w.c,hi=w.c;for(int k=0;k<d;k++){if(k<depth){lo+=w.a[k]*x[k];hi+=w.a[k]*x[k];}else{I b=w.a[k]*(k<r?6:10);lo+=min<I>(0,b);hi+=max<I>(0,b);}}return hi>=0&&lo<=w.den*(w.ord?10:6);}
 void dfs(int depth) {
   ++nodes;if(depth==r)++s4;
   if(depth==d){++full;cout<<"solution "<<id;for(int y:x)cout<<' '<<y;cout<<'\n';return;}
   for(int v=0;v<=(depth<r?6:10);v++){
     x[depth]=v;vector<pair<int,int>> undo;bool ok=true;
     for(int j:group[depth+1]){int z;if(!exact(j,z)||rem[R[j].ord][z]==0){ok=false;break;}--rem[R[j].ord][z];undo.emplace_back(R[j].ord,z);}
     if(ok){for(int j=0;j<144;j++)if(R[j].last>depth&&!bound(j,depth+1)){ok=false;break;}}
     if(ok)dfs(depth+1);
     for(auto [o,z]:undo)++rem[o][z];
   }
 }
 void run(){group.resize(d+1);x.resize(d);for(int j=0;j<144;j++)group[R[j].last+1].push_back(j);bool ok=true;for(int j:group[0]){int v;if(!exact(j,v)||rem[R[j].ord][v]==0){ok=false;break;}--rem[R[j].ord][v];}if(ok)dfs(0);cout<<"case "<<id<<" nodes "<<nodes<<" s4 "<<s4<<" full "<<full<<'\n';}
};
int main(){int t;cin>>t;for(int s=0;s<t;s++){Case c;cin>>c.id>>c.d>>c.r;for(int i=0;i<144;i++){Row row;cin>>row.den;assert(row.den>0&&row.den<100000000);row.last=-1;row.ord=(i>=24);for(int k=0;k<c.d;k++){I v;cin>>v;assert(abs(v)<100000000);row.a.push_back(v);if(v)row.last=k;}cin>>row.c;assert(abs(row.c)<100000000);c.R.push_back(row);}c.run();}}
