#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using U=uint32_t;
struct RType{U S; vector<int> miss;};
struct Pair {int i,j;};
struct Option{int e,m; vector<pair<int,int>> absent;}; // e: guard nonedge, m: private nonedge mask
int k,r,n; vector<Pair> pairs; vector<RType> types,rs; vector<vector<Option>> opts; vector<Option> chosen; vector<U> N;
uint64_t tested,uniq; U full,D;
int pc(U x){return __builtin_popcount(x);} bool has(int i,int j){return (N[i]>>j)&1;}
int pv(int i,int b){return k+2*i+b;}
void edge(int i,int j){N[i]|=1u<<j;N[j]|=1u<<i;}
bool alt(int start,int left,U sel,U cov){if(!left)return cov==full&&sel!=D;for(int i=start;i<=n-left;i++)if(alt(i+1,left-1,sel|(1u<<i),cov|N[i]))return true;return false;}
int cross(int i,int j){int x=0;for(int a=0;a<2;a++)for(int b=0;b<2;b++)if(has(pv(i,a),pv(j,b)))x|=1<<(2*a+b);return x;}
// Returns target bit in block j if the pair is a star directed i->j, else -1.
int target(int i,int j){int x=cross(i,j);if(x==5)return 0;if(x==10)return 1;return -1;}
bool ordered(vector<int> ids,vector<int>&order,vector<int>&label){
 int h=ids.size();vector<pair<int,int>> deg; for(int i:ids){int d=0;for(int j:ids)if(i!=j){int a=target(j,i),b=target(i,j);if((a>=0)==(b>=0))return false;d+=a>=0;}deg.push_back({d,i});}sort(deg.begin(),deg.end());
 order.clear();for(int z=0;z<h;z++){if(deg[z].first!=z)return false;order.push_back(deg[z].second);}for(int a=0;a<h;a++)for(int b=a+1;b<h;b++){int t=target(order[a],order[b]);if(t<0)return false;int j=order[b];if(label[j]>=0&&label[j]!=t)return false;label[j]=t;}return true;
}
bool cliqueR(){for(int a=0;a<r;a++)for(int b=a+1;b<r;b++)if(!has(3*k+a,3*k+b))return false;return true;}
bool pred2(){if(!cliqueR())return false;int x=cross(0,1);bool adj=has(0,1);if(!adj){if(x==15)return r==1&&rs[0].miss[0]==3&&rs[0].miss[1]==3;int a=target(0,1),b=target(1,0);if(a<0&&b<0)return false;for(auto w:rs){if(pc(w.miss[0])!=1||pc(w.miss[1])!=1)return false;if(a>=0&&w.miss[1]!=(1<<(1-a)))return false;if(b>=0&&w.miss[0]!=(1<<(1-b)))return false;}return true;}
 if(pc(x)==1){int ca=3,cb=3;for(auto w:rs){if(pc(w.miss[0])!=1||pc(w.miss[1])!=1)return false;int a=__builtin_ctz(w.miss[0]),b=__builtin_ctz(w.miss[1]);if(x&(1<<(2*a+b)))return false;ca&=w.miss[0];cb&=w.miss[1];}return r==0||ca||cb;}
 if(x!=6&&x!=9)return false;
 for(int a=0;a<2;a++)for(int b=0;b<2;b++)if(!(x&(1<<(2*a+b))))for(int side=0;side<2;side++){
  int special=0,regular=0;bool ok=true;for(auto w:rs){if(w.miss[0]==(side==0?3:1<<a)&&w.miss[1]==(side==1?3:1<<b))special++;else if(w.miss[0]==(1<<(1-a))&&w.miss[1]==(1<<(1-b)))regular++;else ok=false;}if(ok&&special==1&&regular>=1)return true;
 }return false;
}
bool pred(){if(k==2)return pred2();if(!cliqueR())return false;vector<int> Q,I,order,label(k,-1);U QM=0;for(int i=0;i<k;i++){if((N[i]&D)==(1u<<i))I.push_back(i);else Q.push_back(i),QM|=1u<<i;}
 for(int i:Q)for(int j:Q)if(i!=j&&(!has(i,j)||pc(cross(i,j))!=1))return false;
 if(Q.empty()){
  if(!ordered(I,order,label))return false;if(!r)return true;int a=order[k-2],b=order[k-1];U S=(1u<<a)|(1u<<b);for(auto w:rs)if(w.S!=S||w.miss[a]!=(1<<(1-label[a]))||w.miss[b]!=(1<<(1-label[b])))return false;return true;
 }
 if(I.empty()){
  for(auto w:rs){if(w.S!=D)return false;for(int i:Q)if(pc(w.miss[i])!=1)return false;}
  int bad=0;for(int i:Q)if(pc(N[pv(i,0)])>2&&pc(N[pv(i,1)])>2)bad++;return bad<=1;
 }
 // Clique + isolates: active clique label forced by every cross edge.
 for(int i:Q){for(int j:Q)if(i!=j){int x=cross(i,j),t=__builtin_ctz(x)/2;if(label[i]>=0&&label[i]!=t)return false;label[i]=t;}for(int j:I)if(target(j,i)!=label[i])return false;if(pc(N[pv(i,1-label[i])])!=2)return false;}
 if(!ordered(I,order,label))return false;int last=order.back();for(auto w:rs){if(w.S!=QM&&w.S!=(QM|(1u<<last)))return false;for(int i:Q)if(w.miss[i]!=(1<<(1-label[i])))return false;if(w.S!=QM){if(pc(w.miss[last])!=1)return false;if(I.size()>1&&w.miss[last]!=(1<<(1-label[last])))return false;}}
 return true;
}
void evaluate(){n=3*k+r;D=(1u<<k)-1;full=(1u<<n)-1;N.assign(n,0);for(int i=0;i<n;i++)N[i]=1u<<i;for(int i=0;i<k;i++)for(int a=0;a<2;a++)edge(i,pv(i,a));
 for(int a=0;a<r;a++){int w=3*k+a;for(int i=0;i<k;i++){if((rs[a].S>>i)&1)edge(w,i);for(int b=0;b<2;b++)if(!((rs[a].miss[i]>>b)&1))edge(w,pv(i,b));}for(int b=0;b<a;b++)edge(w,3*k+b);}
 for(int z=0;z<(int)pairs.size();z++){auto [i,j]=pairs[z];auto o=chosen[z];if(!o.e)edge(i,j);for(int a=0;a<2;a++)for(int b=0;b<2;b++)if(!(o.m&(1<<(2*a+b))))edge(pv(i,a),pv(j,b));for(auto [a,b]:o.absent){N[3*k+a]&=~(1u<<(3*k+b));N[3*k+b]&=~(1u<<(3*k+a));}}
 bool p=pred(),u=!alt(0,k,0,0);tested++;uniq+=u;if(p!=u){cerr<<"MISMATCH k="<<k<<" r="<<r<<" predicted="<<p<<" actual="<<u<<"\n";for(int z=0;z<(int)pairs.size();z++)cerr<<pairs[z].i<<","<<pairs[z].j<<":"<<chosen[z].e<<","<<chosen[z].m<<" ";cerr<<"\n";for(auto w:rs){cerr<<w.S<<":";for(int x:w.miss)cerr<<x;cerr<<" ";}cerr<<"\n";exit(1);}}
void options(){opts.clear();for(auto [i,j]:pairs){U S=(1u<<i)|(1u<<j);vector<int>C;int s=0;for(int a=0;a<r;a++)if(rs[a].S==S){C.push_back(a);s+=pc(rs[a].miss[i])+pc(rs[a].miss[j])-2;}vector<pair<int,int>> E;for(int a:C)for(int b:C)if(a<b)E.emplace_back(a,b);vector<Option> v;for(int e=0;e<2;e++)for(int m=0;m<16;m++){int l=3-e-pc(m)-s;if(l<0||l>(int)E.size())continue;for(U f=0;f<(1u<<E.size());f++)if(pc(f)==l){Option o{e,m,{}};for(int t=0;t<(int)E.size();t++)if((f>>t)&1)o.absent.push_back(E[t]);v.push_back(o);}}opts.push_back(move(v));}}
void recOpt(int z){if(z==(int)pairs.size()){evaluate();return;}for(auto o:opts[z]){chosen[z]=o;recOpt(z+1);}}
void recR(int left,int start){if(!left){options();recOpt(0);return;}for(int t=start;t<(int)types.size();t++){rs.push_back(types[t]);recR(left-1,t);rs.pop_back();}}
void missTypes(U S,int i,vector<int>&m){if(i==k){types.push_back({S,m});return;}if(!((S>>i)&1)){m[i]=0;missTypes(S,i+1,m);return;}for(int b=1;b<=(pc(S)==2?3:2);b++){m[i]=b;missTypes(S,i+1,m);}}
void init(int K){k=K;pairs.clear();types.clear();rs.clear();for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)pairs.push_back({i,j});chosen.resize(pairs.size());vector<int>m(k);for(U S=0;S<(1u<<k);S++)if(pc(S)>=2)missTypes(S,0,m);}
int main(){for(int K=2;K<=4;K++){init(K);int maxr=K==2?5:K==3?3:0;for(r=0;r<=maxr;r++){tested=uniq=0;recR(r,0);cout<<"k="<<k<<" r="<<r<<" tested="<<tested<<" unique="<<uniq<<" PASS\n"<<flush;}}mt19937 rng(320212);for(int K=4;K<=6;K++){init(K);for(r=1;r<=3;r++){tested=uniq=0;for(int t=0;t<20000;t++){rs.clear();for(int a=0;a<r;a++)rs.push_back(types[rng()%types.size()]);options();bool ok=true;for(int z=0;z<(int)pairs.size();z++){if(opts[z].empty()){ok=false;break;}chosen[z]=opts[z][rng()%opts[z].size()];}if(ok)evaluate();}cout<<"random k="<<k<<" r="<<r<<" tested="<<tested<<" unique="<<uniq<<" PASS\n"<<flush;}}}
