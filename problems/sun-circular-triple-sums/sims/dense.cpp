#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
using U=uint64_t;
int m,n,K; vector<vector<int>> ad; vector<int> neg,a,p,miss; U A,B,all; int rho[64];
uint64_t nodes=0; bool capped=false; mt19937_64 rng(20261214);
int add(int a,int b){return ad[a][b];} int sub(int a,int b){return add(a,neg[b]);} int tri(int a,int b,int c){return add(add(a,b),c);} U bit(int x){return U(1)<<x;}
vector<int> elems(U s){vector<int> v;while(s){int i=__builtin_ctzll(s);s&=s-1;v.push_back(i);}return v;}
U pairmask(int x){return bit(x)|bit(rho[x]);}
void setup(vector<int> f){m=1;for(int x:f)m*=x;assert(m<64);all=bit(m)-1;ad.assign(m,vector<int>(m));neg.assign(m,0);for(int x=0;x<m;x++)for(int y=0;y<m;y++){int i=x,j=y,p=1,r=0;for(int q:f){r+=p*((i%q+j%q)%q);i/=q;j/=q;p*=q;}ad[x][y]=r;if(!r)neg[x]=y;}}
bool verify(const vector<int>& v){if(v.size()!=a.size())return false;U s=0,t=0;for(int i=0;i<n;i++){int x=v[i],y=tri(x,v[(i+1)%n],v[(i+2)%n]);if(s&bit(x)||t&bit(y))return false;s|=bit(x);t|=bit(y);}return s==A;}
struct Block{int w,x,u,z;}; vector<Block> blocks;vector<int> unmatched,fixedpoints;
bool make_order(U R){p.clear();for(auto b:blocks){p.insert(p.end(),{b.w,rho[b.w],b.x,b.u,rho[b.x],b.z,rho[b.z]});}while(R){int x=__builtin_ctzll(R);p.push_back(x);p.push_back(rho[x]);R&=~pairmask(x);}if(!verify(p)){cerr<<"INTERNAL CONSTRUCTION ERROR\n";abort();}return true;}
bool fixed_dfs(U R,size_t j){if(j==fixedpoints.size())return make_order(R);if(__builtin_popcountll(R)<6*(fixedpoints.size()-j))return false;int u=fixedpoints[j];for(int w:elems(R))for(int z:elems(R&~pairmask(w))){int x=sub(add(w,z),u);if(!(R&bit(x))||pairmask(x)&(pairmask(w)|pairmask(z)))continue;blocks.push_back({w,x,u,z});if(fixed_dfs(R&~(pairmask(w)|pairmask(x)|pairmask(z)),j+1))return true;blocks.pop_back();}return false;}
bool blocks_dfs(U R,U T,size_t j){if(j==unmatched.size())return fixed_dfs(R,0);if(__builtin_popcountll(R)<6*(unmatched.size()-j+fixedpoints.size()))return false;int u=unmatched[j];for(int c:elems(T))for(int d:elems(T&~bit(c))){int v=sub(c,u),w2=sub(d,u);if(add(v,w2)==0)continue;for(int x:elems(R)){int w=sub(x,v),z=add(x,w2);if(!(R&bit(w))||!(R&bit(z)))continue;U W=pairmask(w),X=pairmask(x),Z=pairmask(z);if(W&X||W&Z||X&Z)continue;blocks.push_back({w,x,u,z});if(blocks_dfs(R&~(W|X|Z),T&~(bit(c)|bit(d)),j+1))return true;blocks.pop_back();}}return false;}
// Returns 1 for a reflection-symmetric case (already proved analytically), 2 for an explicit block witness, 0 otherwise.
int structured(){for(int b:miss)for(int c:miss)if(b<c){int s=add(b,c);U R=0;unmatched.clear();fixedpoints.clear();blocks.clear();for(int x=0;x<m;x++)rho[x]=sub(s,x);for(int x:a){if(rho[x]==x)fixedpoints.push_back(x);else if(A&bit(rho[x]))R|=bit(x);else unmatched.push_back(x);}if(unmatched.empty())return 1;if(2*unmatched.size()>miss.size())continue;if(blocks_dfs(R,B,0))return 2;}return 0;}
bool dfs(U rem,U used){if(++nodes>2000000){capped=true;return false;}int k=p.size();if(!rem){int s=tri(p[k-2],p[k-1],p[0]),t=tri(p[k-1],p[0],p[1]);return s!=t&&!(used&bit(s))&&!(used&bit(t));}for(int x:elems(rem)){int s=k>=2?tri(p[k-2],p[k-1],x):0;if(k>=2&&(used&bit(s)))continue;p.push_back(x);if(dfs(rem&~bit(x),used|(k>=2?bit(s):0)))return true;p.pop_back();if(capped)return false;}return false;}
// Deterministic heuristic fallback only accepts explicit checked witnesses.
bool anneal(){p=a;int count[64];auto score=[&](){fill(count,count+m,0);int b=0;for(int i=0;i<n;i++)if(count[tri(p[i],p[(i+1)%n],p[(i+2)%n])]++)b++;return b;};for(int restart=0;restart<100;restart++){shuffle(p.begin(),p.end(),rng);int v=score();for(int step=0;step<50000;step++){if(!v)return verify(p);int i=rng()%n,j=rng()%n;if(i==j)continue;swap(p[i],p[j]);int z=score();if(z<=v||(z==v+1&&rng()%1000<(step<20000?40:5))){v=z;}else swap(p[i],p[j]);}}return false;}
U translate(U mask,int t){U s=0;for(int x:elems(mask))s|=bit(add(x,t));return s;}
bool run(vector<int> f,int k){setup(f);K=k;n=m-k;if(n<=3)return true;uint64_t cnt[4]={};U b=bit(k)-1;while(b<bit(m)){if(b&1){bool minimal=true;for(int x:elems(b))if(translate(b,neg[x])<b){minimal=false;break;}if(minimal){B=b;A=all^B;miss=elems(B);a=elems(A);int kind=structured();if(!kind){nodes=0;capped=false;p={a[0]};if(dfs(A&~bit(a[0]),0)){assert(verify(p));kind=3;}else if(anneal()){assert(verify(p));kind=3;}else{cout<<"FAIL m="<<m<<" k="<<k<<" factors=";for(int x:f)cout<<x<<",";cout<<" missing=";for(int x:miss)cout<<x<<",";cout<<" nodes="<<nodes<<" capped="<<capped<<"\n";return false;}}cnt[kind]++;}}U u=b&-b,v=b+u;b=v+(((v^b)/u)>>2);}cout<<"PASS m="<<m<<" k="<<k<<" factors=";for(int x:f)cout<<x<<",";cout<<" symmetric="<<cnt[1]<<" blocks="<<cnt[2]<<" fallback="<<cnt[3]<<"\n"<<flush;return true;}
int main(int argc,char**argv){if(argc<3)return 1;int k=atoi(argv[1]);vector<int> f;for(int i=2;i<argc;i++)f.push_back(atoi(argv[i]));return run(f,k)?0:2;}
