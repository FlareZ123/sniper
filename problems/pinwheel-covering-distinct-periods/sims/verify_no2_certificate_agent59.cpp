// Independent certificate consumer for the finite no-period-two lemma.
// Input: text periodic words emitted by the pinned Agent24 search.
// No search states, search outcomes or expected author counters are trusted.
// g++ -O3 -std=c++17 verify_no2_certificate_agent59.cpp -o check
// ./check cycles.txt [threshold numerator] [threshold denominator]
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <sstream>
#include <stdexcept>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using I=long long;
using Key=std::array<uint64_t,2>;
using Counts=std::array<int,21>;
constexpr I L=232792560;
const std::vector<int> alphabet={3,4,5,6,7,8,9,11,12,13,14,15,16,17,18,19,20};
void require(bool b,const char* why){if(!b)throw std::runtime_error(why);}
Key key(const Counts& c){
 Key k={0,0};
 for(int p=1;p<=20;++p){require(c[p]>=0&&c[p]<32,"bad multiplicity");int j=p-1;k[j/10]|=uint64_t(c[p])<<(5*(j%10));}
 return k;
}
struct Hash {size_t operator()(const Key& k)const{uint64_t h=k[0]^((k[1]<<27)|(k[1]>>37));h^=h>>30;h*=0xbf58476d1ce4e5b9ULL;h^=h>>27;h*=0x94d049bb133111ebULL;return h^(h>>31);}};
I mass(const Counts& c){I d=0;for(int p=1;p<=20;++p)d+=c[p]*(L/p);return d;}
I weight(int p){return L/(p>10?p-1:p);}
std::unordered_set<Key,Hash> words;
std::unordered_map<Key,bool,Hash> memo;
I by_cycle=0,by_rotate=0,by_dyadic=0,by_pair=0,by_fold=0,cache_hits=0;

// A team word lifts by rotating its x labels iff the x-th following
// team occurrence always lies >=p time slots ahead. Check this directly,
// including the possibility of traversing the word more than once.
void validate_word(const Counts& c,const std::vector<int>& w){
 require(!w.empty(),"empty word");
 std::array<std::vector<I>,21> pos;
 for(I i=0;i<(I)w.size();++i){int p=w[i];require(p>=1&&p<=20&&c[p]>0,"invalid word symbol");pos[p].push_back(i);}
 for(int p=1;p<=20;++p){const auto& t=pos[p];I n=t.size();if(!n)continue;for(I i=0;i<n;++i){I j=i+c[p];I gap=t[j%n]+(j/n)*(I)w.size()-t[i];require(gap>=p,"invalid periodic gap");}}
}
void read_words(const char* file){
 std::ifstream in(file);require(bool(in),"cannot open words");std::string line;I total=0,letters=0;
 while(std::getline(in,line)){
  auto colon=line.find(':');require(colon!=std::string::npos,"missing delimiter");std::stringstream a(line.substr(0,colon)),b(line.substr(colon+1));Counts c{};int p,n=0;while(a>>p){require(p>=1&&p<=20,"bad input period");++c[p];++n;}require(a.eof()&&n>=1&&n<=19,"bad input list");std::vector<int>w;while(b>>p)w.push_back(p);require(b.eof(),"bad word data");validate_word(c,w);words.insert(key(c));++total;letters+=w.size();
 }
 require(in.eof()&&!words.empty(),"empty or incomplete certificate file");std::cout<<"WORDS checked="<<total<<" distinct_inputs="<<words.size()<<" symbols="<<letters<<std::endl;
}

// Only positive decisions certify anything. Every recursive operation
// strictly decreases the total number of agents; memo false is merely
// failure to certify by these operations, not a noncoverability verdict.
bool certify(const Counts& c){
 int n=0,largest=0,second=0;I d=0;int dyadic=0;
 for(int p=1;p<=20;++p){if(c[p]==0)continue; if(c[p]>=p){++by_rotate;return true;}n+=c[p];second=c[p]>=2?p:largest;largest=p;d+=c[p]*(L/p);int q=1;while(q<p)q*=2;dyadic+=c[p]*(32/q);}
 if(n==0||d<L)return false;
 if(n>=largest){++by_rotate;return true;}
 if(dyadic>=32){++by_dyadic;return true;}
 Key k=key(c);
 if(words.count(k)){++by_cycle;return true;}
 auto it=memo.find(k);if(it!=memo.end()){++cache_hits;return it->second;}
 auto store=[&](bool v){if(memo.size()<2000000)memo.emplace(k,v);return v;};
 if(n>=2){Counts t=c;--t[largest];--t[second];++t[std::min(second,(largest+1)/2)];if(certify(t)){++by_pair;return store(true);}}
 // Descending period, not the author's density-sorted group order.
 for(int a=20;a>=2;--a){int x=c[a];if(x==0)continue;Counts t{};for(int p=1;p<=20;++p)if(p!=a&&c[p]){int q=(p*(a-x)+a-1)/a;require(q>=1&&q<=20,"bad fold");t[q]+=c[p];}if(certify(t)){++by_fold;return store(true);}}
 return store(false);
}

I nodes=0,crossings=0,maximal=0,covered=0,nonminimal=0,nonmaximal=0;Counts current{};I threshold;
// Distinct traversal: recurse on multiplicities by alphabet coordinate,
// not on appended agents. Use minimal-length/maximal-sum dominance.
void enumeration(int j,int n,I d){
 ++nodes;
 if(d>=threshold){
  ++crossings;
  for(int p:alphabet)if(current[p]&&d-weight(p)>=threshold){++nonminimal;return;}
  for(int i=0;i+1<(int)alphabet.size();++i){int p=alphabet[i],q=alphabet[i+1];if(current[p]&&d-weight(p)+weight(q)>=threshold){++nonmaximal;return;}}
  ++maximal;
  if(!certify(current)){std::cerr<<"UNCERTIFIED: ";for(int p:alphabet)for(int i=0;i<current[p];++i)std::cerr<<p<<' ';std::cerr<<'\n';throw std::runtime_error("incomplete positive cover");}
  ++covered;return;
 }
 if(j==(int)alphabet.size()||n==19)return;
 int p=alphabet[j];int cap=std::min(p-1,19-n);
 for(int x=0;x<=cap;++x){current[p]=x;enumeration(j+1,n+x,d+x*weight(p));if(d+x*weight(p)>=threshold)break;}
 current[p]=0;
}
int main(int argc,char**argv){
 try{
 require(argc==2||argc==4,"usage: check words [num den]");I num=3239543,den=2800512;if(argc==4){num=std::stoll(argv[2]);den=std::stoll(argv[3]);}require(num>0&&den>0&&num<1000000000&&den<1000000000,"bad threshold");threshold=(num*L+den-1)/den;
 read_words(argv[1]); enumeration(0,0,0);
 std::cout<<"threshold="<<threshold<<"/"<<L<<" nodes="<<nodes<<" crossings="<<crossings<<" nonminimal="<<nonminimal<<" nonmaximal="<<nonmaximal<<" maximal="<<maximal<<" covered="<<covered<<"\n";
 std::cout<<"positive paths rotation="<<by_rotate<<" dyadic="<<by_dyadic<<" pair="<<by_pair<<" fold="<<by_fold<<" explicit_gap="<<by_cycle<<" cache_hits="<<cache_hits<<"\n";
 require(maximal==covered&&maximal>0,"incomplete enumeration");std::cout<<"PASS independent bounded certificate consumer\n";
 }catch(const std::exception& e){std::cerr<<e.what()<<'\n';return 1;}
}
