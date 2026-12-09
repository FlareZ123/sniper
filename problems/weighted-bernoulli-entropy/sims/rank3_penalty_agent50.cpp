#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <fstream>
#include <map>
#include <set>
#include <numeric>
using namespace std;
using A=array<int,3>; using I=long long;
vector<A> types; vector<array<int,13>> perms;
int det(A a,A b,A c){return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]);}
A canon(A a){for(int x:a)if(x){if(x<0)for(int &z:a)z=-z;return a;}return a;}
int idx(A a){return find(types.begin(),types.end(),canon(a))-types.begin();}
struct R{int mask; A coef; array<int,13> val{};};
struct Plane{int mask,active;vector<int> members;};
int maxn=15; array<I,16> all{}, pass{},fail{},invalid{},split{},sym{}, signed_total{},signed_invalid{},signed_pass{},signed_fail{}; ofstream out;
array<set<vector<int>>,16> sigs;
I B(int n,int h,int d,int N){return I(n+d*d)*100*(1LL<<(N-h));}
I P(int h,int d,int N){return I(max(69*h+31*d*d,70*h+30*d*d))*(1LL<<(N-h));}
// All values scaled by 100*2^(N-1).
struct Model{
 int tm; vector<int> ts;vector<R> rs;vector<Plane> pl;vector<int> stab;bool separated=false;array<int,13> counts{};int N,lim;
 bool init(int T){tm=T;for(int i=0;i<13;i++)if(T>>i&1)ts.push_back(i);A a,b,c;int D=0;for(int i:ts)for(int j:ts)for(int k:ts)if(!D&&(D=det(types[i],types[j],types[k])))a=types[i],b=types[j],c=types[k];if(!D)return false;
  A ca={a[0],b[0],c[0]},cb={a[1],b[1],c[1]},cc={a[2],b[2],c[2]};assert(det(ca,cb,cc)==D);
  for(A z:types){A x={det(z,cb,cc),det(ca,z,cc),det(ca,cb,z)};R r;r.coef=x;r.mask=0;bool ok=true;for(int i:ts){int d=0;for(int j=0;j<3;j++)d+=x[j]*types[i][j];if(d!=0&&d!=D&&d!=-D){ok=false;break;}r.val[i]=d/D;if(d)r.mask|=1<<i;}if(ok){assert(r.mask);rs.push_back(r);}}
  assert(rs.size()>=3&&rs.size()<=13);
  for(int i=0;i<(int)rs.size();i++)for(int j=i+1;j<(int)rs.size();j++){
   int mask=0,act=0;for(int k=0;k<(int)rs.size();k++)if(det(rs[i].coef,rs[j].coef,rs[k].coef)==0)mask|=1<<k,act|=rs[k].mask;
   if(find_if(pl.begin(),pl.end(),[&](Plane &p){return p.mask==mask;})!=pl.end())continue;
   Plane p;p.mask=mask;p.active=act;for(int k=0;k<(int)rs.size();k++)if(mask>>k&1)p.members.push_back(k);else if(!(act&rs[k].mask)){separated=true;return true;}pl.push_back(p);
  }
  for(int pi=0;pi<(int)perms.size();pi++){int t=0;for(int i:ts)t|=1<<perms[pi][i];if(t==tm)stab.push_back(pi);}
  return true;
 }
 int size(int mask){int s=0;while(mask){int i=__builtin_ctz((unsigned)mask);s+=counts[i];mask&=mask-1;}return s;}
 bool costs_pass(const array<int,13>& h,const array<int,13>& d){
  int Rn=rs.size();array<I,13> costs{},ps{};I total=0;I target=I(3)*100*(1LL<<(N-1));
  for(int i=0;i<Rn;i++){costs[i]=B(N,h[i],d[i],N);ps[i]=P(h[i],d[i],N);total+=costs[i];}
  if(total<=target)return true;
  for(int i=0;i<Rn;i++)if(total-costs[i]+ps[i]<=target)return true;
  for(auto &p:pl){int m=size(p.active);I cross=total,inner=I(min(m,2))*100*(1LL<<(N-1)),base=0,best=0;
   for(int i:p.members){cross-=costs[i];if(m>=4){I v=B(m,h[i],d[i],N);base+=v;best=max(best,v-ps[i]);}}
   if(m>=4)inner=min(inner,base-best);
   for(int i:p.members)for(int j:p.members)if(i<j && !(rs[i].mask&rs[j].mask))inner=min(inner,ps[i]+ps[j]);
   if(cross+inner<=target)return true;
  }
  return false;
 }
 void make_sig(const array<int,13>& plus){
  vector<int> par(1<<N);iota(par.begin(),par.end(),0);auto root=[&](int x){while(par[x]!=x){par[x]=par[par[x]];x=par[x];}return x;};
  for(auto &r:rs){int a=0,b=0,pos=0;for(int i:ts){for(int j=0;j<counts[i];j++){int v=r.val[i]*(j<plus[i]?1:-1);if(v>0)a|=1<<pos;else if(v<0)b|=1<<pos;pos++;}}assert(a&&b&&pos==N);int rest=((1<<N)-1)^a^b;for(int j=rest;;j=(j-1)&rest){par[root(a|j)]=root(b|j);if(!j)break;}}
  vector<array<int,16>> vec(1<<N);for(int x=0;x<(1<<N);x++)vec[root(x)][__builtin_popcount((unsigned)x)]++;
  map<array<int,16>,int> freq;for(auto &a:vec)if(any_of(a.begin(),a.end(),[](int x){return x!=0;}))freq[a]++;
  vector<int> key;for(auto &kv:freq){key.push_back(kv.second);for(int k=0;k<=N;k++)key.push_back(kv.first[k]);}sigs[N].insert(move(key));
 }
 void check_signed(int j,array<int,13>& plus,const array<int,13>&h){
  if(j<(int)ts.size()){int i=ts[j];for(int x=0;x<=counts[i];x++){plus[i]=x;check_signed(j+1,plus,h);}return;}
  signed_total[N]++;array<int,13>d{};for(int k=0;k<(int)rs.size();k++){int x=0;for(int i:ts)x+=rs[k].val[i]*(2*plus[i]-counts[i]);d[k]=abs(x);if(d[k]==h[k]){signed_invalid[N]++;return;}}
  if(costs_pass(h,d)){signed_pass[N]++;return;}signed_fail[N]++;make_sig(plus);
 }
 void check(){all[N]++;if(separated){split[N]++;return;}
  for(int pi:stab){auto &p=perms[pi];bool less=false,more=false;for(int i:ts){if(counts[i]<counts[p[i]]){less=true;break;}if(counts[i]>counts[p[i]]){more=true;break;}}if(more&&!less){sym[N]++;return;}}
  array<int,13>h{},d{};for(int i=0;i<(int)rs.size();i++){h[i]=size(rs[i].mask);if(h[i]<2){invalid[N]++;return;}d[i]=h[i]-2;}
  if(costs_pass(h,d)){pass[N]++;return;}
  fail[N]++;array<int,13>plus{};check_signed(0,plus,h);
 }
 void rec(int i,int rem){if(i+1==(int)ts.size()){counts[ts[i]]=rem;check();return;}for(int x=1;x<=rem-((int)ts.size()-i-1);x++){counts[ts[i]]=x;rec(i+1,rem-x);}}
 void run(){for(N=max(4,(int)ts.size());N<=maxn;N++)rec(0,N);}
};
int main(int argc,char**argv){if(argc>1)maxn=atoi(argv[1]);assert(maxn>=4&&maxn<=15);if(argc>2)out.open(argv[2]);for(int i=-1;i<=1;i++)for(int j=-1;j<=1;j++)for(int k=-1;k<=1;k++){A a={i,j,k};if(a!=A{}&&canon(a)==a)types.push_back(a);}assert(types.size()==13);A p={0,1,2};do{for(int signs=0;signs<8;signs++){array<int,13> P{};for(int i=0;i<13;i++){A a;for(int j=0;j<3;j++)a[j]=types[i][p[j]]*((signs>>j&1)?-1:1);P[i]=idx(a);}if(find(perms.begin(),perms.end(),P)==perms.end())perms.push_back(P);}}while(next_permutation(p.begin(),p.end()));cerr<<"perms "<<perms.size()<<'\n';
 for(int T=1;T<(1<<13);T++){if(__builtin_popcount((unsigned)T)<3||__builtin_popcount((unsigned)T)>maxn)continue;bool canonical=true;for(auto &p:perms){int t=0;for(int i=0;i<13;i++)if(T>>i&1)t|=1<<p[i];if(t<T){canonical=false;break;}}if(!canonical)continue;Model M;if(M.init(T))M.run();}
 for(int n=4;n<=maxn;n++)cout<<n<<" total "<<all[n]<<" split "<<split[n]<<" sym "<<sym[n]<<" invalid "<<invalid[n]<<" pass "<<pass[n]<<" fail "<<fail[n]<<" signed "<<signed_total[n]<<" invalid "<<signed_invalid[n]<<" pass "<<signed_pass[n]<<" fail "<<signed_fail[n]<<" signatures "<<sigs[n].size()<<'\n';
 for(int n=4;n<=maxn;n++){ofstream f("/tmp/rank3_penalty_"+to_string(n)+".txt");for(auto &v:sigs[n]){for(int x:v)f<<x<<' ';f<<'\n';}}
}
