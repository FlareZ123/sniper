#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint32_t;
using Pair=pair<int,int>;
struct Path{U i,j;};
struct Constraint{U c,j;};
struct Solver{
 int n,m,M,k=5;vector<Pair> edges,initial,missing;int id[8][8]{},ii[28]{},jj[28]{};U graph;
 vector<vector<Path>> paths;int color[28]{},cm[1<<12]{};vector<int> seq;
 Solver(int n_,U g):n(n_),graph(g){
  for(int x=0;x<n;x++)for(int y=x+1;y<n;y++){id[x][y]=id[y][x]=edges.size();edges.push_back({x,y});}
  for(int e=0;e<(int)edges.size();e++){if(g>>e&1){ii[e]=initial.size();initial.push_back(edges[e]);}else{jj[e]=missing.size();missing.push_back(edges[e]);}}
  m=initial.size();M=missing.size();paths.resize(M);
  for(int a=0;a<M;a++){
   auto [x,y]=missing[a];
   function<void(int,int,U,U,U)> dfs=[&](int v,int h,U used,U I,U J){
    if(h==1){int e=id[v][y];if(g>>e&1)I|=1u<<ii[e];else J|=1u<<jj[e];paths[a].push_back({I,J});return;}
    for(int w=0;w<n;w++)if(w!=y&&!(used>>w&1)){int e=id[v][w];if(g>>e&1)dfs(w,h-1,used|(1u<<w),I|(1u<<ii[e]),J);else dfs(w,h-1,used|(1u<<w),I,J|(1u<<jj[e]));}
   };dfs(x,k,1u<<x,0,1u<<a);
  }
 }
 bool rel(){U A=0;while(true){bool p=false;for(int e=0;e<M;e++)if(!(A>>e&1)){
  U T=A|(1u<<e),inter=~0u;bool any=false;for(auto q:paths[e])if(!(q.j&~T)){any=true;inter&=q.i;if(!inter)break;}
  if(any&&!inter){A=T;p=true;}
 }if(!p)break;}return A==(1u<<M)-1;}
 static bool hit(const vector<Constraint>& C,U uc=0,U uj=0){
  if(C.empty())return true;int best=-1,score=100000;U ac=0,aj=0;
  for(int i=0;i<(int)C.size();i++){U a=C[i].c&~uc,b=C[i].j&~uj;int s=__builtin_popcount(a)*__builtin_popcount(b);if(!s)return false;if(s<score){score=s;best=i;ac=a;aj=b;if(s==1)break;}}
  for(U a=ac;a;a&=a-1){U c=a&-a;for(U b=aj;b;b&=b-1){U j=b&-b;vector<Constraint>D;D.reserve(C.size());for(auto z:C)if(!(z.c&c)||!(z.j&j))D.push_back(z);if(hit(D,uc|c,uj|j))return true;}}
  return false;
 }
 bool valid(int e,U A){U T=A|(1u<<e);vector<Constraint>C;for(auto q:paths[e])if(!(q.j&~T)){
  int c=cm[q.i];if(c<0)continue;if(!c)return true;C.push_back({(U)c,q.j});
 }if(C.empty())return false;return !hit(C);}
 bool exact(){cm[0]=0;for(U I=1;I<(1u<<m);I++){U b=I&-I;int p=cm[I^b],c=1<<color[__builtin_ctz(b)];cm[I]=p<0||(p&c)?-1:p|c;}
 U A=0;seq.clear();while(true){bool p=false;for(int e=0;e<M;e++)if(!(A>>e&1)&&valid(e,A)){A|=1u<<e;seq.push_back(e);p=true;}if(!p)break;}return A==(1u<<M)-1;}
 bool partitions(int i,int maxc,uint64_t &cnt){if(i==m){cnt++;return exact();}for(int c=0;c<=maxc+1;c++){color[i]=c;if(partitions(i+1,max(maxc,c),cnt))return true;}return false;}
 void print(){cout<<"edges";for(int i=0;i<m;i++)cout<<" "<<initial[i].first<<initial[i].second<<":"<<color[i]+1;cout<<" order";for(int e:seq)cout<<" "<<missing[e].first<<missing[e].second;cout<<endl;}
};
vector<Pair> edges(int n){vector<Pair>E;for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)E.push_back({x,y});return E;}
bool connected(int n,const vector<Pair>&E,U g){U S=1;while(true){U T=S;for(int i=0;i<(int)E.size();i++)if(g>>i&1){auto[x,y]=E[i];if((S>>x&1)||(S>>y&1))T|=(1u<<x)|(1u<<y);}if(S==T)break;S=T;}return S==(1u<<n)-1;}
bool eligible(int n,const vector<Pair>&E,U g){int d[8]{};for(int i=0;i<(int)E.size();i++)if(g>>i&1){auto[x,y]=E[i];d[x]++;d[y]++;}for(int x=0;x<n;x++)if(d[x]<2)return false;if(!connected(n,E,g))return false;for(int i=0;i<(int)E.size();i++)if((g>>i&1)&&!connected(n,E,g^(1u<<i)))return false;return true;}
void mark(int n,const vector<Pair>&E,U g,unordered_set<U>&seen){int id[8][8]{};for(int i=0;i<(int)E.size();i++){auto[x,y]=E[i];id[x][y]=id[y][x]=i;}vector<int>P(n);iota(P.begin(),P.end(),0);do{U h=0;for(int i=0;i<(int)E.size();i++)if(g>>i&1){auto[x,y]=E[i];h|=1u<<id[P[x]][P[y]];}seen.insert(h);}while(next_permutation(P.begin(),P.end()));}
void scan(int n,int m){auto E=edges(n);int M=E.size();unordered_set<U>seen;int classes=0,pass=0;uint64_t total=0;bool found=false;
 U g=(1u<<m)-1,lim=1u<<M;while(g<lim){if(!seen.count(g)&&eligible(n,E,g)){mark(n,E,g,seen);classes++;Solver S(n,g);if(S.rel()){pass++;uint64_t cnt=0;S.color[0]=0;bool yes=S.partitions(1,0,cnt);total+=cnt;cout<<"n="<<n<<" m="<<m<<" relaxed="<<pass<<" colorings="<<cnt<<" exact="<<yes<<endl;if(yes){S.print();found=true;}}}U x=g&-g,y=g+x;g=y|(((g^y)>>2)/x);}
 cout<<"SUMMARY n="<<n<<" m="<<m<<" classes="<<classes<<" relaxed="<<pass<<" colorings="<<total<<" found="<<found<<endl;
}
int main(){for(int m=7;m<=10;m++)scan(6,m);for(int m=8;m<=9;m++)scan(7,m);scan(8,9);}
