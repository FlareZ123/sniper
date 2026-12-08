#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
constexpr int N=19531,L=3906,H=15625,W=(N+63)/64;
int p5[12]={1};
uint8_t add3[125][125],neg3[125],mul3[5][125];
int add(int a,int b){int z=0,m=1;while(a||b){z+=m*add3[a%125][b%125];a/=125;b/=125;m*=125;}return z;}
int scale(int a,int b){int z=0,m=1;while(a){z+=m*mul3[b][a%125];a/=125;m*=125;}return z;}
int sub(int a,int b){return add(a,scale(b,4));}
int dig(int a,int i){return a/p5[i]%5;}
int deg(int a){assert(a>0);int i=0;while(a>=p5[i+1])++i;return i;}
int prod(int a,int b){int z=0;for(int i=0;a;a/=5,++i) if(a%5)z=add(z,p5[i]*scale(b,a%5));return z;}
int monic(int a){int d=deg(a);int s=a/p5[d];return scale(a,s==1?1:s==2?3:s==3?2:4);}
int dot(int a,int b){int z=0;while(a&&b){z+=a%5*(b%5);a/=5;b/=5;}return z%5;}
vector<int> mons,idx;vector<uint64_t> adj;vector<vector<uint16_t>> high;
vector<int> A;uint64_t tests[5]{},accepted[5]{},markvisits=0;ofstream out; uint64_t bypiv[6][6][6]{};
int piv[4],rows[4];
// For each possible 3-pivot set, split every length-6 coefficient vector.
struct Split {vector<uint8_t> p,f;int ps[3],fs[3];};
Split splits[6][6][6];
void init(){for(int i=1;i<12;++i)p5[i]=p5[i-1]*5;for(int a=0;a<125;++a)for(int b=0;b<125;++b){int z=0,m=1;for(int j=0;j<3;++j){z+=m*((a/m%5+b/m%5)%5);m*=5;}add3[a][b]=z;}for(int a=0;a<125;++a)for(int s=0;s<5;++s){int z=0,m=1;for(int j=0;j<3;++j){z+=m*(a/m%5*s%5);m*=5;}mul3[s][a]=z;if(s==4)neg3[a]=z;}
 idx.assign(p5[7],-1);for(int d=0;d<=6;++d)for(int j=0;j<p5[d];++j){idx[p5[d]+j]=mons.size();mons.push_back(p5[d]+j);}assert(mons.size()==N);assert(mons[L]==p5[6]);
 for(int i=0;i<6;++i)for(int j=i+1;j<6;++j)for(int k=j+1;k<6;++k){auto &s=splits[i][j][k];s.ps[0]=i;s.ps[1]=j;s.ps[2]=k;int w=0;for(int t=0;t<6;++t)if(t!=i&&t!=j&&t!=k)s.fs[w++]=t;s.p.resize(H);s.f.resize(H);for(int a=0;a<H;++a){int pp=0,ff=0;for(int t=0;t<3;++t){pp+=p5[t]*dig(a,s.ps[t]);ff+=p5[t]*dig(a,s.fs[t]);}s.p[a]=pp;s.f[a]=ff;}}
}
bool conflict(int a,int b){assert(a>=0&&a<N&&b>=0&&b<N);return (adj[size_t(a)*W+b/64]>>(b%64))&1;}
void build(int l){for(int i=0;i<31;++i)A.push_back(mons[i]);assert(A.size()==31);vector<pair<int,int>> products;products.reserve(A.size()*N);for(int i=0;i<N;++i)for(int a:A)products.emplace_back(prod(a,mons[i]),i);sort(products.begin(),products.end());adj.assign(size_t(N)*W,0);for(size_t i=0,j;i<products.size();i=j){for(j=i+1;j<products.size()&&products[j].first==products[i].first;++j);for(size_t u=i;u<j;++u)for(size_t v=u+1;v<j;++v){int a=products[u].second,b=products[v].second;assert(a!=b);adj[size_t(a)*W+b/64]|=1ull<<(b%64);adj[size_t(b)*W+a/64]|=1ull<<(a%64);}}
 high.resize(L);uint64_t edges=0;for(int i=0;i<L;++i)for(int j=L;j<N;++j)if(conflict(i,j)){high[i].push_back(j-L);++edges;}cerr<<"normal="<<l<<" high_edges="<<edges<<"\n";
}
#include <immintrin.h>
#include <random>
constexpr int K=1953125, PN=(K-1)/4, OO=16276, ZN=3906;
vector<int> ex,lg;vector<uint16_t> orbit;int qid[15625];
struct alignas(64) Mask {__m512i a[8];};
vector<Mask> masks;Mask full;int modcode=38;
uint64_t prefixcnt=0,fieldcount=0,probes=0,holes=0;uint64_t skippedprefix=0;int selected_first_row=-1;
int mulx(int a){return add(a%p5[8]*5,scale(modcode,(5-a/p5[8])%5));}
void initfield(){ex.resize(K-1);lg.assign(K,-1);int x=1;for(int i=0;i<K-1;++i){assert(x&&lg[x]<0);ex[i]=x;lg[x]=i;x=mulx(x);}assert(x==1);orbit.assign(PN,65535);orbit[0]=65534;fill(qid,qid+15625,-1);int cnt=0;for(int i=1;i<15625;++i)if(monic(i)==i)qid[i]=cnt++;assert(cnt==ZN);for(int i=1;i<15625;++i)qid[i]=qid[monic(i)];
 masks.resize(OO);for(auto &m:masks)for(auto &v:m.a)v=_mm512_setzero_si512();int id=0;for(int t=1;t<PN;++t)if(orbit[t]==65535){vector<int>v;int r=ex[t];for(int a=0;a<5;++a)for(int b=0;b<5;++b)for(int c=0;c<5;++c)for(int d=0;d<5;++d){if((a*d-b*c)%5==0)continue;int u=add(scale(r,a),b),w=add(scale(r,c),d);assert(u&&w);int z=(lg[u]-lg[w]+K-1)%PN;assert(z);v.push_back(z);}sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());assert(v.size()==30);uint64_t bits[64]{};for(int z:v){assert(orbit[z]==65535);orbit[z]=id;for(int d=0;d<31;++d){int i=(z+lg[mons[d]])%PN;int q=ex[i]/125;if(q){int j=qid[q];assert(j>=0);bits[j/64]|=1ull<<(j%64);}}}for(int i=0;i<8;++i)masks[id].a[i]=_mm512_loadu_si512(bits+8*i);++id;}assert(id==OO);uint64_t bits[64]{};for(int i=0;i<ZN;++i)bits[i/64]|=1ull<<(i%64);for(int i=0;i<8;++i)full.a[i]=_mm512_loadu_si512(bits+8*i);cerr<<"field masks initialized, mod="<<modcode<<"\n";}
inline int ro(int a,int b){int l=a-b;if(l<0)l+=PN;assert(l);return orbit[l];}
inline int logp(int a){assert(a>0);return lg[a]%PN;}
inline unsigned cut(Mask&live,unsigned active,int o){const Mask&m=masks[o];unsigned todo=active;while(todo){int k=__builtin_ctz(todo);todo&=todo-1;live.a[k]=_mm512_andnot_si512(m.a[k],live.a[k]);if(!_mm512_test_epi64_mask(live.a[k],live.a[k]))active&=~(1u<<k);}return active;}
// coefficient-plane reps inside the three-dimensional prefix, and one
// projective d per new plane; choose c with coefficient at d's pivot zero.
vector<pair<int,int>> coreplanes;vector<int> dcode;vector<array<int,25>> reps;
void initcoef(){for(int a=1;a<125;++a)if(monic(a)==a){dcode.push_back(a);int p=deg(a);array<int,25>C;int k=0;for(int b=0;b<125;++b)if(!dig(b,p))C[k++]=b;assert(k==25);reps.push_back(C);}assert(dcode.size()==31);for(int a:dcode)for(int b:dcode)if(deg(a)<deg(b)&&!dig(b,deg(a)))coreplanes.emplace_back(a,b);assert(coreplanes.size()==31);}
void fieldscan(const vector<int>&span,const Split&s,const bool bad[125],int left){if(!left)return;++prefixcnt;fieldcount+=left; // every B counted even when all are eliminated by its prefix
 int vals[125],clogs[125];for(int i=0;i<125;++i){vals[i]=add(add(scale(rows[0],dig(i,0)),scale(rows[1],dig(i,1))),scale(rows[2],dig(i,2)));if(i)clogs[i]=logp(vals[i]);}
 Mask core=full;unsigned ca=255;for(auto [a,b]:coreplanes){ca=cut(core,ca,ro(clogs[a],clogs[b]));++probes;if(!ca){++skippedprefix;return;}}
 for(int c=0;c<125;++c)if(!bad[c]){int x=p5[6];for(int t=0;t<3;++t)x+=dig(c,t)*p5[s.fs[t]];int L[125];for(int j=0;j<125;++j)L[j]=logp(add(x,vals[j]));Mask live=core;unsigned active=ca;for(int i=0;i<31&&active;++i){int logd=clogs[dcode[i]];for(int k:reps[i]){active=cut(live,active,ro(L[k],logd));++probes;if(!active)break;}}
 if(active){uint64_t bits[64];for(int j=0;j<8;++j)_mm512_storeu_si512(bits+8*j,live.a[j]);int n=0;for(uint64_t a:bits)n+=__builtin_popcountll(a);holes+=n;cout<<"HOLES "<<n<<" B="<<rows[0]<<","<<rows[1]<<","<<rows[2]<<","<<x<<" zids=";for(int j=0;j<ZN;++j)if((bits[j/64]>>(j%64))&1)cout<<j<<",";cout<<"\n"<<flush;}}
}
void final_extend(const vector<int>&span,const vector<int>&pts){assert(span.size()==125&&pts.size()==31);auto &s=splits[piv[0]][piv[1]][piv[2]];uint8_t corr[125]; // pivot to free correction; rows may have upper/lower pivot entries, eliminate high to low
 int f[3];for(int i=0;i<3;++i)f[i]=s.f[rows[i]];
 for(int pp=0;pp<125;++pp){corr[pp]=neg3[add3[add3[mul3[dig(pp,0)][f[0]]][mul3[dig(pp,1)][f[1]]]][mul3[dig(pp,2)][f[2]]]];}
 bool bad[125]{};int left=125;tests[4]+=125;
 // Higher degree low factors typically give more conflicts, so test these first.
 for(auto it=pts.rbegin();it!=pts.rend()&&left;it++)for(int x:high[*it]){++markvisits;int c=add3[s.f[x]][corr[s.p[x]]];if(!bad[c]){bad[c]=true;if(!--left)break;}}
 accepted[4]+=left;bypiv[piv[0]][piv[1]][piv[2]]+=left;fieldscan(span,s,bad,left);
}
int fixedp=-1;
void dfs(int d,const vector<int>&span,const vector<int>&pts){if(d==3){final_extend(span,pts);return;}int low=d?piv[d-1]+1:0;for(int p=low;p<=5-(2-d);++p){if(d==0&&fixedp>=0&&p!=fixedp)continue;piv[d]=p;for(int tail=0;tail<p5[p];++tail){bool reduced=true;for(int j=0;j<d;++j)if(dig(tail,piv[j])){reduced=false;break;}if(!reduced)continue;if(d==0&&selected_first_row>=0&&tail!=selected_first_row)continue;++tests[d+1];int row=p5[p]+tail;vector<int> np;np.reserve(span.size());bool good=true;for(int a:span){int id=idx[add(a,row)];assert(id>=0&&id<L);for(int old:pts)if(conflict(id,old)){good=false;break;}if(!good)break;np.push_back(id);}if(!good)continue;++accepted[d+1];rows[d]=row;vector<int> sp=span,pt=pts;sp.reserve(span.size()*5);pt.insert(pt.end(),np.begin(),np.end());for(int s=1;s<5;++s)for(int a:span)sp.push_back(add(a,scale(row,s)));dfs(d+1,sp,pt);}}}
int main(int argc,char**argv){assert(argc>=2);int l=0;fixedp=stoi(argv[1]);if(argc>=3)selected_first_row=stoi(argv[2]);init();build(l);initfield();initcoef();dfs(0,{0},{});cout<<"firstpivot="<<fixedp;for(int i=1;i<=4;++i)cout<<" tests"<<i<<"="<<tests[i]<<" good"<<i<<"="<<accepted[i];cout<<" marks="<<markvisits<<"\n";cout<<"fieldcount="<<fieldcount<<" prefix="<<prefixcnt<<" skipped="<<skippedprefix<<" probes="<<probes<<" holes="<<holes<<"\n";assert(fieldcount==accepted[4]);for(int i=0;i<6;++i)for(int j=i+1;j<6;++j)for(int k=j+1;k<6;++k)cout<<i<<j<<k<<" "<<bypiv[i][j][k]<<"\n";}
