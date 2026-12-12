// Exact centroid / cycle-automorphism certificate for four odd-cut colors.
// Compile with -DNPORT=12 (or 13,14) and -DWORDCOUNT=8.
// All finite cases are checked against explicit proper colorings. RNG only
// supplies witnesses, never a probabilistic inference. See proof for coverage.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <random>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using u64=uint64_t;
#ifndef NPORT
#define NPORT 12
#endif
#ifndef WORDCOUNT
#define WORDCOUNT 8
#endif
constexpr int N=NPORT,FULL=(1<<N)-1,WORDS=WORDCOUNT,W=64*WORDS;
static_assert(N>=3&&N<=17&&WORDS>=1);
struct Mask {array<u64,WORDS> a{};bool operator<(const Mask &b)const{return a<b.a;}bool operator==(const Mask &b)const{return a==b.a;}};
Mask operator&(const Mask &a,const Mask &b){Mask c;for(int i=0;i<WORDS;i++)c.a[i]=a.a[i]&b.a[i];return c;}
bool common(const Mask&a,const Mask&b){for(int i=0;i<WORDS;i++)if(a.a[i]&b.a[i])return true;return false;}
void setbit(Mask &a,int i){a.a[i/64]|=1ull<<(i%64);}
Mask allMask(){Mask m;for(auto &x:m.a)x=~0ull;return m;}
using Coloring=array<int,N>;
struct Part{int a,b,c;u64 weight;};
int prevPort[N];int crossing[FULL+1],pc[FULL+1];bool needed[FULL+1];
Mask good[FULL+1];vector<Mask> states[FULL+1];
vector<Coloring> colors;vector<string> extras;vector<vector<int>> profiles;vector<Part> reps;
u64 rootCount(int k){u64 n=1;for(int j=3;j<=2*k-3;j+=2)n*=j;return n;}
u64 unrootCount(){return rootCount(N-1);}
void parts(int remaining,int smallest,vector<int>&p){if(!remaining){profiles.push_back(p);return;}for(int l=smallest;l<=remaining;l++){p.push_back(l);parts(remaining-l,l,p);p.pop_back();}}
void initProfile(const vector<int>&p,u64 seed){int at=0;for(int l:p){for(int i=0;i<l;i++)prevPort[at+i]=at+(i+l-1)%l;at+=l;}assert(at==N);for(int m=1;m<=FULL;m++){int i=__builtin_ctz((unsigned)m);crossing[m]=crossing[m&(m-1)]^(1<<i)^(1<<prevPort[i]);}
 colors.clear();set<u64> seen;mt19937_64 rng(seed);int attempts=0;
 auto addColor=[&](Coloring c){for(int i=0;i<N;i++)assert(c[i]!=c[prevPort[i]]);int mp[4]={-1,-1,-1,-1},k=0;u64 code=0;for(int &z:c){assert(z>=0&&z<4);if(mp[z]<0)mp[z]=k++;z=mp[z];code=(code<<2)|z;}if((int)colors.size()<W&&seen.insert(code).second)colors.push_back(c);};
 for(auto &s:extras){assert((int)s.size()==N);Coloring c{};for(int i=0;i<N;i++)c[i]=s[i]-'0';addColor(c);if(p.size()==1)for(int r=0;r<N;r++)for(int d:{1,-1}){Coloring a{};for(int i=0;i<N;i++)a[i]=c[(r+d*i+N)%N];addColor(a);}}

 while((int)colors.size()<W){assert(++attempts<1000000);Coloring c{};int a=0;for(int l:p){c[a]=rng()%4;for(int i=1;i<l;i++){int q[4],k=0;for(int z=0;z<4;z++)if(z!=c[a+i-1]&&(i<l-1||z!=c[a]))q[k++]=z;assert(k>=2);c[a+i]=q[rng()%k];}a+=l;}addColor(c);}
 for(auto&m:good)m=Mask{};
 vector<int>val(FULL+1);for(int w=0;w<W;w++){const auto &c=colors[w];for(int i=0;i<N;i++)assert(c[i]!=c[prevPort[i]]);for(int m=1;m<=FULL;m++){int i=__builtin_ctz((unsigned)m);val[m]=val[m&(m-1)]^(1<<c[i])^(1<<c[prevPort[i]]);if(!crossing[m]||val[m])setbit(good[m],w);}setbit(good[0],w);}
 for(int i=0;i<N;i++)assert(good[1<<i]==allMask());
}
// Exact dihedral minimum of a ternary word. A cycle of length 2 is a digon;
// both port permutations are included. Equal-length cycles may be exchanged.
int dihedral(const array<int,N>&s,int at,int l){int best=2147483647;for(int r=0;r<l;r++){int x=0,y=0;for(int j=0;j<l;j++){x=x*3+s[at+(r+j)%l];y=y*3+s[at+(r+l-j)%l];}best=min(best,min(x,y));}return best;}
// Precompute canonical cycle-word codes indexed by ternary word, on demand.
vector<int> dc[N+1];
int dihedralCode(int code,int l){auto &v=dc[l];int &ans=v[code];if(ans>=0)return ans;array<int,N>s{};int q=code;for(int i=l-1;i>=0;i--){s[i]=q%3;q/=3;}return ans=dihedral(s,0,l);}
void initDC(const vector<int>&p){for(int l:p)if(dc[l].empty()){int z=1;for(int i=0;i<l;i++)z*=3;dc[l].assign(z,-1);}}
// Branch names are unordered. Sorting branch sizes fixes unequal-size names;
// ties are explicitly permuted. For each resulting naming, each cycle word
// is canonicalized dihedrally, and equal-length cycle words are sorted.
// Concatenating fixed-length base-3 words is an injective key (3^N<2^64).
u64 keyFor(int a,int b,int c,const vector<int>&p){array<int,3> masks={a,b,c};array<int,3> ord={0,1,2};u64 best=~0ull;do{if(pc[masks[ord[0]]]>pc[masks[ord[1]]]||pc[masks[ord[1]]]>pc[masks[ord[2]]])continue;int m0=masks[ord[0]],m1=masks[ord[1]];vector<int> codes;codes.reserve(p.size());int at=0;for(int l:p){int z=0;for(int i=0;i<l;i++){int bit=1<<(at+i);z=z*3+(m0&bit?0:m1&bit?1:2);}codes.push_back(dihedralCode(z,l));at+=l;}int k=(int)codes.size();int i=0;u64 key=0;while(i<k){int j=i+1;while(j<k&&p[j]==p[i])j++;sort(codes.begin()+i,codes.begin()+j);int factor=1;for(int t=0;t<p[i];t++)factor*=3;for(int t=i;t<j;t++)key=key*factor+codes[t];i=j;}best=min(best,key);}while(next_permutation(ord.begin(),ord.end()));return best;}
void initParts(const vector<int>&p,u64 &represented,u64 &partCount){initDC(p);reps.clear();fill(begin(needed),end(needed),false);unordered_map<u64,size_t> seen;represented=partCount=0;for(int a=1;a<FULL;a++)if((a&1)&&pc[a]<=N/2&&!(N%2==0&&pc[a]==N/2)){int rest=FULL^a,low=rest&-rest;for(int b=(rest-1)&rest;b;b=(b-1)&rest)if((b&low)&&pc[b]<=N/2){int c=rest^b;if(pc[c]>N/2)continue;partCount++;u64 w=rootCount(pc[a])*rootCount(pc[b])*rootCount(pc[c]);represented+=w;u64 key=keyFor(a,b,c,p);auto it=seen.find(key);if(it==seen.end()){seen.emplace(key,reps.size());reps.push_back({a,b,c,w});for(int u:{a,b,c})for(int v=u;v;v=(v-1)&u)needed[v]=true;}else reps[it->second].weight+=w;}}
 assert(represented==unrootCount());u64 sum=0;for(auto&r:reps)sum+=r.weight;assert(sum==represented);
}
u64 generatedStates;
void buildOne(int u){auto &out=states[u];assert(out.empty());int k=pc[u],low=u&-u;u64 raw=0;out.reserve(rootCount(k));for(int a=(u-1)&u;a;a=(a-1)&u)if(a&low){int b=u^a;assert(b&&needed[a]&&needed[b]&&!states[a].empty()&&!states[b].empty());raw+=rootCount(pc[a])*rootCount(pc[b]);for(auto&x:states[a])for(auto&y:states[b])out.push_back(x&y&good[u]);}
 assert(raw==rootCount(k));sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());out.shrink_to_fit();generatedStates+=out.size();}
void buildStates(){generatedStates=0;for(int m=0;m<=FULL;m++)vector<Mask>().swap(states[m]);for(int i=0;i<N;i++)if(needed[1<<i])states[1<<i].push_back(allMask());for(int k=2;k<N/2;k++)for(int u=1;u<=FULL;u++)if(needed[u]&&pc[u]==k)buildOne(u);}
// Centroid branches of maximum size are streamed, not all held at once.
// Sort by the list of such subsets so most masks are reused. Smaller masks
// remain resident for the exact recurrence; every maximal mask is rebuilt
// from them if evicted. This changes neither the witness set nor any check.
array<int,3> maxBranches(Part p){array<int,3> a={0,0,0};int k=0;for(int u:{p.a,p.b,p.c})if(pc[u]==N/2)a[k++]=u;sort(a.begin(),a.end());return a;}
// Recover a literal branch tree from a feasible witness mask, only on failure.
void recover(int u,const Mask&m,vector<int>&rows){if(pc[u]==1){assert(m==allMask());return;}rows.push_back(u);int low=u&-u;for(int a=(u-1)&u;a;a=(a-1)&u)if(a&low){int b=u^a;for(auto&x:states[a])for(auto&y:states[b])if((x&y&good[u])==m){recover(a,x,rows);recover(b,y,rows);return;}}abort();}
bool checkColor(const Coloring &c,const vector<int>&rows){for(int i=0;i<N;i++)if(c[i]==c[prevPort[i]])return false;for(int u:rows){if(!crossing[u])continue;int m=crossing[u],v=0;while(m){int i=__builtin_ctz((unsigned)m);m&=m-1;v^=1<<c[i];}if(!v)return false;}return true;}
bool findExact(const vector<int>&rows,Coloring &c,int i,int maxc){if(i>=N)return checkColor(c,rows);for(int z=0;z<=min(3,maxc+1);z++){c.at(i)=z;if(prevPort[i]<i&&c.at(prevPort[i])==z)continue;if(findExact(rows,c,i+1,max(maxc,z)))return true;}return false;}
bool verify(u64 &checked,vector<int>&badRows){checked=0;sort(reps.begin(),reps.end(),[](Part a,Part b){return maxBranches(a)<maxBranches(b);});array<int,3> old={0,0,0};for(auto part:reps){auto now=maxBranches(part);for(int u:old)if(u&&find(now.begin(),now.end(),u)==now.end())vector<Mask>().swap(states[u]);for(int u:now)if(u&&states[u].empty())buildOne(u);old=now;
 int x=part.a,y=part.b,z=part.c;if(states[x].size()>states[y].size())swap(x,y);if(states[y].size()>states[z].size())swap(y,z);if(states[x].size()>states[y].size())swap(x,y);auto &sx=states[x];auto &sy=states[y];auto &sz=states[z];checked+=(u64)sx.size()*sy.size()*sz.size();for(auto&u:sx)for(auto&v:sy){Mask m=u&v;for(auto&w:sz)if(!common(m,w)){recover(x,u,badRows);recover(y,v,badRows);recover(z,w,badRows);return false;}}}return true;}
int main(int argc,char**argv){for(int m=1;m<=FULL;m++)pc[m]=__builtin_popcount((unsigned)m);vector<int>p;parts(N,2,p);int first=0,last=(int)profiles.size();if(argc>1){first=stoi(argv[1]);last=first+1;for(int i=2;i<argc;i++)extras.push_back(argv[i]);}assert(first>=0&&last<=(int)profiles.size());cout<<"N="<<N<<" profiles="<<profiles.size()<<" witnesses="<<W<<"\n";for(int idx=first;idx<last;idx++){auto p=profiles[idx];cout<<"profile="<<idx<<" lengths=";for(int l:p)cout<<l<<",";cout<<"\n"<<flush;auto start=chrono::steady_clock::now();initProfile(p,118+idx);u64 repr,part,chk;initParts(p,repr,part);buildStates();vector<int>badRows;if(!verify(chk,badRows)){cout<<"WITNESS_SET_MISS rows=";for(int u:badRows)cout<<u<<",";cout<<"\n";Coloring c{};if(findExact(badRows,c,0,-1)){cout<<"ACTUAL_COLORING ";for(int z:c)cout<<z;cout<<"\n";}else cout<<"COUNTEREXAMPLE\n";return 1;}u64 stateTotal=0;for(int m=1;m<=FULL;m++)stateTotal+=states[m].size();cout<<"PASS represented="<<repr<<" centroid_partitions="<<part<<" orbit_reps="<<reps.size()<<" distinct_state_triples="<<chk<<" resident_states="<<stateTotal<<" generated_states="<<generatedStates<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n"<<flush;}}
