
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <vector>
#include <unordered_set>
#include <chrono>
#include <limits>
using namespace std;
using U=uint64_t;
template<int N>struct Bit{array<U,N>x{};bool operator==(const Bit&o)const{return x==o.x;}};
template<int N>bool sub(const Bit<N>&a,const Bit<N>&b){for(int j=0;j<N;j++)if(a.x[j]&~b.x[j])return false;return true;}
template<int N>bool hit(const Bit<N>&a,const Bit<N>&b){for(int j=0;j<N;j++)if(a.x[j]&b.x[j])return true;return false;}
template<int N>void setb(Bit<N>&a,int i){a.x[i/64]|=1ULL<<(i%64);}
template<int N>vector<int> elems(const Bit<N>&a){vector<int>v;for(int z=0;z<N;z++){U m=a.x[z];while(m){int i=__builtin_ctzll(m);m&=m-1;v.push_back(64*z+i);}}return v;}
int K,L;vector<int>perm;array<vector<int>,2>accept;vector<int16_t>T;
int at(int op,int i,int j){return T[(size_t(op)*K+i)*K+j];}
using Row=vector<U>;
struct RH{size_t operator()(const Row&r)const{U h=1469598103934665603ULL;for(U x:r){h^=x;h*=1099511628211ULL;}return h;}};
Row sw(const Row&a){Row b(K);for(int i=0;i<K;i++)b[perm[i]]=a[i];return b;}
Row canon(Row a){Row b=sw(a);return min(a,b);}
U uadd(U a,U b){assert(a<=numeric_limits<U>::max()-b);return a+b;}
U times(U a,U b){__uint128_t x=(__uint128_t)a*b;assert(x<=numeric_limits<U>::max());return U(x);}
struct Info{
 Row v;Bit<3>sup;vector<pair<int,U>>nz;vector<U>dot,fd;Bit<6>fsup;vector<pair<int,U>>fnz;array<U,4>froot{};
};
vector<vector<int>>B,det,invdet;vector<int>sel;vector<array<Bit<6>,2>>BC;vector<array<vector<int>,2>>BCelems;
Info info(Row v){
 Info x;x.v=move(v);
 for(int i=0;i<K;i++)if(x.v[i]){setb(x.sup,i);x.nz.emplace_back(i,x.v[i]);}
 for(auto&b:B){U d=0;for(int i:b)d=uadd(d,x.v[i]);x.dot.push_back(d);}
 x.fd.resize(L);
 for(auto[i,y]:x.nz)for(int f:invdet[i])x.fd[f]=uadd(x.fd[f],y);
 for(int f=0;f<L;f++)if(x.fd[f]){setb(x.fsup,f);x.fnz.emplace_back(f,x.fd[f]);}
 for(int e=0;e<2;e++)for(int side=0;side<2;side++)for(int i:accept[e])x.froot[2*e+side]=uadd(x.froot[2*e+side],times(x.v[i],3-(sel[i]>>side&1)));
 return x;
}
Row merge(const Info&a,const Info&b,int op){
 Row r(K);for(auto [i,x]:a.nz)for(auto [j,y]:b.nz){int k=at(op,i,j);if(k>=0)r[k]=uadd(r[k],times(x,y));}return canon(move(r));
}
bool rawdom(const Info&a,const Info&b){if(!sub(a.sup,b.sup))return false;for(auto [i,x]:a.nz)if(x>b.v[i])return false;return true;}
bool fdom(const Info&a,const Info&b){
 if(!sub(a.fsup,b.fsup))return false;
 for(auto [i,x]:a.fnz)if(x>b.fd[i])return false;
 return true;
}

bool strict(const Info&a,const Info&b,U d){
 for(int e=0;e<4;e++)if(b.froot[e]<a.froot[e]||b.froot[e]-a.froot[e]<d)return false;
 if(!sub(a.fsup,b.fsup))return false;
 bool raw=true;U half=(d+1)/2;
 for(size_t j=0;j<a.dot.size();j++)if(b.dot[j]<a.dot[j]||b.dot[j]-a.dot[j]<half){raw=false;break;}
 if(raw&&rawdom(a,b))return true;
 if(!fdom(a,b))return false;
 Bit<6>pos,large2,large3;vector<U>q(L);
 for(int i=0;i<L;i++){q[i]=b.fd[i]-a.fd[i];if(q[i])setb(pos,i);if(q[i]>=(d+1)/2)setb(large2,i);if(q[i]>=(d+2)/3)setb(large3,i);}
 if(d<=2){for(auto&c:BC)if(!hit(pos,c[0]))return false;return true;}
 for(size_t j=0;j<BC.size();j++){
  if(hit(large2,BC[j][0])||hit(large3,BC[j][1]))continue;
  if(!hit(pos,BC[j][0]))return false;
  __uint128_t sum=0;
  for(int f:BCelems[j][0]){sum+=2*(__uint128_t)q[f];if(sum>=d)break;}
  if(sum<d)for(int f:BCelems[j][1]){sum+=q[f];if(sum>=d)break;}
  if(sum<d)return false;
 }
 return true;
}
bool terminal(const Info&x,int n){for(U f:x.froot)if(f<(unsigned)(n-1))return false;return true;}
int main(int argc,char**argv){
 if(argc<6)return 2;ifstream in(argv[1]);assert(in);in>>K;assert(K<=192);
 perm.resize(K);for(int&i:perm)in>>i;
 for(int e=0;e<2;e++)for(int i=0,x;i<K;i++){in>>x;if(x)accept[e].push_back(i);}
 Row base(K);for(U&i:base)in>>i;
 T.resize(size_t(5)*K*K);for(auto&x:T)in>>x;assert(in);
 ifstream cert(argv[2]);assert(cert);int nr,nb,x;cert>>nr>>nb;for(int j=0;j<nr*K;j++)cert>>x;
 for(int j=0;j<nb;j++){vector<int>b;for(int i=0;i<K;i++){cert>>x;if(x)b.push_back(i);}B.push_back(b);}assert(cert);
 ifstream din(argv[3]);din>>L;assert(L<=384);det.resize(L);invdet.resize(K);
 for(int j=0;j<L;j++)for(int i=0;i<K;i++){din>>x;if(x){det[j].push_back(i);invdet[i].push_back(j);}}assert(din);

 ifstream sin(argv[4]);sel.resize(K);for(int&x:sel)sin>>x;assert(sin);
 ifstream bin(argv[5]);int nc;bin>>nc;
 for(int j=0;j<nc;j++){array<Bit<6>,2>b;for(auto&c:b)for(int i=0;i<L;i++){bin>>x;if(x)setb(c,i);}assert(sub(b[1],b[0]));BC.push_back(b);}assert(bin);
 sort(BC.begin(),BC.end(),[](auto&a,auto&b){return 2*elems(a[0]).size()+elems(a[1]).size()<2*elems(b[0]).size()+elems(b[1]).size();});
 for(auto&b:BC)BCelems.push_back({elems(b[0]),elems(b[1])});
 int cap=argc>6?stoi(argv[6]):50;
 vector<vector<Info>>levels,orients;
 levels.push_back({info(canon(base))});orients.push_back(levels[0]);
 assert(terminal(levels[0][0],2));
 auto start=chrono::steady_clock::now();
 int maxnonempty=0;
 for(int n=1;n<=cap;n++){
  unordered_set<Row,RH>seen;
  vector<Info>keep;vector<array<Info,2>>keep_or;vector<char>active;
  long long strict_removed=0,weak_removed=0,weak_replaced=0,generated=0;
  auto insert=[&](Row v){
   generated++;
   Row key;for(int i=0;i<K;i++)if(v[i]){key.push_back(i);key.push_back(v[i]);}
   if(!seen.insert(move(key)).second)return;
   Info x=info(move(v));
   for(int m=0;m<n;m++){
    U d=n-m;
    for(const Info&y:orients[m])if(strict(y,x,d)){strict_removed++;return;}
   }
   for(size_t i=0;i<keep_or.size();i++)if(active[i]&&(fdom(keep_or[i][0],x)||fdom(keep_or[i][1],x))){weak_removed++;return;}
   Info xx=info(sw(x.v));
   for(size_t i=0;i<keep_or.size();i++)if(active[i]&&(fdom(x,keep_or[i][0])||fdom(xx,keep_or[i][0]))){active[i]=0;weak_replaced++;}
   if(!terminal(x,n+2)){cerr<<"FAIL size "<<n+2<<endl;exit(4);}
   keep_or.push_back({move(x),move(xx)});active.push_back(1);
  };
  for(int a=0;a<n;a++){int b=n-1-a;for(const Info&v:orients[a])for(const Info&w:orients[b])for(int op=1;op<5;op++)insert(merge(v,w,op));}
  for(int a=1;a<=n/2;a++){int b=n-a;for(const Info&v:orients[a])for(const Info&w:orients[b])insert(merge(v,w,0));}
  vector<Info>ors;
  for(size_t i=0;i<keep_or.size();i++)if(active[i]){keep.push_back(keep_or[i][0]);ors.push_back(move(keep_or[i][0]));if(keep_or[i][1].v!=ors.back().v)ors.push_back(move(keep_or[i][1]));}
  if(!keep.empty())maxnonempty=n;
  cerr<<"SIZE "<<n<<" gen "<<generated<<" unique "<<seen.size()<<" strict "<<strict_removed<<" weak "<<weak_removed<<" replaced "<<weak_replaced<<" keep "<<keep.size()<<" oriented "<<ors.size()<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  levels.push_back(move(keep));orients.push_back(move(ors));
  if(n>=2*maxnonempty+1){cerr<<"CLOSED "<<n<<endl;return 0;}
 }
 cerr<<"CAP"<<endl;return 3;
}
