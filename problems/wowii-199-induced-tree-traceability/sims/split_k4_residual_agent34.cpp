// Exact degree-completion enumeration of the residual k=4 split cores, m=8,9,10.
// Uses minimal sufficient partial graphs, not all multiplicity vectors.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std; using U=uint32_t; using B=__uint128_t; using ull=uint64_t;
int pc(U x){return __builtin_popcount(x);}int bit(U x){return __builtin_ctz(x);}int bpc(B x){return __builtin_popcountll((ull)x)+__builtin_popcountll((ull)(x>>64));}int bb(B x){return (ull)x?__builtin_ctzll((ull)x):64+__builtin_ctzll((ull)(x>>64));}
int m,R,maxc,mask,A;vector<int> rows,types;vector<B> compatible;B cols[10];int degs[10];
ull nodes=0,fillnodes=0,small=0,eligible=0,closures=0,paths=0,searchnodes=0;vector<U> adj;unordered_set<ull> bad;
bool dfs_path(int v,U rem){++searchnodes;if(!rem)return true;ull key=((ull)rem<<5)|v;if(bad.count(key))return false;U opts=adj[v]&rem;vector<pair<int,int>> q;while(opts){int w=bit(opts);opts&=opts-1;q.push_back({pc(adj[w]&rem),w});}sort(q.begin(),q.end());for(auto [d,w]:q)if(dfs_path(w,rem^(1u<<w)))return true;bad.insert(key);return false;}
bool traceable(const vector<int>&r){int c=r.size(),n=m+c;assert(n<=24);adj.assign(n,0);bad.clear();U full=(1u<<n)-1,C=full^mask;for(int j=0;j<c;j++){int v=m+j;adj[v]=(C^(1u<<v))|r[j];for(int i=0;i<m;i++)if(r[j]>>i&1)adj[i]|=1u<<v;}vector<int> vs(n);iota(vs.begin(),vs.end(),0);sort(vs.begin(),vs.end(),[](int u,int v){return pc(adj[u])<pc(adj[v]);});for(int v:vs)if(dfs_path(v,full^(1u<<v)))return true;return false;}
bool closure(vector<int> r){int d[10]={};for(int x:r)for(int i=0;i<m;i++)d[i]+=x>>i&1;bool change=true;while(change){change=false;for(int &x:r){int sz=pc(x);for(int i=0;i<m;i++)if(!(x>>i&1)&&sz+d[i]>=m){x|=1<<i;++d[i];++sz;change=true;}}}return all_of(r.begin(),r.end(),[](int x){return x==mask;});}
void check(){++eligible;assert(rows.size()>=(size_t)m+1&&rows.size()<=(size_t)maxc);for(size_t i=0;i<rows.size();i++){assert(pc(rows[i])<=R);for(size_t j=0;j<i;j++)assert(pc(rows[i]^rows[j])<=4);}for(int i=0;i<m;i++)assert(degs[i]>=4);if(closure(rows)){++closures;return;}++paths;if(!traceable(rows)){cerr<<"COUNTEREXAMPLE ";for(int x:rows)cerr<<x<<",";cerr<<"\n";exit(1);}}
void add(int x){rows.push_back(x);for(int i=0;i<m;i++)degs[i]+=x>>i&1;}void rem(){int x=rows.back();rows.pop_back();for(int i=0;i<m;i++)degs[i]-=x>>i&1;}
void complete(B allowed);
void fill(B allowed,int i,int need,int start){++fillnodes;if(!need){B smaller=start?((B(1)<<start)-1):0;complete(allowed&~(cols[i]&smaller));return;}if((int)rows.size()+need>maxc)return;B choices=allowed&cols[i];if(start)choices&=~((B(1)<<start)-1);while(choices){int j=bb(choices);choices&=choices-1;add(types[j]);fill(allowed&compatible[j],i,need-1,j);rem();}}
void complete(B allowed){++nodes;int slots=maxc-rows.size(),total=0,best=-1;unsigned long long cost=~0ull;U deficient=0;for(int i=0;i<m;i++)if(degs[i]<4){int d=4-degs[i],n=bpc(allowed&cols[i]);if(!n||d>slots)return;total+=d;deficient|=1u<<i;unsigned long long q=1;for(int j=0;j<d;j++)q=q*(n+j)/(j+1);if(q<cost){cost=q;best=i;}}if(best<0){if(rows.size()<=(size_t)m)++small;else check();return;}
 // Every remaining row covers at most its number of deficient columns.
 int cap=0;for(B p=allowed;p;p&=p-1)cap=max(cap,pc(types[bb(p)]&deficient));if(total>slots*cap)return;
 // A stronger integral coverage bound on every subset of deficient columns.
 // This is optional; used only when little slack remains.
 if(slots<=6){for(U s=deficient;s;s=(s-1)&deficient){int req=0,mx=0;for(int i=0;i<m;i++)if(s>>i&1)req+=4-degs[i];if(req<=slots)continue;for(B p=allowed;p;p&=p-1){mx=max(mx,pc(types[bb(p)]&s));if(mx*slots>=req)break;}if(mx*slots<req)return;}}
 fill(allowed,best,4-degs[best],0);
}
void solve(int M,int RR,int kind,int diff){m=M;R=RR;maxc=(3*m-1)/2;mask=(1<<m)-1;A=(1<<R)-1;int P=3<<R, Q=12<<R, b=(1<<(R-2))-1;add(A);add(P|b);U support=0;
 if(kind==1){support=15<<R;int b2=diff?((b^1)|(1<<(R-2))):b;add(Q|b);add((5<<R)|b2);add((10<<R)|b2);}
 for(int x=1;x<=mask;x++){if(pc(x)>R)continue;bool ok=true;for(int y:rows)if(pc(x^y)>4){ok=false;break;}if(!ok)continue;if(kind==0){if(pc(x&~(A|P))>1)continue;}else if(pc(x&~A)==2&&(x&~(A|support)))continue;types.push_back(x);}
 assert(types.size()<=128);compatible.resize(types.size());for(int j=0;j<(int)types.size();j++){for(int l=0;l<(int)types.size();l++)if(pc(types[j]^types[l])<=4)compatible[j]|=B(1)<<l;for(int i=0;i<m;i++)if(types[j]>>i&1)cols[i]|=B(1)<<j;}
 B allowed=types.size()==128?~B(0):(B(1)<<types.size())-1;cerr<<"START m="<<m<<" R="<<R<<" kind="<<kind<<" diff="<<diff<<" types="<<types.size()<<"\n";complete(allowed);cerr<<"PASS m="<<m<<" R="<<R<<" kind="<<kind<<" diff="<<diff<<" nodes="<<nodes<<" fillnodes="<<fillnodes<<" small="<<small<<" eligible="<<eligible<<" closure="<<closures<<" path="<<paths<<" searchnodes="<<searchnodes<<"\n";}
int main(int argc,char**argv){assert(argc==5);solve(atoi(argv[1]),atoi(argv[2]),atoi(argv[3]),atoi(argv[4]));}
