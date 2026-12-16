// Exact finite closure certificate for odd seven-colorability of 5-trees.
// g++ -O3 -std=c++17 -Wall -Wextra verify5.cpp -o verify5
// ./verify5 catalog5-reps.txt
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using Mask=uint64_t; using State=vector<Mask>; using Perm=array<int,7>;
constexpr int K=5, Q=7, X=5; constexpr Mask ROW=127, OUT=(1ull<<35)-1;
void req(bool b,const char*m){if(!b)throw runtime_error(m);}
unsigned row(Mask s,int i){return (s>>(Q*i))&ROW;}
void norm(State&s){sort(s.begin(),s.end());s.erase(unique(s.begin(),s.end()),s.end());}
Mask mapSig(Mask s,const Perm&p,int rows){Mask z=0;for(int i=0;i<rows;i++)for(int c=0;c<Q;c++)if((row(s,i)>>c)&1u)z|=1ull<<(Q*p[i]+p[c]);return z;}
State mapState(const State&s,const Perm&p,int rows){State t;for(Mask v:s)t.push_back(mapSig(v,p,rows));norm(t);return t;}
Perm identity(){return {0,1,2,3,4,5,6};}
State embed(const State&s,int omit){Perm p{};int j=0;for(int i=0;i<=K;i++)if(i!=omit)p[j++]=i;p[5]=omit;p[6]=6;return mapState(s,p,5);}
State xors(const State&a,const State&b){State s;s.reserve(a.size()*b.size());for(Mask u:a)for(Mask v:b)s.push_back(u^v);norm(s);return s;}
// To cover a finite set with at most one nonzero forbidden value per row,
// choose an uncovered signature and branch over every eligible row. In the
// small case represent the remaining signatures by a machine-word bitset.
struct SmallCover{
 const State&s; int n; array<array<Mask,128>,6> hit{}; array<unsigned,64> allowed{};
 SmallCover(const State&ss,int nn):s(ss),n(nn){for(size_t j=0;j<s.size();j++)for(int i=0;i<n;i++){unsigned m=row(s[j],i);if(m){hit[i][m]|=1ull<<j;allowed[j]|=1u<<i;}}}
 bool covered(Mask left,unsigned unused)const{if(!left)return true;unsigned best=7,which=0;for(Mask l=left;l;l&=l-1){unsigned j=__builtin_ctzll(l),c=__builtin_popcount(allowed[j]&unused);if(!c)return false;if(c<best){best=c;which=j;if(c==1)break;}}
 for(unsigned a=allowed[which]&unused;a;a&=a-1){unsigned i=__builtin_ctz(a);if(covered(left&~hit[i][row(s[which],i)],unused&~(1u<<i)))return true;}return false;}
};
bool largeCover(const State&s,int n,unsigned unused){if(s.empty())return true;Mask w=s.front();unsigned best=7;for(Mask v:s){unsigned c=0;for(int i=0;i<n;i++)if((unused>>i&1u)&&row(v,i))c++;if(!c)return false;if(c<best){best=c;w=v;if(c==1)break;}}
 for(int i=0;i<n;i++){if((unused>>i&1u)&&row(w,i)){State t;for(Mask v:s)if(row(v,i)!=row(w,i))t.push_back(v);if(largeCover(t,n,unused&~(1u<<i)))return true;}}
 return false;
}
bool robust(const State&s,int n){if(s.size()<=64){Mask left=s.size()==64?~0ull:((1ull<<s.size())-1);return !SmallCover(s,n).covered(left,(1u<<n)-1);}return !largeCover(s,n,(1u<<n)-1);}
bool good(Mask s){for(int i=0;i<5;i++)if(row(s,i)==(31u^(1u<<i)))return false;return true;}
Mask XEDGES=0; Perm swapsp={0,1,2,3,4,6,5};
void branchEmit(State&s,Mask z){if(row(z,X)==31)return;Mask v=(z&OUT)^XEDGES;s.push_back(v);s.push_back(mapSig(v,swapsp,5));}
uint64_t rng=0x9e3779b97f4a7c15ULL;
uint64_t nextRand(){rng^=rng<<13;rng^=rng>>7;rng^=rng<<17;return rng;}
State sample(const vector<const State*>&parts,int count,bool branch){State t;for(int a=0;a<count;a++){Mask z=0;for(auto p:parts)z^=(*p)[nextRand()%p->size()];if(branch)branchEmit(t,z);else t.push_back(z);}norm(t);return t;}
State full(const vector<const State*>&parts,bool branch){State t{0};for(auto p:parts)t=xors(t,*p);if(branch){State s;for(Mask z:t)branchEmit(s,z);norm(s);return s;}return t;}
vector<State> cat; vector<array<State,5>> em;
map<Mask,vector<size_t>> first;
bool dominates(const State&s){for(Mask v:s){auto it=first.find(v);if(it==first.end())continue;for(size_t j:it->second){const State&t=cat[j];if(t.size()<=s.size()&&includes(s.begin(),s.end(),t.begin(),t.end()))return true;}}return false;}
uint64_t unionSample=0,unionExact=0,unionDom=0,branchSample=0,branchExact=0,branchDom=0,pairSample=0,pairExact=0,pairBad=0;
void checkClosure(const vector<const State*>&parts,bool branch){uint64_t &ns=branch?branchSample:unionSample,&ne=branch?branchExact:unionExact,&nd=branch?branchDom:unionDom;
 for(int n:{8,24,64}){if(robust(sample(parts,n,branch),5)){ns++;return;}}
 ne++;State s=full(parts,branch);if(robust(s,5))return;req(dominates(s),"closure failure");nd++;
}
bool pairCompatible(const State&a,const State&b){vector<const State*> parts{&a,&b};for(int n:{8,24,64})if(robust(sample(parts,n,false),6)){pairSample++;return false;}pairExact++;return !robust(full(parts,false),6);}
// Pair relation for every ordered pair of distinct omitted outer vertices.
using Adj=vector<vector<int>>; array<array<Adj,5>,5> adj;
uint64_t tupleCount=0; vector<int> chosen; vector<const State*> parts;
void branches(int r,int j,const vector<int>&candidates){req(0<=j&&j<=r&&r<=K,"branch index");if(j==r){tupleCount++;checkClosure(parts,true);return;}for(int a:candidates){chosen.push_back(a);parts.push_back(&em[a].at(j));if(j+1==r)branches(r,j+1,{});else{vector<int> next=adj[0].at(j+1)[chosen[0]];for(int i=1;i<=j;i++){vector<int> t;const auto&v=adj.at(i).at(j+1)[chosen[i]];set_intersection(next.begin(),next.end(),v.begin(),v.end(),back_inserter(t));next=move(t);}if(!next.empty())branches(r,j+1,next);}parts.pop_back();chosen.pop_back();}}
int main(int argc,char**argv){try{
 req(argc==2,"usage: verify5 catalog5-reps.txt");ifstream f(argv[1]);req(bool(f),"catalog open");for(int i=0;i<K;i++)XEDGES|=1ull<<(Q*i+X);
 set<State> states;string line;unsigned nrep=0;while(getline(f,line)){replace(line.begin(),line.end(),',',' ');istringstream ss(line);State s;Mask v;while(ss>>v){req(v<=OUT,"signature overflow");s.push_back(v);}req(!s.empty(),"empty representative");norm(s);nrep++;Perm p=identity();do{states.insert(mapState(s,p,5));}while(next_permutation(p.begin(),p.begin()+K));}
 req(nrep==25&&states.size()==762,"catalog count");cat.assign(states.begin(),states.end());req(cat[0]==State{0},"zero state");const int N=cat.size();em.resize(N);
 for(int a=0;a<N;a++){const State&s=cat[a];for(Mask z:s)for(int i=0;i<5;i++)req(!(row(z,i)&(1u<<i)),"own color in mask");req(mapState(s,swapsp,5)==s,"spare symmetry");req(any_of(s.begin(),s.end(),good),"root-good failure");if(a){req(!robust(s,5),"nonempty catalog state robust");first[s.front()].push_back(a);}for(int i=0;i<K;i++)em[a][i]=embed(s,i);}
 uint64_t unions=0;for(int a=1;a<N;a++)for(int b=a;b<N;b++){checkClosure({&cat[a],&cat[b]},false);unions++;}req(unions==289941,"union count");cerr<<"unions PASS "<<unions<<"\n";
 vector<pair<int,int>> compatible;for(int a=1;a<N;a++){for(int b=1;b<N;b++)if(pairCompatible(em[a][0],em[b][1]))compatible.emplace_back(a,b);if(a%100==0)cerr<<"pair first index "<<a<<"\n";}
 pairBad=compatible.size();req(pairBad==2267,"canonical pair compatibility count");req(pairSample+pairExact==uint64_t(N-1)*(N-1),"pair coverage");
 array<map<State,int>,5> loc;for(int i=0;i<K;i++)for(int a=0;a<N;a++)req(loc[i].emplace(em[a][i],a).second,"embedding not injective");
 for(int i=0;i<K;i++)for(int j=0;j<K;j++)if(i!=j){auto&g=adj[i][j];g.resize(N);Perm p=identity();while(p[0]!=i||p[1]!=j)req(next_permutation(p.begin(),p.begin()+K),"face permutation missing");vector<int> ai(N),bi(N);for(int a=0;a<N;a++){ai[a]=loc[i].at(mapState(em[a][0],p,6));bi[a]=loc[j].at(mapState(em[a][1],p,6));}for(auto [a,b]:compatible)g[ai[a]].push_back(bi[b]);uint64_t n=0;for(auto&v:g){sort(v.begin(),v.end());req(adjacent_find(v.begin(),v.end())==v.end(),"duplicate edge");n+=v.size();}req(n==pairBad,"translated pair coverage");}
 vector<int> all;for(int a=1;a<N;a++)all.push_back(a);array<uint64_t,6> expected={1,761,2267,7089,27349,117171};uint64_t total=0;
 for(int r=0;r<=K;r++){tupleCount=0;branches(r,0,all);req(tupleCount==expected[r],"branch tuple count");total+=tupleCount;cerr<<"active faces "<<r<<" PASS "<<tupleCount<<"\n";}
 req(unionSample+unionExact==unions&&branchSample+branchExact==total,"closure accounting");
 cout<<"PASS catalog="<<N<<" representatives="<<nrep<<" unions="<<unions<<" union_sample="<<unionSample<<" union_exact="<<unionExact<<" union_dominated="<<unionDom<<" pair_tests="<<pairSample+pairExact<<" pair_sample="<<pairSample<<" pair_exact="<<pairExact<<" pair_compatible="<<pairBad<<" branches="<<total<<" branch_sample="<<branchSample<<" branch_exact="<<branchExact<<" branch_dominated="<<branchDom<<"\n";return 0;
 }catch(const exception&e){cerr<<"FAIL: "<<e.what()<<"\n";return 1;}}
