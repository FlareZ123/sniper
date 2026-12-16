// Exact weighted orbit-cover exclusion for the nonfree order-nine types.
#include <algorithm>
#include <array>
#include <cassert>
#include <bitset>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int MAX=135,W=729;
using B=bitset<MAX>;
int n,p[6]={1,3,9,27,81,243};
array<B,MAX> cover;
array<int,MAX> cost;
vector<vector<int>> orbits;
vector<int> chosen;
uint64_t nodes,limit;
bool cutoff;
int wt(B x){int s=0;for(int i=x._Find_first();i<MAX;i=x._Find_next(i))s+=cost[i];return s;}
int mincost(B x){int s=100;for(int i=x._Find_first();i<MAX;i=x._Find_next(i))s=min(s,cost[i]);return s;}
bool search(B missing,B avail,int k){
 ++nodes;if(nodes>limit){cutoff=true;return false;}
 if(missing.none())return true;
 if(k<1||avail.none()||wt(missing)>13*k)return false;
 for(int i=avail._Find_first();i<MAX;i=avail._Find_next(i))if(cost[i]>k)avail[i]=0;
 B choices;int degree=100,pivot=-1,bestmin=-1;
 vector<pair<int,int>> ps;
 for(int i=missing._Find_first();i<MAX;i=missing._Find_next(i)){
  B q=cover[i]&avail;int d=q.count();if(!d)return false;
  ps.emplace_back(d,i);int mc=mincost(q);if(mc>bestmin||(mc==bestmin&&d<degree)){bestmin=mc;degree=d;pivot=i;choices=q;}
 }
 sort(ps.begin(),ps.end());
 B used;int pack=0;
 for(auto [d,i]:ps){B q=cover[i]&avail;if((q&used).none()){pack+=mincost(q);if(pack>k)return false;used|=q;}}
 vector<int> g1,g3,g9;for(int i=avail._Find_first();i<MAX;i=avail._Find_next(i)){int g=wt(cover[i]&missing);if(cost[i]==1)g1.push_back(g);else if(cost[i]==3)g3.push_back(g);else g9.push_back(g);}
 auto pref=[](vector<int>&g){sort(g.rbegin(),g.rend());g.insert(g.begin(),0);for(int j=1;j<int(g.size());j++)g[j]+=g[j-1];};pref(g1);pref(g3);pref(g9);
 int upper=0;for(int a=0;a<int(g9.size())&&9*a<=k;a++)for(int b=0;b<int(g3.size())&&9*a+3*b<=k;b++)upper=max(upper,g9[a]+g3[b]+g1[min(k-9*a-3*b,int(g1.size())-1)]);if(upper<wt(missing))return false;
 int cap[MAX]={},initial[MAX]={},weight=wt(missing);
 for(int i=avail._Find_first();i<MAX;i=avail._Find_next(i)){initial[i]=13*cost[i]-wt(cover[i]&missing);assert(initial[i]>=0);}
 for(int pass=0;pass<3;pass++){
   if(pass==1)sort(ps.begin(),ps.end(),[&](auto a,auto b){int x=mincost(cover[a.second]&avail),y=mincost(cover[b.second]&avail);return x==y?a<b:x>y;});
   if(pass==2)reverse(ps.begin(),ps.end());
   copy(initial,initial+MAX,cap);int bound=weight;
   for(auto [d,i]:ps){B q=cover[i]&avail;int delta=1000;for(int j=q._Find_first();j<MAX;j=q._Find_next(j))delta=min(delta,cap[j]);if(delta){bound+=delta;if(bound>13*k)return false;for(int j=q._Find_first();j<MAX;j=q._Find_next(j))cap[j]-=delta;}}
 }
 vector<pair<int,int>> order;for(int i=choices._Find_first();i<MAX;i=choices._Find_next(i))order.emplace_back(-9*wt(cover[i]&missing)/cost[i],i);sort(order.begin(),order.end());
 for(auto [g,i]:order){avail[i]=0;chosen.push_back(i);if(search(missing&~cover[i],avail,k-cost[i]))return true;chosen.pop_back();if(cutoff)return false;}
 return false;
}
struct Type{int kind,a,b;};
int transform(int x,Type t,int k,int l){int a[6],b[6];for(int i=0;i<6;i++)a[i]=x/p[i]%3;
 if(t.kind==1){for(int i=0;i<3;i++)b[i]=(a[(i+3-k)%3]+l*t.a)%3;for(int i=3;i<6;i++)b[i]=(a[i]+l*(i-3<t.b))%3;}
 if(t.kind==2){for(int i=0;i<3;i++)b[i]=(a[(i+3-k)%3]+l*t.a)%3;for(int i=3;i<6;i++)b[i]=(a[3+(i-k)%3]+l*t.b)%3;}
 if(t.kind==3){for(int i=0;i<3;i++)b[i]=(a[(i+3-k)%3]+l*t.a)%3;for(int i=3;i<6;i++)b[i]=(a[3+(i-l)%3]+k*t.b)%3;}
 int y=0;for(int i=0;i<6;i++)y+=p[i]*b[i];return y;}
int main(int argc,char**argv){int only=argc>1?atoi(argv[1]):-1;limit=argc>2?stoull(argv[2]):10000000;vector<Type> ts;for(int c=0;c<=1;c++)for(int w=0;w<=3;w++)if(c||w)ts.push_back({1,c,w});ts.push_back({2,1,0});ts.push_back({2,1,1});ts.push_back({3,0,0});ts.push_back({3,1,0});ts.push_back({3,1,1});assert(ts.size()==12);
 for(int t=0;t<int(ts.size());t++){if(only>=0&&only!=t)continue;array<int,W>idx;idx.fill(-1);orbits.clear();
 for(int x=0;x<W;x++)if(idx[x]<0){vector<int> orb;for(int k=0;k<3;k++)for(int l=0;l<3;l++)orb.push_back(transform(x,ts[t],k,l));sort(orb.begin(),orb.end());orb.erase(unique(orb.begin(),orb.end()),orb.end());for(int y:orb){assert(idx[y]<0);idx[y]=orbits.size();}orbits.push_back(orb);}
 n=orbits.size();assert(n<=MAX);B all;cost.fill(0);for(auto&c:cover)c.reset();for(int i=0;i<n;i++){all[i]=1;cost[i]=orbits[i].size();}
 for(int v=0;v<n;v++){int x=orbits[v][0];cover[v][v]=1;for(int q:p){int d=x/q%3;for(int e=0;e<3;e++)if(e!=d)cover[v][idx[x+(e-d)*q]]=1;}}
 for(int i=0;i<n;i++)for(int j=0;j<n;j++)assert(cover[i][j]==cover[j][i]);
 nodes=0;cutoff=false;chosen.clear();bool found=search(all,all,72);
 cout<<"type="<<t<<" kind="<<ts[t].kind<<" params="<<ts[t].a<<","<<ts[t].b<<" orbits="<<n<<" nodes="<<nodes<<" cutoff="<<cutoff<<" found="<<found<<endl;
 if(found){vector<int> code;for(int j:chosen)for(int x:orbits[j])code.push_back(x);assert(code.size()<=72);array<bool,W>covered{};for(int x:code){covered[x]=true;for(int q:p){int d=x/q%3;for(int e=0;e<3;e++)covered[x+(e-d)*q]=true;}}for(bool b:covered)assert(b);for(int x:code)cout<<x<<" ";cout<<endl;return 0;}
 }
}
