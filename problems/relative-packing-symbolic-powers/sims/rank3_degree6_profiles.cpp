// Exact canonical one-double witness-profile generator for rank-three t=5,6.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <tuple>
#include <unordered_map>
#include <vector>
using namespace std;
using M=uint32_t;
struct Choice { array<int,6> a{}; int out=0; uint64_t code=0; };
struct Profile { int m,n; M S,D; vector<M> edges,rows; };
static int T,NP,NX,Q,NMARK;
static vector<Choice> choices;
static vector<vector<vector<int>>> permsByM;
static vector<Profile> profiles;
static uint64_t matrixRaw=0,matrixCanonical=0,profilesPreGood=0,profilesGood=0;

uint64_t rowCode(const array<int,6>& a,int out){
  uint64_t x=0; for(int j=0;j<NX;++j)x=x*4+a[j]; return x*2+out;
}
vector<vector<int>> makePerms(int m){
  vector<vector<int>> out; vector<int> a(m),b(T-m); iota(a.begin(),a.end(),0); iota(b.begin(),b.end(),m);
  do { do { vector<int> p=a; p.insert(p.end(),b.begin(),b.end()); out.push_back(move(p)); } while(next_permutation(b.begin(),b.end())); } while(next_permutation(a.begin(),a.end()));
  return out;
}
vector<uint64_t> permKey(const vector<Choice>& pp,const array<int,6>& q,const vector<int>& p){
  vector<uint64_t> k; k.reserve(NP);
  for(const auto& r:pp){array<int,6>a{};for(int j=0;j<NX;++j)a[j]=r.a[p[j]];k.push_back(rowCode(a,r.out));}
  sort(k.begin(),k.end());
  array<int,6> qa{};for(int j=0;j<NX;++j)qa[j]=q[p[j]];
  k.push_back(rowCode(qa,0));
  return k;
}
M nextComb(M x){M u=x&-x,v=x+u;return v+(((v^x)/u)>>2);}
bool hits(const vector<M>& es,M c){for(M e:es)if(!(e&c))return false;return true;}

int minCoverRec(int miss,int dcost,const vector<M>& edges,const vector<M>& incident,vector<int>& memo,M D){
  if(!miss)return 0;
  int& ans=memo[miss]; if(ans>=0)return ans;
  int bestEdge=-1,bestSize=100;
  for(int i=0;i<(int)edges.size();++i)if(miss>>i&1){int z=__builtin_popcount(edges[i]);if(z<bestSize){bestSize=z;bestEdge=i;}}
  if(bestEdge<0)return ans=0;
  ans=100;
  M e=edges[bestEdge];
  for(M x=e;x;x&=x-1){M v=x&-x;int c=(v&D)?dcost:1;if(c>=100)continue;int q=minCoverRec(miss&~incident[__builtin_ctz(v)],dcost,edges,incident,memo,D);if(q<100)ans=min(ans,c+q);}
  return ans;
}

bool good(const vector<M>& es,M S,M D){
  for(int i=0;i<(int)es.size();++i){if(!es[i])return false;for(int j=0;j<i;++j)if((es[i]&es[j])==es[i]||(es[i]&es[j])==es[j])return false;}
  M V=S|D,U=0;
  for(int k: {T-2,T}){
    if(k<=__builtin_popcount(S)){
      M c=(1u<<k)-1;
      while(c<=S){M z=(k==T-2)?(c|D):c;if(hits(es,z))U|=z;if(U==V)break;M nc=nextComb(c);if(nc<=c)break;c=nc;}
    }
    if(U==V)break;
  }
  if(U!=V)return false;
  int N=es.size(),lim=1<<N;
  vector<M> incident(__builtin_popcount(V));
  for(int i=0;i<N;++i)for(M x=es[i];x;x&=x-1)incident[__builtin_ctz(x)]|=1u<<i;
  vector<vector<int>> memo(3,vector<int>(lim,-1));
  for(int mask=1;mask<lim;++mask){int j=__builtin_popcount((unsigned)mask);if(j>=T)continue;M singles=0;int dc=0;bool feasible=true;
    for(int i=0;i<N;++i)if(mask>>i&1){M e=es[i];M s=e&S;if(s&singles){feasible=false;break;}singles|=s;dc+=bool(e&D);if(dc>2){feasible=false;break;}}
    if(!feasible)continue;
    M zero=singles|(dc==2?D:0);int miss=0;
    for(int i=0;i<N;++i)if(!(es[i]&zero))miss|=1<<i;
    int dcost=2-dc;
    int c=minCoverRec(miss,dcost,es,incident,memo[dcost],D);
    if(c>T-j-1)return false;
  }
  return true;
}

void addProfile(int m,const vector<Choice>& pp,const array<int,6>& q,const vector<int>& u){
  vector<M> rows;
  for(int i=0;i<NP-1;++i)for(int z=0;z<pp[i].out;++z)rows.push_back(1u<<i);
  for(int j=0;j<NX;++j){
    for(int z=0;z<u[j];++z)rows.push_back(1u<<(NP+j));
    for(int i=0;i<NP-1;++i)for(int z=0;z<pp[i].a[j];++z)rows.push_back((1u<<i)|(1u<<(NP+j)));
    for(int z=0;z<q[j];++z)rows.push_back((1u<<Q)|(1u<<(NP+j)));
  }
  M d=(1u<<Q);for(int j=0;j<m;++j)d|=1u<<(NP+j);
  sort(rows.begin(),rows.end());rows.push_back(d);
  ++profilesPreGood;
  int n=rows.size();if(n>T*4-4)return;
  M D=1u<<(n-1),S=D-1;vector<M> edges(NMARK,0);
  for(int i=0;i<n;++i)for(int j=0;j<NMARK;++j)if(rows[i]>>j&1)edges[j]|=1u<<i;
  if(!good(edges,S,D))return;
  ++profilesGood;
  profiles.push_back({m,n,S,D,move(edges),move(rows)});
}

void enumerateU(int m,const vector<Choice>& pp,const array<int,6>& q,const vector<int>& rem,const vector<vector<int>>& stab,int pos,vector<int>& u){
  if(pos==NX){
    for(const auto& p:stab){vector<int> v(NX);for(int j=0;j<NX;++j)v[j]=u[p[j]];if(v<u)return;}
    addProfile(m,pp,q,u);return;
  }
  for(int x=0;x<=rem[pos];++x){u[pos]=x;enumerateU(m,pp,q,rem,stab,pos+1,u);}
}

void processMatrix(int m,const vector<Choice>& pp,int qi,int qj){
  array<int,6> q{};q[qi]=q[qj]=1;
  vector<int> rem(NX);vector<M> ns(NX,0);
  for(int j=0;j<NX;++j){int col=0;for(int i=0;i<NP-1;++i){col+=pp[i].a[j];if(pp[i].a[j])ns[j]|=1u<<i;}col+=q[j];if(q[j])ns[j]|=1u<<Q;rem[j]=(j<m?2:3)-col;if(rem[j]<0)return;}
  for(int j=0;j<NX;++j){int need=j<m?1:2;if(__builtin_popcount(ns[j]&((1u<<Q)-1))<need)return;}
  for(int J=1;J<(1<<NX)-1;++J){M n=0;for(int j=0;j<NX;++j)if(J>>j&1)n|=ns[j];int j=__builtin_popcount((unsigned)J),h=__builtin_popcount((unsigned)(J&((1<<m)-1))),pn=__builtin_popcount(n),z=__builtin_popcount(n&((1u<<Q)-1));
    if(pn<j||((h==0||(h==1&&(n>>Q&1)))&&pn<=j))return;
    if(h<=2&&z<j+1-h)return;
  }
  ++matrixRaw;
  vector<uint64_t> key;for(const auto&r:pp)key.push_back(r.code);sort(key.begin(),key.end());key.push_back(rowCode(q,0));
  vector<vector<int>> stab;
  for(const auto&p:permsByM[m]){auto k=permKey(pp,q,p);if(k<key)return;if(k==key)stab.push_back(p);}
  ++matrixCanonical;
  vector<int> u(NX);enumerateU(m,pp,q,rem,stab,0,u);
}

void chooseRows(int m,int start,vector<Choice>& pp){
  if((int)pp.size()==NP-1){for(int i=0;i<NX;++i)for(int j=i+1;j<NX;++j)processMatrix(m,pp,i,j);return;}
  for(int i=start;i<(int)choices.size();++i){pp.push_back(choices[i]);chooseRows(m,i,pp);pp.pop_back();}
}

int main(int argc,char**argv){
  T=argc>1?atoi(argv[1]):6;if(T<5||T>6){cerr<<"T must be 5 or 6\n";return 2;}NP=T-1;NX=T;Q=NP-1;NMARK=NP+NX;
  for(int i=0;i<NX;++i)for(int j=i+1;j<NX;++j){Choice a;a.a[i]=a.a[j]=1;a.code=rowCode(a.a,0);choices.push_back(a);a.out=1;a.code=rowCode(a.a,1);choices.push_back(a);a.out=0;a.a[i]=2;a.code=rowCode(a.a,0);choices.push_back(a);a.a[i]=1;a.a[j]=2;a.code=rowCode(a.a,0);choices.push_back(a);}
  for(int i=0;i<NX;++i)for(int j=i+1;j<NX;++j)for(int k=j+1;k<NX;++k){Choice a;a.a[i]=a.a[j]=a.a[k]=1;a.code=rowCode(a.a,0);choices.push_back(a);}
  sort(choices.begin(),choices.end(),[](const Choice&a,const Choice&b){return a.code<b.code;});
  permsByM.resize(T+1);for(int m=3;m<=T;++m)permsByM[m]=makePerms(m);
  for(int m=3;m<=T;++m){vector<Choice> pp;chooseRows(m,0,pp);cerr<<"finished m="<<m<<" raw="<<matrixRaw<<" canonical="<<matrixCanonical<<" profiles="<<profilesGood<<"\n";}
  vector<int> hist(T+1,0);for(auto&p:profiles)hist[p.m]++;
  cerr<<"STATS T="<<T<<" matrixRaw="<<matrixRaw<<" matrixCanonical="<<matrixCanonical<<" preGood="<<profilesPreGood<<" good="<<profilesGood<<"\n";
  for(int m=3;m<=T;++m)cerr<<"m="<<m<<" profiles="<<hist[m]<<"\n";
  cout<<profiles.size()<<"\n";
  for(const auto&p:profiles){cout<<p.m<<" "<<p.n<<" "<<p.S<<" "<<p.D;for(M e:p.edges)cout<<" "<<e;for(M r:p.rows)cout<<" "<<r;cout<<"\n";}
}
