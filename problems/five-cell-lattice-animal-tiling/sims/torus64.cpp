#include <bits/stdc++.h>
using namespace std; using U=__uint128_t;
struct Lat{int a,b,c;};
struct Place{U mask;int rot,tx,ty;};
struct Cover{Lat L;vector<Place> tiles;uint64_t nodes;};
int mod(int a,int n){a%=n;return a<0?a+n:a;}
int rotid(int p,int j,int M){int x=p%M,y=p/M;while(j--){int z=x;x=-y;y=z;}return mod(x,M)+M*mod(y,M);}
int label(int x,int y,const Lat &L){int r=mod(y,L.c);int q=(y-r)/L.c;return mod(x-q*L.b,L.a)+L.a*r;}
int lsb(U x){uint64_t lo=(uint64_t)x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll((uint64_t)(x>>64));}
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
vector<Lat> lattices(int M,int maxidx=100){vector<Lat>L;for(int a=1;a<=M;a++)if(M%a==0)for(int c=1;c<=M;c++)if(M%c==0&&a*c%5==0&&a*c<=maxidx)for(int b=0;b<a;b++)if((M/c*b)%a==0)L.push_back({a,b,c});sort(L.begin(),L.end(),[](auto p,auto q){return p.a*p.c<q.a*q.c;});return L;}
struct Search{
 vector<Place> P;vector<vector<int>> per;vector<int> st;uint64_t nodes=0,cap;bool capped=false;
 bool rec(U rem){
  if(!rem)return true;if(++nodes>cap){capped=true;return false;}
  vector<int> opt;int best=INT_MAX;
  for(U z=rem;z;z&=z-1){int i=lsb(z);vector<int> ls;for(int k:per[i])if((P[k].mask&rem)==P[k].mask)ls.push_back(k);if(ls.empty())return false;if((int)ls.size()<best){best=ls.size();opt=move(ls);if(best==1)break;}}
  for(int k:opt){st.push_back(k);if(rec(rem^P[k].mask))return true;st.pop_back();if(capped)return false;}return false;
 }
};
optional<Cover> solve(const array<int,5>&A,int M,const vector<Lat>&Ls,uint64_t cap,uint64_t &tot,bool &capped){
 for(auto L:Ls){int n=L.a*L.c;Search s;s.cap=cap;s.per.resize(n);set<U> seen;
  for(int j=0;j<4;j++){
   vector<pair<int,int>> Q;for(int p:A){int r=rotid(p,j,M);Q.emplace_back(r%M,r/M);}
   for(int y=0;y<L.c;y++)for(int x=0;x<L.a;x++){U mask=0;for(auto [u,v]:Q)mask|=(U(1)<<label(u+x,v+y,L));if(pc(mask)!=5||!seen.insert(mask).second)continue;int i=s.P.size();s.P.push_back({mask,j,x,y});for(U z=mask;z;z&=z-1)s.per[lsb(z)].push_back(i);}
  }
  if(s.P.empty())continue;
  U full=(U(1)<<n)-1;
  if(s.rec(full)){vector<Place>p;for(int k:s.st)p.push_back(s.P[k]);tot+=s.nodes;return Cover{L,p,s.nodes};}tot+=s.nodes;capped|=s.capped;
 }
 return nullopt;
}
uint32_t key(array<int,5> A,int Q){sort(A.begin(),A.end());assert(A[0]==0);uint32_t k=0;for(int i=1;i<5;i++)k=k*Q+A[i];return k;}
void printshape(ostream&o,const array<int,5>&A,int M){for(int p:A)o<<p%M<<','<<p/M<<' ';}
int main(int argc,char**argv){int M=10,Q=M*M;uint64_t cap=argc>1?stoull(argv[1]):20000;auto Ls=lattices(M);cerr<<"lattices "<<Ls.size()<<'\n';
 vector<vector<int>> autom;for(int u=0;u<Q;u++){int a=u%M,b=u/M;if(gcd(a*a+b*b,M)!=1)continue;for(int sign:{1,-1}){vector<int>p(Q);for(int x=0;x<Q;x++){int r=x%M,s=sign*(x/M);p[x]=mod(a*r-b*s,M)+M*mod(b*r+a*s,M);}autom.push_back(move(p));}}
 vector<vector<int>> T(Q,vector<int>(Q));for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)T[a][b]=mod(a%M-b%M,M)+M*mod(a/M-b/M,M);
 vector<bool> seen((uint64_t)Q*Q*Q*Q,false);map<int,int>hist;int cls=0,bad=0,caps=0;uint64_t tot=0,represented=0;ofstream good("torus64-good.tsv"),fail("torus64-bad.tsv");assert(good&&fail);
 for(int a=1;a<Q;a++)for(int b=a+1;b<Q;b++)for(int c=b+1;c<Q;c++)for(int d=c+1;d<Q;d++){array<int,5>A={0,a,b,c,d};auto k=key(A,Q);if(seen[k])continue;cls++;for(auto &u:autom)for(int h:A){array<int,5>B;for(int i=0;i<5;i++)B[i]=u[T[A[i]][h]];auto z=key(B,Q);if(!seen[z]){seen[z]=true;represented++;}}
  bool capped=false;auto out=solve(A,M,Ls,cap,tot,capped);if(out){auto L=out->L;hist[L.a*L.c]++;printshape(good,A,M);good<<L.a<<' '<<L.b<<' '<<L.c<<' ';for(auto p:out->tiles)good<<p.rot<<','<<p.tx<<','<<p.ty<<' ';good<<'\n';}else{bad++;caps+=capped;printshape(fail,A,M);fail<<capped<<'\n';}if(cls%1000==0)cerr<<"classes "<<cls<<" bad "<<bad<<" caps "<<caps<<" nodes "<<tot<<" represented "<<represented<<'\n';
 }
 cerr<<"FINAL classes "<<cls<<" bad "<<bad<<" caps "<<caps<<" nodes "<<tot<<" represented "<<represented<<" autom "<<autom.size()<<'\n';for(auto [i,c]:hist)cerr<<i<<' '<<c<<'\n';
}
