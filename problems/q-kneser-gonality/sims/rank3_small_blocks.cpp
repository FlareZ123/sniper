// Exact finite check, using the seven-class theorem of Dempwolff (1994).
// Build without NDEBUG: g++ -O3 -std=c++17 rank3_trade12_spreads.cpp -o check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=uint32_t;
using V=array<int,6>;
using Basis=array<V,3>;
using Space=array<int,13>;
vector<V> points;
array<int,729> point_id;
vector<Space> spaces;
int mod(int x){return (x%3+3)%3;}
int code(V a){int p=0;for(int x:a)p=3*p+x;return p;}
V decode(int p){V a{};for(int i=5;i>=0;i--)a[i]=p%3,p/=3;return a;}
int first(V a){for(int x:a)if(x)return x;return 0;}
int point(V a){assert(first(a));if(first(a)==2)for(int& x:a)x=mod(2*x);int j=point_id[code(a)];assert(j>=0);return j;}
Space make_space(Basis b){
  Space s{};int k=0;
  for(int x=0;x<3;x++)for(int y=0;y<3;y++)for(int z=0;z<3;z++){
    if((x?x:y?y:z)!=1)continue;
    V v{};for(int i=0;i<6;i++)v[i]=mod(x*b[0][i]+y*b[1][i]+z*b[2][i]);
    s[k++]=point(v);
  }
  assert(k==13);sort(s.begin(),s.end());assert(adjacent_find(s.begin(),s.end())==s.end());return s;
}
void enumerate_spaces(){
  point_id.fill(-1);
  for(int i=1;i<729;i++)if(first(decode(i))==1){point_id[i]=points.size();points.push_back(decode(i));}
  assert(points.size()==364);
  // Unique RREF: lexicographic pivot triples, then free entries in row-major
  // order, with the first free entry the least significant ternary digit.
  for(int a=0;a<6;a++)for(int b=a+1;b<6;b++)for(int c=b+1;c<6;c++){
    Basis B{};B[0][a]=B[1][b]=B[2][c]=1;int p[3]={a,b,c};
    vector<pair<int,int>> cells;
    for(int i=0;i<3;i++)for(int j=p[i]+1;j<6;j++)if(j!=a&&j!=b&&j!=c)cells.push_back({i,j});
    int lim=1;for(size_t i=0;i<cells.size();i++)lim*=3;
    for(int k=0;k<lim;k++){int t=k;for(auto [i,j]:cells)B[i][j]=t%3,t/=3;spaces.push_back(make_space(B));}
  }
  assert(spaces.size()==33880);set<Space> unique(spaces.begin(),spaces.end());assert(unique.size()==spaces.size());
}
using Spread=array<int,28>;
// Seven explicit representatives (zero-based IDs in enumerate_spaces()).
// Their pairwise distinct plane incidence 3-ranks certify inequivalence.
const Spread reps[]={
 {30,32682,32347,28461,819,29484,26974,1638,29834,28406,19014,4874,24505,16634,5829,24933,8609,12040,15033,14246,7818,6458,25946,8990,17696,16006,10357,11407},
 {33879,0,16256,12502,15856,12345,2033,11210,1138,17148,5479,14847,9233,13955,10282,4584,10116,6365,13789,4361,18103,7788,19395,6896,3223,8197,2337,18269},
 {152,29304,26662,29053,16813,2889,21890,1345,20487,31661,21854,28321,16727,8558,3285,22964,5326,33316,30442,24744,18564,6240,25782,15487,13231,8837,7215,14342},
 {33879,0,6643,16985,3162,9805,16448,10860,13642,5732,8865,4843,2225,12027,18670,2039,8628,15271,17675,8010,19459,11090,5907,1048,14063,15711,4210,12689},
 {152,29304,26662,29053,16813,2889,21890,1345,20487,31661,21854,28321,16727,8558,3345,22871,18292,4567,33223,30508,25884,5541,25287,17584,7130,7460,13773,14835},
 {0,819,13647,27975,24229,32290,27276,32361,29507,32682,1959,25356,15232,6540,8216,9136,26053,15424,16996,4421,11480,18135,7665,14009,19295,10821,16462,21862},
 {31,32683,32365,28722,7866,9693,17508,851,29529,27313,16005,10270,5089,24094,1639,29828,27938,6378,26006,11243,12854,5744,25341,19043,7214,14273,16554,14847}
};
int incidence_rank(const Spread& s){
  // Projective completion: 729 affine points and 28 direction points.
  // Each line is a coset of a spread member plus its direction point,
  // or the line at infinity. Gaussian elimination over F_3.
  constexpr int P=757;using Row=array<unsigned char,P>;
  vector<Row> piv(P);vector<bool> used(P);int rank=0,rows=0;
  auto insert=[&](Row a){++rows;for(int j=0;j<P;j++)if(a[j]){
    if(!used[j]){if(a[j]==2)for(int k=j;k<P;k++)a[k]=(2*a[k])%3;piv[j]=a;used[j]=true;++rank;return;}
    int x=a[j];for(int k=j;k<P;k++)a[k]=(a[k]+6-x*piv[j][k])%3;
  }};
  Row a{};for(int i=729;i<P;i++)a[i]=1;insert(a);
  for(int j=0;j<28;j++){
    vector<V> vecs{V{}};
    for(int i:spaces[s[j]]){vecs.push_back(points[i]);V v=points[i];for(int& x:v)x=mod(2*x);vecs.push_back(v);}
    assert(vecs.size()==27);vector<bool> seen(729);int cosets=0;
    for(int p=0;p<729;p++)if(!seen[p]){
      a.fill(0);a[729+j]=1;V v=decode(p);
      for(V w:vecs){V u{};for(int k=0;k<6;k++)u[k]=mod(v[k]+w[k]);int q=code(u);assert(!seen[q]);seen[q]=true;a[q]=1;}
      insert(a);++cosets;
    }
    assert(cosets==27);
  }
  assert(rows==757);return rank;
}
// Small-block candidate census for the support-38 classification.
struct Candidate{int id,m;Mask hit;};
void near(const Spread& s,int l){
 array<int,364> owner;owner.fill(-1);for(int i=0;i<28;i++)for(int p:spaces[s[i]]){assert(owner[p]<0);owner[p]=i;}
 assert(*min_element(owner.begin(),owner.end())==0);
 const Mask all=(Mask(1)<<28)-1;
 struct Group{Mask bits=0;vector<Candidate> c;};unordered_map<Mask,Group> groups;
 for(int id=0;id<(int)spaces.size();id++){
  array<int,28> c{};Mask hit=0;for(int p:spaces[id]){++c[owner[p]];hit|=Mask(1)<<owner[p];}
  int m=-1;for(int i=0;i<28;i++)if(c[i]==4){assert(m<0);m=i;}
  if(m>=0){assert(__builtin_popcount(hit)==10);groups[hit].bits|=Mask(1)<<m;groups[hit].c.push_back({id,m,hit});}
  else assert(__builtin_popcount(hit)==1||__builtin_popcount(hit)==13);
 }
 struct Info{Mask m=0;int ct=0;};unordered_map<Mask,Info> a;a.reserve(2200000);
 for(auto& [hit,g]:groups){auto add=[&](Mask j){a[j].m|=g.bits;a[j].ct+=g.c.size();};Mask r=all^hit;
 if(l==10)add(hit);else while(r){Mask x=r&-r;r^=x;if(l==11)add(hit|x);else{Mask more=r;while(more){Mask y=more&-more;more^=y;add(hit|x|y);}}}}
 int maxc=0,n13=0,regular=0;
 for(auto [j,inf]:a){maxc=max(maxc,inf.ct);assert(inf.ct<=13);if(inf.ct!=13)continue;n13++;assert(__builtin_popcount(inf.m)==1);
  if(l!=10)continue;
  const auto& cand=groups.at(j).c;assert(cand.size()==13);array<int,364> mult{};
  for(auto b:cand)for(int p:spaces[b.id])mult[p]++;
  int m=cand[0].m;for(int p=0;p<364;p++)assert(mult[p]==((j>>owner[p]&1)?(owner[p]==m?4:1):0));regular++;
 }
 cout<<"rank "<<incidence_rank(s)<<" l "<<l<<" nonempty "<<a.size()<<" max candidates "<<maxc<<" n13 "<<n13<<" regular10 "<<regular<<endl;
}
int main(){enumerate_spaces();for(auto s:reps)for(int l=10;l<=12;l++)near(s,l);}
