// Exact-cover refutation-tree generator for 4..9-hit IRDCS instances.
// Build: g++ -std=c++17 -O3 -Wall -Wextra -pedantic finite_irdcs_cert_agent38.cpp -o finite_irdcs_cert
// Run: ./finite_irdcs_cert 108 109 ... 120; then gzip -9 irdcs-*.irx
#include <algorithm>
#include <cstdint>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
struct Row { int d,a,k; int points[10]{}; uint64_t mask[4]{}; };
static int n; static vector<Row> rows; static vector<vector<int>> by_point;
static vector<char> used_modulus; static uint64_t covered[4]{};
static uint64_t nodes=0; static ofstream out;
static void put8(uint8_t x){out.put(static_cast<char>(x));}
static void put16(uint16_t x){put8(x&255);put8(x>>8);}
static void put64(uint64_t x){for(int i=0;i<8;++i)put8((x>>(8*i))&255);}
static bool search(int left){
 ++nodes;
 if(left==0){put8(0);put16(0);return true;}
 int chosen=-1; vector<int> candidates;
 for(int x=1;x<=n;++x){
  if((covered[(x-1)/64]>>((x-1)%64))&1ULL)continue;
  vector<int> available;
  for(int id:bypoint[x]){
   const Row&r=rows[id];if(used_modulus[r.d])continue;
   bool disjoint=true;for(int w=0;w<4;++w)if(covered[w]&r.mask[w]){disjoint=false;break;}
   if(disjoint)available.push_back(id);
  }
  if(available.empty()){chosen=x;candidates.clear();break;}
  if(chosen<0||available.size()<candidates.size()){chosen=x;candidates.swap(available);if(candidates.size()==1)break;}
 }
 sort(candidates.begin(),candidates.end(),[](int i,int j){const Row&a=rows[i],&b=rows[j];if(a.k!=b.k)return a.k>b.k;if(a.d!=b.d)return a.d<b.d;return a.a<b.a;});
 put8(static_cast<uint8_t>(chosen));put16(static_cast<uint16_t>(candidates.size()));
 for(int id:candidates){
  put16(static_cast<uint16_t>(id));const Row&r=rows[id];used_modulus[r.d]=1;
  for(int w=0;w<4;++w)covered[w]|=r.mask[w];
  bool found=search(left-r.k);
  for(int w=0;w<4;++w)covered[w]&=~r.mask[w];
  used_modulus[r.d]=0;if(found)return true;
 }
 return false;
}
int main(int argc,char**argv){
 if(argc<2){cerr<<"usage: finite_irdcs_cert N [N ...]\n";return 2;}
 for(int arg=1;arg<argc;++arg){
  n=stoi(argv[arg]);if(n<1||n>256){cerr<<"N must be in [1,256]\n";return 2;}
  rows.clear();bypoint.assign(n+1,{});used_modulus.assign(n+1,0);fill(begin(covered),end(covered),0);nodes=0;
  for(int d=2;d<=n;++d)for(int a=1;a<=d;++a){
   Row r{};r.d=d;r.a=a;for(int x=a;x<=n;x+=d)r.points[r.k++]=x;
   if(r.k<4||r.k>9)continue;int id=static_cast<int>(rows.size());
   for(int j=0;j<r.k;++j){int x=r.points[j];r.mask[(x-1)/64]|=1ULL<<((x-1)%64);bypoint[x].push_back(id);}
   rows.push_back(r);
  }
  string path="irdcs-"+to_string(n)+".irx";out.open(path,ios::binary|ios::trunc);if(!out)return 2;
  out.write("IRX1",4);put16(static_cast<uint16_t>(n));put16(static_cast<uint16_t>(rows.size()));
  streampos cp=out.tellp();put64(0);bool sat=search(n);streampos ep=out.tellp();
  out.seekp(cp);put64(nodes);out.seekp(ep);out.close();
  cerr<<"n="<<n<<" "<<(sat?"SAT":"UNSAT")<<" eligible_rows="<<rows.size()<<" tree_nodes="<<nodes<<" tree_bytes="<<filesystem::file_size(path)<<"\n";
  if(sat)return 1;
 }
 return 0;
}
