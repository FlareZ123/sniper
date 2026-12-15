// Exact context-key decision diagrams for rooted cubic factors.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
using U=uint64_t; using Key=pair<U,U>;
struct State{array<int,3>a;int l,k,b;};
vector<State> states;
Key contr[60];
int root(vector<int>&p,int u){while(p[u]!=u)u=p[u];return u;}
int glue(State a,State b){int k=a.k+b.k,l=a.l+b.l;if(k>1)return 0;vector<int>p(a.b+b.b);iota(p.begin(),p.end(),0);for(int i=0;i<3;i++){int x=a.a[i],y=b.a[i];if(x<0&&y<0){if(++k>1)return 0;}else if(x>=0&&y>=0){x=root(p,x);y=root(p,a.b+y);if(x==y)return 0;p[x]=y;}}for(int i=0;i<(int)p.size();i++)l+=p[i]==i;return l==1?2:l==2&&k==0?1:0;}
int sid(array<int,3>a,int l,int k){for(int i=0;i<60;i++)if(states[i].a==a&&states[i].l==l&&states[i].k==k)return i;assert(0);return -1;}
// same 15 representatives as CoherentQuotient81.cpp, bits in vertex port order
const vector<vector<pair<int,int>>> reps={{{0,0},{7,0}},{{0,1},{6,0},{5,0},{3,0}},{{0,0},{6,1},{5,1},{7,0}},{{0,1},{6,0},{5,0},{7,1}},{{0,0},{6,1},{5,1}},{{0,1},{3,0},{7,1}},{{0,1},{5,0},{7,1}},{{0,1},{6,0},{7,1}},{{0,1}},{{3,1}},{{5,1}},{{6,1}},{{6,1},{5,1}},{},{{0,1},{7,1}}};
vector<pair<int,int>> local;
set<Key> allowed;
void init(){for(int a=-1;a<=0;a++)for(int b=-1;b<=1;b++)for(int c=-1;c<=2;c++){array<int,3>x{a,b,c};int t=0;bool ok=1;for(int z:x)if(z>=0){if(z>t)ok=0;if(z==t)t++;}if(ok)for(int l=0;l<=1;l++)for(int k=0;k<=1;k++)states.push_back({x,l,k,t});}assert(states.size()==60);
 for(int i=0;i<60;i++)for(int j=0;j<60;j++){int g=glue(states[i],states[j]);if(g)contr[i].first|=U(1)<<j;if(g==2)contr[i].second|=U(1)<<j;}
 set<pair<int,int>>loc;for(auto&r:reps){Key z{};for(auto [m,k]:r){loc.insert({m,k});array<int,3>a;for(int j=0;j<3;j++)a[j]=(m>>j&1)?0:-1;auto q=contr[sid(a,0,k)];z.first|=q.first;z.second|=q.second;}allowed.insert(z);}assert(allowed.size()==15);local.assign(loc.begin(),loc.end());}
struct Node{int lev;array<int,15> c{};Key k{};};
struct ArrHash{size_t operator()(const array<int,15>&a)const{U h=1469598103934665603ULL;for(auto x:a)h=(h^(unsigned)x)*1099511628211ULL;return h;}};
struct MDD{int m;vector<Node> ns;map<Key,int>term;vector<unordered_map<array<int,15>,int,ArrHash>>uniq;unordered_map<U,int>memo;
 MDD(int m):m(m),uniq(m){assert(terminal({})==0);}
 int terminal(Key k){auto it=term.find(k);if(it!=term.end())return it->second;int i=ns.size();term.emplace(k,i);ns.push_back({m,{},k});return i;}
 int node(int lev,array<int,15>c){if(all_of(c.begin(),c.end(),[&](int i){return i==c[0];}))return c[0];auto it=uniq[lev].find(c);if(it!=uniq[lev].end())return it->second;int i=ns.size();uniq[lev].emplace(c,i);ns.push_back({lev,c,{}});return i;}
 int add(int a,int b){if(a==b||b==0)return a;if(a==0)return b;if(a>b)swap(a,b);U k=(U(a)<<32)|unsigned(b);auto it=memo.find(k);if(it!=memo.end())return it->second;int l=min(ns[a].lev,ns[b].lev),z;if(l==m)z=terminal({ns[a].k.first|ns[b].k.first,ns[a].k.second|ns[b].k.second});else{array<int,15>c;for(int j=0;j<15;j++){int x=ns[a].lev==l?ns[a].c[j]:a,y=ns[b].lev==l?ns[b].c[j]:b;c[j]=add(x,y);}z=node(l,c);}memo.emplace(k,z);return z;}
 bool check(int a,vector<int>&wit,set<int>&seen,set<Key>&out){if(!seen.insert(a).second)return true;auto n=ns[a];if(n.lev==m){out.insert(n.k);return allowed.count(n.k);}for(int j=0;j<15;j++){wit[n.lev]=j;if(!check(n.c[j],wit,seen,out))return false;}return true;}
};
struct Step{int u;vector<pair<int,int>>oldf,newf;array<int,3>oldp,newp;vector<pair<int,int>>copy;};
struct Checker{int n,r,m;vector<array<int,3>>a;vector<int>order;vector<Step>steps;MDD d;vector<unordered_map<U,int>>mem;int width=0;
 Checker(vector<array<int,3>> a,int r):n(a.size()),r(r),m(n-1),a(a),d(m),mem(m+1){assert(n<30);vector<bool>done(n);vector<pair<int,int>>f;
 for(int j=0;j<m;j++){int u=-1,best=10000;for(int v=0;v<n;v++)if(v!=r&&!done[v]){int k=0;for(int w:a[v])k+=done[w];int w2=f.size()+3-2*k;int sc=10*w2-(int)count(a[v].begin(),a[v].end(),r);if(sc<best){best=sc;u=v;}}assert(u>=0);order.push_back(u);Step s{u,f,{}, {}, {},{}};s.oldp.fill(-1);s.newp.fill(-1);for(int i=0;i<(int)f.size();i++){if(f[i].second==u){int p=find(a[u].begin(),a[u].end(),f[i].first)-a[u].begin();assert(p<3);s.oldp[p]=i;}else{s.copy.push_back({i,(int)s.newf.size()});s.newf.push_back(f[i]);}}
 for(int p=0;p<3;p++)if(s.oldp[p]<0){s.newp[p]=s.newf.size();s.newf.push_back({u,a[u][p]});}f=s.newf;steps.push_back(s);done[u]=1;width=max(width,(int)f.size());}assert(f.size()==3);assert(width<=15);}
 // Encode frontier labels: nibble 0 inactive, 1..15 active component; high bits l,k.
 U trans(int j,U x,int mask,int k2){auto&s=steps[j];int l=(x>>60)&1,k=((x>>61)&1)+k2;if(k>1)return U(-1);int b=0;vector<int>q(s.oldf.size());for(int i=0;i<(int)q.size();i++){q[i]=(x>>(4*i))&15;b=max(b,q[i]);}vector<int>p(b+2);iota(p.begin(),p.end(),0);int cur=b+1;
 for(int i=0;i<3;i++)if(s.oldp[i]>=0){int y=q[s.oldp[i]],z=mask>>i&1;if(y==0&&!z){if(++k>1)return U(-1);}else if(y&&z){int c=root(p,y),v=root(p,cur);if(c==v)return U(-1);p[c]=v;}}
 vector<int>out(s.newf.size());for(auto[i,t]:s.copy)out[t]=q[i];for(int i=0;i<3;i++)if(s.newp[i]>=0)out[s.newp[i]]=(mask>>i&1)?cur:0;
 vector<int>used(b+2);for(int&i:out)if(i){i=root(p,i);used[i]=1;}
 for(int i=1;i<=b+(mask!=0);i++)if(p[i]==i&&!used[i])if(++l>1)return U(-1);
 vector<int>mp(b+2);int nxt=0;U z=U(l)<<60|U(k)<<61;for(int i=0;i<(int)out.size();i++)if(out[i]){int v=out[i];if(!mp[v])mp[v]=++nxt;z|=U(mp[v])<<(4*i);}return z;}
 int go(int j,U x){auto it=mem[j].find(x);if(it!=mem[j].end())return it->second;int z;if(j==m){array<int,3>v;auto&f=steps.back().newf;for(int i=0;i<3;i++){int p=find(f.begin(),f.end(),make_pair(a[r][i],r))-f.begin();assert(p<3);v[i]=int((x>>(4*p))&15)-1;}array<int,16>rem;rem.fill(-1);int t=0;for(int&i:v)if(i>=0){if(rem[i]<0)rem[i]=t++;i=rem[i];}z=d.terminal(contr[sid(v,(x>>60)&1,(x>>61)&1)]);}else{vector<int>v(local.size());for(int i=0;i<(int)local.size();i++){auto[mask,k]=local[i];U y=trans(j,x,mask,k);v[i]=y==U(-1)?0:go(j+1,y);}array<int,15>c{};for(int i=0;i<15;i++)for(auto s:reps[i]){int id=lower_bound(local.begin(),local.end(),s)-local.begin();assert(local[id]==s);c[i]=d.add(c[i],v[id]);}z=d.node(j,c);}mem[j].emplace(x,z);return z;}
 bool run(){int x=go(0,0);set<int>seen;set<Key>out;vector<int>w(m);bool ok=d.check(x,w,seen,out);size_t cnt=0;for(auto&s:mem)cnt+=s.size();cout<<"n="<<n<<" root="<<r<<" width="<<width<<" frontier="<<cnt<<" nodes="<<d.ns.size()<<" reachable="<<seen.size()<<" keys="<<out.size()<<" "<<(ok?"PASS":"FAIL")<<"\n"<<flush;if(!ok){for(int i=0;i<m;i++)cout<<order[i]<<":"<<w[i]<<" ";cout<<"\n";}return ok;}
};
int main(){init();int n,r;while(cin>>n>>r){vector<array<int,3>>a(n);vector<int>k(n);for(int i=0;i<3*n/2;i++){int u,v;cin>>u>>v;assert(u>=0&&v>=0&&u<n&&v<n&&k[u]<3&&k[v]<3);a[u][k[u]++]=v;a[v][k[v]++]=u;}for(auto&v:a)sort(v.begin(),v.end());Checker c(a,r);if(!c.run())return 1;}cout<<"ALL INPUTS CERTIFIED\n";}
