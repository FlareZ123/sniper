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
int maxn=33,minn=16; array<I,34> all{}, pass{},fail{},invalid{},split{},sym{}, signed_total{},signed_invalid{},signed_pass{},signed_fail{}, nodes{},cuts{}; ofstream out;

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
 I choose(int a,int b){if(b<0||b>a)return 0;I z=1;for(int j=1;j<=b;j++)z=z*(a-j+1)/j;return z;}
 bool bound(int j,int rem){
  int Rn=rs.size(),free=0;for(int k=j;k<(int)ts.size();k++)free|=1<<ts[k];
  array<int,13> h{},d{};array<I,13> costs{},ps{};I total=0,target=I(3)*100*(1LL<<(N-1));
  for(int i=0;i<Rn;i++){h[i]=max(2,size(rs[i].mask)+((free&~rs[i].mask)?0:rem));d[i]=h[i]-2;costs[i]=B(N,h[i],d[i],N);ps[i]=P(h[i],d[i],N);total+=costs[i];}
  if(total<=target)return true;
  for(int i=0;i<Rn;i++)if(total-costs[i]+ps[i]<=target)return true;
  for(auto &p:pl){int m=max(4,size(p.active)+((p.active&free)?rem:0));I cross=total,inner=I(2)*100*(1LL<<(N-1)),base=0,best=0;
   for(int i:p.members){cross-=costs[i];I v=B(m,h[i],d[i],N);base+=v;best=max(best,v-ps[i]);}
   inner=min(inner,base-best);
   for(int i:p.members)for(int j:p.members)if(i<j && !(rs[i].mask&rs[j].mask))inner=min(inner,ps[i]+ps[j]);
   if(cross+inner<=target)return true;
  }
  return false;
 }
 void rec(int i,int rem){nodes[N]++;int k=ts.size()-i;I possibilities=k?choose(rem+k-1,k-1):(rem==0);if(!possibilities)return;
  if(separated||bound(i,rem)){pass[N]+=possibilities;cuts[N]++;return;}
  if(i==(int)ts.size()){
    for(auto &r:rs)if(size(r.mask)<2){invalid[N]++;return;}
    fail[N]++;out<<N<<" "<<tm;for(int x:counts)out<<" "<<x;out<<endl;return;
  }
  int x=ts[i];for(int c=0;c<=rem;c++){counts[x]=1+c;rec(i+1,rem-c);}counts[x]=1;
 }
 void run(){for(int i:ts)counts[i]=1;for(N=max(minn,(int)ts.size());N<=maxn;N++){all[N]+=choose(N-1,ts.size()-1);rec(0,N-ts.size());}}

};
int main(int argc,char**argv){if(argc>1)maxn=atoi(argv[1]);if(argc>2)out.open(argv[2]);if(argc>3)minn=atoi(argv[3]);assert(minn>=4&&minn<=maxn&&maxn<=33);for(int i=-1;i<=1;i++)for(int j=-1;j<=1;j++)for(int k=-1;k<=1;k++){A a={i,j,k};if(a!=A{}&&canon(a)==a)types.push_back(a);}assert(types.size()==13);A p={0,1,2};do{for(int signs=0;signs<8;signs++){array<int,13> P{};for(int i=0;i<13;i++){A a;for(int j=0;j<3;j++)a[j]=types[i][p[j]]*((signs>>j&1)?-1:1);P[i]=idx(a);}if(find(perms.begin(),perms.end(),P)==perms.end())perms.push_back(P);}}while(next_permutation(p.begin(),p.end()));cerr<<"perms "<<perms.size()<<'\n';
 for(int T=1;T<(1<<13);T++){if(__builtin_popcount((unsigned)T)<3||__builtin_popcount((unsigned)T)>maxn)continue;bool canonical=true;for(auto &p:perms){int t=0;for(int i=0;i<13;i++)if(T>>i&1)t|=1<<p[i];if(t<T){canonical=false;break;}}if(!canonical)continue;Model M;if(M.init(T))M.run();}
 for(int n=minn;n<=maxn;n++){assert(all[n]==pass[n]+fail[n]+invalid[n]);cout<<n<<" total "<<all[n]<<" invalid "<<invalid[n]<<" pass "<<pass[n]<<" fail "<<fail[n]<<" nodes "<<nodes[n]<<" cuts "<<cuts[n]<<endl;assert(!fail[n]);}
}
