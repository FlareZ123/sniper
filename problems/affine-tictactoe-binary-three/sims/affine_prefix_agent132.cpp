#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <set>
#include <stdexcept>
#include <unordered_map>
#include <vector>
using U=uint32_t; using K=uint64_t;
U bit(int p){return U(1)<<p;} int pc(U x){return __builtin_popcount(x);} int first(U x){return __builtin_ctz(x);}
K key(U a,U b){return K(a)|(K(b)<<32);} K mix(K x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
void need(bool q,const char* s){if(!q)throw std::runtime_error(s);}
std::vector<U> flats; std::array<U,32> hyp{};
void init(){
 for(int l=1;l<32;l++) for(int p=0;p<32;p++) if(!(__builtin_parity(l&p)))hyp[l]|=bit(p);
 // Unique RREF 3-row bases: pivot entries 1, all other pivot-column entries 0,
 // all entries left of each pivot 0. Enumerate free binary coordinates.
 std::set<U> result;int dirs=0;
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)for(int k=j+1;k<5;k++){
  int piv[3]={i,j,k};std::vector<std::pair<int,int>> cells;
  for(int r=0;r<3;r++)for(int c=piv[r]+1;c<5;c++)if(c!=i&&c!=j&&c!=k)cells.push_back({r,c});
  for(unsigned t=0;t<(1u<<cells.size());t++){
   int row[3]={1<<i,1<<j,1<<k};for(unsigned h=0;h<cells.size();h++)if(t&(1u<<h))row[cells[h].first]|=1<<cells[h].second;
   U covered=0;++dirs;
   for(int a=0;a<32;a++)if(!(covered&bit(a))){U f=0;for(int z=0;z<8;z++){int x=a;for(int r=0;r<3;r++)if(z&(1<<r))x^=row[r];f|=bit(x);}need(pc(f)==8&&!(covered&f),"cosets");covered|=f;need(result.insert(f).second,"RREF duplicate");}
   need(covered==~U(0),"coset cover");
  }
 }
 need(dirs==155&&result.size()==620,"flat census");flats.assign(result.begin(),result.end());
 for(int p=0;p<32;p++){int n=0;for(U f:flats)n+=bool(f&bit(p));need(n==155,"incidence");}
}
struct Image{K s;U map;};
// Hyperplane-count signature; collisions or incomplete orbit compression
// affect runtime only, because each image is an actual affine bijection.
Image image(U a,U b){
 if(!(a|b))return {0,0};
 std::array<K,32> sig{};const int na=pc(a),nb=pc(b);
 for(int l=1;l<32;l++){
  int x=pc(a&hyp[l]),y=pc(b&hyp[l]);K h0=mix(1+17*x+y),h1=mix(1+17*(na-x)+nb-y);
  for(int p=0;p<32;p++)sig[p]+=hyp[l]&bit(p)?h0:h1;
 }
 for(int p=0;p<32;p++)sig[p]=(sig[p]&((K(1)<<62)-1))|((a&bit(p)?K(0):b&bit(p)?K(1):K(2))<<62);
 int v[32];v[0]=int(std::min_element(sig.begin(),sig.end())-sig.begin());U seen=bit(v[0]);U map=v[0];
 for(int n=1;n<32;n*=2){
  int q=-1;
  if(!((a|b)&~seen))q=first(~seen);
  else for(U candidates=~seen;candidates;candidates&=candidates-1){int p=first(candidates);if(q<0){q=p;continue;}int dp=p^v[0],dq=q^v[0];for(int j=0;j<n;j++){K sp=sig[v[j]^dp],sq=sig[v[j]^dq];if(sp!=sq){if(sp<sq)q=p;break;}}}
  int d=q^v[0];map|=U(d)<<(5*(1+__builtin_ctz(unsigned(n))));
  for(int j=0;j<n;j++){v[n+j]=v[j]^d;need(!(seen&bit(v[n+j])),"not affine basis");seen|=bit(v[n+j]);}
 }
 U aa=0,bb=0;for(int p=0;p<32;p++){if(a&bit(v[p]))aa|=bit(p);if(b&bit(v[p]))bb|=bit(p);}
 need(pc(aa)==na&&pc(bb)==nb,"transport");return {key(aa,bb),map};
}
struct Node{K parent;U affine;int move;};
using Score=std::array<int,9>;
int explore(int depth,size_t maxnodes,const char* certificate){
 std::ofstream out; if(certificate){out.open(certificate);need(bool(out),"certificate output");out<<"affine-prefix-dag-v1 "<<depth<<"\n";}
 std::unordered_map<K,Node> prev;prev.reserve(1000000);prev.emplace(0,Node{0,0,-1});
 std::vector<K> pending{0};uint64_t edges=0,term=0,maker=0,breaker=0,ties=0;std::array<uint64_t,33> levels{};
 for(size_t it=0;it<pending.size();it++){
  K s=pending[it];U a=U(s),b=U(s>>32),free=~(a|b);int na=pc(a),nb=pc(b);bool m=na==nb;need(!(a&b)&&(m||na==nb+1)&&na<=16,"state");++levels[na+nb];
  std::array<Score,32> score{};bool viable=false;
  for(U f:flats)if(!(b&f)){
   int r=8-pc(a&f);
   if(!r){std::cout<<"LOSS mode="<<depth<<" after "<<it<<" explored states\n";std::vector<K> path;for(K p=s;;p=prev.at(p).parent){path.push_back(p);if(!p)break;}std::reverse(path.begin(),path.end());for(K p:path){auto z=prev.at(p);std::cout<<std::hex<<p<<" move="<<z.move<<" map="<<z.affine<<'\n';}std::cout<<std::dec;return 1;}
   if(r>16-na)continue;
   viable=true;for(U z=f&free;z;z&=z-1){auto &v=score[first(z)];v[0]+=1<<(8-r);if(r<=depth)++v[r];}
  }
  if(!viable){++term;if(out.is_open())out<<std::hex<<s<<" T\n";continue;}
  U moves=free;
  if(m)++maker;else{++breaker;Score best{};for(U z=free;z;z&=z-1)best=std::max(best,score[first(z)]);moves=0;for(U z=free;z;z&=z-1)if(score[first(z)]==best)moves|=bit(first(z));ties+=pc(moves)>1;}
  need(moves!=0,"no moves");
  if(out.is_open())out<<std::hex<<s<<(m?" M":" G");
  for(U z=moves;z;z&=z-1){int p=first(z);Image q=image(m?a|bit(p):a,m?b:b|bit(p));++edges;
   if(out.is_open())out<<" "<<std::hex<<p<<" "<<q.map;
   if(prev.emplace(q.s,Node{s,q.map,p}).second)pending.push_back(q.s);
  }
  if(out.is_open())out<<"\n";
  if(it%100000==0)std::cerr<<"progress "<<it<<" / "<<pending.size()<<"\n";
  if(pending.size()>maxnodes){std::cout<<"LIMIT "<<pending.size()<<"\n";return 2;}
 }
 if(out.is_open()){out.close();need(bool(out),"certificate write failed");}
 std::cout<<"PASS "<<depth<<" states="<<pending.size()<<" edges="<<edges<<" terminal="<<term<<" Maker="<<maker<<" Breaker="<<breaker<<" ties="<<ties<<"\n";
 for(unsigned i=0;i<levels.size();i++){if(levels[i])std::cout<<i<<":"<<levels[i]<<" ";}std::cout<<"\n";return 0;
}
int main(int argc,char**argv){try{need(argc==2||argc==3,"usage: affine132 depth [certificate]");std::string mode=argv[1];int depth=mode=="lex"?8:mode=="weight"?0:std::stoi(mode);need(0<=depth&&depth<=8,"mode");init();return explore(depth,3000000,argc==3?argv[2]:nullptr);}catch(const std::exception&e){std::cerr<<e.what()<<"\n";return 3;}}
