// Exact certificate for sn(J(12,3))=scw(J(12,3))=174. GNU C++17.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std; using U=__uint128_t;
constexpr int N=12, NP=66, TH=174;
constexpr U FULL=(U(1)<<NP)-1;
struct Hash { size_t operator()(U x) const {return uint64_t(x)^(uint64_t(x>>64)*0x9e3779b97f4a7c15ull);} };
int p[N][N]; vector<U> blocks,tris,tetra;
int pop(U x){return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));}
int ct(U x){return uint64_t(x)?__builtin_ctzll(uint64_t(x)):64+__builtin_ctzll(uint64_t(x>>64));}
U bit(int i,int j){return U(1)<<p[i][j];}
U clique(vector<int> a){U z=0;for(int i=0;i<(int)a.size();i++)for(int j=i+1;j<(int)a.size();j++)z|=bit(a[i],a[j]);return z;}
void init(){int k=0;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)p[i][j]=p[j][i]=k++;
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int l=j+1;l<N;l++){tris.push_back(clique({i,j,l}));for(int m=l+1;m<N;m++){tetra.push_back(clique({i,j,l,m}));for(int n=m+1;n<N;n++){U z=clique({i,j,l,m,n});for(U b=z;b;b&=b-1)blocks.push_back(z^(U(1)<<ct(b)));}}}}
bool has(const vector<U>& opts,U m){for(U b:opts)if((b&m)==b)return true;return false;}
// All connected triple families with at most ten shadow pairs use <=6 points.
void census(){U K=clique({0,1,2,3,4,5});vector<int> e;for(U b=K;b;b&=b-1)e.push_back(ct(b));vector<U> t,h,k4;for(U b:tris)if((b&K)==b)t.push_back(b);for(U b:blocks)if((b&K)==b)h.push_back(b);for(U b:tetra)if((b&K)==b)k4.push_back(b);
 for(unsigned a=0;a<(1u<<e.size());a++){int q=__builtin_popcount(a);if(q>10)continue;U m=0;for(int i=0;i<(int)e.size();i++)if(a>>i&1)m|=U(1)<<e[i];int s=0;for(U b:t)s+=(m&b)==b;
  if(q<=2)assert(s==0);if(q<=4)assert(s<=1);if(q<=5)assert(s<=2);if(q<=7)assert(s<=4);if(q<=8)assert(s<=5);
  if(q==6&&s>=4)assert(has(k4,m));if(q<=9&&s>=6)assert(has(h,m));if(q<=10&&s>=7)assert(has(h,m));}
 cout<<"PASS small-shadow census\n";}
// Isomorphism-invariant ordered equitable refinement, followed by exhaustive
// individualization; only true twins in the same cell are skipped.
struct Canon{array<int,N>a;U best=FULL;Canon(U m){a.fill(0);for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(m&bit(i,j))a[i]|=1<<j,a[j]|=1<<i;}
 void rec(vector<int> cells){while(1){vector<int> nc;for(int c:cells){map<uint64_t,int> parts;for(int b=c;b;b&=b-1){int v=__builtin_ctz((unsigned)b);uint64_t key=0;for(int d:cells)key=(key<<4)|__builtin_popcount((unsigned)(a[v]&d));parts[key]|=1<<v;}for(auto [k,d]:parts)nc.push_back(d);}if(nc.size()==cells.size())break;cells=move(nc);}
  int t=-1,s=N+1;for(int i=0;i<(int)cells.size();i++){int k=__builtin_popcount((unsigned)cells[i]);if(k>1&&k<s)t=i,s=k;}
  if(t<0){U z=0;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(a[__builtin_ctz((unsigned)cells[i])]&cells[j])z|=bit(i,j);best=min(best,z);return;}
  int used=0,c=cells[t];for(int b=c;b;b&=b-1){int v=__builtin_ctz((unsigned)b);bool twin=false;for(int x=used;x;x&=x-1){int w=__builtin_ctz((unsigned)x);if((a[v]&~((1<<v)|(1<<w)))==(a[w]&~((1<<v)|(1<<w)))){twin=true;break;}}if(twin)continue;used|=1<<v;vector<int>d=cells;d[t]=1<<v;d.insert(d.begin()+t+1,c^(1<<v));rec(move(d));}}
 U get(){rec({(1<<N)-1});return best;}};
U canon(U m){return Canon(m).get();}
vector<U> triangle_list(U r){vector<U> t;for(U b:tris)if((b&r)==b)t.push_back(b);return t;}
bool connected(const vector<U>& t){if(t.empty())return false;vector<bool>seen(t.size());seen[0]=true;bool changed=true;while(changed){changed=false;for(int i=0;i<(int)t.size();i++)if(seen[i])for(int j=0;j<(int)t.size();j++)if(!seen[j]&&(t[i]&t[j]))seen[j]=changed=true;}return all_of(seen.begin(),seen.end(),[](bool x){return x;});}
struct C{U b;int w;};
// Four anchors leave 30 pairs; reaching 19 triples permits total loss <=3.
vector<C> gen(U r){auto T=triangle_list(r);int n=T.size();assert(n<=64);vector<uint64_t> adj(n);for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j&&(T[i]&T[j]))adj[i]|=1ull<<j;
 vector<U> high;for(U b:blocks)if((r&b)==b)high.push_back(b);
 unordered_set<uint64_t>cur,nxt;for(int i=0;i<n;i++)cur.insert(1ull<<i);unordered_map<U,int,Hash>out;
 for(int s=1;s<=7;s++){for(uint64_t a:cur){U b=0;uint64_t w=0;int e=0;for(uint64_t z=a;z;z&=z-1){int i=__builtin_ctzll(z);b|=T[i];w|=adj[i];e+=__builtin_popcountll(adj[i]&a);}e/=2;int q=pop(b);if(q>12)continue;
  if(27*s-2*e<TH&&2*q-3*s<=3&&!has(high,b)){assert(2*q>=3*s);out[b]=s;}
  if(s<7)for(uint64_t z=w&~a;z;z&=z-1){int i=__builtin_ctzll(z);if(pop(b|T[i])<=12)nxt.insert(a|(1ull<<i));}}
  cur.swap(nxt);nxt.clear();}vector<C> ans;for(auto [b,w]:out)ans.push_back({b,w});return ans;}
struct Search{vector<vector<C>>by;unordered_map<U,int,Hash>bad;Search(vector<C>a):by(NP){for(C c:a)for(U b=c.b;b;b&=b-1)by[ct(b)].push_back(c);}
 bool go(U r,int t){if(t<=0)return true;if(2*pop(r)<3*t)return false;auto it=bad.find(r);if(it!=bad.end()&&it->second<=t)return false;int e=-1;vector<C>opts;
  for(U b=r;b;b&=b-1){int i=ct(b);vector<C>v;for(C c:by[i])if((r&c.b)==c.b&&2*pop(r^c.b)>=3*(t-c.w))v.push_back(c);if(e<0||v.size()<opts.size()){e=i;opts=move(v);if(opts.empty())break;}}
  for(C c:opts)if(go(r^c.b,t-c.w))return true;if(go(r^(U(1)<<e),t))return true;auto q=bad.find(r);if(q==bad.end()||t<q->second)bad[r]=t;return false;}};
void witness(){vector<vector<string>>G={{"024","025","034","035","045","245","345"},{"148","149","158","159","189","489","589"},{"067","068","069","078","079","678","679"},{"123","126","127","136","137","236","237"},{"46A","46B","47A","47B","56A","56B","57A"},{"28A","28B","29A","29B","38A","38B","39A"},{"01A","01B","0AB","1AB"}};U used=0;int f=0;string names="0123456789AB";for(auto g:G){vector<U>t;U m=0;int e=0;for(string a:g){U b=clique({int(names.find(a[0])),int(names.find(a[1])),int(names.find(a[2]))});for(U z:t)e+=(b&z)!=0;t.push_back(b);m|=b;}assert(connected(t)&&!(used&m)&&27*(int)t.size()-2*e<TH);used|=m;f+=t.size();}assert(f==46);cout<<"PASS 46-triple witness\n";}
int main(){init();census();witness();unordered_set<U,Hash>states{FULL},next;int expect[]={1,1,7,82,231,58,1,0};
 for(int h=1;h<=7;h++){for(U r:states)for(U b:blocks)if((r&b)==b)next.insert(canon(r^b));states.swap(next);next.clear();assert((int)states.size()==expect[h]);int maxt=0,checked=0;for(U r:states){auto T=triangle_list(r);maxt=max(maxt,int(T.size()));if(h==4&&T.size()>=19){Search s(gen(r));assert(!s.go(r,19));checked++;}if(h==5){assert(T.size()<=12);if(T.size()==12)assert(connected(T));}if(h==6)assert(T.size()<=1);}cout<<"anchors "<<h<<": "<<states.size()<<" residual classes, max triangles "<<maxt<<", residual searches "<<checked<<endl;}
 cout<<"PASS no 47-triple cheap-component packing; sn=scw=174\n";}
