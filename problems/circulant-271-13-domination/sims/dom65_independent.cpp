// A65 independent exact integer checker: circulant C(n;1,13).
// g++ -O3 -std=c++17 dom65_independent.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <optional>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint32_t;
constexpr U MASK=(1u<<26)-1;
int taps(U s,bool rev){return rev?((s>>25)&1)+((s>>11)&1)+((s>>12)&1)+((s>>13)&1):(s&1)+((s>>12)&1)+((s>>13)&1)+((s>>14)&1);}
U move(U s,int b,bool rev){return rev?((s<<1)&MASK)|U(b):(s>>1)|(U(b)<<25);}
optional<U> zero(U s,bool rev){int a=taps(s,rev);if(a>1)return nullopt;return move(s,1-a,rev);}
array<U,5> phase;
bool isphase(U s){return find(phase.begin(),phase.end(),s)!=phase.end();}
int cost(int score,bool unit){assert(score>=1);return unit?int(score>1):score-1;}
U reflect(U s){U t=0;for(int j=0;j<26;j++)t=t*2+((s>>j)&1);return t;}

// Each phase-free zero component is a directed chain. Visit every state by
// traversing backwards from terminals. No state can be counted twice, because
// forward zero successors are unique. Count verifies exhaustiveness.
vector<int> global_max(int B,bool unit){
 int ring=unit?2:5;vector<vector<uint16_t>>D(ring,vector<uint16_t>(MASK+1));vector<int>out;
 for(int k=0;k<=B;k++){
  auto&cur=D[k%ring];uint64_t count=0;int mx=0;
  for(U s=0;s<=MASK;s++){
   if(isphase(s)||zero(s,false))continue;
   U t=s;int down=-1;
   for(int j=0;;j++){
    assert(j<=50&&!isphase(t));count++;
    int best=max(0,down+1),z=taps(t,false);
    for(int b=0;b<=1;b++)if(z+b>1){
     int w=cost(z+b,unit);if(w>k)continue;
     U u=move(t,b,false);if(!isphase(u))best=max(best,1+int(D[(k-w)%ring][u]));
    }
    assert(best<=65535);cur[t]=best;mx=max(mx,best);down=best;
    auto p=zero(t,true);if(!p)break;t=*p;
   }
  }
  assert(count==uint64_t(MASK)+1-5);out.push_back(mx);
 }
 cout<<(unit?"unit":"surplus")<<" global maxima:";for(int a:out)cout<<" "<<a;cout<<"\n";
 return out;
}

// Exact-cost, residue-mod-five closure. Zero transitions stay in the current
// queue; positive transitions enter a strictly later cost layer.
using Set=unordered_set<U>;
vector<Set> reach(U root,bool rev,int budget,bool unit){
 vector<Set>R(budget+1);R[0].insert(root*5);
 for(int k=0;k<=budget;k++){
  vector<U>q(R[k].begin(),R[k].end());
  for(size_t i=0;i<q.size();i++){
   U key=q[i],s=key/5;int r=key%5,z=taps(s,rev);
   for(int b=0;b<=1;b++)if(z+b>=1){int w=cost(z+b,unit);if(k+w>budget)continue;
    U v=move(s,b,rev)*5+(r+1)%5;
    if(R[k+w].insert(v).second&&w==0)q.push_back(v);
   }
  }
 }
 return R;
}
array<int,5> phase_min(int B,bool unit){
 U p=phase[0];int K=B/2,H=B-K-1;
 auto F=reach(p,false,K,unit),R=reach(p,true,H,unit);
 array<int,5>m{999,999,999,999,999};uint64_t nf=0,nr=0;
 for(int k=0;k<=K;k++){
  nf+=F[k].size();for(int r=0;r<5;r++)if(F[k].count(p*5+r))m[r]=min(m[r],k);
  for(U key:F[k]){U s=key/5;int r=key%5,z=taps(s,false);
   for(int b=0;b<=1;b++)if(z+b>1){int w=cost(z+b,unit);U t=move(s,b,false);
    for(int h=0;h<=H&&k+w+h<=B;h++)for(int j=0;j<5;j++)if(R[h].count(t*5+j))
     m[(r+1+j)%5]=min(m[(r+1+j)%5],k+w+h);
   }
  }
 }
 for(auto&x:R)nr+=x.size();cout<<(unit?"unit":"surplus")<<" phase minima through "<<B<<":";for(int a:m)cout<<" "<<a;cout<<"; exact keys "<<nf<<" "<<nr<<"\n";
 return m;
}

// A length-L zero run lies in a chain of length at least L or the phase cycle.
// Mark a midpoint if the chain length is <=2L, otherwise mark multiples of L.
// Every L-edge subinterval then meets a marked state. Reflection pairs chains.
vector<U> pivots(int L){
 map<U,vector<U>>chains;set<U>cyc;int count=0;
 for(U s=0;s<=MASK;s++){
  U t=s;int i=0;for(;i<L;i++){auto v=zero(t,false);if(!v)break;t=*v;}if(i!=L)continue;count++;
  U r=s;for(i=0;i<60;i++){auto v=zero(r,true);if(!v)break;r=*v;if(r==s){cyc.insert(s);break;}}
  if(r==s&&cyc.count(s))continue;assert(i<60);if(chains.count(r))continue;
  vector<U>a{r};while(auto v=zero(a.back(),false)){a.push_back(*v);assert(a.size()<=51);}chains[r]=a;
 }
 assert(cyc==set<U>(phase.begin(),phase.end()));vector<U>piv;
 for(auto&[r,a]:chains){int k=a.size()-1;assert(k>=L&&k<=50);U rr=reflect(a.back());assert(chains.count(rr));if(r>rr)continue;
  if(k<=2*L)piv.push_back(a[k/2]);else for(int j=L;j<=k;j+=L)piv.push_back(a[j]);
 }
 cout<<"zero starts "<<count<<", chains "<<chains.size()<<", reflection pivots "<<piv.size()<<"\n";
 return piv;
}

// Exact number of unit-cost positive edges. For a fixed starting pivot,
// store maximum actual length for every endpoint and residue, excluding phase.
// Every zero closure has at most 50 edges. No pruning by approximate scores.
using Dist=unordered_map<U,int>;
vector<Dist> longest(U p,bool rev,int B){
 vector<Dist>D(B+1),seeds(B+1);seeds[0][p*5]=0;
 for(int k=0;k<=B;k++){
  for(auto [u,l]:seeds[k]){U s=u/5;int r=u%5;
   for(int j=0;;j++){
    if(isphase(s))break;assert(j<=50);U v=s*5+r;auto it=D[k].find(v);
    // Earlier closure from this state was at least as long; its deterministic
    // zero continuation dominates every remaining continuation of this seed.
    if(it!=D[k].end()&&it->second>=l+j)break;D[k][v]=l+j;
    auto t=zero(s,rev);if(!t)break;s=*t;r=(r+1)%5;
   }
  }
  if(k==B)break;
  for(auto [u,l]:D[k]){U s=u/5;int r=u%5,z=taps(s,rev);
   for(int b=0;b<=1;b++)if(z+b>1){U t=move(s,b,rev);if(isphase(t))continue;U v=t*5+(r+1)%5;
    auto it=seeds[k+1].find(v);if(it==seeds[k+1].end()||it->second<l+1)seeds[k+1][v]=l+1;
   }
  }
 }
 return D;
}
array<int,5> pivot_max(const vector<U>&ps,int B){
 int K=B/2,H=B-K-1;array<int,5>mx{-1,-1,-1,-1,-1};uint64_t nf=0,nr=0;
 for(U p:ps){auto F=longest(p,false,K),R=longest(p,true,H);for(int k=0;k<=K;k++){
   nf+=F[k].size();for(int r=0;r<5;r++){auto it=F[k].find(p*5+r);if(it!=F[k].end())mx[r]=max(mx[r],it->second);}
  }
  for(auto&x:R)nr+=x.size();
  for(auto [u,l]:F[K]){U s=u/5;int r=u%5,z=taps(s,false);
   for(int b=0;b<=1;b++)if(z+b>1){U t=move(s,b,false);for(int h=0;h<=H;h++)for(int j=0;j<5;j++){
     auto it=R[h].find(t*5+j);if(it!=R[h].end())mx[(r+1+j)%5]=max(mx[(r+1+j)%5],l+1+it->second);
   }}
  }
 }
 cout<<"phase-free pivot maxima through "<<B<<":";for(int a:mx)cout<<" "<<a;cout<<"; keys "<<nf<<" "<<nr<<"\n";return mx;
}
int main(){
 for(int r=0;r<5;r++){U a=0;for(int j=r;j<26;j+=5)a|=1u<<j;phase[r]=a;}
 for(U p:phase){assert(zero(p,false)&&isphase(*zero(p,false)));assert(zero(p,true)&&isphase(*zero(p,true)));}
 U p=phase[0];for(int j=0;j<5;j++){p=*zero(p,false);if(j<4)assert(p!=phase[0]);}assert(p==phase[0]);
 auto u=global_max(9,true);assert(u[0]==50&&u[4]==112&&u[9]==189);
 auto s=global_max(21,false);assert(s[7]==151&&s[8]==188&&s[9]==189&&s[21]==417);
 auto a=phase_min(9,true);assert((a==array<int,5>{0,999,999,999,999}));
 auto b=phase_min(21,false);assert((b==array<int,5>{0,14,13,12,999}));
 auto ps=pivots(16);assert(ps.size()==1224);
 auto m9=pivot_max(ps,9),m8=pivot_max(ps,8),m7=pivot_max(ps,7);
 assert(m9[1]==141&&m8[2]==152&&m7[3]==103);
 // P3846 upper bound (independent literal closed-neighborhood check).
 int n=271;vector<int>d(n),c(n);for(int i=0;i<n;i++)if(i%5==0||i==4||i==9)d[i]=1;
 int size=0;for(int i=0;i<n;i++){size+=d[i];for(int a:{0,1,-1,13,-13})c[i]+=d[(i+a+n)%n];}
 assert(size==57&&*min_element(c.begin(),c.end())>=1);
 cout<<"PASS P3846; unit overlap lower for n>=190, n not divisible by 5; improved residue thresholds 146,157,113,419.\n";
}
