// Agent10, exact cover with preplaced complementary even pair.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Off=array<int,4>; using Pat=array<Off,6>;
struct Tile {array<int,8> cells; int type,center;};
struct Solver {
 int h,N; Pat p; vector<Tile> tiles; vector<vector<int>> inc; vector<char> occ; array<int,6> counts{}; vector<int> sol; long long nodes=0,cap; bool capped=false; int deepest=0;
 Solver(int h,Pat p,long long cap):h(h),N(48*h),p(p),inc(N),occ(N),cap(cap) {
  for(int t=0;t<6;t++) {int D=0;for(int a:p[t])D=max(D,abs(a));int maxC=N-1-D;for(int c=-maxC;c<=maxC;c+=2) {
   Tile q{{},t,c}; int j=0;for(int k=0;k<4;k++)for(int s:{-1,1}) {int L=(k<2?c:-c)+s*p[t][k];assert(L%2!=0&&abs(L)<N);q.cells[j++]=(L+N-1)/2;}
   sort(q.cells.begin(),q.cells.end()); if(adjacent_find(q.cells.begin(),q.cells.end())!=q.cells.end())continue;
   int id=tiles.size();tiles.push_back(q);for(int x:q.cells)inc[x].push_back(id);
  }}
 }
 bool ok(int id) {auto &t=tiles[id];if(counts[t.type]>=h)return false;for(int x:t.cells)if(occ[x])return false;return true;}
 void add(int id){auto&t=tiles[id];for(int x:t.cells){assert(!occ[x]);occ[x]=1;}counts[t.type]++;sol.push_back(id);}
 void del(int id){auto&t=tiles[id];assert(sol.back()==id);sol.pop_back();counts[t.type]--;for(int x:t.cells)occ[x]=0;}
 bool seed(int c0,int c3){for(auto [t,c]:{pair{0,c0},pair{3,c3}}){int id=-1;for(int i=0;i<(int)tiles.size();i++)if(tiles[i].type==t&&tiles[i].center==c){id=i;break;}if(id<0||!ok(id))return false;add(id);}return true;}
 bool dfs(){if(++nodes>cap){capped=true;return false;}deepest=max(deepest,(int)sol.size());if((int)sol.size()==6*h)return true;
  int x=-1,best=INT32_MAX;vector<int> choices;
  for(int i=0;i<N;i++)if(!occ[i]){int k=0;vector<int> u;for(int id:inc[i])if(ok(id)){u.push_back(id);if(++k>=best)break;}if(k==0)return false;if(k<best){best=k;x=i;choices=move(u);if(k==1)break;}}
  assert(x>=0);for(int id:choices){add(id);if(dfs())return true;del(id);if(capped)return false;}return false;
 }
 void print(){cout<<"h="<<h<<" nodes="<<nodes<<" deepest="<<deepest<<" counts=";for(int v:counts)cout<<v<<",";cout<<"\n";for(int id:sol){auto&t=tiles[id];cout<<t.type<<" "<<t.center<<"\n";}}
};
array<Off,3> side(int f0,int g0,int H0,int K0){int f1=(H0-g0-K0-f0)/2,g1=(H0-g0+K0+f0)/2;array<int,3>f{f0,f1,-f0-f1},g{g0,g1,-g0-g1};array<Off,3>p;for(int t=0;t<3;t++)p[t]={f[t],g[t],f[(t+1)%3]-g[(t+2)%3],g[(t+1)%3]+f[(t+2)%3]};return p;}
bool make(int a,int b,int r,Pat& p,int& c0,int& c3){int C1=r+6*a+4*b,C2=r+4*a+2*b,P1=3*r+12*a+8*b,P2=3*r+16*a+12*b;auto A=side(-2*a,-2*a-4*b,-C1-P1,-C1+P1),B=side(-2*b,-4*a-2*b,-C2-P2,-C2+P2);copy(A.begin(),A.end(),p.begin());copy(B.begin(),B.end(),p.begin()+3);c0=C1;c3=-C2;for(auto q:p){for(int&v:q)v=abs(v);sort(q.begin(),q.end());if(q[0]==0||adjacent_find(q.begin(),q.end())!=q.end())return false;}return true;}
int main(int argc,char**argv){int maxh=argc>1?atoi(argv[1]):7;long long cap=argc>2?atoll(argv[2]):100000;int B=argc>3?atoi(argv[3]):10;vector<array<int,4>> params;for(int a=1;a<=B;a++)for(int b=1;b<=B;b++)if((a+b)%2)for(int r=-8*(a+b)+1;r<=2*(a+b);r+=2){Pat p;int c0,c3;if(!make(a,b,r,p,c0,c3))continue;int D=0;for(auto q:p)for(int v:q)D=max(D,abs(v));if(D<31||D>=48*maxh-1)continue;params.push_back({D,a,b,r});}sort(params.begin(),params.end());cerr<<"params="<<params.size()<<"\n";long long tested=0,capped=0,total=0;int best=0;
 for(int h=3;h<=maxh;h+=2)for(auto [D,a,b,r]:params){if(D>=48*h-1)continue;Pat p;int c0,c3;assert(make(a,b,r,p,c0,c3));Solver S(h,p,cap);if(!S.seed(c0,c3))continue;tested++;if(S.dfs()){cout<<"SOLVED a="<<a<<" b="<<b<<" r="<<r<<" D="<<D<<"\n";S.print();return 0;}total+=S.nodes;capped+=S.capped;if(S.deepest>best){best=S.deepest;cerr<<"best="<<best<<" / "<<6*h<<" param="<<a<<","<<b<<","<<r<<" nodes="<<S.nodes<<"\n";}if(tested%100==0)cerr<<"h="<<h<<" tested="<<tested<<" capped="<<capped<<" nodes="<<total<<"\n";}
 cerr<<"done tested="<<tested<<" capped="<<capped<<" nodes="<<total<<"\n";
}
