// Davies--Hatzel--Knauer--McCarty--Ueckerdt Problem 5.3 companion.
// Independent, deterministic certificate checker for four colors at load <= 6
// on subcubic host trees. C++17; no external dependencies. See manuscript.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using Mask = array<uint64_t,3>; // bit j is word[j/64] bit (j%64)
using Pat = vector<int>;
const Mask zero{0,0,0};
void require(bool b,const string& msg){if(!b)throw runtime_error(msg);}
void put(Mask& m,int j){require(j>=0 && j<192,"bit range");m[j/64]|=uint64_t(1)<<(j%64);}
bool has(const Mask&m,int j){return (m[j/64]>>(j%64))&1;}
void add(Mask& a,const Mask& b){for(int i=0;i<3;i++)a[i]|=b[i];}
bool subset(const Mask&a,const Mask&b){for(int i=0;i<3;i++)if((a[i]&b[i])!=a[i])return false;return true;}
bool meet(const Mask&a,const Mask&b){for(int i=0;i<3;i++)if(a[i]&b[i])return true;return false;}
Pat canonical(Pat a){array<int,4> names;names.fill(-1);int next=0;for(int& x:a){require(x>=0&&x<4,"color range");if(names[x]<0)names[x]=next++;x=names[x];}return a;}
vector<Pat> partitions(int n){if(n==0)return {{}};vector<Pat> out;for(Pat a:partitions(n-1)){int maxc=a.empty()?-1:*max_element(a.begin(),a.end());for(int c=0;c<min(4,maxc+2);c++){a.push_back(c);out.push_back(a);a.pop_back();}}return out;}
bool good(const Pat&a){int parity=0;for(int c:a)parity^=1<<c;return parity!=0;}
Pat slice(const Pat&a,int lo,int hi){return Pat(a.begin()+lo,a.begin()+hi);}
Pat concat(Pat a,const Pat&b){a.insert(a.end(),b.begin(),b.end());return a;}
int main(){
 const vector<int> W{2,4,6};
 map<int,vector<Pat>> P;map<int,map<Pat,int>> index;
 for(int w:W)for(Pat p:partitions(w))if(good(p)){index[w][p]=int(P[w].size());P[w].push_back(p);}
 require(P[2].size()==1&&P[4].size()==11&&P[6].size()==156,"partition count");
 // Displayed manuscript masks are high:middle:low; constants here are low first.
 map<int,vector<Mask>> representatives{
   {2,{{1,0,0}}}, {4,{{0x5d0,0,0}}},
   {6,{{0x31ff9fe000ULL,0xff87ffc0c7ff3f80ULL,0xffff0fULL},
       {0x5a7bfdd000ULL,0x9eee7b79aeabafe0ULL,0x7bde7bdULL},
       {0x796bd00000ULL,0x80007b31e4e00f40ULL,0x5b5e799ULL}}}};
 map<int,vector<Mask>> C;
 for(int w:W){set<Mask> orbit;
   for(Mask rep:representatives[w]){
     require(rep!=zero,"nonempty representative");
     for(int j=int(P[w].size());j<192;j++)require(!has(rep,j),"out of range mask bit");
     vector<int> perm(w);iota(perm.begin(),perm.end(),0);
     do{Mask m=zero;for(int j=0;j<int(P[w].size());j++)if(has(rep,j)){Pat r;for(int k:perm)r.push_back(P[w][j][k]);put(m,index[w].at(canonical(r)));}orbit.insert(m);}while(next_permutation(perm.begin(),perm.end()));
   }
   C[w]=vector<Mask>(orbit.begin(),orbit.end());
 }
 require(C[2].size()==1&&C[4].size()==3&&C[6].size()==315,"orbit count");
 require(C[2][0]==Mask{1,0,0},"leaf certificate");
 uint64_t rootChecks=0,localChecks=0,partChecks=0;int types=0;
 for(int w:W)for(const Mask&a:C[w])for(const Mask&b:C[w]){require(meet(a,b),"disjoint root states");rootChecks++;}
 // Child swap is immaterial, since the wire labels on every interface may be
 // permuted; therefore only a<=b is checked. Every local wiring of a pure
 // binary tree is represented by (i,j,k) and independent interface bijections.
 for(int w:W)for(int a:W)for(int b:W){if(a>b)continue;
   int i=(w+a-b)/2,j=(w+b-a)/2,k=(a+b-w)/2;
   if(min({i,j,k})<0)continue;
   require(i+j==w&&i+k==a&&j+k==b,"transition size");types++;
   vector<vector<Mask>> tab(P[a].size(),vector<Mask>(P[b].size(),zero));
   for(const Pat& t:partitions(i+j+k)){
     Pat pp=canonical(slice(t,0,i+j));
     Pat pa=canonical(concat(slice(t,0,i),slice(t,i+j,i+j+k)));
     Pat pb=canonical(concat(slice(t,i,i+j),slice(t,i+j,i+j+k)));
     if(good(pp)&&good(pa)&&good(pb))put(tab[index[a].at(pa)][index[b].at(pb)],index[w].at(pp));
     partChecks++;
   }
   for(const Mask& x:C[a]){
     vector<Mask> aggregate(P[b].size(),zero);
     for(int pa=0;pa<int(P[a].size());pa++)if(has(x,pa))for(int pb=0;pb<int(P[b].size());pb++)add(aggregate[pb],tab[pa][pb]);
     for(const Mask& y:C[b]){
       Mask z=zero;
       for(int pb=0;pb<int(P[b].size());pb++)if(has(y,pb))add(z,aggregate[pb]);
       bool covered=false;
       for(const Mask& s:C[w])if(subset(s,z)){covered=true;break;}
       require(covered,"local closure failed at widths "+to_string(w)+","+to_string(a)+","+to_string(b));
       localChecks++;
     }
   }
 }
 require(types==16,"local types");
 // Literal 10-vertex simple cubic graph and its spanning tree. Build the cut
 // rows directly from the tree after removing each edge (no assumed rows).
 const vector<pair<int,int>> tree{{1,2},{1,3},{4,5},{4,6},{0,1},{0,4},{7,8},{7,9},{0,7}};
 const vector<pair<int,int>> chords{{5,9},{6,8},{2,8},{3,9},{3,6},{2,5}};
 set<pair<int,int>> all;array<int,10> degree{};
 for(auto e:tree){require(all.insert(minmax(e.first,e.second)).second,"duplicate tree");degree[e.first]++;degree[e.second]++;}
 for(auto e:chords){require(all.insert(minmax(e.first,e.second)).second,"duplicate chord");degree[e.first]++;degree[e.second]++;}
 for(int d:degree)require(d==3,"not cubic");
 vector<vector<int>> cuts;
 for(int skip=0;skip<int(tree.size());skip++){
   array<bool,10> side{};side[tree[skip].first]=true;
   for(int round=0;round<10;round++)for(int e=0;e<int(tree.size());e++)if(e!=skip){auto [u,v]=tree[e];if(side[u]||side[v])side[u]=side[v]=true;}
   require(!side[tree[skip].second],"tree edge not separating");vector<int> row;
   for(int d=0;d<int(chords.size());d++)if(side[chords[d].first]!=side[chords[d].second])row.push_back(d);
   require(row.size()==2||row.size()==4,"witness cut width");cuts.push_back(row);
 }
 auto count=[&](int q){int total=1;for(int i=0;i<6;i++)total*=q;int ok=0;for(int code=0;code<total;code++){Pat p(6);int s=code;for(int&i:p){i=s%q;s/=q;}bool valid=true;for(const auto&r:cuts){Pat a;for(int i:r)a.push_back(p[i]);if(!good(a)){valid=false;break;}}ok+=valid;}return ok;};
 require(count(3)==0&&count(4)==336,"literal sharpness");
 cout<<"PASS partitions 1/11/156, state orbits 1/3/315; "<<types<<" local types, "<<partChecks<<" local color partitions, "<<localChecks<<" closure checks, "<<rootChecks<<" root intersections; literal 10-vertex example 0/729 three-color, 336/4096 four-color.\n";
}
