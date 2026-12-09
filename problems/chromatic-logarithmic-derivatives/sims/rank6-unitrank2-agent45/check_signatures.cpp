#include <algorithm>
#include <array>
#include <cassert>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using Poly=array<int,16>;using Edge=pair<int,int>;
int pc(int x){return __builtin_popcount((unsigned)x);}
struct DS{array<int,10> p;DS(){iota(p.begin(),p.end(),0);}int root(int x)const{while(x!=p[x])x=p[x];return x;}bool join(int a,int b){a=root(a);b=root(b);if(a==b)return false;p[a]=b;return true;}};
// Independent deletion/contraction expansion for R=(1-z)^b h.
// D records deleted nonloops, L deleted loops, C contracted nonbridges.
void dc(const vector<Edge>&E,int i,DS ds,int D,int L,int C,vector<Poly>&r){
 if(i==(int)E.size()){
  int t=D|L;for(int s=t;;s=(s-1)&t){r[C|s][pc(C)+pc(s&D)]+=(pc(s)%2?-1:1);if(s==0)break;}return;
 }
 auto [a,b]=E[i];int bit=1<<i;
 if(ds.root(a)==ds.root(b)){dc(E,i+1,ds,D,L|bit,C,r);return;}
 DS rest=ds;for(int j=i+1;j<(int)E.size();j++)rest.join(E[j].first,E[j].second);
 if(rest.root(a)!=rest.root(b)){ds.join(a,b);dc(E,i+1,ds,D,L,C,r);return;}
 dc(E,i+1,ds,D|bit,L,C,r);ds.join(a,b);dc(E,i+1,ds,D,L,C|bit,r);
}
struct Keys{
 map<Poly,int> ids;Keys(){ids[Poly{}]=0;}
 vector<int> idrows(const vector<Poly>&r){vector<int>a;for(auto&p:r){auto it=ids.find(p);if(it==ids.end()){int id=ids.size();it=ids.emplace(p,id).first;}a.push_back(it->second);}return a;}
};
// Independently order coordinates by a one-coordinate row fingerprint.
// Search all permutations within tied groups, except permutations of exact twins.
struct Canon{
 int k;const vector<int>&a;vector<vector<int>>groups;array<int,10>ord{},cls{};vector<int>best;int B;
 Canon(int k,const vector<int>&a):k(k),a(a),B(1<<k){
  map<vector<pair<int,int>>,vector<int>> mp;
  for(int i=0;i<k;i++){vector<pair<int,int>>f;for(int s=0;s<B;s++)if((s>>i&1)&&a[s])f.push_back({pc(s),a[s]});sort(f.begin(),f.end());mp[f].push_back(i);}
  for(auto&kv:mp)groups.push_back(kv.second);
  iota(cls.begin(),cls.begin()+k,0);
  for(auto&g:groups)for(int j=0;j<(int)g.size();j++)for(int l=0;l<j;l++)if(twins(g[j],g[l])){cls[g[j]]=cls[g[l]];break;}
 }
 bool twins(int i,int j){int x=(1<<i)|(1<<j);for(int s=0;s<B;s++)if(a[s]!=a[s^((pc(s&x)==1)?x:0)])return false;return true;}
 void eval(){vector<int>t(B),key(B);key[0]=a[0];for(int s=1;s<B;s++){t[s]=t[s&(s-1)]|(1<<ord[__builtin_ctz((unsigned)s)]);key[s]=a[t[s]];}if(best.empty()||key<best)best=move(key);}
 void go(int g,int pos,int off,int used){if(g==(int)groups.size()){eval();return;}const auto&v=groups[g];if(off==(int)v.size()){go(g+1,pos,0,0);return;}int seen=0;for(int i=0;i<(int)v.size();i++)if(!(used>>i&1)&&!(seen>>cls[v[i]]&1)){seen|=1<<cls[v[i]];ord[pos]=v[i];go(g,pos+1,off+1,used|(1<<i));}}
 vector<int>run(){go(0,0,0,0);return best;}
};
int main(int argc,char**argv){int n0=argc>1?atoi(argv[1]):6,n1=argc>2?atoi(argv[2]):10;for(int n=n0;n<=n1;n++){
 ifstream f("kernels-"+to_string(n)+".txt");int C,v,p;f>>C>>v>>p;assert(v==n&&p==n+5);int B=1<<p;vector<Keys>keys(16);vector<map<vector<int>,long long>> want(16),got(16);vector<long long>counts(16);
 for(int k=6;k<=p;k++){ifstream z("sig-r2-"+to_string(n)+"-"+to_string(k)+".txt");if(!z)continue;int m,vv,kk;z>>m>>vv>>kk;assert(vv==n&&kk==k);for(int j=0;j<m;j++){int id,c,u,t;long long mult;z>>id>>mult>>c>>u>>t;assert(id==j&&mult>0);vector<Poly>r(1<<k);for(int a=0;a<t;a++){int s,e,c;z>>s>>e>>c;assert(s>=0&&s<(1<<k)&&e>=0&&e<16&&r[s][e]==0);r[s][e]=c;}auto a=keys[k].idrows(r);auto key=Canon(k,a).run();want[k][key]+=mult;counts[k]++;}}
 for(int id=0;id<C;id++){
  vector<Edge>E(p);for(auto&e:E)f>>e.first>>e.second;vector<Poly>all(B);dc(E,0,DS{},0,0,0,all);vector<int>nz;for(int s=0;s<B;s++)if(all[s]!=Poly{})nz.push_back(s);
  vector<int>parallel(p);for(int i=0;i<p;i++)for(int j=0;j<p;j++)if(i!=j&&E[i]==E[j])parallel[i]|=1<<j;
  for(int u=0;u<B;u++){
   int k=p-pc(u);if(k<6||pc(u)<5)continue;DS ds;int rank=0;bool simple=true;for(int t=u;t;t&=t-1){int i=__builtin_ctz((unsigned)t);if(parallel[i]&u){simple=false;break;}rank+=ds.join(E[i].first,E[i].second);}if(!simple||pc(u)-rank!=2)continue;
   int m=(B-1)^u;vector<Poly>r(1<<k);for(int s:nz){int a=0,j=0;for(int t=m;t;t&=t-1){int i=__builtin_ctz((unsigned)t);if(s>>i&1)a|=1<<j;j++;}for(int e=0;e<16;e++)r[a][e]+=all[s][e];}auto a=keys[k].idrows(r);auto key=Canon(k,a).run();got[k][key]++;
  }
 }
 for(int k=6;k<=p;k++){assert(got[k]==want[k]);if(counts[k]){long long mult=0;for(auto&kv:got[k])mult+=kv.second;cout<<"PASS "<<n<<" "<<k<<" "<<mult<<" "<<counts[k]<<" "<<got[k].size()<<endl;}}
}}
