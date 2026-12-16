#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using U=uint64_t;
using V=vector<U>;
struct Pack { vector<int> words; array<int,3>T; array<int,2> R; };
struct Case { int a,b; U f; };
int n,k,m,W,L; vector<vector<int>> comps,assignments; vector<pair<int,int>> marks; vector<vector<int>> ci; vector<Pack> packs; vector<vector<pair<int,int>>> occ;
map<vector<int>,int> contentIndex;
void comp(int rem,int q,vector<int>&v){if(q==1){if(rem>=1){v.push_back(rem);contentIndex[v]=comps.size();comps.push_back(v);v.pop_back();}return;}for(int x=1;x<=rem-q+1;++x){v.push_back(x);comp(rem-x,q-1,v);v.pop_back();}}
void prep(int maxpacks){m=n-3;W=1;for(int i=0;i<n;++i)W*=k;vector<int> v;comp(n,k,v);if(comps.size()>64){cerr<<"too many contents\n";exit(2);}int A=1;for(int i=0;i<m;++i)A*=k;for(int s=0;s<A;++s){vector<int> a(m);int x=s,mask=0;for(int i=0;i<m;++i){a[i]=x%k;x/=k;mask|=1<<a[i];}if(mask==(1<<k)-1)assignments.push_back(a);}L=(assignments.size()+63)/64;for(int a=0;a<m;++a)for(int b=0;b<m;++b)if(a!=b)marks.emplace_back(a,b);ci.resize(marks.size());for(int j=0;j<(int)marks.size();++j){auto[a,b]=marks[j];for(auto&s:assignments){vector<int> c(k);for(int x:s)++c[x];c[s[a]]+=2;c[s[b]]++;ci[j].push_back(contentIndex.at(c));}}
 vector<int> pw(n,1);for(int i=1;i<n;++i)pw[i]=k*pw[i-1];for(int a=0;a<n;++a)for(int b=a+1;b<n;++b)for(int c=b+1;c<n;++c)for(int d=0;d<n;++d)if(d!=a&&d!=b&&d!=c)for(int e=d+1;e<n;++e)if(e!=a&&e!=b&&e!=c){vector<int> x{pw[a]+pw[b]+pw[c],pw[d]+pw[e]};for(int i=0;i<n;++i)if(i!=a&&i!=b&&i!=c&&i!=d&&i!=e)x.push_back(pw[i]);Pack p;p.T={a,b,c};p.R={d,e};for(auto&s:assignments)p.words.push_back(inner_product(x.begin(),x.end(),s.begin(),0));packs.push_back(move(p));}
 if(maxpacks>0&&maxpacks<(int)packs.size())packs.resize(maxpacks);occ.resize(W);for(int p=0;p<(int)packs.size();++p)for(int i=0;i<(int)assignments.size();++i)occ[packs[p].words[i]].emplace_back(p,i);cerr<<"packings "<<packs.size()<<" assignments "<<assignments.size()<<" contents "<<comps.size()<<" words "<<W<<"\n";}
vector<V> masks(U F){vector<V> os;for(auto&inds:ci){V v(L);for(int i=0;i<(int)inds.size();++i)if(F>>inds[i]&1)v[i/64]|=U(1)<<(i%64);os.push_back(move(v));}return os;}
struct State{vector<int8_t> known; vector<uint32_t> allowed; vector<V> one,zero; vector<int> queue; vector<uint8_t> inq; size_t head=0;};
// Add a globally forced word value and update the local mask on every card containing it.
bool force(State&s,int w,int v){if(s.known[w]>=0)return s.known[w]==v;s.known[w]=v;for(auto[p,i]:occ[w]){auto&x=v?s.one[p]:s.zero[p];x[i/64]|=U(1)<<(i%64);if(!s.inq[p]){s.inq[p]=1;s.queue.push_back(p);}}return true;}
bool propagate(State&s,const vector<V>&os){while(s.head<s.queue.size()){int p=s.queue[s.head++];s.inq[p]=0;uint32_t a=s.allowed[p];V must1(L,~U(0)),must0(L,~U(0));uint32_t b=0;for(int j=0;j<(int)os.size();++j)if(a>>j&1){bool ok=true;for(int z=0;z<L;++z)if((os[j][z]&s.zero[p][z])||(~os[j][z]&s.one[p][z])){ok=false;break;}if(!ok)continue;b|=1u<<j;for(int z=0;z<L;++z){must1[z]&=os[j][z];must0[z]&=~os[j][z];}}if(!b)return false;s.allowed[p]=b;for(int i=0;i<(int)assignments.size();++i){int w=packs[p].words[i];if(s.known[w]>=0)continue;U bit=U(1)<<(i%64);if(must1[i/64]&bit){if(!force(s,w,1))return false;}else if(must0[i/64]&bit){if(!force(s,w,0))return false;}}}s.queue.clear();s.head=0;return true;}
int main(int argc,char**argv){if(argc<3)return 2;n=stoi(argv[1]);k=stoi(argv[2]);int lim=argc>3?stoi(argv[3]):0;prep(lim);Case c;int cases=0,remain=0;while(cin>>c.a>>c.b>>c.f){++cases;auto os=masks(c.f);int j=find(marks.begin(),marks.end(),make_pair(c.a,c.b))-marks.begin();if(j==(int)marks.size()||os[j]==os[0]){cerr<<"invalid case\n";return 3;}State s;s.known.assign(W,-1);s.allowed.assign(packs.size(),(1u<<marks.size())-1);s.one.assign(packs.size(),V(L));s.zero=s.one;s.inq.assign(packs.size(),0);s.allowed[0]=1u<<j;for(int i=0;i<(int)assignments.size();++i)if(!force(s,packs[0].words[i],(os[j][i/64]>>(i%64))&1)){cerr<<"contradictory P\n";return 4;}bool ok=propagate(s,os);if(ok){++remain;int known=count_if(s.known.begin(),s.known.end(),[](int x){return x>=0;});cout<<"REMAIN "<<c.a<<' '<<c.b<<' '<<c.f<<" known "<<known<<"\n";}if(cases%25==0)cerr<<"cases "<<cases<<" remain "<<remain<<"\n";}cout<<"CASES "<<cases<<" REMAIN "<<remain<<"\n";}
