#include <algorithm>
#include <array>
#include <bitset>
#include <cstdint>
#include <functional>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
constexpr int c=5,n=c*c,L=630;using Mask=uint32_t;using Bits=bitset<L>;constexpr Mask FULL=(1u<<n)-1;
int pc(Mask x){return __builtin_popcount(x);}int low(Mask x){return __builtin_ctz(x);}
array<Mask,L>S,T;array<Bits,n>byS,byT;array<Bits,L>comp;array<array<Bits,n>,n> pmap;Bits ALL;vector<int> part;
int start_orbit=1,end_orbit=1000000000;
long long nodes=0,partitions=0,orbits=0,con=0,matched=0,mnodes=0,res=0;array<Mask,n>dom;array<int,n>p;
void init(){set<Mask> sets;array<int,c>d;function<void(int,int)> rec=[&](int i,int left){if(i==c){if(left)return;for(int j=0;j<n;j++){int z=j;Mask s=0;for(int k=0;k<c;k++){s|=1u<<z;z=(z+c+1-d[k])%n;}sets.insert(s);}return;}for(int a=0;a<=left;a++){d[i]=a;rec(i+1,left-a);}};rec(0,c);int k=0;for(auto s:sets){Mask t=0;for(int i=0;i<n;i++){Mask r=0;for(int j=0;j<=c;j++)r|=1u<<((i+j)%n);if(pc(r&s)==2)t|=1u<<i;}S[k]=s;T[k]=t;ALL.set(k);for(int i=0;i<n;i++){if(s>>i&1)byS[i].set(k);if(t>>i&1)byT[i].set(k);}k++;}if(k!=L)abort();for(int i=0;i<L;i++)for(int j=0;j<L;j++)if(pc(S[i]&S[j])==pc(T[i]&T[j]))comp[i].set(j);for(int i=0;i<n;i++)for(int j=0;j<n;j++)pmap[i][j]=ALL^(byT[i]^byS[j]);}
// All necessary twin and connectivity checks, before costly tile tests.
bool cover(const Bits&a){if(a.count()<(n+1)/2)return false;array<Bits,n>sig;for(int i=0;i<n;i++){sig[i]=a&byT[i];if(sig[i].count()<(c+1)/2)return false;}for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(sig[i]==sig[j])for(int k=j+1;k<n;k++)if(sig[k]==sig[i])return false;
 Mask seen=1;for(;;){Mask old=seen;for(int k=0;k<L;k++)if(a[k]&&(T[k]&seen))seen|=T[k];if(seen==old)break;}return seen==FULL;}
Mask rot(Mask m,int k){return k?((m<<k)|(m>>(n-k)))&FULL:m;}
Mask refl(Mask m){Mask r=0;while(m){int i=low(m);m&=m-1;r|=1u<<((n-i)%n);}return r;}
bool canon(){vector<Mask>a;for(int k:part)a.push_back(S[k]);sort(a.begin(),a.end());for(int r=0;r<2;r++)for(int k=0;k<n;k++){vector<Mask>b;for(auto x:a)b.push_back(rot(r?refl(x):x,k));sort(b.begin(),b.end());if(b<a)return false;}return true;}
using Domains=array<Bits,n>;
array<Bits,L> disjointT;
array<array<Bits,L>,n> fit;
void initfit(){for(int t=0;t<L;t++)for(int k=0;k<L;k++){Mask inter=T[t]&T[k];if(!inter)disjointT[t].set(k);for(Mask x=T[k];x;x&=x-1){int j=low(x);if((inter&~(1u<<j))==0)fit[j][t].set(k);}}}
// All choices are simultaneously pairwise compatible in S/T intersection size.
// A full tile chooses one allowed support per center, using its full or punctured mask.
bool tile(Mask left,Mask centers,const Domains& ds,Bits allowed,bool puncture){
 if(!centers)return !left;
 int best=-1,sz=1000000;Bits cand;
 for(Mask z=centers;z;z&=z-1){int j=low(z);Bits q=ds[j]&allowed;
  for(Mask bad=FULL^left;bad;bad&=bad-1){int v=low(bad);if(puncture&&v==j)continue;q&=~byT[v];}
  int cnt=q.count();if(!cnt)return false;if(cnt<sz){best=j;sz=cnt;cand=q;if(cnt==1)break;}}
 for(size_t k=cand._Find_first();k<L;k=cand._Find_next(k)){Mask block=T[k];if(puncture)block^=1u<<best;if(tile(left^block,centers^(1u<<best),ds,allowed&comp[k],puncture))return true;}return false;
}
long long strongcalls=0,strongfail=0,localcalls=0;
bool strong0(const Bits&a){
 if(!cover(a))return false;
 Domains D,E;for(int i=0;i<n;i++){D[i]=a&byT[i];E[i]=a&~byT[i];}
 for(;;){int old=0;for(int i=0;i<n;i++)old+=D[i].count()+E[i].count();
  array<int,n> order;for(int h=0;h<n;h++)order[h]=h;sort(order.begin(),order.end(),[&](int i,int j){return D[i].count()*E[i].count()<D[j].count()*E[j].count();});
  for(int h:order){
   Bits de,ee;
   for(size_t t=D[h]._Find_first();t<L;t=D[h]._Find_next(t)){Mask left=FULL^T[t];Bits ca=a&comp[t];
    if(!tile(left,T[t]^(1u<<h),E,ca&disjointT[t],false))continue;
    Domains opts;for(int j=0;j<n;j++)if(j!=h)opts[j]=D[j]&fit[j][t];
    bool ok=false;Bits cand=E[h]&ca;
    for(size_t s=cand._Find_first();s<L;s=cand._Find_next(s)){if(ok&&ee[s])continue;if(tile(left,T[s],opts,ca&comp[s],true)){ok=true;ee.set(s);}}
    if(ok)de.set(t);
   }
   if(de.none()||ee.none())return false;D[h]=de;E[h]=ee;
  }
  Bits poss;for(int h=0;h<n;h++)poss|=D[h];if(!cover(poss))return false;
  int now=0;for(int i=0;i<n;i++)now+=D[i].count()+E[i].count();if(now==old)return true;
 }
}
#include <unordered_map>
unordered_map<Bits,bool>cache;
bool strong(const Bits&a){strongcalls++;auto it=cache.find(a);if(it!=cache.end())return it->second;localcalls++;bool b=strong0(a);strongfail+=!b;if(cache.size()<1000000)cache.emplace(a,b);return b;}

// A support in either actual matrix belongs to a full resolution. Remove
// supports with no exact complementary cover, preserving all actual supports.
bool complete_cover(Mask left,Bits a,vector<int>&picked){
 if(!left)return true;
 int best=-1,sz=1000000;Bits cand;
 for(Mask z=left;z;z&=z-1){int i=low(z);Bits q=a&byT[i];int cnt=q.count();if(!cnt)return false;if(cnt<sz){best=i;sz=cnt;cand=q;if(cnt==1)break;}}
 for(size_t t=cand._Find_first();t<L;t=cand._Find_next(t)){picked.push_back(t);if(complete_cover(left^T[t],a&disjointT[t]&comp[t],picked))return true;picked.pop_back();}return false;
}
Bits resolvable(const Bits&a){Bits usable;for(size_t t=a._Find_first();t<L;t=a._Find_next(t))if(!usable[t]){vector<int>picked{int(t)};if(complete_cover(FULL^T[t],a&disjointT[t]&comp[t],picked))for(int k:picked)usable.set(k);}return usable;}
// Last partition is the residue partition, invariant under rotation/reflection.
// Compare displacements under these symmetries; unknown prefixes cannot reject.
bool sym(){if(orbits!=1322)return true;int d[n];for(int i=0;i<n;i++)d[i]=p[i]<0?-1:(p[i]-i+n)%n;
 if(d[0]>=0)for(int i=0;i<n;i++)if(d[i]>=0&&(d[i]<d[0]||(c-d[i]+n)%n<d[0]))return false;
 for(int r=0;r<2;r++)for(int k=0;k<n;k++){if(!r&&!k)continue;for(int i=0;i<n;i++){int j=r?(k-i-c+2*n)%n:(i-k+n)%n;if(d[i]<0||d[j]<0)break;int z=r?(c-d[j]+n)%n:d[j];if(d[i]<z)break;if(d[i]>z)return false;}}return true;}

void psearch(Mask left,Mask unused,const Bits&input){Bits a=input;if(orbits==1322){if(!sym())return;a=resolvable(a);}mnodes++;if(!cover(a))return;if((mnodes%10000)==0)cerr<<"MNODES "<<mnodes<<" family "<<a.count()<<" left "<<pc(left)<<" cache "<<cache.size()<<endl;if(a.count()<=140&&!strong(a))return;if(!left){if(!strong(a))return;res++;if(res<=10){cout<<"RESIDUAL "<<a.count()<<" p";for(int x:p)cout<<" "<<x;cout<<endl;}return;}int best=-1;vector<pair<int,Bits>>choices;long long score=0;for(Mask z=left;z;z&=z-1){int i=low(z);if(orbits==1322&&p[0]<0&&i!=0)continue;vector<pair<int,Bits>>q;for(Mask w=dom[i]&unused;w;w&=w-1){int j=low(w),d=(j-i+n)%n;if(d&&d%(c+1)==0)continue;if(orbits==1322&&p[0]>=0&&(d<(p[0]+n)%n||(c-d+n)%n<(p[0]+n)%n))continue;Bits na=a&pmap[i][j];if(cover(na))q.push_back({j,na});}if(q.empty())return;long long sc=0;for(auto& x:q)sc+=x.second.count();if(best<0||q.size()<choices.size()||(q.size()==choices.size()&&sc<score)){best=i;score=sc;choices=move(q);}if(choices.size()==1)break;}for(auto&q:choices){p[best]=q.first;psearch(left^(1u<<best),unused^(1u<<q.first),q.second);p[best]=-1;}}
void rec(Mask left,const Bits&a){nodes++;if(!cover(a))return;if(!left){partitions++;if(!canon())return;orbits++;if(orbits<start_orbit||orbits>end_orbit)return;cerr<<"ORBIT "<<orbits<<" FAMILY "<<a.count()<<endl;if(orbits==1322){for(int k:part){cerr<<"PART "<<S[k]<<" "<<T[k]<<endl;if(S[k]!=T[k])abort();}}if(!strong(a))return;cerr<<"PASS "<<orbits<<endl;for(int k:part)for(Mask z=T[k];z;z&=z-1)dom[low(z)]=S[k];psearch(FULL,FULL,a);if(orbits%10==0)cerr<<"progress "<<nodes<<" "<<partitions<<" "<<orbits<<" "<<mnodes<<" "<<res<<endl;return;}int i=low(left);Bits v=a&byS[i];for(int k=0;k<L;k++)if(v[k]&&(S[k]&left)==S[k]){part.push_back(k);rec(left^S[k],a&comp[k]);part.pop_back();}}
int main(int argc,char**argv){if(argc==3){start_orbit=stoi(argv[1]);end_orbit=stoi(argv[2]);}init();initfit();p.fill(-1);rec(FULL,ALL);cout<<"FINISHED "<<nodes<<" "<<partitions<<" "<<orbits<<" "<<mnodes<<" "<<res<<" strong "<<strongcalls<<" "<<localcalls<<" "<<strongfail<<endl;}
