// Exact necessary-condition search for size-48 dominating sets of M_5.
// g++ -O3 -std=c++17 high4.cpp -o high4 && ./high4
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <set>
#include <cstdint>
using namespace std;
struct Bits {array<uint64_t,4>a{};void set(int x){a[x>>6]|=1ull<<(x&63);}void clear(int x){a[x>>6]&=~(1ull<<(x&63));}int count()const{int s=0;for(auto u:a)s+=__builtin_popcountll(u);return s;}bool has(int x)const{return (a[x>>6]>>(x&63))&1;}bool intersects(Bits b)const{for(int j=0;j<4;j++)if(a[j]&b.a[j])return true;return false;}Bits operator|(Bits b)const{for(int j=0;j<4;j++)b.a[j]|=a[j];return b;}};
struct Block{int u,v;Bits e,d,c;};struct Half{int u,v;Bits d;};
vector<int> masks;array<int,512> idx;array<vector<int>,252> nb;array<Bits,252> closed;vector<Block> blocks;vector<Half> halves;int mapE[252][252];vector<int> reps,cur;
struct Profile{int n3,n5,n11,g,l1;};vector<Profile> profiles;
int T,goal,halfgoal;bool coarse;uint64_t nodes[7],hnodes[7];
int linkslack(Bits D,Bits O){
 int mc[2][512]={},oc[2][512]={};
 for(int u=0;u<252;u++)if(D.has(u)||O.has(u)){int m=masks[u%126];for(int j=0;j<9;j++)if(m>>j&1){mc[u/126][m^(1<<j)]+=D.has(u);oc[u/126][m^(1<<j)]+=O.has(u);}}
 int s=0;for(int a=0;a<2;a++)for(int x=0;x<512;x++){int m=mc[a][x],o=oc[a][x];if(!m&&!o)continue;int z=999;for(int k=m;k<=6;k++){int q=o+((o^k)&1);if(q<=6)z=min(z,k*(k-2)+q);}s+=z;}return s;
}
struct Ex{int u,h;bool partner;};
bool possible(Bits D,Bits E,Bits F){
 if(D.intersects(E)||D.intersects(F)||E.intersects(F))return false;
 if(coarse)return 2*E.count()+linkslack(Bits{},E)<=24;
 Bits O=E;int selected_adj=0,high=0,mandatory=0;vector<Ex> ex;
 for(int u=0;u<252;u++){
  int h=0;for(int v:nb[u])h+=D.has(v);
  if(D.has(u)){if(h>1)return false;if(h==1){selected_adj++;O.set(u);}continue;}
  if(E.has(u)){if(h!=4)return false;continue;}
  if(F.has(u)&&h>3)return false;
  if(h>=2){O.set(u);ex.push_back({u,h,F.has(u)});}
  if(h>=3)high++;
  if(h==5||(F.has(u)&&h>=3))mandatory++;
 }
 for(auto f:profiles){
  if(selected_adj>f.n11||mandatory>f.n3+f.n5)continue;
  auto dfs=[&](auto&&self,int at,int a,int b,Bits OO,int H,int M)->bool{
   if(!M&&H<=T-E.count()&&OO.count()<=T+f.g+f.n11&&linkslack(D,OO)<=f.l1)return true;
   if(a+b==0)return false;
   for(int i=at;i<(int)ex.size();i++){
    auto [u,h,partner]=ex[i];Bits X=OO;X.clear(u);int m=(h==5||(partner&&h>=3));
    if(a&&h<=3&&self(self,i+1,a-1,b,X,H-(h>=3),M-m))return true;
    if(b&&!partner&&self(self,i+1,a,b-1,X,H-(h>=3),M-m))return true;
   }return false;
  };
  if(dfs(dfs,0,f.n3,f.n5,O,high,mandatory))return true;
 }return false;
}
void extend(Bits D,Bits E,Bits F,int at,int depth){
 if(depth==halfgoal)return;
 for(int i=at;i<(int)halves.size();i++){
  auto a=halves[i];if(E.has(a.u)||E.has(a.v)||D.has(a.u)||D.has(a.v)||F.has(a.u))continue;
  Bits D1=D|a.d,E1=E,F1=F;E1.set(a.u);F1.set(a.v);
  if(!possible(D1,E1,F1))continue;
  hnodes[depth+1]++;extend(D1,E1,F1,i+1,depth+1);
 }
}
void rec(Bits D,Bits C,Bits E,const vector<int>& opts){
 int depth=cur.size();if(6*D.count()-C.count()>36||!possible(D,E,Bits{}))return;nodes[depth]++;
 if(depth==goal){if(halfgoal)extend(D,E,Bits{},0,0);return;}
 for(int j=0;j<(int)opts.size();j++){
  int i=opts[j];auto&x=blocks[i];if(E.intersects(x.e)||D.intersects(x.e)||E.intersects(x.d))continue;
  vector<int> rest;for(int k=j+1;k<(int)opts.size();k++){auto&y=blocks[opts[k]];if(!x.e.intersects(y.e)&&!x.d.intersects(y.e)&&!x.e.intersects(y.d))rest.push_back(opts[k]);}
  cur.push_back(i);rec(D|x.d,C|x.c,E|x.e,rest);cur.pop_back();
 }
}
void run(int t,int g,int half,bool simple,bool c){
 T=t;goal=g;halfgoal=half;coarse=c;profiles.clear();fill(nodes,nodes+7,0);fill(hnodes,hnodes+7,0);
 for(int n3=0;6*n3<=24-2*T;n3++)for(int n5=0;6*n3+4*n5<=24-2*T;n5++)for(int n11=0;6*n3+4*n5+2*n11<=24-2*T;n11+=2){int L=24-2*T-6*n3-4*n5-2*n11,G=36-3*T-2*n3-4*n5-n11;if(G>=0&&(!simple||n3+n5+n11==0))profiles.push_back({n3,n5,n11,G,L});}
 auto&r=blocks[0];for(int j:reps){auto&x=blocks[j];cur={0,j};vector<int> opts;for(int i=1;i<(int)blocks.size();i++)if(i!=j){auto&t=blocks[i];if(!r.e.intersects(t.e)&&!r.d.intersects(t.e)&&!r.e.intersects(t.d)&&!x.e.intersects(t.e)&&!x.d.intersects(t.e)&&!x.e.intersects(t.d))opts.push_back(i);}rec(r.d|x.d,r.c|x.c,r.e|x.e,opts);}
 cout<<"T="<<T<<" paired="<<goal<<" simple="<<simple<<" coarse="<<coarse<<" nodes:";for(int k=2;k<=goal;k++)cout<<" "<<nodes[k];cout<<" halves:";for(int k=1;k<=halfgoal;k++)cout<<" "<<hnodes[k];cout<<"\n";
}
int main(){
 for(int x=0;x<512;x++)if(__builtin_popcount(x)==4){idx[x]=masks.size();masks.push_back(x);}
 for(int i=0;i<252;i++){closed[i].set(i);for(int j=(1-i/126)*126;j<(2-i/126)*126;j++)if(!(masks[i%126]&masks[j%126])){nb[i].push_back(j);closed[i].set(j);}}
 for(int u=0;u<126;u++)for(int v:nb[u]){Block b{u,v};b.e.set(u);b.e.set(v);for(int x:nb[u])if(x!=v)b.d.set(x);for(int x:nb[v])if(x!=u)b.d.set(x);for(int x=0;x<252;x++)if(b.d.has(x))b.c=b.c|closed[x];if(b.d.count()!=8||b.c.count()!=42)return 2;mapE[u][v]=mapE[v][u]=blocks.size();blocks.push_back(b);}
 for(int u=0;u<252;u++)for(int v:nb[u]){Half h{u,v};for(int w:nb[u])if(w!=v)h.d.set(w);halves.push_back(h);}
 vector<int>a,b;int c=-1;for(int i=0;i<9;i++)if(masks[blocks[0].u]&1<<i)a.push_back(i);else if(masks[blocks[0].v%126]&1<<i)b.push_back(i);else c=i;
 set<int> seen;for(int j=1;j<(int)blocks.size();j++){
  if(seen.count(j))continue;auto&x=blocks[j];auto&r=blocks[0];if(x.e.intersects(r.e)||x.e.intersects(r.d)||x.d.intersects(r.e))continue;
  reps.push_back(j);vector<int> pa=a,pb=b;
  do{do{for(int sw=0;sw<2;sw++){
   int perm[9];perm[c]=c;for(int i=0;i<4;i++){perm[a[i]]=sw?pb[i]:pa[i];perm[b[i]]=sw?pa[i]:pb[i];}
   auto tr=[&](int u){int m=0;for(int i=0;i<9;i++)if(masks[u%126]&1<<i)m|=1<<perm[i];return ((u/126)^sw)*126+idx[m];};seen.insert(mapE[tr(x.u)][tr(x.v)]);
  }}while(next_permutation(pb.begin(),pb.end()));}while(next_permutation(pa.begin(),pa.end()));
 }
 cout<<"blocks="<<blocks.size()<<" halfblocks="<<halves.size()<<" root-orbits="<<reps.size()<<" represented="<<seen.size()<<"\n";
 run(10,5,0,false,true);if(nodes[5])return 3;
 run(9,4,0,true,false);if(nodes[4])return 4;
 run(8,4,0,false,false);if(nodes[4])return 5;
 run(8,3,1,true,false);if(hnodes[1])return 6;
}
