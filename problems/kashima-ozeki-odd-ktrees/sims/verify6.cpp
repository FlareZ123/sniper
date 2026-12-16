// Independent exact closure verifier for odd eight-colorability of 6-trees.
// g++ -O3 -std=c++17 -fopenmp -Wall -Wextra verify6.cpp -o verify6
// OMP_NUM_THREADS=4 ./verify6 catalog6-reps.txt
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
using Mask=uint64_t; using State=vector<Mask>; using Perm=array<int,8>;
constexpr int K=6,Q=8,X=6,R=7;
constexpr Mask OUT=(1ull<<48)-1,INNER=63;
void req(bool b,const char*m){if(!b)throw runtime_error(m);}
unsigned row(Mask s,int i){return (s>>(Q*i))&255u;}
void norm(State&s){sort(s.begin(),s.end());s.erase(unique(s.begin(),s.end()),s.end());}
Mask mapSig(Mask s,const Perm&p,int rows){Mask z=0;for(int i=0;i<rows;i++){unsigned m=row(s,i);while(m){int c=__builtin_ctz(m);m&=m-1;z|=1ull<<(Q*p[i]+p[c]);}}return z;}
State mapState(const State&s,const Perm&p,int rows){State t;for(Mask v:s)t.push_back(mapSig(v,p,rows));norm(t);return t;}
Perm identity(){return {0,1,2,3,4,5,6,7};}
State embed(const State&s,int omit){Perm p{};int j=0;for(int i=0;i<=K;i++)if(i!=omit)p[j++]=i;p[K]=omit;p[K+1]=K+1;return mapState(s,p,K);}
State xors(const State&a,const State&b){State s;s.reserve(a.size()*b.size());for(Mask u:a)for(Mask v:b)s.push_back(u^v);norm(s);return s;}
struct RNG{Mask x;Mask next(){x^=x<<13;x^=x>>7;x^=x<<17;return x;} explicit RNG(Mask seed):x(seed?seed:1){}};
// Exact colored-set-cover recursion. Each row may select at most one class
// of nonzero equal row values. Identical partitions on unused rows are
// interchangeable. The sum of row maxima is a rigorous upper bound.
struct Cover64{
 const State&s; int n; Mask hit[R][256]{}; unsigned active[64]{};
 vector<Mask> classes[R];unsigned same[R]{};array<int,R> forbidden{};
 Cover64(const State&ss,int nn):s(ss),n(nn){for(size_t j=0;j<s.size();j++)for(int i=0;i<n;i++){unsigned m=row(s[j],i);if(m){hit[i][m]|=1ull<<j;active[j]|=1u<<i;}}for(int i=0;i<n;i++){for(int m=1;m<256;m++)if(hit[i][m])classes[i].push_back(hit[i][m]);sort(classes[i].begin(),classes[i].end());for(int j=0;j<i;j++)if(classes[i]==classes[j])same[i]|=1u<<j;}forbidden.fill(-1);}
 bool search(Mask left,unsigned unused){
  if(!left)return true;
  if(!unused)return false;
  int need=__builtin_popcountll(left),upper=0;
  for(unsigned a=unused;a;a&=a-1){int i=__builtin_ctz(a),mx=0;for(Mask m:classes[i])mx=max(mx,__builtin_popcountll(left&m));upper+=mx;if(upper>=need)break;}
  if(upper<need)return false;
  int best=R+1,jbest=-1;
  for(Mask l=left;l;l&=l-1){int j=__builtin_ctzll(l),cnt=__builtin_popcount(active[j]&unused);if(!cnt)return false;if(cnt<best){best=cnt;jbest=j;if(cnt==1)break;}}
  array<pair<int,int>,R> opts{};int count=0;
  for(unsigned a=active[jbest]&unused;a;a&=a-1){int i=__builtin_ctz(a);if(same[i]&unused)continue;opts[count++]={-__builtin_popcountll(left&hit[i][row(s[jbest],i)]),i};}
  for(int i=1;i<count;i++){auto x=opts[i];int j=i;while(j>0&&x<opts[j-1]){opts[j]=opts[j-1];j--;}opts[j]=x;}
  for(int j=0;j<count;j++){int i=opts[j].second,m=row(s[jbest],i);forbidden[i]=m;if(search(left&~hit[i][m],unused&~(1u<<i)))return true;forbidden[i]=-1;}
  return false;
 }
 bool covered(){return search(s.size()==64?~0ull:((1ull<<s.size())-1),(1u<<n)-1);}
};
bool largeCover(const State&s,int n,unsigned unused){if(s.empty())return true;Mask w=s.front();int best=R+1;for(Mask z:s){int c=0;for(int i=0;i<n;i++)if((unused>>i&1u)&&row(z,i))c++;if(!c)return false;if(c<best){best=c;w=z;if(c==1)break;}}for(int i=0;i<n;i++)if((unused>>i&1u)&&row(w,i)){State t;for(Mask z:s)if(row(z,i)!=row(w,i))t.push_back(z);if(largeCover(t,n,unused&~(1u<<i)))return true;}return false;}
bool robust(const State&s,int n){return s.size()<=64?!Cover64(s,n).covered():!largeCover(s,n,(1u<<n)-1);}
bool good(Mask s){for(int i=0;i<K;i++)if(row(s,i)==(INNER^(1u<<i)))return false;return true;}
Mask XEDGES=0;const Perm SP={0,1,2,3,4,5,7,6};
void branchEmit(State&s,Mask z){if(row(z,X)==INNER)return;Mask v=(z&OUT)^XEDGES;s.push_back(v);s.push_back(mapSig(v,SP,K));}
State sample(const vector<const State*>&parts,int count,bool branch,RNG&rng){State t;for(int a=0;a<count;a++){Mask z=0;for(auto p:parts)z^=(*p)[rng.next()%p->size()];if(branch)branchEmit(t,z);else t.push_back(z);}norm(t);return t;}
State full(const vector<const State*>&parts,bool branch){State t{0};for(auto p:parts)t=xors(t,*p);if(branch){State s;for(Mask z:t)branchEmit(s,z);norm(s);return s;}return t;}
vector<State> cat;vector<array<State,K>> em;map<Mask,vector<int>> first;
bool dominates(const State&s){for(Mask v:s){auto it=first.find(v);if(it==first.end())continue;for(int j:it->second){const State&t=cat[j];if(t.size()<=s.size()&&includes(s.begin(),s.end(),t.begin(),t.end()))return true;}}return false;}
// Closure outcomes: 1 sampled robust, 2 exact robust, 3 catalog member,
// 0 failure. Every sample consists entirely of actual output signatures.
int closure(const vector<const State*>&parts,bool branch,RNG&rng){for(int n:{8,24,64})if(robust(sample(parts,n,branch,rng),K))return 1;State s=full(parts,branch);if(robust(s,K))return 2;if(dominates(s))return 3;return 0;}
// Bitset index of the actual second-factor signatures. Given a forbidden
// tuple f and a first-factor signature u, row i covers exactly those v with
// v_i=f_i xor u_i. Thus scanning the union of the seven bitsets is an exact
// Cartesian-product witness search, not a sampled test for nonrobustness.
struct RowIndex{
 size_t words;vector<Mask> idx;Mask last;
 RowIndex(const State&s):words((s.size()+63)/64),idx(R*256*words),last(s.size()%64?(1ull<<(s.size()%64))-1:~0ull){for(size_t j=0;j<s.size();j++)for(int i=0;i<R;i++)idx[(i*256+row(s[j],i))*words+j/64]|=1ull<<(j%64);}
 bool witness(const State&a,const State&b,const array<int,R>&f,Mask&out,RNG&rng)const{size_t start=rng.next()%a.size();for(size_t off=0;off<a.size();off++){Mask u=a[(start+off)%a.size()];array<const Mask*,R> p{};for(int i=0;i<R;i++)p[i]=&idx[(i*256+(row(u,i)^unsigned(f[i])))*words];for(size_t w=0;w<words;w++){Mask covered=0;for(int i=0;i<R;i++)covered|=p[i][w];Mask avail=~covered&(w+1==words?last:~0ull);if(avail){out=u^b[w*64+__builtin_ctzll(avail)];return true;}}}return false;}
};
// Return 1 robust (finite subset), 2 robust (exact fallback), 3 nonrobust
// with a full Cartesian-product cover, or 4 nonrobust (exact fallback).
int pairTest(int a,int b,const RowIndex&ix,RNG&rng){const State&A=em[a][0],&B=em[b][1];if(A.size()*B.size()<=64)return robust(xors(A,B),R)?2:4;vector<const State*> parts{&A,&B};State s=sample(parts,16,false,rng);while(s.size()<=64){Cover64 c(s,R);if(!c.covered())return 1;auto f=c.forbidden;for(int i=0;i<R;i++)if(f[i]<0)f[i]=1<<((i+1)%Q);Mask w;if(!ix.witness(A,B,f,w,rng))return 3;req(!binary_search(s.begin(),s.end(),w),"CEGIS witness not new");s.insert(lower_bound(s.begin(),s.end(),w),w);}return robust(xors(A,B),R)?2:4;}
using Adj=vector<vector<int>>;array<array<Adj,K>,K> adj;
struct OrbitTask{int a,b,aa,bb;uint64_t mult;};
vector<pair<int,int>> pairRelation(const vector<Perm>&perms,const array<map<State,int>,K>&loc){int N=cat.size();vector<Perm> H;for(auto&p:perms)if(p[0]==0&&p[1]==1)H.push_back(p);req(H.size()==24,"stabilizer order");
 vector<vector<int>> ta(H.size(),vector<int>(N)),tb=ta;for(size_t h=0;h<H.size();h++){vector<int> seenA(N),seenB(N);for(int a=0;a<N;a++){ta[h][a]=loc[0].at(mapState(em[a][0],H[h],R));tb[h][a]=loc[1].at(mapState(em[a][1],H[h],R));seenA[ta[h][a]]++;seenB[tb[h][a]]++;}req(all_of(seenA.begin(),seenA.end(),[](int n){return n==1;})&&all_of(seenB.begin(),seenB.end(),[](int n){return n==1;}),"nonbijection");}
 vector<int> repA(N);vector<vector<int>> toRep(N);for(int a=0;a<N;a++){int z=a;for(size_t h=0;h<H.size();h++)z=min(z,ta[h][a]);repA[a]=z;for(size_t h=0;h<H.size();h++)if(ta[h][a]==z)toRep[a].push_back(h);}
 Perm flip=identity();swap(flip[0],flip[1]);vector<int> flipA(N),flipB(N);for(int a=0;a<N;a++){flipA[a]=loc[1].at(mapState(em[a][0],flip,R));flipB[a]=loc[0].at(mapState(em[a][1],flip,R));}for(int a=0;a<N;a++)req(flipB[flipA[a]]==a&&flipA[flipB[a]]==a,"face flip not inverse");
 auto canonical=[&](int a,int b){int bb=N;for(int h:toRep[a])bb=min(bb,tb[h][b]);return pair<int,int>{repA[a],bb};};
 vector<OrbitTask> tasks;uint64_t covered=0,orbits=0,skips=0,evaluatedMultiplicity=0;
 for(int a=1;a<N;a++)if(repA[a]==a){const auto&stab=toRep[a];req(!stab.empty()&&H.size()%stab.size()==0,"stabilizer size");uint64_t orbitA=H.size()/stab.size();vector<bool>seen(N);seen[0]=true;
  for(int b=1;b<N;b++)if(!seen[b]){vector<int>orb;for(int h:stab)orb.push_back(tb[h][b]);sort(orb.begin(),orb.end());orb.erase(unique(orb.begin(),orb.end()),orb.end());req(orb.front()==b,"orbit representative");for(int j:orb){req(!seen[j],"overlapping stabilizer orbits");seen[j]=true;}uint64_t mult=orbitA*orb.size();covered+=mult;orbits++;
   auto [aa,bb]=canonical(flipB[b],flipA[a]);req(canonical(flipB[bb],flipA[aa])==pair<int,int>{a,b},"orbit flip not involution");
   if(pair<int,int>{aa,bb}<pair<int,int>{a,b}){skips++;continue;}
   tasks.push_back({a,b,aa,bb,mult});evaluatedMultiplicity+=mult*(aa==a&&bb==b?1:2);
  }
  req(all_of(seen.begin(),seen.end(),[](bool x){return x;}),"incomplete B orbits");
 }
 req(covered==uint64_t(N-1)*(N-1)&&evaluatedMultiplicity==covered,"pair orbit coverage");
 cerr<<"pair orbit representatives="<<orbits<<" tested="<<tasks.size()<<" flipSkipped="<<skips<<" orderedPairs="<<covered<<"\n";
 vector<RowIndex> index;index.reserve(N);for(int a=0;a<N;a++)index.emplace_back(em[a][1]);vector<unsigned char> status(tasks.size());
 #pragma omp parallel for schedule(dynamic,128)
 for(size_t t=0;t<tasks.size();t++){auto&a=tasks[t];RNG rng(0xa3b195354a39b70dull^((Mask(a.a)<<32)|a.b));status[t]=pairTest(a.a,a.b,index[a.b],rng);}
 uint64_t counts[5]{};vector<pair<int,int>> edges;for(size_t t=0;t<tasks.size();t++){auto&a=tasks[t];req(status[t]>=1&&status[t]<=4,"pair status");counts[status[t]]++;if(status[t]>=3){for(size_t h=0;h<H.size();h++){edges.emplace_back(ta[h][a.a],tb[h][a.b]);edges.emplace_back(ta[h][a.aa],tb[h][a.bb]);}}}
 sort(edges.begin(),edges.end());edges.erase(unique(edges.begin(),edges.end()),edges.end());
 cerr<<"pair PASS subsetRobust="<<counts[1]<<" exactRobust="<<counts[2]<<" productCover="<<counts[3]<<" exactCover="<<counts[4]<<" compatible="<<edges.size()<<"\n";return edges;
}
struct Stats{uint64_t checked[4]{};uint64_t subset=0,extraSubset=0;void add(const Stats&s){for(int i=0;i<4;i++)checked[i]+=s.checked[i];subset+=s.subset;extraSubset+=s.extraSubset;}};
// Robustness of any selected subset of distinct child interiors permits
// deleting that subset, even if the remaining children are nonempty.
// Prefix sampling only prunes on an actual robust subset. If the branch
// output itself fails closure, check every nontrivial subset exactly.
bool someRobustSubset(const vector<const State*>&parts){int n=parts.size();for(unsigned bits=1;bits<(1u<<n);bits++)if(__builtin_popcount(bits)>=3){vector<const State*> sub;for(int j=0;j<n;j++)if(bits>>j&1u)sub.push_back(parts[j]);if(robust(full(sub,false),R))return true;}return false;}
void branchSearch(int r,int j,const vector<int>&candidates,vector<int>&chosen,vector<const State*>&parts,Stats&st,RNG&rng){req(0<=j&&j<=r&&r<=K,"branch index");if(j==r){int ans=closure(parts,true,rng);if(ans){st.checked[ans]++;return;}if(someRobustSubset(parts)){st.extraSubset++;return;}st.checked[0]++;return;}
 for(int a:candidates){chosen.push_back(a);parts.push_back(&em[a].at(j));bool red=false;if(j>=2)for(int n:{8,24,64})if(robust(sample(parts,n,false,rng),R)){red=true;break;}
  if(red)st.subset++;else if(j+1==r)branchSearch(r,j+1,{},chosen,parts,st,rng);else{vector<int> next=adj[0].at(j+1)[chosen[0]];for(int i=1;i<=j;i++){vector<int> t;const auto&v=adj.at(i).at(j+1)[chosen[i]];set_intersection(next.begin(),next.end(),v.begin(),v.end(),back_inserter(t));next=move(t);}if(!next.empty())branchSearch(r,j+1,next,chosen,parts,st,rng);}
  parts.pop_back();chosen.pop_back();
 }
}
int main(int argc,char**argv){try{
 req(argc==2,"usage: verify6 catalog6-reps.txt");ifstream f(argv[1]);req(bool(f),"catalog open");for(int i=0;i<K;i++)XEDGES|=1ull<<(Q*i+X);
 vector<Perm> perms;Perm p=identity();do{perms.push_back(p);}while(next_permutation(p.begin(),p.begin()+K));req(perms.size()==720,"permutation count");
 set<State> states,reps;string line;while(getline(f,line)){replace(line.begin(),line.end(),',',' ');istringstream ss(line);State s;Mask v;while(ss>>v){req(v<=OUT,"signature overflow");s.push_back(v);}req(!s.empty(),"empty representative");norm(s);State canonical=s;for(const Perm&p:perms){State t=mapState(s,p,K);canonical=min(canonical,t);states.insert(move(t));}req(reps.insert(canonical).second,"duplicate orbit representative");}
 cat.assign(states.begin(),states.end());req(!cat.empty()&&cat[0]==State{0},"zero state");const int N=cat.size();em.resize(N);vector<int> representativeIds;
 for(int a=0;a<N;a++){const State&s=cat[a];for(Mask z:s)for(int i=0;i<K;i++)req(!(row(z,i)&(1u<<i)),"own color in mask");req(mapState(s,SP,K)==s,"spare symmetry");req(any_of(s.begin(),s.end(),good),"root-good failure");if(a){first[s.front()].push_back(a);if(reps.count(s))representativeIds.push_back(a);}for(int i=0;i<K;i++)em[a][i]=embed(s,i);}
 req(representativeIds.size()+1==reps.size(),"representative coverage");cerr<<"catalog="<<N<<" representatives="<<reps.size()<<"\n";
 // Simultaneous boundary permutation puts the first input in a chosen orbit
 // representative. Checking all labeled second inputs covers every union.
 vector<array<uint64_t,4>> uc(representativeIds.size());
 #pragma omp parallel for schedule(dynamic,1)
 for(size_t t=0;t<representativeIds.size();t++){int a=representativeIds[t];for(int b=1;b<N;b++){RNG rng(0xb1d4c8e392a7f601ull^((Mask(a)<<32)|b));uc[t][closure({&cat[a],&cat[b]},false,rng)]++;}}
 array<uint64_t,4> ut{};for(auto&a:uc)for(int i=0;i<4;i++)ut[i]+=a[i];req(ut[0]==0&&ut[1]+ut[2]+ut[3]==uint64_t(reps.size()-1)*(N-1),"union closure");cerr<<"unions PASS "<<ut[1]+ut[2]+ut[3]<<" subsetRobust="<<ut[1]<<" exactRobust="<<ut[2]<<" dominated="<<ut[3]<<"\n";
 array<map<State,int>,K> loc;for(int i=0;i<K;i++)for(int a=0;a<N;a++)req(loc[i].emplace(em[a][i],a).second,"embedding not injective");
 auto edges=pairRelation(perms,loc);
 for(int i=0;i<K;i++)for(int j=0;j<K;j++)if(i!=j){auto&g=adj[i][j];g.resize(N);auto it=find_if(perms.begin(),perms.end(),[&](const Perm&p){return p[0]==i&&p[1]==j;});req(it!=perms.end(),"face permutation missing");const Perm&p=*it;vector<int> ai(N),bi(N),seenA(N),seenB(N);for(int a=0;a<N;a++){ai[a]=loc[i].at(mapState(em[a][0],p,R));bi[a]=loc[j].at(mapState(em[a][1],p,R));seenA[ai[a]]++;seenB[bi[a]]++;}req(all_of(seenA.begin(),seenA.end(),[](int n){return n==1;})&&all_of(seenB.begin(),seenB.end(),[](int n){return n==1;}),"pair transport nonbijection");for(auto[a,b]:edges)g[ai[a]].push_back(bi[b]);uint64_t count=0;for(auto&v:g){sort(v.begin(),v.end());req(adjacent_find(v.begin(),v.end())==v.end(),"duplicate edge");count+=v.size();}req(count==edges.size(),"translated edge count");}
 // Empty branch is tested separately; for r active faces, simultaneous
 // outer permutations place them at positions 0,...,r-1. Intersect every
 // earlier pair adjacency list to enumerate exactly the compatible tuples.
 RNG rng(1);int empty=closure({},true,rng);req(empty,"empty branch");uint64_t branches=1,pruned=0,dominated=empty==3,extra=0;
 for(int r=1;r<=K;r++){vector<Stats> results(N);
  #pragma omp parallel for schedule(dynamic,8)
  for(int a=1;a<N;a++){vector<int> chosen{a};vector<const State*> parts{&em[a][0]};RNG rr(0x9e3779b97f4a7c15ull^((Mask(r)<<32)|a));const vector<int> none;if(r==1)branchSearch(r,1,none,chosen,parts,results[a],rr);else branchSearch(r,1,adj[0][1][a],chosen,parts,results[a],rr);}
  Stats st;for(auto&x:results)st.add(x);req(!st.checked[0],"branch closure failure");uint64_t n=st.checked[1]+st.checked[2]+st.checked[3];branches+=n;pruned+=st.subset;extra+=st.extraSubset;dominated+=st.checked[3];cerr<<"active faces "<<r<<" PASS branches="<<n<<" subsetPruned="<<st.subset<<" exactSubset="<<st.extraSubset<<" dominated="<<st.checked[3]<<"\n";
 }
 cout<<"PASS catalog="<<N<<" representatives="<<reps.size()<<" unionChecks="<<ut[1]+ut[2]+ut[3]<<" compatiblePairs="<<edges.size()<<" branchChecks="<<branches<<" subsetPruned="<<pruned<<" exactSubset="<<extra<<" dominatedBranches="<<dominated<<"\n";
 return 0;
 }catch(const exception&e){cerr<<"FAIL: "<<e.what()<<"\n";return 1;}}
