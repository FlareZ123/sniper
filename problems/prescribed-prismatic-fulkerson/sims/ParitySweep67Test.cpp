#define PARITY_SWEEP_LIBRARY
#include "ParitySweep67.cpp"
#include <set>
// Literal oracle: build actual lifted alternating cycles with separate red
// and blue vertices; use positions of the extreme W vertices in each layer.
// This does not use timestamps, tree operations or dominance queries.
struct Literal {
 int n,a,b;vector<int> rm,bm,rp,bp;vector<vector<int>> comps;
 Literal(const vector<int>&B,int A,int H):n(B.size()),a(A),b(H),rm(n,-1),bm(n,-1),rp(n,-1),bp(n,-1){
  for(int j=0;j<n-1;++j){rp[(a+1+j)%n]=j;bp[B[(b+1+j)%n]]=j;}
  for(int j=0;j<n-1;j+=2){int u=(a+1+j)%n,v=(a+2+j)%n;rm[u]=v;rm[v]=u;u=B[(b+1+j)%n];v=B[(b+2+j)%n];bm[u]=v;bm[v]=u;}
  vector<int> seen(n);int u=a;bool blue=true;while(u>=0&&!seen[u]){seen[u]=1;u=blue?bm[u]:rm[u];blue=!blue;}
  for(int v=0;v<n;++v)if(!seen[v]){vector<int>C;u=v;blue=true;do{assert(u>=0&&!seen[u]);seen[u]=1;C.push_back(u);u=blue?bm[u]:rm[u];blue=!blue;}while(u!=v);assert(blue);comps.push_back(move(C));}
 }
 bool support(const vector<int>&W) const{
  // Check precisely that W is a union of one or two of the actual cycles.
  vector<int> selected(n);for(int v:W){if(v<0||v>=n||selected[v])return false;selected[v]=1;}
  int count=0;vector<int> idx;
  for(int j=0;j<(int)comps.size();++j){const auto&C=comps[j];int k=0;for(int u:C)k+=selected[u];if(k&&(k!=(int)C.size()))return false;if(k){count+=k;idx.push_back(j);}}
  if(count!=(int)W.size()||idx.empty()||idx.size()>2)return false;
  auto extremes=[&](const vector<int>&p){int lo=W[0],hi=W[0];for(int u:W){if(p[u]<p[lo])lo=u;if(p[u]>p[hi])hi=u;}return make_pair(lo,hi);};
  auto [rl,rh]=extremes(rp);auto [bl,bh]=extremes(bp);
  if(idx.size()==2){const auto&C=comps[idx[0]];auto in=[&](int u){return find(C.begin(),C.end(),u)!=C.end();};return in(rl)!=in(rh)&&in(bl)!=in(bh);}
  const auto&C=comps[idx[0]];vector<int> rpos(n),bpos(n);
  // The label walk first follows blue then red. Lift each spoke to two
  // separate endpoints, alternating which layer is visited first.
  for(int j=0;j<(int)C.size();++j){rpos[C[j]]=2*j+(j%2);bpos[C[j]]=2*j+1-(j%2);}
  int l=rpos[rl],h=rpos[rh];if(l>h)swap(l,h);
  return (l<bpos[bl]&&bpos[bl]<h)!=(l<bpos[bh]&&bpos[bh]<h);
 }
 bool exists() const{for(int i=0;i<(int)comps.size();++i){if(support(comps[i]))return true;for(int j=0;j<i;++j){auto w=comps[i];w.insert(w.end(),comps[j].begin(),comps[j].end());if(support(w))return true;}}return false;}
};
long long tested=0,holes=0,neg=0;
void check(const vector<int>&B,bool every,uint64_t seed){int n=B.size();bool found=false;for(int b=0;b<n;++b){if(!every&&b>2)break;bool expect=false;for(int a=0;a<n;++a)if(Literal(B,a,b).exists()){expect=true;break;}
 auto got=Sweep(B,b,seed+b).run();if(bool(got)!=expect||(got&&!Literal(B,got.a,got.b).support(got.w))){cerr<<"mismatch n="<<n<<" b="<<b<<" expected "<<expect<<" got "<<bool(got)<<"\n";for(int v:B)cerr<<v<<' ';cerr<<'\n';exit(1);}++holes;neg+=!expect;found|=expect;
 }++tested; if(every){auto r=solve(B,seed);assert(bool(r)==found);if(r)assert(Literal(B,r.a,r.b).support(r.w));}}
int main(){mt19937_64 rng(20261206);for(int n:{5,7,9}){vector<int>B(n);iota(B.begin(),B.end(),0);do{if(B[1]<B.back())check(B,true,rng());}while(next_permutation(B.begin()+1,B.end()));cerr<<"exhaust n="<<n<<" instances="<<tested<<" fixed holes="<<holes<<" negative="<<neg<<'\n';}
 for(int rep=0;rep<2000;++rep){int n=5+2*(rng()%35);vector<int>B(n);iota(B.begin(),B.end(),0);shuffle(B.begin(),B.end(),rng);check(B,rep<100,rng());}
 // The old fixed-hole zigzag obstruction, deliberately orienting and
 // ordering blocks independently. Compare all hole-zero decisions.
 for(int rep=0;rep<2000;++rep){int m=3+rng()%80;vector<pair<int,int>> D={{1,3}};for(int i=1;i<m-1;++i)D.emplace_back(2*i,2*i+3);D.emplace_back(2*m-2,2*m);shuffle(D.begin(),D.end(),rng);vector<int>B={0};for(auto[u,v]:D){if(rng()&1)swap(u,v);B.push_back(u);B.push_back(v);}check(B,false,rng());}
 vector<int> F={0,1,3,4,7,2,5,6,9,10,13,8,11,12,14};for(int b:{0,2,13}){for(int a=0;a<15;++a)assert(!Literal(F,a,b).exists());assert(!Sweep(F,b,67).run());}assert(Literal(F,0,1).support({3,4,5,6}));
 cerr<<"PASS instances="<<tested<<" fixed holes="<<holes<<" negative="<<neg<<'\n';}
