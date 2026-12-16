// Finite certificate used by the unbounded-order bounded-port gluing theorem.
// Compile: g++ -O3 -std=c++17 bounded_ports56.cpp -o bounded_ports56
// Run: ./bounded_ports56 6
// Every required positive is checked on a literal permutation. Seeded search
// is only a way to find witnesses; a missed witness is a failure, never an
// assertion of nonmembership. The two small transient connected obstructions
// are checked by all 4! diagonal permutations.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <random>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Group=vector<int>;
struct Comp { string word; int size,rank,odd; vector<int> p; };
struct Atom { Group parts; int size,rank; bool bad,full; };
vector<Comp> comps;
vector<Atom> good,bad;
constexpr int MAXM=32, POOL=32768;
using Perm=array<uint8_t,MAXM>;
vector<Perm> pools[MAXM+1];
uint64_t checks=0,digest=1469598103934665603ULL;
long long atomsGood=0,atomsBad=0,pairsBad=0,triplesBad=0,pairsMixed=0,prefixFinal=0,prefixFullPairs=0;
int maximum=0;
mt19937 rng(5609);
string canon(const string& s){
 int k=s.size(); string best=s,rev(k,'0');
 for(int i=0;i<k;++i){int u=s[(k-i)%k]-'0',v=s[(k-i-1)%k]-'0';rev[i]='0'+2*(1-u/2)+(1-v%2);}
 for(const auto& r:{s,rev})for(int i=0;i<k;++i)best=min(best,r.substr(i)+r.substr(0,i));
 return best;
}
Comp mkcomp(string s){
 int k=s.size();vector<int> p(2*k,-1);int rank=0;
 for(int i=0;i<k;++i){int u=s[i]-'0',v=s[(i+1)%k]-'0';p[2*i+u/2]=2*i+u%2;p[2*((i+1)%k)+1-v/2]=2*i+1-u%2;}
 auto q=p;sort(q.begin(),q.end());for(int i=0;i<2*k;++i){assert(q[i]==i);rank+=((p[i]^i)&1);}
 assert(rank%2==0);rank/=2;
 uint64_t vis=0;int ct=0;for(int i=0;i<2*k;++i)if(!(vis>>i&1)){++ct;int j=i;do{vis|=1ULL<<j;j=p[j];}while(j!=i);}
 return {s,k,rank,ct%2,p};
}
void allwords(int k){for(uint32_t w=0;w<(1u<<(2*k));++w){string s(k,'0');auto z=w;for(int i=k-1;i>=0;--i){s[i]+=z&3;z>>=2;}if(s==canon(s))comps.push_back(mkcomp(s));}}
Group merge(const Group& a,const Group& b){Group c=a;c.insert(c.end(),b.begin(),b.end());sort(c.begin(),c.end());return c;}
pair<int,int> sizeRank(const Group& a){int m=0,r=0;for(int i:a){m+=comps[i].size;r+=comps[i].rank;}return {m,r};}
void print(const Group& a){for(int i:a)cerr<<comps[i].word<<"/";}
vector<uint8_t> literal(const Group& a){vector<uint8_t> p;int at=0,odd=0;for(int i:a){auto& c=comps[i];for(int j:c.p)p.push_back(at+j);at+=2*c.size;odd^=c.odd;}assert(!odd&&at<=2*MAXM);return p;}
bool paired(const vector<uint8_t>& p,const Perm& g){
 uint64_t rem=p.size()==64?~0ULL:(1ULL<<p.size())-1,odd=0;
 while(rem){int i=__builtin_ctzll(rem),j=i,len=0;do{rem^=1ULL<<j;++len;int z=p[j];j=2*g[z/2]+z%2;}while(j!=i);odd^=1ULL<<(len-1);}
 return odd==0;
}
void initpool(int m){if(!pools[m].empty())return;Perm g{};iota(g.begin(),g.end(),0);pools[m].push_back(g);
 for(int k=1;k<POOL;++k){for(int j=m-1;j>0;--j)swap(g[j],g[rng()%(j+1)]);pools[m].push_back(g);}
}
void verifyWitness(const vector<uint8_t>& p,const Perm& g){int m=p.size()/2;uint64_t seen=0;for(int i=0;i<m;++i){assert(g[i]<m&&!(seen>>g[i]&1));seen|=1ULL<<g[i];}assert(paired(p,g));for(auto v:p){digest^=v;digest*=1099511628211ULL;}for(int i=0;i<m;++i){digest^=g[i];digest*=1099511628211ULL;}}
void requirePositive(const Group& a){auto p=literal(a);int m=p.size()/2;maximum=max(maximum,m);initpool(m);for(auto& g:pools[m]){++checks;if(paired(p,g)){verifyWitness(p,g);return;}}
 // Extended deterministic search. For small groups exhaust all g; larger
 // failure is reported rather than classified as a negative.
 Perm g{};iota(g.begin(),g.end(),0);
 if(m<=9){do{++checks;if(paired(p,g)){verifyWitness(p,g);return;}}while(next_permutation(g.begin(),g.begin()+m));}
 else for(int k=0;k<2000000;++k){for(int j=m-1;j>0;--j)swap(g[j],g[rng()%(j+1)]);++checks;if(paired(p,g)){verifyWitness(p,g);return;}}
 cerr<<"MISSING m="<<m<<" ";print(a);cerr<<"\n";exit(2);
}
bool isSmallBad(const Group& a){if(a.size()!=1)return false;const auto& w=comps[a[0]].word;return w=="01"||w=="02"||w=="0013"||w=="0032"||w=="0211"||w=="0221";}
void addAtom(Group a){auto [m,r]=sizeRank(a);bool full=(m==r&&m%2==1),small=isSmallBad(a);Atom x{a,m,r,full||small,full};if(x.bad){bad.push_back(x);++atomsBad;}else{requirePositive(a);good.push_back(x);++atomsGood;}}
void checkTransient(){for(int i=0;i<(int)comps.size();++i)if(comps[i].word=="0211"||comps[i].word=="0221"){auto p=literal({i});Perm g{};iota(g.begin(),g.end(),0);int ct=0;do{assert(!paired(p,g));++ct;}while(next_permutation(g.begin(),g.begin()+4));assert(ct==24);}}
int main(int argc,char**argv){int B=argc>1?atoi(argv[1]):6;assert(B>=4&&B<=7);for(int k=1;k<=B;++k)allwords(k);vector<int> odds;
 for(int i=0;i<(int)comps.size();++i)if(comps[i].odd)odds.push_back(i);else addAtom({i});
 for(int i=0;i<(int)odds.size();++i)for(int j=i;j<(int)odds.size();++j)addAtom({odds[i],odds[j]});checkTransient();
 cerr<<"components="<<comps.size()<<" odd="<<odds.size()<<" good_atoms="<<atomsGood<<" bad_atoms="<<atomsBad<<"\n";
 for(auto& a:bad){print(a.parts);cerr<<" m="<<a.size<<" r="<<a.rank<<" full="<<a.full<<"\n";}
 // Every pair of bad atoms is either full-cross even (known endpoint
 // theorem) or a positive mixed block, including small sizes 4 and 5.
 for(int i=0;i<(int)bad.size();++i)for(int j=i;j<(int)bad.size();++j){auto a=merge(bad[i].parts,bad[j].parts);if(bad[i].full&&bad[j].full)continue;requirePositive(a);++pairsBad;}
 // An odd number of bad atoms, at least one small non-full one, can be
 // disposed of by grouping one triple containing a non-full atom.
 for(int i=0;i<(int)bad.size();++i)for(int j=i;j<(int)bad.size();++j)for(int k=j;k<(int)bad.size();++k){if(bad[i].full&&bad[j].full&&bad[k].full)continue;auto a=merge(merge(bad[i].parts,bad[j].parts),bad[k].parts);requirePositive(a);++triplesBad;}
 cerr<<"bad_pairs="<<pairsBad<<" bad_triples="<<triplesBad<<" checks="<<checks<<"\n";
 // A leftover bad atom is merged with a good atom making its rank at least
 // two and strictly less than size. If fewer than six bases result, add
 // good atoms until size is at least six. Enumerate small prefixes exactly.
 set<Group> pending,done;
 for(auto& b:bad)for(auto& g:good){int m=b.size+g.size,r=b.rank+g.rank;if(r<2||r>=m)continue;auto a=merge(b.parts,g.parts);if(m<6)pending.insert(a);else{requirePositive(a);++pairsMixed;}}
 cerr<<"mixed_pairs="<<pairsMixed<<" initial_prefixes="<<pending.size()<<" checks="<<checks<<"\n";
 while(!pending.empty()){Group p=*pending.begin();pending.erase(pending.begin());if(!done.insert(p).second)continue;auto [m,r]=sizeRank(p);assert(m<6&&r>=2&&r<m);for(auto& g:good){auto a=merge(p,g.parts);if(m+g.size<6)pending.insert(a);else{requirePositive(a);++prefixFinal;}}}
 // If an odd number of full-cross bad atoms remains and all good atoms
 // are exhausted before size six, append two remaining full-cross atoms.
 for(const auto& p:done)for(int i=0;i<(int)bad.size();++i)if(bad[i].full)for(int j=i;j<(int)bad.size();++j)if(bad[j].full){requirePositive(merge(merge(p,bad[i].parts),bad[j].parts));++prefixFullPairs;}
 cout<<"PASS B="<<B<<" components="<<comps.size()<<" odd_components="<<odds.size()<<" good_atoms="<<atomsGood<<" bad_atoms="<<atomsBad<<" bad_pairs="<<pairsBad<<" bad_triples="<<triplesBad<<" mixed_pairs="<<pairsMixed<<" small_prefixes="<<done.size()<<" prefix_final="<<prefixFinal<<" prefix_full_pairs="<<prefixFullPairs<<" max_witness_m="<<maximum<<" checks="<<checks<<" digest="<<hex<<digest<<dec<<"\n";
}
