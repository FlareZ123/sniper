#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <queue>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
constexpr int N=720;
using Perm=array<int,6>;using Bits=bitset<N>;
vector<Perm> perms;map<Perm,int> idx;
array<array<uint16_t,N>,N> mul;
array<int,N> inv,ord;
struct Group{Bits elements;vector<int> gens;};
using Key=array<uint64_t,12>;
Key key(const Bits& b){Key k{};for(int i=0;i<N;i++)if(b[i])k[i/64]|=uint64_t(1)<<(i%64);return k;}
Group closure(vector<int> gens){
 Bits b;b[0]=1;vector<int> v{0};for(size_t i=0;i<v.size();i++)for(int g:gens){int h=mul[v[i]][g];if(!b[h]){b[h]=1;v.push_back(h);}}
 return {b,move(gens)};
}
bool transitive(const Bits& b){bitset<6> orb;for(int g=0;g<N;g++)if(b[g])orb[perms[g][0]]=1;return orb.all();}
bool contained(const Bits&a,const Bits&b){return (a&~b).none();}
Bits conjugate(const Bits& b,int g){Bits c;for(int h=0;h<N;h++)if(b[h])c[mul[mul[g][h]][inv[g]]]=1;return c;}
int main(){
 Perm p{0,1,2,3,4,5};do{idx[p]=perms.size();perms.push_back(p);}while(next_permutation(p.begin(),p.end()));assert(perms.size()==N);
 for(int i=0;i<N;i++)for(int j=0;j<N;j++){Perm q;for(int k=0;k<6;k++)q[k]=perms[i][perms[j][k]];mul[i][j]=idx.at(q);}
 for(int i=0;i<N;i++){for(int j=0;j<N;j++)if(mul[i][j]==0)inv[i]=j;int j=i,k=1;while(j){j=mul[j][i];k++;}ord[i]=k;}
 vector<Group> gs{closure({})};set<Key> seen{key(gs[0].elements)};
 for(size_t t=0;t<gs.size();t++){
  Group h=gs[t];Bits skip=h.elements;
  for(int g=1;g<N;g++)if(!skip[g]){
   // All elements in H*g generate the same overgroup.
   for(int a=0;a<N;a++)if(h.elements[a])skip[mul[a][g]]=1;
   auto gens=h.gens;gens.push_back(g);Group k=closure(move(gens));
   if(seen.insert(key(k.elements)).second)gs.push_back(move(k));
  }
 }
 Bits c6=closure({idx.at(Perm{1,2,3,4,5,0})}).elements;
 Bits s3=closure({idx.at(Perm{1,0,4,5,2,3}),idx.at(Perm{3,2,5,4,0,1})}).elements;
 assert(s3.count()==6&&transitive(s3));
 vector<array<int,2>> edges;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)edges.push_back({i,j});
 Bits a4;array<int,4> r{0,1,2,3};do{int invs=0;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)invs+=r[i]>r[j];if(invs%2)continue;
  Perm q;for(int i=0;i<6;i++){array<int,2> e{r[edges[i][0]],r[edges[i][1]]};sort(e.begin(),e.end());q[i]=find(edges.begin(),edges.end(),e)-edges.begin();}a4[idx.at(q)]=1;
 }while(next_permutation(r.begin(),r.end()));assert(a4.count()==12&&transitive(a4));
 Bits h36=closure({idx.at(Perm{0,1,2,4,5,3}),idx.at(Perm{3,4,5,0,2,1})}).elements;
 assert(h36.count()==36&&transitive(h36));
 set<set<array<int,2>>> pair_orbs;
 for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){
  set<array<int,2>> o;for(int g=0;g<N;g++)if(h36[g]){array<int,2> e{perms[g][i],perms[g][j]};sort(e.begin(),e.end());o.insert(e);}pair_orbs.insert(o);
 }
 vector<int> psz;for(auto& o:pair_orbs)psz.push_back(o.size());sort(psz.begin(),psz.end());assert((psz==vector<int>{6,9}));
 Bits wreath=closure({idx.at(Perm{1,0,2,3,4,5}),idx.at(Perm{1,2,0,3,4,5}),idx.at(Perm{3,4,5,0,1,2})}).elements;
 assert(wreath.count()==72&&contained(h36,wreath));
 auto monomial_orbs=[&](const Bits& h){
  set<set<Perm>> orbs;
  for(int i=0;i<6;i++)for(int j=i;j<6;j++)for(int k=j;k<6;k++){
   Perm e{};e[i]++;e[j]++;e[k]++;set<Perm> o;
   for(int g=0;g<N;g++)if(h[g]){Perm f;for(int l=0;l<6;l++)f[l]=e[perms[g][l]];o.insert(f);}orbs.insert(o);
  }return orbs;
 };
 auto o36=monomial_orbs(h36),o72=monomial_orbs(wreath);
 assert(o36==o72&&o36.size()==5);
 bool cyc=false;for(int g=0;g<N;g++)if(wreath[g]&&ord[g]==6){bitset<6> orb;int x=0;do{orb[x]=1;x=perms[g][x];}while(x);if(orb.all())cyc=true;}assert(cyc);
 set<Key> ck,sk,ak,hk;vector<Bits> cs,ss,as,hs;
 for(int g=0;g<N;g++)for(auto [base,keys,vec]:{tuple<Bits*,set<Key>*,vector<Bits>*>{&c6,&ck,&cs},{&s3,&sk,&ss},{&a4,&ak,&as},{&h36,&hk,&hs}}){Bits b=conjugate(*base,g);if(keys->insert(key(b)).second)vec->push_back(b);}
 int total=0,fail=0;map<int,int> byorder,minorder,masks;
 for(auto& h:gs)if(transitive(h.elements)){
  total++;byorder[h.elements.count()]++;int mask=0;for(auto& b:cs)if(contained(b,h.elements)){mask|=1;break;}for(auto& b:ss)if(contained(b,h.elements)){mask|=2;break;}for(auto& b:as)if(contained(b,h.elements)){mask|=4;break;}for(auto& b:hs)if(contained(b,h.elements)){mask|=8;break;}masks[mask]++;
  if(!mask){fail++;cerr<<"FAIL order "<<h.elements.count()<<" gens";for(int g:h.gens){cerr<<" ";for(int x:perms[g])cerr<<x;}cerr<<"\n";}
  bool minimal=true;for(auto& k:gs)if(k.elements.count()<h.elements.count()&&transitive(k.elements)&&contained(k.elements,h.elements)){minimal=false;break;}if(minimal)minorder[h.elements.count()]++;
 }
 cout<<"subgroups="<<gs.size()<<" transitive="<<total<<" fail="<<fail<<"\n";
 cout<<"conjugates C6="<<cs.size()<<" S3="<<ss.size()<<" A4="<<as.size()<<" H36="<<hs.size()<<"\n";
 cout<<"orders:";for(auto [o,n]:byorder)cout<<" "<<o<<":"<<n;cout<<"\n";
 cout<<"minimal:";for(auto [o,n]:minorder)cout<<" "<<o<<":"<<n;cout<<"\n";
 cout<<"masks:";for(auto [o,n]:masks)cout<<" "<<o<<":"<<n;cout<<"\n";
 return fail?1:0;
}
