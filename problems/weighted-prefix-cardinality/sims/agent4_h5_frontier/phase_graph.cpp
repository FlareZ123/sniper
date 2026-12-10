// Exact row-functional residual graph. No floating operations.
#include <algorithm>
#include <array>
#include <cstdint>
#include <map>
#include <numeric>
#include <stdexcept>
#include <string>
#include <tuple>
#include <vector>
using namespace std;
struct Word {int id,a,b,l,r; vector<int> g;};
struct State {int d,r;vector<int> g;bool operator<(const State&o)const{return tie(d,r,g)<tie(o.d,o.r,o.g);}};
struct Universe{
 int S;vector<Word> W;map<int,int> wi;vector<State> st;map<State,int> si;vector<vector<int>> starts,steps;vector<vector<vector<int>>> rev;
 explicit Universe(int s):S(s){
  for(int id=4;id<(1<<(S+6));id++){
   int k=31-__builtin_clz((unsigned)id),a=0,b=0,t=0;vector<int> z;
   if(k>S+5)continue;
   for(int j=k-1;j>=0;j--)if(id>>j&1){b++;t++;}else{a++;z.push_back(t);t=0;}
   if(a<1||a>5||b<1||b>S)continue;
   wi[id]=W.size();W.push_back({id,a,b,z.front(),t,vector<int>(z.begin()+1,z.end())});
  }
  st.push_back({-1,-1,{}}); // HIT=0; DEAD=-1.
  for(auto&w:W)for(int k=0;k<(int)w.g.size();k++)for(int d=0;d<=w.g[k];d++){
   State z{d,w.r,vector<int>(w.g.begin()+k+1,w.g.end())};if(!si.count(z)){si[z]=st.size();st.push_back(z);}
  }
  int n=W.size(),m=st.size();starts.assign(n,vector<int>(n,-1));steps.assign(n,vector<int>(m,-1));
  for(int i=0;i<n;i++){
   auto&w=W[i];for(int j=0;j<i;j++)if((w.l-W[j].l)%2==0)starts[i][j]=starts[j][i]=reduce(w.g,w.r,W[j].g,W[j].r);
   for(int j=1;j<m;j++)if(st[j].d>=w.l&&(st[j].d-w.l)%2==0)steps[i][j]=reduce(w.g,w.r,st[j].g,st[j].r);
  }
  rev.assign(n,vector<vector<int>>(m));for(int i=0;i<n;i++)for(int j=1;j<m;j++)if(steps[i][j]>=0)rev[i][steps[i][j]].push_back(j);
 }
 int reduce(const vector<int>&g,int r,const vector<int>&h,int s){
  int k=0,n=min(g.size(),h.size());while(k<n&&g[k]==h[k])k++;if(k<n)return -1;
  if(g.size()==h.size())return 0;
  if(g.size()>h.size())return reduce(h,s,g,r);
  int d=h[k]-r;if(d<0)return -1;return si.at({d,s,vector<int>(h.begin()+k+1,h.end())});
 }
 struct Root{
  const Universe&U;vector<int> F;vector<vector<int>> base,breverse;vector<int> fstarts,queue,seen,seed,forbid;int stamp=0;
  Root(const Universe&u,vector<int> f):U(u),F(move(f)),base(U.st.size()),breverse(U.st.size()),seen(U.st.size()),forbid(U.st.size()){
   forbid[0]=1;
   for(int i=0;i<(int)F.size();i++)for(int j=0;j<i;j++)if(int x=U.starts[F[i]][F[j]];x>=0)fstarts.push_back(x);
   for(int s=1;s<(int)U.st.size();s++)for(int i:F)if(int x=U.steps[i][s];x>=0){base[s].push_back(x);breverse[x].push_back(s);}
  }
  bool add(int t){if(t<0)return false;if(forbid[t])return true;if(seen[t]!=stamp){seen[t]=stamp;queue.push_back(t);}return false;}
  bool hit(int x=-1,int y=-1){
   queue.clear();if(++stamp==2147483647){fill(seen.begin(),seen.end(),0);stamp=1;}
   for(int t:seed)if(add(t))return true;
   for(int t:fstarts)if(add(t))return true;
   for(int i:F){if(x>=0&&add(U.starts[x][i]))return true;if(y>=0&&add(U.starts[y][i]))return true;}
   if(x>=0&&y>=0&&add(U.starts[x][y]))return true;
   for(size_t p=0;p<queue.size();p++){
    int s=queue[p];for(int t:base[s])if(add(t))return true;
    if(x>=0&&add(U.steps[x][s]))return true;if(y>=0&&add(U.steps[y][s]))return true;
   }return false;
  }
  vector<uint8_t> killed(int i){
   vector<uint8_t> k(U.st.size());vector<int> q;for(int s=0;s<(int)k.size();s++)if(forbid[s]){k[s]=1;q.push_back(s);}
   for(size_t p=0;p<q.size();p++){int u=q[p];for(int v:breverse[u])if(!k[v]){k[v]=1;q.push_back(v);}for(int v:U.rev[i][u])if(!k[v]){k[v]=1;q.push_back(v);}}return k;
  }
 };
};
static Universe& universe(int s){static map<int,Universe> U;auto it=U.find(s);if(it==U.end())it=U.emplace(piecewise_construct,forward_as_tuple(s),forward_as_tuple(s)).first;return it->second;}
extern "C" int phase_graph(int S,int nF,const int*Fids,int cap,int*outids,uint8_t*bad){
 try{
  Universe&U=universe(S);vector<int> F;bool used[6][6]={};
  for(int k=0;k<nF;k++){int i=U.wi.at(Fids[k]);F.push_back(i);auto&w=U.W[i];if(w.a<=3)used[w.a][w.b]=true;}
  Universe::Root R(U,F);if(R.hit())return -1;vector<int> V;
  for(int i=0;i<(int)U.W.size();i++){auto&w=U.W[i];if(w.b<2||(w.a<=3&&used[w.a][w.b])||R.hit(i))continue;V.push_back(i);}
  int n=V.size();if(n>cap)return -2;
  for(int i=0;i<n;i++){outids[i]=U.W[V[i]].id;bad[i*n+i]=0;for(int j=0;j<i;j++){
   auto&w=U.W[V[i]],&v=U.W[V[j]];uint8_t b=(w.a<=3&&w.a==v.a&&w.b==v.b)||R.hit(V[i],V[j]);bad[i*n+j]=bad[j*n+i]=b;
  }}return n;
 }catch(...){return -3;}
}
extern "C" int phase_valid(int S,int n,const int*ids){try{Universe&U=universe(S);vector<int>F;for(int k=0;k<n;k++)F.push_back(U.wi.at(ids[k]));Universe::Root R(U,F);return !R.hit();}catch(...){return -1;}}

extern "C" int phase_state_count(int S){try{return universe(S).st.size();}catch(...){return -1;}}
extern "C" int phase_states(int S,int cap,int*out){try{auto&U=universe(S);int n=U.st.size();if(n>cap)return -2;for(int i=0;i<n;i++){auto&s=U.st[i];out[7*i]=s.d;out[7*i+1]=s.r;out[7*i+2]=s.g.size();for(int j=0;j<(int)s.g.size();j++)out[7*i+3+j]=s.g[j];}return n;}catch(...){return -3;}}
extern "C" int phase_guarded(int S,int nF,const int*Fids,int nV,const int*Vids,int nY,const int*Y,int nZ,const int*Z,int*outids,uint8_t*bad,uint8_t*reach,uint8_t*kill){
 try{
  Universe&U=universe(S);vector<int> F;bool used[6][6]={};vector<uint8_t> fixed(U.W.size());
  for(int k=0;k<nF;k++){int i=U.wi.at(Fids[k]);if(fixed[i])return -3;fixed[i]=1;F.push_back(i);auto&w=U.W[i];if(w.a<=3){if(used[w.a][w.b])return -1;used[w.a][w.b]=true;}}
  Universe::Root R(U,F);int m=U.st.size();
  for(int i=0;i<nY;i++){if(Y[i]<=0||Y[i]>=m)return -3;R.seed.push_back(Y[i]);}
  for(int i=0;i<nZ;i++){if(Z[i]<0||Z[i]>=m)return -3;R.forbid[Z[i]]=1;}
  if(R.hit())return -1;vector<int> V;
  for(int k=0;k<nV;k++){
   int i=U.wi.at(Vids[k]);auto&w=U.W[i];if(fixed[i]||w.b<2||(w.a<=3&&used[w.a][w.b])||R.hit(i))continue;
   int j=V.size();V.push_back(i);for(int u=0;u<m;u++)reach[j*m+u]=(R.seen[u]==R.stamp);
   auto K=R.killed(i);for(int u=0;u<m;u++)kill[j*m+u]=K[u];
  }
  int n=V.size();for(int i=0;i<n;i++){outids[i]=U.W[V[i]].id;bad[i*n+i]=0;for(int j=0;j<i;j++){
   auto&w=U.W[V[i]],&v=U.W[V[j]];uint8_t b=(w.a<=3&&w.a==v.a&&w.b==v.b)||R.hit(V[i],V[j]);bad[i*n+j]=bad[j*n+i]=b;
  }}return n;
 }catch(...){return -3;}
}
