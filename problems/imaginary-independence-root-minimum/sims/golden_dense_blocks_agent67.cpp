#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>

#include <vector>
using namespace std;using I=int64_t;using Z=__int128_t;using V=array<I,4>;
const I INF=INT64_MAX/4;V B[7][32];I W[7][32];
V X(V a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}V add(V a,const V&b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}V mul(V a,int m){for(auto&x:a)x*=m;return a;}Z dot(V a,V b){Z s=0;for(int i=0;i<4;i++)s+=Z(a[i])*b[i];return s;}int pc(int s){return __builtin_popcount((unsigned)s);}
struct Min{I z=INF;V v{};void take(I x,V y){if(x<z){z=x;v=y;}}};
vector<vector<int>> shapes(int k){vector<pair<int,int>>es;for(int u=0;u<k;u++)for(int v=u+1;v<k;v++)es.push_back({u,v});vector<vector<int>>fs;for(int e=0;e<(1<<(int)es.size());e++){vector<int>a(k);for(int i=0;i<(int)es.size();i++)if(e>>i&1){auto[u,v]=es[i];a[u]|=1<<v;a[v]|=1<<u;}vector<int>p(k);iota(p.begin(),p.end(),0);bool can=true;do{int ee=0;for(int i=0;i<(int)es.size();i++){auto[u,v]=es[i];if(a[p[u]]>>p[v]&1)ee|=1<<i;}if(ee<e){can=false;break;}}while(next_permutation(p.begin(),p.end()));if(!can)continue;vector<int>f{0};for(int s=1;s<(1<<k);s++){bool ok=true;for(int u=0;u<k;u++)if((s>>u&1)&&((s^(1<<u))&~a[u]))ok=false;if(ok)f.push_back(s);}fs.push_back(f);}return fs;}
// mode 0 local, 1 complete K5, 2 K5 minus edge (vertices 0,1 are missing-edge endpoints).
bool enumOn=false;I cut=0;set<V> library;int edgeLimit=5;
Min support(int r,int k,int mode,bool cross){bool tail=mode!=0;int cap=r-!tail;vector<vector<int>>fs;if(tail){vector<int>f;for(int s=1;s<(1<<k);s++)if(mode!=2||(s&3)!=3)f.push_back(s);fs.push_back(f);}else fs=shapes(k);Min best;
 for(const auto&ss:fs){if(!tail&&k==4){int e=0;for(int s:ss)if(pc(s)==2)e++;if(e>=edgeLimit)continue;}bool feasible=true;for(int s:ss)if(pc(s)+!tail>r)feasible=false;if(!feasible)continue;
  int p[32]={},cnt[32]={};vector<array<int,32>> perms;
  if(tail){vector<int>q(k);iota(q.begin(),q.end(),0);do{if(mode==2&&!((q[0]==0&&q[1]==1)||(q[0]==1&&q[1]==0)))continue;array<int,32> a{};for(int s=0;s<(1<<k);s++)for(int j=0;j<k;j++)if(s>>j&1)a[s]|=1<<q[j];perms.push_back(a);}while(next_permutation(q.begin(),q.end()));}
  vector<int>at(1<<k);iota(at.begin(),at.end(),0);sort(at.begin(),at.end(),[](int a,int b){return pc(a)!=pc(b)?pc(a)>pc(b):a>b;});int last[32]={};for(int i=0;i<(int)at.size();i++)for(int s:ss)if((at[i]&s)==s)last[s]=i;
  I extra[32]={};int arg[32];fill(arg,arg+32,-1);if(mode==2&&cross)for(int d=0;d<r;d++)for(int p=0;p<=min(d,r-2);p++)if(W[2][p]/2<extra[d]){extra[d]=W[2][p]/2;arg[d]=p;}
  I mn[32][32][32];int lim[32];auto score=[&](int s,int q){int j=pc(s)+!tail;I z=tail?W[j][q]:W[j][q]/j;if(mode==2&&(s==1||s==2))z+=extra[q];return z;};
  for(int s:ss){int j=pc(s)+!tail;lim[s]=r-j;for(int lo=0;lo<=lim[s];lo++){I v=INF;for(int hi=lo;hi<=lim[s];hi++){v=min(v,score(s,hi));mn[s][lo][hi]=v;}}}
  vector<int> all(perms.size());iota(all.begin(),all.end(),0);vector<vector<int>> caps(at.size());if(tail)for(int j=0;j<(int)at.size();j++)for(int b=0;b<j;b++){bool yes=false;for(auto &pmap:perms){if(pmap[at[b]]!=at[j])continue;bool fix=true;for(int a=0;a<b;a++)if(pmap[at[a]]!=at[a]){fix=false;break;}if(fix){yes=true;break;}}if(yes)caps[j].push_back(b);}
  auto rec=[&](auto&&self,int i,int d,const vector<int>&sym)->void{vector<int> sy;const vector<int>*next=&sym;if(tail&&i>0&&i<(int)at.size()&&pc(at[i-1])!=pc(at[i])){int start=i-1;while(start&&pc(at[start-1])==pc(at[i-1]))start--;for(int a:sym){int sign=0;for(int j=start;j<i;j++){int x=cnt[at[j]],y=cnt[perms[a][at[j]]];if(x!=y){sign=x>y?1:-1;break;}}if(sign<0)return;if(!sign)sy.push_back(a);}next=&sy;}
  int rem=cap-d;I low=0;for(int s:ss){int lo=p[s],hi=min(lim[s],lo+(i<=last[s]?rem:0));if(lo>hi)return;low+=mn[s][lo][hi];}if(enumOn?low>cut:low>=best.z)return;if(i==(int)at.size()){if(tail&&d!=cap)return;V v{};for(int s:ss){int j=pc(s)+!tail;v=add(v,mul(B[j][p[s]],tail?60:60/j));if(mode==2&&(s==1||s==2)&&arg[p[s]]>=0)v=add(v,mul(B[2][arg[p[s]]],30));}if(enumOn)library.insert(v);best.take(low,v);return;}int a=at[i],mx=rem;for(int s:ss)if((a&s)==s)mx=min(mx,lim[s]-p[s]);if(tail)for(int j:caps[i])mx=min(mx,cnt[at[j]]);int start=(tail&&i==(int)at.size()-1)?rem:0;if(start>mx)return;for(int s:ss)if((a&s)==s)p[s]+=start;for(int x=start;x<=mx;x++){cnt[a]=x;self(self,i+1,d+x,*next);for(int s:ss)if((a&s)==s)p[s]++;}for(int s:ss)if((a&s)==s)p[s]-=mx+1;};rec(rec,0,0,all);
 }return best;}
V bound(int n,int r,int t,int c){int m=n-r,l=m-5*t-5*c;assert(l>=0);V v=mul(B[0][r],60);if(l){Min best;for(int k=0;k<=min(4,m-5*t-1);k++){auto x=support(r,k,0,false);best.take(x.z,x.v);}assert(best.z<INF);v=add(v,mul(best.v,l));}if(t){auto x=support(r,5,1,false);assert(x.z<INF);v=add(v,mul(x.v,t));}if(c){auto x=support(r,5,2,c>1||l>0);assert(x.z<INF);v=add(v,mul(x.v,c));}return v;}
void init(){B[0][0]={1,0,0,0};for(int d=1;d<32;d++)B[0][d]=add(B[0][d-1],X(B[0][d-1]));for(int j=1;j<7;j++)for(int d=0;d<32;d++)B[j][d]=X(B[j-1][d]);}
void weights(int r,V w){for(int j=1;j<7;j++)for(int d=0;d<=r;d++){Z z=dot(w,B[j][d])*60;assert(z>-INF/100 && z<INF/100);W[j][d]=(I)z;}}
void residual(){int r=13,l=11;V w={1000000,483276,-399110,-197331};weights(r,w);edgeLimit=5;Min loc;for(int k=0;k<=4;k++){auto x=support(r,k,0,false);loc.take(x.z,x.v);}auto comp=support(r,5,1,false);I slack=-(I)(dot(w,mul(B[0][r],60))+Z(l)*loc.z+comp.z);assert(slack==12015780);enumOn=true;cut=loc.z+slack;library.clear();for(int k=0;k<=4;k++)support(r,k,0,false);auto local=library;library.clear();cut=comp.z+slack;support(r,5,1,false);auto comps=library;enumOn=false;assert(local.size()==84&&comps.size()==6);set<V> states{V{}};for(int i=0;i<l;i++){set<V> next;for(auto a:states)for(auto b:local){V v=add(a,add(b,mul(loc.v,-1)));if(dot(w,v)<=slack)next.insert(v);}states=move(next);cout<<states.size()<<' ';}cout<<endl;for(auto c:comps){V target=mul(add(add(mul(B[0][r],60),c),mul(loc.v,l)),-1);assert(!states.count(target));}cout<<"residual exclusion passed"<<endl;}
int main(){init();int n,r,t,c,e;V w;while(cin>>n>>r>>t>>c>>e>>w[0]>>w[1]>>w[2]>>w[3]){assert(n==29&&(r==11||r==13)&&(e==5||e==6));weights(r,w);edgeLimit=e;V v=bound(n,r,t,c);Z z=dot(w,v);assert(z>0&&z<INF);cout<<n<<' '<<r<<' '<<t<<' '<<c<<' '<<e<<' '<<(I)z<<endl;}residual();}
