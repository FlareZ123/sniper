// All core ranks, exactly one beta-nonzero pair sum: exhaustive necessary two-split constraints.
#include <array>
#include <algorithm>
#include <bitset>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <map>
#include <set>
#include <vector>
#include <unordered_set>
#include <chrono>
#include <omp.h>
using namespace std;
constexpr int N=81; using B=bitset<N>; using Seq=array<int,8>; using State=array<B,96>;
int addt[N][N],neg[N],dot[N][N],coord[N][4],pw[4]={1,3,9,27};
int G[11]={3,5,7,8,10,12,14,16,16,16,17}; int beta[11]={1,1,1,1,1,1,1,2,2,2,2};
vector<array<int,3>> incidence;
void prep(){for(int x=0;x<N;x++){for(int k=0;k<4;k++)coord[x][k]=x/pw[k]%3;for(int y=0;y<N;y++){int z=0,d=0;for(int k=0;k<4;k++){z+=pw[k]*((x/pw[k]%3+y/pw[k]%3)%3);d+=(x/pw[k]%3)*(y/pw[k]%3);}addt[x][y]=z;dot[x][y]=d%3;}neg[x]=addt[x][x];}
 for(int m=0;m<2048;m++){int g=0,b=0;for(int j=0;j<11;j++)if(m>>j&1)g^=G[j],b+=beta[j];incidence.push_back({m,g,b%3});}}
struct Orbit{Seq a,lam;array<int,4> bas;array<int,8> lc,ac;array<int,256> holes;};
vector<Orbit> orb;
void readorbits(const char*path){ifstream f(path);int a,b,c,d,sz;string s;while(f>>a>>b>>c>>d>>s>>sz){Orbit o; o.a={1,3,9,27,a,b,c,d}; for(int i=0;i<8;i++){array<int,N> q{};q[0]=1;for(int j=0;j<8;j++)if(j!=i){auto r=q;for(int z=0;z<N;z++)r[addt[z][o.a[j]]]=(r[addt[z][o.a[j]]]-q[z]+3)%3;q=r;}assert(q[0]==1);int l=0;for(int j=0;j<4;j++)l+=pw[j]*((q[pw[j]]+2)%3);for(int z=0;z<N;z++)assert(q[z]==(1+dot[l][z])%3);assert(dot[l][o.a[i]]==1);o.lam[i]=l;}
 bool found=false;for(int i=0;i<8&&!found;i++)for(int j=i+1;j<8&&!found;j++)for(int k=j+1;k<8&&!found;k++)for(int l=k+1;l<8&&!found;l++){array<int,4> bas{o.lam[i],o.lam[j],o.lam[k],o.lam[l]};array<int,N> inv;inv.fill(-1);bool ok=true;for(int z=0;z<N;z++){int x=0;for(int t=0;t<4;t++)for(int r=0;r<coord[z][t];r++)x=addt[x][bas[t]];if(inv[x]!=-1){ok=false;break;}inv[x]=z;}if(!ok)continue;found=true;o.bas=bas;for(int t=0;t<8;t++){o.lc[t]=inv[o.lam[t]];o.ac[t]=0;for(int r=0;r<4;r++)o.ac[t]+=pw[r]*dot[bas[r]][o.a[t]];}}
 assert(found);orb.push_back(o);}assert(orb.size()==122);}
struct Case{array<int,11> c;State S;int Z;vector<int> eligible;array<uint32_t,N> type{};};
Case makecase(array<int,9> v){Case c;c.c={v[0],v[1],v[2],v[3],v[4],v[5],v[6],v[7],v[7],v[7],v[8]};c.Z=0;for(int x:c.c)c.Z=addt[c.Z][x];for(auto [m,g,b]:incidence){int z=0;for(int j=0;j<11;j++)if(m>>j&1)z=addt[z][c.c[j]];c.S[3*g+b][z]=1;}for(auto& s:c.S)assert(s.any());for(int l=1;l<N;l++)if(dot[l][c.Z]==1){for(int g=16;g<32;g++){int a=-1;bool ok=true;const B& set=c.S[3*g+(g<18?1:0)];for(size_t z=set._Find_first();z<N;z=set._Find_next(z)){int q=dot[l][z];if(a<0)a=q;else if(a!=q){ok=false;break;}}if(ok)c.type[l]|=uint32_t(1)<<g;}if(c.type[l])c.eligible.push_back(l);}return c;}
vector<B> holevec;map<pair<uint64_t,uint64_t>,int> holemap;
vector<array<B,N>> translate;
int gethole(B b){uint64_t lo=0,hi=0;for(size_t z=b._Find_first();z<N;z=b._Find_next(z))if(z<64)lo|=uint64_t(1)<<z;else hi|=uint64_t(1)<<(z-64);auto key=make_pair(lo,hi);auto it=holemap.find(key);if(it!=holemap.end())return it->second;int id=holevec.size();holemap[key]=id;holevec.push_back(b);array<B,N> T;for(int z=0;z<N;z++)for(size_t h=b._Find_first();h<N;h=b._Find_next(h))T[z][neg[addt[h][z]]]=1;translate.push_back(T);return id;}
B shift(B b,int v){B s;for(size_t z=b._Find_first();z<N;z=b._Find_next(z))s[addt[z][v]]=1;return s;}
void prep_holes(){for(auto&o:orb){array<B,256> sub;sub[0][0]=1;for(int m=1;m<256;m++){int i=__builtin_ctz(m),p=m^(1<<i);sub[m]=sub[p]|shift(sub[p],o.ac[i]);}assert(sub[255].all());for(int m=0;m<256;m++)o.holes[m]=gethole(~sub[255^m]);}assert(holevec.size()==11906);cerr<<"unique hole masks "<<holevec.size()<<"\n";}
struct Opt{int g,x,y;};
struct Stats{long long bases=0,maps=0,seqs=0,single=0,arc=0;void add(Stats s){bases+=s.bases;maps+=s.maps;seqs+=s.seqs;single+=s.single;arc+=s.arc;}};
struct Solver{
 Case c;State S;vector<B> cache;vector<int> mark;int gen=0;Stats stat;unordered_set<uint64_t> seen;set<array<int,11>> seenmap;const Orbit* o;array<int,N> primal,dual;array<vector<Opt>,8> dom;
 Solver(array<int,9> v):c(makecase(v)),cache(96*holevec.size()),mark(96*holevec.size()){}
 const B& allowed(int h,int g){int id=96*h+g;if(mark[id]!=gen){mark[id]=gen;B b;b.set();for(size_t z=S[g]._Find_first();z<N;z=S[g]._Find_next(z)){b&=translate[h][z];if(b.none())break;}cache[id]=b;}return cache[id];}
 bool compat(int i,const Opt&a,int j,const Opt&b){int g=a.g^b.g,ba=(a.g<18),bb=(b.g<18),id=o->holes[(1<<i)|(1<<j)];return allowed(id,3*g+(6-ba-bb)%3)[addt[a.x][b.x]]&&allowed(id,3*g+(6-ba-2*bb)%3)[addt[a.x][b.y]]&&allowed(id,3*g+(6-2*ba-bb)%3)[addt[a.y][b.x]]&&allowed(id,3*g+(6-2*ba-2*bb)%3)[addt[a.y][b.y]];}
 bool ac(){bool changed=true;while(changed){changed=false;for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(i!=j){auto&d=dom[i];auto end=remove_if(d.begin(),d.end(),[&](const Opt&a){for(const Opt&b:dom[j])if(compat(i,a,j,b))return false;return true;});if(end!=d.end()){d.erase(end,d.end());if(d.empty())return false;changed=true;}}}return true;}
 void check_orbit(const Orbit& ob){o=&ob;for(int i=0;i<8;i++)if(!c.type[dual[o->lc[i]]])return;stat.maps++;
  Seq a;int total=0;for(int i=0;i<8;i++){a[i]=primal[o->ac[i]];total=addt[total][a[i]];}assert(total==neg[c.Z]);sort(a.begin(),a.end());uint64_t key=0;for(int x:a)key=(key<<7)|x;if(!seen.insert(key).second)return;stat.seqs++;
  for(int i=0;i<8;i++){dom[i].clear();uint32_t t=c.type[dual[o->lc[i]]];while(t){int g=__builtin_ctz(t);t&=t-1;int h=o->holes[1<<i];const B& hx=allowed(h,3*g+(g<18?2:0));const B& hy=allowed(h,3*g+(g<18?1:0));for(size_t x=hx._Find_first();x<N;x=hx._Find_next(x)){int y=addt[o->ac[i]][neg[x]];if((g<18||x<=y)&&hy[y])dom[i].push_back({g,(int)x,y});}}if(dom[i].empty())return;}
  stat.single++;if(ac())stat.arc++;
 }
 void run(){for(int l:c.eligible)for(int m:c.eligible)if(m!=l)for(int n:c.eligible)if(n!=l&&n!=m)for(int p:c.eligible)if(p!=l&&p!=m&&p!=n){array<int,N> map;primal.fill(-1);bool ok=true;for(int z=0;z<N;z++){int a=pw[0]*dot[l][z]+pw[1]*dot[m][z]+pw[2]*dot[n][z]+pw[3]*dot[p][z];if(primal[a]!=-1){ok=false;break;}primal[a]=z;map[z]=a;}if(!ok)continue;array<int,11> key;for(int i=0;i<11;i++)key[i]=map[c.c[i]];if(!seenmap.insert(key).second)continue;stat.bases++;array<int,4> bas{l,m,n,p};for(int z=0;z<N;z++){int x=0;for(int t=0;t<4;t++)for(int r=0;r<coord[z][t];r++)x=addt[x][bas[t]];dual[z]=x;}
   for(int g=0;g<96;g++){S[g].reset();for(size_t z=c.S[g]._Find_first();z<N;z=c.S[g]._Find_next(z))S[g][map[z]]=1;}gen++;
   for(auto&o:orb)check_orbit(o);
  }
 }
};
int main(int argc,char**argv){assert(argc==3);prep();readorbits(argv[1]);prep_holes();ifstream f(argv[2]);array<int,9> v;vector<array<int,9>> cases;while(f>>v[0]){for(int j=1;j<9;j++)f>>v[j];cases.push_back(v);}assert(cases.size()==4050||cases.size()==2178);Stats total;int processed=0;auto start=chrono::steady_clock::now();
#pragma omp parallel for schedule(dynamic,1)
 for(int id=0;id<(int)cases.size();id++){Solver s(cases[id]);s.run();
#pragma omp critical
 {total.add(s.stat);processed++;cout<<"case "<<id<<" bases "<<s.stat.bases<<" maps "<<s.stat.maps<<" seqs "<<s.stat.seqs<<" single "<<s.stat.single<<" arc "<<s.stat.arc<<endl;if(processed%500==0)cerr<<"done "<<processed<<" total seqs "<<total.seqs<<" single "<<total.single<<" arc "<<total.arc<<"\n";}
 }
 cerr<<"FINAL cases "<<processed<<" bases "<<total.bases<<" maps "<<total.maps<<" seqs "<<total.seqs<<" single "<<total.single<<" arc "<<total.arc<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 assert(total.arc==0);if(processed==4050){assert(total.bases==1290240&&total.maps==108626576&&total.seqs==87777316&&total.single==3790728);}else{assert(processed==2178&&total.bases==366272&&total.maps==34442642&&total.seqs==28461116&&total.single==10731404);}}
