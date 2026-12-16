#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using U=uint64_t;using V=std::vector<int>;
const int N=16;
int pop(int x){return __builtin_popcount((unsigned)x);}int low(int x){return x&-x;}
struct Key{std::array<int,N> a{};int d=0,u=0;bool operator==(const Key&o)const{return a==o.a&&d==o.d&&u==o.u;}};
struct Hash{size_t operator()(const Key&k)const{size_t h=k.d*12345+k.u;for(int x:k.a)h=(h^(x+0x9e3779b9+(h<<6)+(h>>2)));return h;}};
struct Solver{
 int n,s,lim;std::array<int,N> X{},Y{},q{};std::array<std::vector<int>,N> ff;std::array<std::vector<int>,N> known;
 int mover_mask;std::set<V> seen;long long nodes=0,states=0;int depthmax=0;
 Solver(int n_,int s_,int lim_,std::array<int,N> X_,std::array<int,N> Y_,std::array<std::vector<int>,N> F_,int mask):n(n_),s(s_),lim(lim_),X(X_),Y(Y_),ff(F_),mover_mask(mask){for(int i=0;i<n;++i){q[i]=pop(X[i]);assert(pop(Y[i])==q[i]);}}
 int enc(int i,int a){return (i<<s)|a;}int row(int x){return x>>s;}int mask(int x){return x&((1<<s)-1);}
 bool attempt(const V& F,V &path){
  std::array<std::vector<int>,N> f;for(int z:F)f[row(z)].push_back(mask(z));
  std::array<std::vector<signed char>,N> cls;for(int i=0;i<n;++i){cls[i].resize(1<<s,2);}
  auto c=[&](int i,int z){auto& a=cls[i][z];if(a!=2)return (int)a;if(z==X[i]||z==Y[i]||std::find(known[i].begin(),known[i].end(),z)!=known[i].end())return (int)(a=0);for(int b:f[i]){if(z==b)return (int)(a=-1);if(pop(z&b)==q[i]-1)return (int)(a=0);}return (int)(a=1);};
  std::unordered_set<Key,Hash> fail;
  struct Move{int i,j,x,y,a,b,ca,cb,gain;};
  auto dfs=[&](auto&&self,Key k)->bool{
   ++states;int W=0;for(int i=0;i<n;++i)W+=pop(k.a[i]&~Y[i]);if(!W)return true;if(W>2*k.d||k.d==0)return false;if(fail.count(k))return false;
   std::vector<Move> moves;
   for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){int a=k.a[i]&~k.a[j]&mover_mask,b=k.a[j]&~k.a[i]&mover_mask;for(int x;a;a^=x){x=low(a);for(int y,bb=b;bb;bb^=y){y=low(bb);int p=k.a[i]^x^y,t=k.a[j]^x^y;int ca=c(i,p),cb=c(j,t);if(ca<0||cb<0||ca+cb>k.u)continue;int gain=pop(k.a[i]&~Y[i])+pop(k.a[j]&~Y[j])-pop(p&~Y[i])-pop(t&~Y[j]);if(W-gain>2*(k.d-1))continue;moves.push_back({i,j,x,y,p,t,ca,cb,gain});}}}
   std::sort(moves.begin(),moves.end(),[](auto&a,auto&b){return std::tuple(-a.gain,a.ca+a.cb,a.i,a.j,a.x,a.y)<std::tuple(-b.gain,b.ca+b.cb,b.i,b.j,b.x,b.y);});
   for(auto m:moves){Key z=k;z.a[m.i]=m.a;z.a[m.j]=m.b;--z.d;z.u-=m.ca+m.cb;auto old=path.size();if(m.ca)path.push_back(enc(m.i,m.a));if(m.cb)path.push_back(enc(m.j,m.b));if(self(self,z))return true;path.resize(old);}
   fail.insert(k);return false;
  };
  for(int b:{0,1,2,3,4,2*lim}){Key k;k.a=X;k.d=lim;k.u=b;path.clear();if(dfs(dfs,k)){std::sort(path.begin(),path.end());path.erase(std::unique(path.begin(),path.end()),path.end());return true;}}
  return false;
 }
 bool visit(const V& F,int depth){if(!seen.insert(F).second)return true;++nodes;depthmax=std::max(depthmax,depth);V path;if(!attempt(F,path))return false;for(int x:path){V G=F;G.insert(std::lower_bound(G.begin(),G.end(),x),x);if(!visit(G,depth+1))return false;}return true;}
 bool run(){V f;for(int i=0;i<n;++i){for(int a:ff[i]){assert(pop(a)==q[i]&&a!=X[i]&&a!=Y[i]);f.push_back(enc(i,a));}for(int a:ff[i])for(int b:ff[i])if(a!=b)assert(pop(a&b)<=q[i]-2);}std::sort(f.begin(),f.end());return visit(f,0);}
};
struct Profile {int x,y;V f,known;};
int s,h,H;long long all=0,passed=0,failed=0,nodes=0,states=0;int maxdepth=0;bool stop_on_failure=false;
int lab(int i){return 1<<((i+s)%s);}int mand(int i){return lab(i+1)|lab(i-2);}
std::vector<Profile> rowprofs(int p){
 int A=lab(p),B=lab(p-1),pool=H&~(A|B);std::vector<Profile> out;
 for(int sign=0;sign<2;++sign){int present=sign?lab(p+1)|lab(p+2):lab(p-2)|lab(p-3);int absent=sign?lab(p-2)|lab(p-3):lab(p+1)|lab(p+2);int pres1=sign?lab(p+1):lab(p-2),abs1=sign?lab(p-2):lab(p+1);
 if(present&~pool||present&absent)continue;
 int opt=pool&~(present|absent);
 for(int T=opt;;T=(T-1)&opt){int C=T|present;Profile P;P.x=A|C;P.y=B|C;P.known={P.x,P.y};P.f={C|abs1,(C^pres1)|A|B};out.push_back(P);if(!T)break;}}
 return out;
}
void profile_rec(int i,std::array<int,N> X,std::array<int,N> Y,std::array<V,N> F,std::array<V,N> K){
 if(i==s){
  ++all;Solver S(s,s,s,X,Y,F,(1<<s)-1);S.known=K;bool ok=S.run();passed+=ok;failed+=!ok;nodes+=S.nodes;states+=S.states;maxdepth=std::max(maxdepth,S.depthmax);
  if(!ok){std::cout<<"FAIL s="<<s<<" H="<<H<<" X=";for(int j=0;j<s;j++)std::cout<<X[j]<<",";std::cout<<" Y=";for(int j=0;j<s;j++)std::cout<<Y[j]<<",";std::cout<<" F=";for(int j=0;j<s;j++){for(int f:F[j])std::cout<<f<<",";std::cout<<";";}std::cout<<std::endl;if(stop_on_failure)exit(1);}
  if(all%1000==0)std::cerr<<"progress "<<s<<" "<<all<<" "<<passed<<" "<<failed<<" nodes="<<nodes<<" states="<<states<<std::endl;
  return;
 }
 for(auto P:rowprofs(i)){X[i]=P.x;Y[i]=P.y;F[i]=P.f;K[i]=P.known;profile_rec(i+1,X,Y,F,K);}
}
int rot(int m,int t){return ((m<<t)|(m>>(s-t)))&((1<<s)-1);}
int main(int argc,char**argv){s=argc>1?atoi(argv[1]):6;h=argc>2?atoi(argv[2]):5;stop_on_failure=argc>3?atoi(argv[3]):false;int start=argc>4?atoi(argv[4]):0,end=argc>5?atoi(argv[5]):1<<s;assert(s>=5&&s<=15&&h<=s);for(H=start;H<end;++H)if(pop(H)==h){bool ok=true;for(int t=1;t<s;++t)if(rot(H,t)<H)ok=false;for(int p=0;p<s;++p)if(rowprofs(p).empty())ok=false;if(ok)profile_rec(0,{},{},{},{});}std::cout<<"TOTAL s="<<s<<" h="<<h<<" pass="<<passed<<" fail="<<failed<<" nodes="<<nodes<<" states="<<states<<" depth="<<maxdepth<<std::endl;return failed?1:0;}
