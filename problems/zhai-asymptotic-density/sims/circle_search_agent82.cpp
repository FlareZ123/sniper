// Exact rational grid search for a strict two-jump circle counterexample.
// Grid distances are integers; circle enlargement adds 1/2 to mean and 1 to max.
// No claim of exhaustion: the deterministic randomized search is a discovery tool.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
struct P { int q,N,r,s,u,v,x,y; };
struct R { long long sum=0; int D=0,V=0; };
bool valid(P a){return a.q>0&&a.N>0&&gcd(a.q,gcd(a.r,a.s))==1&&a.x>0&&a.y>0;}
int mod(int a,int n){a%=n;return a<0?a+n:a;}
R metric(P a){
  const int N=a.N,q=a.q,V=N*q;
  const int ub=N-1+(q-1)*max(a.x,a.y);
  vector<int> d(V,ub+1), h(ub+1,-1), ver,nxt;
  ver.reserve(3*V+1);nxt.reserve(3*V+1);
  auto push=[&](int w,int cost){nxt.push_back(h[cost]);h[cost]=int(ver.size());ver.push_back(w);};
  d[0]=0;push(0,0);
  long long sum=0;int D=0,done=0;
  for(int z=0;z<=ub && done<V;++z)while(h[z]>=0){
    int i=h[z],w=ver[i];h[z]=nxt[i];
    if(d[w]!=z)continue;
    ++done;sum+=z;D=z;
    int k=w/N,t=w%N;
    auto rel=[&](int j,int cost){if(cost<=ub&&cost<d[j]){d[j]=cost;push(j,cost);}};
    rel(k*N+(t+1==N?0:t+1),z+1);
    rel(mod(k+a.r,q)*N+mod(t+a.u,N),z+a.x);
    rel(mod(k+a.s,q)*N+mod(t+a.v,N),z+a.y);
  }
  if(done!=V){cerr<<"unreachable\n";exit(2);}
  return {sum,D,V};
}
long double score(R a){return (2.L*a.sum+a.V)/(2.L*a.V*(a.D+1));}
bool beats(R a,R b){
  return (__int128)(2*a.sum+a.V)*b.V*(b.D+1)>(__int128)(2*b.sum+b.V)*a.V*(a.D+1);
}
bool strict(R a){return 3*(2*a.sum+a.V)>4LL*a.V*(a.D+1);}
void print(P p,R z,const char* tag){
 cout<<tag<<" q="<<p.q<<" N="<<p.N<<" r="<<p.r<<" s="<<p.s<<" u="<<p.u<<" v="<<p.v<<" x="<<p.x<<" y="<<p.y<<" sum="<<z.sum<<" Dgrid="<<z.D<<" V="<<z.V<<" mean/D="<<(double)score(z)<<" strict="<<strict(z)<<endl;
}
int main(int argc,char**argv){
  int seed=argc>1?atoi(argv[1]):82, trials=argc>2?atoi(argv[2]):30000;
  mt19937 rng(seed);auto ri=[&](int l,int h){return uniform_int_distribution<int>(l,h)(rng);};
  auto unit=[&](){return generate_canonical<double,53>(rng);};
  R best{0,0,1};P bp{};vector<P> pool;vector<R> val;
  auto visit=[&](P p,R z){if(beats(z,best)){best=z;bp=p;print(p,z,"BEST");}if(strict(z)){print(p,z,"COUNTEREXAMPLE");exit(0);}};
  // Known equal-weight aligned family: exact identity, not counted as discovery.
  for(int q=2;q<=64;++q){P p{q,q,1,1,0,1,1,1};auto z=metric(p);
    if(6LL*q*q*(2*z.sum+z.V)!=(4LL*q*q-1)*2LL*z.V*(z.D+1)){cerr<<"aligned regression failed\n";return 3;}
  }
  for(int it=0;it<trials;++it){
    P p;
    bool mutate=it%4!=0&&!pool.empty();
    int idx=mutate?ri(0,int(pool.size())-1):-1;
    if(mutate){
      p=pool[idx];int mode=ri(0,11);
      int a=ri(0,1);
      if(mode<4){int &w=a?p.x:p.y; int jump=max(1,int(w*pow(2.,ri(-3,1))));w=max(1,w+ri(-jump,jump));}
      else if(mode<8){int &u=a?p.u:p.v;int jump=ri(0,2)?max(1,p.N/ri(4,64)):p.N;u=mod(u+ri(-jump,jump),p.N);}
      else if(mode<10){int &r=a?p.r:p.s;r=mod(r+ri(-2,2),p.q);}
      else if(mode==10&&p.N<=384){p.N*=2;p.u*=2;p.v*=2;p.x*=2;p.y*=2;}
      else {swap(p.u,p.v);swap(p.r,p.s);}
    } else {
      int q=it%5==0?ri(1,64):ri(1,24);
      int N=ri(32,192);
      if(it%13==0)N=q*ri(1,12);
      if(N<16)N*=16;
      int r=ri(0,q-1),s=ri(0,q-1);
      if(it%3==0)r=1%q;if(it%7==0)s=r;
      int x=max(1,int(round(double(N)/q*pow(10.,-1.+2.0*unit()))));
      int y=max(1,int(round(double(N)/q*pow(10.,-1.+2.0*unit()))));
      int u=ri(0,N-1),v=ri(0,N-1);
      if(it%11==0){r=1%q;s=r;u=0;v=max(1,N/q);x=max(1,N/q);y=x;}
      p={q,N,r,s,u,v,x,y};
    }
    if(!valid(p)||p.N*p.q>35000||p.x>20*p.N||p.y>20*p.N)continue;
    R z=metric(p);visit(p,z);
    if(mutate){if(beats(z,val[idx])||ri(0,999)==0){pool[idx]=p;val[idx]=z;}}
    else if(pool.size()<96){pool.push_back(p);val.push_back(z);}
    else{int k=ri(0,int(pool.size())-1);if(beats(z,val[k])||ri(0,99)==0){pool[k]=p;val[k]=z;}}
  }
  print(bp,best,"FINAL");cout<<"completed seed "<<seed<<" trials "<<trials<<endl;
}
