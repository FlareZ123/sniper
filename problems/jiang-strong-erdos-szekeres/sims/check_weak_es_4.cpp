#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
int main(){
 const int n=10,k=4; vector<array<int,4>> es;
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++)es.push_back({a,b,c,d});
 const vector<int> cover={0,1,2,3,4,7,8,9,10,13,14,15,84,85,86,87,90,91,92,105,106,107,110,111,112,114,115,120,121,122,124,125,140,141,142,145,146,147,149,150,155,156,157,159,160,165,166,168,170,171,173,174,175,176,177,179,180,185,186,188,190,191,193,194,195,196,198,200,201,203,204,205,207,208,209};
 const vector<vector<int>> families={
  {0},{1},{2},{3},{4},{7},{8},{9},{10},{13},{14},{15},
  {110},{111},{112},{114},{115},{120},{121},{122},{124},{125},
  {145},{146},{147},{149},{150},{155},{156},{157},{159},{160},
  {170},{173},{174},{175},{176},{177},{179},{180},{190},{193},{194},{200},{203},{204},{207},{208},{209},
  {28,84},{105,108},{128,188},{130,165},{131,186},{152,201},{19,166},
  {90,99},{117,198},{40,91},{129,142},{41,86},{20,185},{39,92},
  {168,169},{107,164},{141,143},{191,192},{106,118,162},{127,140,153},
  {163,183,205},{44,96,196},{171,189,199},{36,37,85},{43,97,195},{34,35,87}
 };
 assert(cover.size()==75 && families.size()==75);
 bitset<210> cover_mask,all_families;vector<bitset<210>> targets;
 for(int i:cover){assert(i>=0&&i<210&&!cover_mask[i]);cover_mask.set(i);}
 for(auto const&f:families){bitset<210> b;for(int i:f){assert(i>=0&&i<210&&!all_families[i]);all_families.set(i);b.set(i);}assert(b.any());targets.push_back(b);}
 vector<int> p(n),hit;vector<array<int,n>> witnesses(75);vector<bool> found(75);int remaining=75;
 iota(p.begin(),p.end(),0);uint64_t total=0;
 do{
  // Reversing all values preserves the monotone supports; exactly one of each
  // such pair of permutations has p[0] < p[1].
  if(p[0]>p[1])continue;
  total++;bitset<210> hits;
  for(int i=0;i<210;i++){auto [a,b,c,d]=es[i];if((p[a]<p[b]&&p[b]<p[c]&&p[c]<p[d])||(p[a]>p[b]&&p[b]>p[c]&&p[c]>p[d]))hits.set(i);}
  assert((hits&cover_mask).any());
  if(remaining)for(int j=0;j<75;j++)if(!found[j]&&hits==targets[j]){copy(p.begin(),p.end(),witnesses[j].begin());found[j]=true;remaining--;}
 }while(next_permutation(p.begin(),p.end()));
 assert(total==1814400 && !remaining);
 cout<<"All "<<2*total<<" permutations covered by 75 edges. 75 pairwise disjoint hit-families realized.\n";
 for(int j=0;j<75;j++){for(int v:witnesses[j])cout<<v;cout<<" :";for(int i:families[j])cout<<" "<<i;cout<<"\n";}
}
