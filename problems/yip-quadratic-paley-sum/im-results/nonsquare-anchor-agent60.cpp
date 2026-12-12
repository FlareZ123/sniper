#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
struct Field {
  int p,n,q; vector<int> mod; vector<vector<int>> dig;
  Field(int pp,int nn):p(pp),n(nn),q(1){for(int i=0;i<n;i++)q*=p;dig.resize(q,vector<int>(n));for(int a=0;a<q;a++){int v=a;for(int j=0;j<n;j++){dig[a][j]=v%p;v/=p;}}
    // Lexicographically first monic irreducible, by exhaustive monic divisors
    for(int a=1;a<q;a++){auto f=dig[a];if(!f[0])continue;f.push_back(1);bool irr=true;int cnt=1;for(int d=1;d<=n/2&&irr;d++){cnt*=p;for(int c=0;c<cnt&&irr;c++){vector<int> g(d+1);for(int j=0;j<d;j++)g[j]=dig[c][j];g[d]=1;auto h=f;for(int j=n;j>=d;j--){int v=h[j];if(v)for(int k=0;k<=d;k++)h[j-d+k]=(h[j-d+k]-v*g[k]%p+p)%p;}if(all_of(h.begin(),h.end(),[](int z){return z==0;}))irr=false;}}if(irr){mod=f;break;}}
    assert(!mod.empty());
  }
  int add(int a,int b)const{int s=0,pw=1;for(int j=0;j<n;j++){s+=((dig[a][j]+dig[b][j])%p)*pw;pw*=p;}return s;}
  int mul(int a,int b)const{vector<int> v(2*n-1);for(int j=0;j<n;j++)for(int k=0;k<n;k++)v[j+k]=(v[j+k]+dig[a][j]*dig[b][k])%p;for(int j=2*n-2;j>=n;j--){int c=v[j];for(int k=0;k<n;k++)v[j-n+k]=(v[j-n+k]-c*mod[k]%p+p)%p;}int s=0,pw=1;for(int j=0;j<n;j++){s+=v[j]*pw;pw*=p;}return s;}
};
using Bits=vector<uint64_t>;
struct Search{
 int n,W,target;vector<Bits> adj;vector<int> names,clique,witness;uint64_t nodes=0;bool found=false;chrono::steady_clock::time_point start;double limit;bool timeout=false;
 Search(int N,int T,double L):n(N),W((n+63)/64),target(T),adj(n,Bits(W)),start(chrono::steady_clock::now()),limit(L){}
 bool any(const Bits& b){for(auto x:b)if(x)return true;return false;}
 int first(const Bits& b){for(int i=0;i<W;i++)if(b[i])return 64*i+__builtin_ctzll(b[i]);return -1;}
 void clear(Bits& b,int v){b[v>>6]&=~(1ULL<<(v&63));}
 void set(Bits& b,int v){b[v>>6]|=1ULL<<(v&63);}
 int count(const Bits& b){int c=0;for(auto x:b)c+=__builtin_popcountll(x);return c;}
 void color(const Bits& cand,vector<int>& order,vector<int>& bounds){Bits rem=cand;int c=0;while(any(rem)){++c;Bits free=rem;while(any(free)){int v=first(free);order.push_back(v);bounds.push_back(c);clear(rem,v);clear(free,v);for(int j=0;j<W;j++)free[j]&=~adj[v][j];}}}
 void rec(Bits cand){if(found||timeout)return;++nodes;if((nodes&65535)==0&&chrono::duration<double>(chrono::steady_clock::now()-start).count()>limit){timeout=true;return;}if((int)clique.size()+count(cand)<target)return;vector<int> order,bd;color(cand,order,bd);for(int j=(int)order.size()-1;j>=0;j--){if((int)clique.size()+bd[j]<target)return;int v=order[j];clique.push_back(v);if((int)clique.size()==target){found=true;witness=clique;return;}Bits sub(W);for(int k=0;k<W;k++)sub[k]=cand[k]&adj[v][k];rec(sub);if(found||timeout)return;clique.pop_back();clear(cand,v);}}
};
int main(int argc,char**argv){if(argc<3)return 1;int p=atoi(argv[1]),e=atoi(argv[2]),r=1;double limit=argc>3?atof(argv[3]):20;for(int j=0;j<e;j++)r*=p;Field F(p,2*e);int q=r*r;vector<bool> sq(q);for(int i=0;i<q;i++)sq[F.mul(i,i)]=true;int a=1;while(sq[a])a++;vector<int> v;for(int b=1;b<q;b++)if(b!=a&&sq[F.add(a,b)])v.push_back(b);vector<int> deg(v.size());for(int i=0;i<(int)v.size();i++)for(int j=0;j<i;j++)if(sq[F.add(v[i],v[j])])deg[i]++,deg[j]++;vector<int> idx(v.size());iota(idx.begin(),idx.end(),0);stable_sort(idx.begin(),idx.end(),[&](int i,int j){return deg[i]>deg[j];});vector<int> w;for(int i:idx)w.push_back(v[i]);v=w;Search s(v.size(),r-1,limit);s.names=v;for(int i=0;i<(int)v.size();i++)for(int j=0;j<i;j++)if(sq[F.add(v[i],v[j])])s.set(s.adj[i],j),s.set(s.adj[j],i);Bits cand(s.W);for(int j=0;j<(int)v.size();j++)s.set(cand,j);s.rec(cand);cout<<"r="<<r<<" p="<<p<<" e="<<e<<" q="<<q<<" mod=";for(int c:F.mod)cout<<c<<",";cout<<" nonsquare="<<a<<" neighbors="<<v.size()<<" nodes="<<s.nodes<<" result="<<(s.found?"WITNESS":s.timeout?"TIMEOUT":"EXCLUDED")<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-s.start).count()<<"\n";if(s.found){vector<int>A{a};for(int i:s.witness)A.push_back(v[i]);for(int i=0;i<(int)A.size();i++)for(int j=0;j<i;j++)assert(sq[F.add(A[i],A[j])]);cout<<"A=";for(int x:A)cout<<x<<",";cout<<"\n";} }
