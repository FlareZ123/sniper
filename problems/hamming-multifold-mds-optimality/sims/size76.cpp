// Exact exclusion/feasibility test for size 76 in H(4,4).
// Compile: c++ -O3 -std=c++17 size76.cpp -o size76; ./size76
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <cstdint>
#include <deque>
#include <numeric>
using namespace std;
using U=uint64_t;
using P=array<int,4>;
using Dom=array<unsigned,256>;
struct C{vector<pair<int,int>> terms; U allowed;};
vector<C> cs; array<vector<int>,256> inc;
array<P,256> v;
int pidx[4][4], t[256];
array<P,6> perm;
array<array<int,4>,4> slice;
bool special=false;
bool low(int i,int h,int x,int y){return (special&&i==0)?perm[pidx[i][h]][y]==x:perm[pidx[i][h]][x]==y;}
vector<P> ps;
long long nodes=0, initfails=0, survivors=0;
U shifts(U x, unsigned mask, int k){U ans=0; for(int a=0;a<=4;a++)if(mask>>a&1)ans|=x<<(a*k);return ans;}
void add(vector<pair<int,int>> terms,U allowed){int id=cs.size(); for(auto [j,k]:terms)inc[j].push_back(id); cs.push_back({move(terms),allowed});}
bool propagate(Dom& d, int seed=-1){
 deque<int> q;vector<bool> queued(cs.size());
 auto push=[&](int k){if(!queued[k]){q.push_back(k);queued[k]=true;}};
 if(seed<0){for(int i=0;i<(int)cs.size();i++)push(i);}else for(int j:inc[seed])push(j);
 while(!q.empty()){
  int id=q.front();q.pop_front();queued[id]=false;auto& c=cs[id];int m=c.terms.size();
  U prefix[18],suffix[18];prefix[0]=1;suffix[m]=1;
  for(int i=0;i<m;i++){auto [j,k]=c.terms[i];prefix[i+1]=shifts(prefix[i],d[j],k);}
  if(!(prefix[m]&c.allowed))return false;
  for(int i=m-1;i>=0;i--){auto [j,k]=c.terms[i];suffix[i]=shifts(suffix[i+1],d[j],k);}
  for(int i=0;i<m;i++){
   auto [j,k]=c.terms[i];U other=0;U b=prefix[i];while(b){int s=__builtin_ctzll(b);b&=b-1;other|=suffix[i+1]<<s;}
   unsigned newmask=0;for(int a=0;a<=4;a++)if((d[j]>>a&1)&&((other<<(a*k))&c.allowed))newmask|=1u<<a;
   if(!newmask)return false;
   if(newmask!=d[j]){d[j]=newmask;for(int h:inc[j])push(h);}
  }
 }
 return true;
}
bool dfs(Dom d,int seed=-1){++nodes;if(!propagate(d,seed))return false;
 int chosen=-1,best=1000000;for(int j=0;j<256;j++){int k=__builtin_popcount(d[j]);if(k>1){int score=100*k-(int)inc[j].size();if(score<best){best=score;chosen=j;}}}
 if(chosen<0){
  // Reconstruct and directly verify a packing, if found.
  int sum=0;array<int,256> f{};for(int j=0;j<256;j++){
   int ad=0;for(int z=0;z<256;z++){int dist=0;for(int a=0;a<4;a++)dist+=v[j][a]!=v[z][a];if(dist==1)ad+=__builtin_ctz(d[z]);}
   int x=2*t[j]-3*__builtin_ctz(d[j])-ad;assert(x>=0&&x%3==0);f[j]=x/3;sum+=f[j];}
  for(int j=0;j<256;j++){int ball=0;for(int z=0;z<256;z++){int dist=0;for(int a=0;a<4;a++)dist+=v[j][a]!=v[z][a];if(dist<=1)ball+=f[z];}assert(ball==4-__builtin_ctz(d[j]));}assert(sum==76);
  cout<<"SIZE 76 WITNESS:";for(int j=0;j<256;j++)if(f[j])cout<<' '<<j<<':'<<f[j];cout<<endl;return true;
 }
 for(int a=0;a<=4;a++)if(d[chosen]>>a&1){Dom e=d;e[chosen]=1u<<a;if(dfs(e,chosen))return true;}return false;
}
P conjugate(P p,P g){P r{};for(int i=0;i<4;i++)r[g[i]]=g[p[i]];return r;}
bool solve(){
 cs.clear();for(auto& x:inc)x.clear();Dom d{};
 for(int j=0;j<256;j++){t[j]=0;int upper=4;for(int i=0;i<4;i++)for(int h=i+1;h<4;h++){int x=v[j][i],y=v[j][h];int l=low(i,h,x,y);t[j]+=l;upper=min(upper,39-slice[i][x]-slice[h][y]+5*l);}upper=min(upper,2*t[j]/3);assert(upper>=0);d[j]=(1u<<(upper+1))-1;}
 for(int i=0;i<4;i++)for(int h=i+1;h<4;h++)for(int x=0;x<4;x++)for(int y=0;y<4;y++){vector<pair<int,int>> terms;for(int j=0;j<256;j++)if(v[j][i]==x&&v[j][h]==y)terms.push_back({j,1});int marg=39-slice[i][x]-slice[h][y]+5*low(i,h,x,y);assert(marg>=0);add(move(terms),1ull<<marg);}
 for(int j=0;j<256;j++){vector<pair<int,int>> terms{{j,3}};for(int i=0;i<4;i++)for(int x=0;x<4;x++)if(x!=v[j][i])terms.push_back({j^((x^v[j][i])<<(6-2*i)),1});U mask=0;for(int s=2*t[j];s>=0;s-=3)mask|=1ull<<s;add(move(terms),mask);}
 if(!propagate(d)){++initfails;return false;}
 if(dfs(d)){++survivors;return true;}return false;
}
int main(){
 int k=0;for(int a=0;a<4;a++)for(int b=a+1;b<4;b++)pidx[a][b]=k++;
 P p={0,1,2,3};do{ps.push_back(p);}while(next_permutation(p.begin(),p.end()));
 for(int j=0;j<256;j++)for(int a=0;a<4;a++)v[j][a]=j>>(6-2*a)&3;
 long long orbits=0;
 for(auto& row:slice)row.fill(19);
 for(P a:ps)for(P b:ps)for(P c:ps){array<P,3> triple{a,b,c};bool canon=true;for(P g:ps)if(array<P,3>{conjugate(a,g),conjugate(b,g),conjugate(c,g)}<triple){canon=false;break;}if(!canon)continue;
  ++orbits;perm={ps[0],ps[0],ps[0],a,b,c};if(solve()){cout<<"balanced witness"<<endl;return 1;}
 }
 cout<<"balanced orbits="<<orbits<<" initial_contradictions="<<initfails<<" search_orbits="<<orbits-initfails<<" nodes="<<nodes<<" survivors="<<survivors<<endl;
 special=true;
 for(P m:vector<P>{{4,0,0,0},{3,1,0,0},{2,2,0,0},{2,1,1,0}}){
  P a{};int j=0;for(int i=0;i<4;i++){slice[0][i]=20-m[i];for(int k=0;k<m[i];k++)a[j++]=i;}assert(j==4);
  vector<P> maps;P tmp=a;do{maps.push_back(tmp);}while(next_permutation(tmp.begin(),tmp.end()));
  long long priorInit=initfails,priorNodes=nodes;int tested=0;
  for(P b:maps)for(P c:maps)for(P e:ps){++tested;perm={a,b,c,ps[0],ps[0],e};if(solve()){cout<<"unbalanced witness"<<endl;return 1;}}
  cout<<"special profile=";for(int x:m)cout<<' '<<x;cout<<" patterns="<<tested<<" initial_contradictions="<<initfails-priorInit<<" nodes="<<nodes-priorNodes<<" survivors="<<survivors<<endl;
 }
 cout<<"ALL SIZE 76 EXCLUDED"<<endl;
}
