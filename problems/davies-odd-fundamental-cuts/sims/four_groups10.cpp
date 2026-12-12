#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int G=4, M=1<<G, FLEX=1<<(2*G), TWO=FLEX+1, FAIL=FLEX+2;
using State=array<uint16_t,14>;
using Tup=array<int,G>;
struct Relation {uint8_t i,j,k,l,m;uint16_t row;bool shared;auto operator<=>(const Relation&) const=default;};
vector<Tup> shapes[G+1];map<Tup,int> si[G+1];vector<bool> bad[G+1];
vector<array<int,3>> perms;
int rowperm[6][FAIL+1];
vector<Relation> rels[M][M][M];
vector<State> states[M*M];
int sizes[M];vector<int> members[M];
int rankv(int x){return x==0?0:x==FLEX?1:x<FLEX?2:x==TWO?3:4;}
bool stronger(int a,int b){return rankv(a)<rankv(b)||a==b;}
int joinv(int a,int b){if(stronger(a,b))return a;if(stronger(b,a))return b;assert(0<a&&a<FLEX&&0<b&&b<FLEX&&a!=b);return FLEX;}
int mergev(int a,int b,bool shared){
 if(a==FAIL||b==FAIL)return FAIL;
 if(a==0)return b;if(b==0)return a;
 if(shared){if(a==TWO&&b==TWO)return FAIL;if(a==TWO||b==TWO)return TWO;assert(a==b&&0<a&&a<FLEX);return a;}
 if(a==TWO||b==TWO)return FAIL;
 if(a==FLEX||b==FLEX||a!=b)return TWO;return FAIL;
}
int addv(int a,int row){if(!row)return a;if(!a)return row;if(a==FAIL||a==TWO)return FAIL;if(a==FLEX||a!=row)return TWO;return FAIL;}
Tup norm(const Tup&t,int n){Tup out{};int name[4]={},next=1;for(int i=0;i<n;i++){int x=t[i];if(!name[x])name[x]=next++;out[i]=name[x];}return out;}
int xortup(const Tup&t,int n){int x=0;for(int i=0;i<n;i++)x^=t[i];return x;}
void enumtuples(int n,int i,Tup&t,set<Tup>&s){if(i==n){s.insert(norm(t,n));return;}for(int c=1;c<=3;c++){t[i]=c;enumtuples(n,i+1,t,s);}}
vector<int> permfor(const Tup&s,const Tup&t,int n){vector<int>o;for(int j=0;j<6;j++){bool ok=true;for(int i=0;i<n;i++)if(perms[j][s[i]-1]!=t[i])ok=false;if(ok)o.push_back(j);}return o;}
void enumrel(int p,int b,int c,vector<int>& gs,int at,array<Tup,3>& bygroup,set<Relation>&out){
 if(at<(int)gs.size()){
  int g=gs[at];vector<int>occ;int ms[3]={p,b,c};for(int i=0;i<3;i++)if(ms[i]&(1<<g))occ.push_back(i);
  assert(occ.size()>=2);
  if(occ.size()==2){for(int x=1;x<=3;x++){for(int i:occ)bygroup[i][g]=x;enumrel(p,b,c,gs,at+1,bygroup,out);}}
  else for(auto q:perms){for(int i=0;i<3;i++)bygroup[i][g]=q[i];enumrel(p,b,c,gs,at+1,bygroup,out);}
  return;
 }
 int ms[3]={p,b,c},nn[3]={sizes[p],sizes[b],sizes[c]},is[3];array<Tup,3>t{},s{};
 for(int i=0;i<3;i++){for(int j=0;j<nn[i];j++)t[i][j]=bygroup[i][members[ms[i]][j]];s[i]=norm(t[i],nn[i]);is[i]=si[nn[i]].at(s[i]);}
 if(t[0]!=s[0])return;
 int row=0;if(!xortup(t[0],nn[0]))for(int j=0;j<nn[0];j++)row|=t[0][j]<<(2*members[p][j]);
 bool shared=b==c&&!(b&p)&&bad[nn[1]][is[1]];
 bool dup=(p==b&&!(p&c))||(p==c&&!(p&b));if(dup)row=0;
 for(int l:permfor(s[1],t[1],nn[1]))for(int m:permfor(s[2],t[2],nn[2]))out.insert({(uint8_t)is[0],(uint8_t)is[1],(uint8_t)is[2],(uint8_t)l,(uint8_t)m,(uint16_t)row,shared});
}
State transfer(int p,int b,int c,const State&x,const State&y){State z;z.fill(FAIL);for(const auto&r:rels[p][b][c]){if(!z[r.i])continue;int v=addv(mergev(rowperm[r.l][x[r.j]],rowperm[r.m][y[r.k]],r.shared),r.row);z[r.i]=joinv(z[r.i],v);}return z;}
bool weaker(const State&a,const State&b,int n){for(int i=0;i<n;i++)if(!stronger(b[i],a[i]))return false;return true;}
bool insertstate(vector<State>&v,const State&z,int n){for(const auto&w:v)if(weaker(w,z,n))return false;v.erase(remove_if(v.begin(),v.end(),[&](const State&w){return weaker(z,w,n);}),v.end());v.push_back(z);return true;}
int profile(int b,int u){return b*M+u;}
struct Comb{int a,b,c;};
int main(){
 auto start=chrono::steady_clock::now();
 array<int,3>p{1,2,3};do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));
 for(int i=0;i<6;i++)for(int x=0;x<=FAIL;x++){if(x>=FLEX){rowperm[i][x]=x;continue;}int y=0;for(int g=0;g<G;g++){int a=(x>>(2*g))&3;if(a)y|=perms[i][a-1]<<(2*g);}rowperm[i][x]=y;}
 for(int m=1;m<M;m++){for(int g=0;g<G;g++)if(m&(1<<g))members[m].push_back(g);sizes[m]=members[m].size();}
 for(int n=1;n<=G;n++){set<Tup>s;Tup t{};enumtuples(n,0,t,s);for(auto x:s){si[n][x]=shapes[n].size();shapes[n].push_back(x);bad[n].push_back(!xortup(x,n));}}
 vector<int> ps;for(int b=1;b<M;b++)for(int u=1;u<M;u++)if((b&u)==b)ps.push_back(profile(b,u));
 vector<Comb> comb;
 for(int i=0;i<(int)ps.size();i++)for(int j=i;j<(int)ps.size();j++){
  int b=ps[i]/M,u=ps[i]%M,c=ps[j]/M,v=ps[j]%M;if((u&v)!=(b&c))continue;
  int common=b&c,z=common;for(;;){int p=(b^c)|z;if(p){comb.push_back({profile(p,u|v),ps[i],ps[j]});if(rels[p][b][c].empty()){set<Relation>out;array<Tup,3>bygroup{};enumrel(p,b,c,members[p|b|c],0,bygroup,out);rels[p][b][c].assign(out.begin(),out.end());assert(!out.empty());}}if(!z)break;z=(z-1)&common;}
 }
 for(int g=0;g<G;g++){State s;s.fill(FAIL);s[0]=0;states[profile(1<<g,1<<g)].push_back(s);}
 cout<<"combinations "<<comb.size()<<" shapes";for(int n=1;n<=G;n++)cout<<" "<<shapes[n].size();cout<<endl;
 for(int it=1;;it++){
  vector<State>old[M*M];for(int i=0;i<M*M;i++)old[i]=states[i];long long tests=0,added=0;
  for(const auto&co:comb){int p=co.a/M,b=co.b/M,c=co.c/M;for(auto&x:old[co.b])for(auto&y:old[co.c]){tests++;State z=transfer(p,b,c,x,y);if(insertstate(states[co.a],z,shapes[sizes[p]].size()))added++;}}
  int total=0,mx=0,root=0;for(int i:ps){total+=states[i].size();mx=max(mx,(int)states[i].size());if(sizes[i/M]==1)for(auto&s:states[i])root=max(root,rankv(s[0]));}
  cout<<"round "<<it<<" added "<<added<<" states "<<total<<" max "<<mx<<" tests "<<tests<<" root-rank "<<root<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  if(root==4){cerr<<"INCONCLUSIVE: root failure state"<<endl;return 1;}if(!added)break;
 }
 long long checks=0;
 for(const auto&co:comb){int p=co.a/M,b=co.b/M,c=co.c/M;for(auto&x:states[co.b])for(auto&y:states[co.c]){checks++;auto z=transfer(p,b,c,x,y);bool ok=false;for(auto&w:states[co.a])if(weaker(w,z,shapes[sizes[p]].size())){ok=true;break;}assert(ok);}}
 cout<<"CLOSED "<<checks<<" exact transfer checks; every singleton root feasible with <=2 independent defect rows"<<endl;
 map<array<int,3>,int> counts;for(int i:ps)if(!states[i].empty())counts[{sizes[i/M],sizes[i%M],(int)states[i].size()}]++;for(auto [k,v]:counts)cout<<k[0]<<","<<k[1]<<","<<k[2]<<": "<<v<<endl;
}
