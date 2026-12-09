#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_set>
#include <algorithm>
#include <chrono>
using namespace std;
using U=uint64_t;
constexpr int N=4, D=10, L=1<<D;
int mon[N][N],prod[16][16],trans[2][L];
bool forbidden[L];
int hb(int a){return 31-__builtin_clz((unsigned)a);}
vector<int> basis(U k){vector<int> b;while(k){b.push_back(k&(L-1));k>>=D;}return b;}
U pack(vector<int> b){sort(b.begin(),b.end(),[](int a,int c){return hb(a)>hb(c);});U k=0;for(int i=(int)b.size()-1;i>=0;--i)k=(k<<D)|b[i];return k;}
int red(int v,const vector<int>&b){for(int x:b)if(v&(1<<hb(x)))v^=x;return v;}
U add(U k,int v){auto b=basis(k);v=red(v,b);if(!v)return k;int p=1<<hb(v);for(int& x:b)if(x&p)x^=v;b.push_back(v);return pack(b);}
U image(U k,int g){U u=0;for(int x:basis(k))u=add(u,trans[g][x]);return u;}
vector<int> elems(const vector<int>& b){vector<int> es{0};for(int x:b){int n=es.size();for(int i=0;i<n;++i)es.push_back(es[i]^x);}return es;}
int mul(int x,int y){int p=0;for(int i=0;i<N;++i)if(x>>i&1)for(int j=0;j<N;++j)if(y>>j&1)p^=1<<mon[i][j];return p;}
int quad(int x){int p=0;for(int i=0;i<N;++i)if(x>>i&1)for(int j=i;j<N;++j)if(x>>j&1)p^=1<<mon[i][j];return p;}
int alt(int x,int y){return quad(x)^quad(y)^quad(x^y);}
int bilmask(int x,int y){int p=0;for(int i=0;i<N;++i)if(x>>i&1)for(int j=0;j<N;++j)if(y>>j&1)p^=1<<(4*i+j);return p;}
int parity(int x){return __builtin_parity((unsigned)x);}
struct Pair {int x,y,pr,qmask,txy,tyx;};
vector<Pair> pairs;
struct Result{bool mod4,exact;int solutions;int witness;int rank;};
Result test(U k){auto b=basis(k);array<int,L> eq{};vector<vector<int>> cls(L);for(int i=0;i<(int)pairs.size();++i){auto& p=pairs[i];int z=red(p.pr,b);assert(z);eq[z]^=(1<<D)|p.qmask;cls[z].push_back(i);} // constant bit 10
 int bas[D]={},rank=0;for(int e:eq){while(e& (L-1)){int v=hb(e&(L-1));if(!bas[v]){bas[v]=e;++rank;e=0;break;}e^=bas[v];}if(e)return {false,false,0,-1,rank};}
 // enumerate q solutions; then the six orientation choices for bilinear form
 int ns=0,wi=-1;
 for(int q=0;q<L;++q){bool ok=true;for(int e:bas)if(e&&parity(e& q)!=((e>>D)&1)){ok=false;break;}if(!ok)continue;
 for(int o=0;o<64;++o){int T=0,oi=0;for(int i=0;i<4;++i){if(q>>mon[i][i]&1)T|=1<<(4*i+i);for(int j=i+1;j<4;++j){int a=(o>>oi++)&1,bb=a^((q>>mon[i][j])&1);T|=(a<<(4*i+j))|(bb<<(4*j+i));}}
 bool good=true;for(auto& is:cls)if(!is.empty()){int s=0;for(int i:is){auto& p=pairs[i];int v=parity(T&p.txy)?-1:1;if(p.x==p.y)s+=1+v;else s+=v+(parity(T&p.tyx)?-1:1);}if(s){good=false;break;}}
 if(good){++ns;wi=T;}
 }}
 return {true,ns>0,ns,wi,rank};}
int main(int argc,char**argv){int maxr=argc>1?atoi(argv[1]):4;int k=0;for(int i=0;i<N;++i)for(int j=i;j<N;++j)mon[i][j]=mon[j][i]=k++;
 for(int x=1;x<16;++x)for(int y=x;y<16;++y){int p=mul(x,y);assert(p&&!forbidden[p]);forbidden[p]=1;pairs.push_back({x,y,p,x==y?quad(x):alt(x,y),bilmask(x,y),bilmask(y,x)});}assert(pairs.size()==120);
 int g[2][4]={{2,4,8,1},{3,2,4,8}};for(int a=0;a<2;++a){int ims[D];for(int i=0;i<N;++i)for(int j=i;j<N;++j)ims[mon[i][j]]=mul(g[a][i],g[a][j]);for(int v=0;v<L;++v){int p=0;for(int i=0;i<D;++i)if(v>>i&1)p^=ims[i];trans[a][v]=p;}}
 // Independently verify the two generators generate all 20160 invertible 4x4 matrices.
 unordered_set<int> group;vector<int> queue{0x8421};group.insert(queue[0]);for(size_t i=0;i<queue.size();++i)for(int a=0;a<2;++a){int h=0;for(int j=0;j<4;++j){int x=(queue[i]>>(4*j))&15,y=0;for(int l=0;l<4;++l)if(x>>l&1)y^=g[a][l];h|=y<<(4*j);}if(group.insert(h).second)queue.push_back(h);}assert(group.size()==20160);
 vector<U> reps{0};auto t=chrono::steady_clock::now();for(int d=0;d<=maxr;++d){if(d){unordered_set<U> visited;vector<U> newreps;uint64_t goodext=0;for(U r:reps){auto b=basis(r),es=elems(b);for(int v=1;v<L;++v){if(red(v,b)!=v)continue;bool good=true;for(int e:es)if(forbidden[e^v]){good=false;break;}if(!good)continue;++goodext;U nr=add(r,v);if(!visited.insert(nr).second)continue;newreps.push_back(nr);vector<U> orbit{nr};for(size_t i=0;i<orbit.size();++i)for(int g=0;g<2;++g){U z=image(orbit[i],g);if(visited.insert(z).second)orbit.push_back(z);}assert(group.size()%orbit.size()==0);}}
 cerr<<"d="<<d<<" orbit members="<<visited.size()<<" reps="<<newreps.size()<<" extensions="<<goodext<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n";reps.swap(newreps);}
 uint64_t mod4=0,exact=0;for(U r:reps){auto result=test(r);mod4+=result.mod4;exact+=result.exact;if(result.mod4){cout<<"d="<<d<<" R="<<r<<" basis";for(int x:basis(r))cout<<" "<<x;cout<<" rank="<<result.rank<<" exact="<<result.exact<<" solutions="<<result.solutions<<" T="<<result.witness<<"\n";}}
 cout<<"SUMMARY d="<<d<<" reps="<<reps.size()<<" mod4="<<mod4<<" exact="<<exact<<"\n";cout.flush();}
}
