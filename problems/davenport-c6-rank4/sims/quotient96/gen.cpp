// Produce local forbidden-profile certificates for rank-free terminal instances.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
int ad[625][625],mul[14][625];
int add(int a,int b){int x=0,k=1;for(int i=0;i<4;i++){x+=((a%5+b%5)%5)*k;a/=5;b/=5;k*=5;}return x;}
void prep(){for(int a=0;a<625;a++){for(int k=1;k<14;k++)mul[k][a]=add(mul[k-1][a],a);for(int b=0;b<625;b++)ad[a][b]=add(a,b);}}
int digit(int a,int j){for(int i=0;i<j;i++)a/=5;return a%5;}
struct Line{int h,pivot,inv;array<int,625> q,ht;Line(int x):h(x){for(pivot=0;!digit(h,pivot);pivot++);for(inv=1;inv*digit(h,pivot)%5!=1;inv++);for(int a=0;a<625;a++){ht[a]=digit(a,pivot)*inv%5;q[a]=ad[a][mul[(5-ht[a])%5][h]];}}};
vector<Line> lines;
int conv[32][32],rot[5][32],pop[32];
struct Prof{array<int,14> sums{}; int len=0;};
void profgen(vector<Prof>&out,const vector<int>&H,int start,Prof p){out.push_back(p);if(p.len==12)return;for(int j=start;j<(int)H.size();j++){Prof n=p;++n.len;for(int k=n.len;k>=1;k--)n.sums[k]=p.sums[k]|rot[H[j]][p.sums[k-1]];profgen(out,H,j,n);}}
map<int,vector<Prof>> pool;
void init(){prep();for(int x=1;x<625;x++){bool mn=true;for(int k=2;k<5;k++)if(mul[k][x]<x)mn=false;if(mn)lines.emplace_back(x);}for(int i=0;i<32;i++){pop[i]=__builtin_popcount(i);for(int h=0;h<5;h++)for(int k=0;k<5;k++)if(i>>k&1)rot[h][i]|=1<<((h+k)%5);}for(int a=0;a<32;a++)for(int b=0;b<32;b++)for(int j=0;j<5;j++)if(a>>j&1)conv[a][b]|=rot[j][b];for(int m=1;m<32;m++){vector<int> H;for(int h=0;h<5;h++)if(m>>h&1)H.push_back(h);Prof p;p.sums[0]=1;profgen(pool[m],H,0,p);}}
struct Group{int q,hs;array<vector<Prof>,14> p;int cap=0;};
struct State{array<uint8_t,625> sums{};vector<uint16_t> nz;};
struct Case{int id,S,qs,hs;vector<int>D,F;array<int,625>B{};vector<Group>G;vector<int>counts;uint64_t patterns=0,localfail=0,fullfail=0,actual=0,tries=0;array<uint64_t,10> small{};int line=0;map<vector<int>,bool> cache;vector<vector<int>> blocked;uint64_t reused=0;int maxcap=0;
void setup(){int best=10000,idx=-1;for(int j=0;j<(int)lines.size();j++){auto& l=lines[j];array<bool,625>d{};array<int,625>b{};int n=0,f=0;for(int a:D)if(!d[l.q[a]]){d[l.q[a]]=true;n++;}for(int a:F)b[l.q[a]]|=1<<l.ht[a];for(int a:{0,S})b[l.q[a]]|=1<<l.ht[a];for(int m:b)if(m==31)f++;int score=n*100-f;if(score<best){best=score;idx=j;}}
auto&l=lines[idx];line=l.h;map<int,int>d;for(int a:D)d[l.q[a]]|=1<<l.ht[a];for(int a:F)B[l.q[a]]|=1<<l.ht[a];for(int a:{0,S})B[l.q[a]]|=1<<l.ht[a];qs=l.q[S];hs=l.ht[S];for(auto[q,m]:d){Group g;g.q=q;g.hs=m;for(auto&p:pool[m]){bool ok=true;for(int k=1;k<=p.len;k++)if(p.sums[k]&B[mul[k][q]]){ok=false;break;}if(ok){g.cap=max(g.cap,p.len);g.p[p.len].push_back(p);}}assert(g.cap<12);maxcap=max(maxcap,g.cap);G.push_back(move(g));}counts.resize(G.size());}
bool merge(const State&s,const Group&g,const Prof&p,State&n){n=s;for(int k=1;k<=p.len;k++){int q2=mul[k][g.q],m2=p.sums[k];for(int q:s.nz){int z=ad[q][q2],m=conv[s.sums[q]][m2];if(B[z]&m)return false;if(!n.sums[z])n.nz.push_back(z);n.sums[z]|=m;}}return true;}
bool search(const vector<int>&C,const vector<int>&idx,int i,const State&s){tries++;if(i==(int)idx.size())return true;int j=idx[i];auto&g=G[j];for(auto&p:g.p[C[j]]){State n;if(merge(s,g,p,n)&&search(C,idx,i+1,n))return true;}return false;}
bool feasible(vector<int>C){auto it=cache.find(C);if(it!=cache.end())return it->second;vector<int>idx;for(int j=0;j<(int)G.size();j++)if(C[j])idx.push_back(j);sort(idx.begin(),idx.end(),[&](int a,int b){return G[a].p[C[a]].size()<G[b].p[C[b]].size();});State s;s.sums[0]=1;s.nz.push_back(0);bool ok=search(C,idx,0,s);cache.emplace(move(C),ok);return ok;}
bool dominates(const vector<int>&a,const vector<int>&b){for(int j=0;j<(int)a.size();j++)if(a[j]<b[j])return false;return true;}
void block(vector<int>C){assert(!feasible(C));for(int j=0;j<(int)C.size();j++)while(C[j]){C[j]--;if(feasible(C)){C[j]++;break;}}assert(accumulate(C.begin(),C.end(),0)<=12);blocked.push_back(move(C));}
bool checksmall(int j,int k,vector<int>&C,int len){if(!k){if(len==13||feasible(C))return true;block(C);return false;}if(j==(int)G.size())return true;for(int i=j;i<(int)G.size();i++)if(counts[i]){C[i]=counts[i];if(!checksmall(i+1,k-1,C,len+counts[i]))return false;C[i]=0;}return true;}
void test(){patterns++;for(auto &b:blocked)if(dominates(counts,b)){reused++;return;}vector<int>C(G.size());int active=0;for(int n:counts)active+=n>0;for(int k=2;k<=min(active,4);k++){if(!checksmall(0,k,C,0)){localfail++;small[k]++;return;}}
for(int j=0;j<(int)G.size();j++)if(counts[j]){C=counts;C[j]--;if(!feasible(C)){block(C);fullfail++;return;}}
actual++;}
void dfs(int i,int q,int need){if(i==(int)G.size()){if(!need&&q==qs)test();return;}for(int n=0;n<=min(need,G[i].cap);n++){if(G[i].p[n].empty())continue;counts[i]=n;dfs(i+1,ad[q][mul[n][G[i].q]],need-n);}}
void run(){setup();dfs(0,0,13);for(int j=0;j<(int)G.size();j++){vector<int>C(G.size());C[j]=G[j].cap+1;assert(!feasible(C));blocked.push_back(C);}}
};
int main(int argc,char**argv){assert(argc==5);init();ifstream in(argv[1]);assert(in);int lo=stoi(argv[2]),hi=stoi(argv[3]);uint64_t p=0,l=0,f=0,a=0,t=0;array<uint64_t,10>small{};int ncase=0;uint64_t reuse=0,cert=0;array<uint64_t,14> hist{};ofstream out(argv[4]);assert(out);while(true){Case c;int n;in>>c.id>>c.S>>n;if(!in)break;c.F.resize(n);for(int&x:c.F)in>>x;in>>n;c.D.resize(n);for(int&x:c.D){int m;in>>x>>m;}assert(in);if(c.id<lo||c.id>=hi)continue;c.run();ncase++;p+=c.patterns;l+=c.localfail;f+=c.fullfail;a+=c.actual;t+=c.tries;reuse+=c.reused;cert+=c.blocked.size();out<<c.id<<" "<<c.line<<" "<<c.G.size()<<" "<<c.blocked.size();for(auto&b:c.blocked){hist[accumulate(b.begin(),b.end(),0)]++;for(int x:b)out<<" "<<x;}out<<"\n";for(int i=0;i<10;i++)small[i]+=c.small[i];cout<<c.id<<" groups "<<c.G.size()<<" counts "<<c.patterns<<" local "<<c.localfail<<" full "<<c.fullfail<<" unresolved "<<c.actual<<" tries "<<c.tries<<" cert "<<c.blocked.size()<<" reused "<<c.reused<<" maxcap "<<c.maxcap<<" small ";for(int i=2;i<=4;i++)cout<<c.small[i]<<",";cout<<endl;}cerr<<"cases "<<ncase<<" counts "<<p<<" local "<<l<<" full "<<f<<" unresolved "<<a<<" tries "<<t<<" cert "<<cert<<" reused "<<reuse<<" small ";for(int i=2;i<=4;i++)cerr<<small[i]<<",";cerr<<" hist ";for(int i=0;i<14;i++)cerr<<hist[i]<<",";cerr<<endl;return a?1:0;}
