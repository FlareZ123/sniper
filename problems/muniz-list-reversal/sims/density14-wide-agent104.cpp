// A29 residual exact cover, widened to 256-bit masks; byte-string path encoding supports cap <= 255.
// C++17; assertions must remain enabled.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using Mask=boost::multiprecision::uint256_t; using Word=vector<int>; using Path=vector<Word>;
static uint64_t mix64(uint64_t x){x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);}
static uint64_t chunk(Mask x,unsigned s){return static_cast<uint64_t>(x>>s);}
struct Hash { size_t operator()(Mask m)const{uint64_t h=0x9e3779b97f4a7c15ull;for(unsigned i=0;i<4;i++)h=mix64(h^mix64(chunk(m,64*i)+0x9e3779b97f4a7c15ull*i));return h;} };
// Cache equality is exact; hash collisions only replace negative entries.
struct Cache {
 static constexpr size_t N=1<<22;
 static const Mask empty;
 unordered_set<Mask,Hash> small;
 vector<Mask> tab;
 static size_t index(Mask x){uint64_t h=0;for(unsigned i=0;i<4;i++)h^=mix64(chunk(x,64*i)+0x9e3779b97f4a7c15ull*i);return h&(N-1);}
 bool count(Mask x)const{return tab.empty()?small.count(x):tab[index(x)]==x;}
 void insert(Mask x){assert(x!=empty);if(!tab.empty()){tab[index(x)]=x;return;}small.insert(x);if(small.size()>=100000){tab.assign(N,empty);for(Mask m:small)tab[index(m)]=m;small.clear();small.rehash(0);}}
};
const Mask Cache::empty=~Mask(0);
int label(Mask x){assert(x!=0);for(unsigned i=0;i<4;i++){uint64_t w=chunk(x,64*i);if(w)return int(64*i+__builtin_ctzll(w)+1);}assert(false);return 0;}
int pc(Mask m){int z=0;for(unsigned i=0;i<4;i++)z+=__builtin_popcountll(chunk(m,64*i));return z;}
Mask bit(int x){assert(x>0&&x<=255);return Mask(1)<<(x-1);}
int threshold(int r){return 4*((9*r+3)/4)+2*r+26;}
// All criteria are sufficient, not assumptions about the finite search.
bool analytic(int cap,int a,int b,int r){
 int d=b-a,H=(a-1)/2;
 if(H>=(9*r+3)/4+6)return true;
 if(d<=a && (d-1)/2>r)return true;
 if(d>a && (d-1)/2>r+min(r,d-a-1)+2)return true;
 if(max(1,a+b-cap)+2*r+2<=(b-1)/2)return true;
 assert(a+b<=threshold(r));return false;
}
struct Cover {
 int cap,a,b,r; bool tr; vector<Mask> family; Cache impossible; vector<vector<uint64_t>> covers, missed; int stride=0;
 uint64_t nodes=0,added=0; array<uint64_t,5> uses{};
 Cover(int c,int x,int y,int z,bool t):cap(c),a(x),b(y),r(z),tr(t){}
 int paircap()const{return cap-int(tr);}
 bool valid(const Word&w,int c,Mask F=0){Mask m=F;for(int x:w){if(x<=0||x>c||(m&bit(x)))return false;m|=bit(x);}return !w.empty();}
 bool merge(const Word&x,const Word&y){if(x.size()!=y.size()+1)return false;for(size_t i=0;i<y.size();++i){bool ok=true;for(size_t j=0;j<y.size();++j){int want=j<i?x[j]:j==i?x[j]+x[j+1]:x[j+1];if(y[j]!=want){ok=false;break;}}if(ok)return true;}return false;}
 bool add(Path p,bool triple=false){
  assert(!p.empty());assert(!triple||tr);assert(p.front()==(triple?Word{cap,a,b}:Word{a,b}));assert(p.back()==(triple?Word{cap,b,a}:Word{b,a}));
  Mask m=0;for(size_t i=0;i<p.size();i++){if(!valid(p[i],triple?cap:paircap()))return false;if(i)assert(merge(p[i-1],p[i])||merge(p[i],p[i-1]));for(int x:p[i])m|=bit(x);}
  m&=~(bit(a)|bit(b)|(triple?bit(cap):Mask(0)));
  for(Mask v:family)if((v&m)==v)return false;
  family.erase(remove_if(family.begin(),family.end(),[&](Mask v){return (v&m)==m;}),family.end());family.push_back(m);added++;return true;
 }
 void prepare(){
  stride=(family.size()+63)/64;covers.assign(cap+1,vector<uint64_t>(stride));
  for(size_t i=0;i<family.size();i++)for(Mask m=family[i];m;m&=m-1)covers[label(m)][i/64]|=uint64_t(1)<<(i%64);
  missed.assign(r+1,vector<uint64_t>(stride));
  fill(missed[r].begin(),missed[r].end(),~uint64_t(0));
  if(stride&&family.size()%64)missed[r].back()=(uint64_t(1)<<(family.size()%64))-1;
 }
 bool hits(Mask chosen,int k,Mask&out){
  ++nodes;if(impossible.count(chosen))return false;
  const auto& miss=missed[k];Mask best=0,disjoint=0;int dc=0;bool any=false;
  for(int j=0;j<stride;j++)for(uint64_t z=miss[j];z;z&=z-1){Mask m=family[64*j+__builtin_ctzll(z)];if(!any){any=true;best=m;}
    if(!(m&disjoint)){disjoint|=m;if(++dc>k){impossible.insert(chosen);return false;}}}
  if(!any){out=chosen;return true;}if(k==0||best==0){impossible.insert(chosen);return false;}
  array<pair<int,int>,256> opts{};int cnt=0;
  for(Mask m=best;m;m&=m-1){int x=label(m),c=0;for(int j=0;j<stride;j++)c+=__builtin_popcountll(miss[j]&covers[x][j]);opts[cnt++]={c,x};}
  sort(opts.begin(),opts.begin()+cnt,[](auto u,auto v){return u.first>v.first;});
  array<int,256> reps{};int nr=0;
  for(int i=0;i<cnt;i++){auto [c,x]=opts[i];bool dominated=false;
   for(int l=0;l<nr;l++){int y=reps[l];bool subset=true;for(int j=0;j<stride;j++)if(miss[j]&covers[x][j]&~covers[y][j]){subset=false;break;}if(subset){dominated=true;break;}}
   if(dominated) continue;
   reps[nr++]=x;
   for(int j=0;j<stride;j++)missed[k-1][j]=miss[j]&~covers[x][j];
   if(hits(chosen|bit(x),k-1,out))return true;
  }
  impossible.insert(chosen);return false;
 }
 void seed(){
  int S=a+b,d=b-a;
  for(int x=max(1,S-paircap());x<=paircap();x++)if(x!=a&&x!=b&&2*x!=S){int y=S-x;Word p=x>a?Word{a,x-a,y}:Word{x,a-x,b};Word q=b>x?Word{x,b-x,a}:Word{b,x-b,y};add({{a,b},p,{x,y},q,{b,a}});}
  for(int x=1;x<b;x++){int y=b-x;add({{a,b},{a,x,y},{a+x,y},{x,a,y},{x,a+y},{x,y,a},{b,a}});}
  for(int p=1;p<a;p++){int x=a-p;add({{a,b},{x,p,b},{x,p,d,a},{x,p+d,a},{b,a}});}
  if(tr)for(int x=1;x<=cap-b;x++)add({{cap,a,b},{cap-x,x,a,b},{cap-x,a+x,b},{cap-x,a+x,d,a},{cap-x,b+x,a},{cap-x,x,b,a},{cap,b,a}},true);
 }
 bool clear(Mask F,initializer_list<int> xs){for(int x:xs)if(x<=0||x>cap||(F&bit(x)))return false;return true;}
 bool buffer(Mask F){int d=b-a;for(int p=1;p<a;p++){int x=a-p;if(!clear(F,{p,x,d+p}))continue;for(int q=1;q<a&&d+p+q<=paircap();q++){int y=a-q,t=d+p+q;if(!clear(F,{q,y,d+q,t}))continue;if(add({{a,b},{x,p,b},{x,p,d+q,y},{x,t,y},{x,d+p,q,y},{b,q,y},{b,a}}))return true;}}return false;}
 bool transfer(Mask F){int S=a+b,c=paircap();vector<int> prev(c+1,-1),queue{a};vector<Word> via(c+1);prev[a]=a;for(size_t i=0;i<queue.size();i++){int x=queue[i];if(x==b){vector<int> chain;for(int z=b;;z=prev[z]){chain.push_back(z);if(z==a)break;}reverse(chain.begin(),chain.end());Path p{{a,b}};for(size_t j=1;j<chain.size();j++){int z=chain[j];p.push_back(via[z]);p.push_back({z,S-z});}return add(p);}
   for(int z=max(1,S-c);z<=c;z++)if(prev[z]<0&&valid({z,S-z},c,F)){Word w{min(x,z),abs(z-x),S-max(x,z)};if(valid(w,c,F)){prev[z]=x;via[z]=w;queue.push_back(z);}}}return false;}
 bool three(Mask F){int h=paircap()-a;for(int x=1;x<=h&&x<b;x++)if(clear(F,{x,a+x,b-x}))for(int y=1;y<=h&&y<b-x;y++){int z=b-x-y;if(z>h||!clear(F,{y,z,a+y,a+z}))continue;if(add({{a,b},{a,x,b-x},{a,x,y,z},{a+x,y,z},{x,a,y,z},{x,a+y,z},{x,y,a,z},{x,y,a+z},{x,y,z,a},{x,b-x,a},{b,a}}))return true;}return false;}
 static string enc(const Word&w){string s;for(int x:w)s.push_back(char(x));return s;}
 static Word dec(const string&s){Word w;for(unsigned char x:s)w.push_back(x);return w;}
 bool bfs(Mask F,bool t){
  int c=t?cap:paircap();string start=enc(t?Word{cap,a,b}:Word{a,b}),target=enc(t?Word{cap,b,a}:Word{b,a});
  vector<string> front[2]={{start},{target}};unordered_map<string,string> prev[2]={{{start,{}}},{{target,{}}}};
  while(!front[0].empty()&&!front[1].empty()){
   if(prev[0].size()+prev[1].size()>2000000)return false;
   int side=front[0].size()<=front[1].size()?0:1;vector<string> next;string meet;
   for(const auto&s:front[side]){
    auto ins=[&](Word w){if(!valid(w,c,F))return;string z=enc(w);if(prev[side].emplace(z,s).second){if(prev[1-side].count(z))meet=z;next.push_back(z);}};
    Word w=dec(s);for(size_t i=0;i+1<w.size()&&meet.empty();i++){Word v=w;v[i]+=v[i+1];v.erase(v.begin()+i+1);ins(v);}
    for(size_t i=0;i<w.size()&&meet.empty();i++) {
     for(int x=1;x<w[i]&&meet.empty();x++){Word v=w;v[i]-=x;v.insert(v.begin()+i,x);ins(v);}
    }
    if(!meet.empty())break;
   }
   if(!meet.empty()){Path p;for(string z=meet;!z.empty();z=prev[0].at(z))p.push_back(dec(z));reverse(p.begin(),p.end());for(string z=prev[1].at(meet);!z.empty();z=prev[1].at(z))p.push_back(dec(z));return add(p,t);}front[side]=move(next);
  }return false;
 }
 bool run(){seed();Mask F=0;for(;;){sort(family.begin(),family.end(),[](Mask x,Mask y){return pc(x)<pc(y);});prepare();if(!hits(0,r,F))return true;if(buffer(F)){uses[0]++;continue;}if(transfer(F)){uses[1]++;continue;}if(three(F)){uses[2]++;continue;}if(bfs(F,false)){uses[3]++;continue;}if(tr&&bfs(F,true)){uses[4]++;continue;}cerr<<"FAIL cap="<<cap<<" a="<<a<<" b="<<b<<" r="<<r<<" tr="<<tr<<" F=";for(int x=1;x<=cap;x++)if(F&bit(x))cerr<<x<<",";cerr<<"\n";return false;}}
};
int main(int argc,char**argv){assert(argc==5||argc==7);int lo=atoi(argv[1]),hi=atoi(argv[2]),r=atoi(argv[3]),mode=atoi(argv[4]);assert(lo>2&&hi<=255&&lo<=hi&&r>=0&&(mode==1||mode==2));bool tr=mode==2;
 for(int n=lo;n<=hi;n++){uint64_t total=0,skip=0,checked=0,nodes=0,paths=0,added=0;array<uint64_t,5> uses{};int c=n-int(tr);int amin=argc==7?atoi(argv[5]):1,amax=argc==7?atoi(argv[6]):c-1;
  for(int a=amin;a<=min(amax,c-1);a++)for(int b=tr?a+1:c;b<=c;b++)if(a+b>n){total++;if(analytic(c,a,b,r)){skip++;continue;}Cover s(n,a,b,r,tr);if(!s.run())return 1;checked++;nodes+=s.nodes;paths+=s.family.size();added+=s.added;for(int i=0;i<5;i++)uses[i]+=s.uses[i];}
  assert(total==skip+checked);if(argc==5){uint64_t expected=0;for(int a=1;a<c;a++)for(int b=tr?a+1:c;b<=c;b++)expected+=a+b>n;assert(total==expected);}
  cout<<"PASS n="<<n<<" r="<<r<<" mode="<<mode<<" total="<<total<<" analytic="<<skip<<" finite="<<checked<<" nodes="<<nodes<<" footprints="<<paths<<" additions="<<added<<" buffers="<<uses[0]<<" transfers="<<uses[1]<<" three="<<uses[2]<<" pairbfs="<<uses[3]<<" triplebfs="<<uses[4]<<endl;
 }
}
