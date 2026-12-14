// Exact-cover refutation-tree generator for 4..9-hit IRDCS instances.
// Build: g++ -std=c++17 -O3 -Wall -Wextra -pedantic finite_irdcs_cert_agent38.cpp -o finite_irdcs_cert
// Run from a scratch directory: /path/to/finite_irdcs_cert 108 109 ... 130
// Each run writes irdcs-N.irx; gzip -n -9 for reproducible compressed trees.
#include <algorithm>
#include <cstdint>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
struct Row { int d,a,k; int points[10]{}; };
static int n;
static vector<Row> rows;
static vector<vector<int>> by_point,by_modulus;
static vector<char> active,covered;
static uint64_t nodes=0;
static ofstream out;
static void put8(uint8_t x){out.put(static_cast<char>(x));}
static void put16(uint16_t x){put8(x&255);put8(x>>8);}
static void put64(uint64_t x){for(int i=0;i<8;++i)put8((x>>(8*i))&255);}
static bool search(int left){
 ++nodes;
 if(left==0){put8(0);put16(0);return true;}
 int chosen=-1,best=INT32_MAX;
 vector<int> candidates;
 for(int x=1;x<=n;++x)if(!covered[x]){
  int count=0;for(int id:by_point[x])if(active[id])++count;
  if(count<best){
   best=count;chosen=x;
   if(count==0)break;
   if(count==1){for(int id:by_point[x])if(active[id])candidates.push_back(id);break;}
  }
 }
 if(best>0&&candidates.empty())for(int id:by_point[chosen])if(active[id])candidates.push_back(id);
 sort(candidates.begin(),candidates.end(),[](int i,int j){
  const Row&a=rows[i],&b=rows[j];
  if(a.k!=b.k)return a.k>b.k;
  if(a.d!=b.d)return a.d<b.d;
  return a.a<b.a;
 });
 put8(static_cast<uint8_t>(chosen));
 put16(static_cast<uint16_t>(candidates.size()));
 for(int id:candidates){
  put16(static_cast<uint16_t>(id));
  const Row&r=rows[id];
  vector<int> changed;
  auto deactivate=[&](int z){if(active[z]){active[z]=0;changed.push_back(z);}};
  for(int z:by_modulus[r.d])deactivate(z);
  for(int j=0;j<r.k;++j){
   int x=r.points[j];covered[x]=1;
   for(int z:by_point[x])deactivate(z);
  }
  bool found=search(left-r.k);
  for(int j=0;j<r.k;++j)covered[r.points[j]]=0;
  for(int z:changed)active[z]=1;
  if(found)return true;
 }
 return false;
}
int main(int argc,char**argv){
 if(argc<2){cerr<<"usage: finite_irdcs_cert N [N ...]\n";return 2;}
 for(int arg=1;arg<argc;++arg){
  n=stoi(argv[arg]);
  if(n<1||n>256){cerr<<"N must be in [1,256]\n";return 2;}
  rows.clear();by_point.assign(n+1,{});by_modulus.assign(n+1,{});
  covered.assign(n+1,0);nodes=0;
  for(int d=2;d<=n;++d)for(int a=1;a<=d;++a){
   Row r{};r.d=d;r.a=a;
   for(int x=a;x<=n;x+=d){if(r.k<10)r.points[r.k]=x;++r.k;}
   if(r.k<4||r.k>9)continue;
   int id=static_cast<int>(rows.size());rows.push_back(r);by_modulus[d].push_back(id);
   for(int j=0;j<r.k;++j)by_point[r.points[j]].push_back(id);
  }
  active.assign(rows.size(),1);
  string path="irdcs-"+to_string(n)+".irx";
  out.open(path,ios::binary|ios::trunc);if(!out)return 2;
  out.write("IRX1",4);put16(static_cast<uint16_t>(n));
  put16(static_cast<uint16_t>(rows.size()));
  streampos cp=out.tellp();put64(0);
  bool sat=search(n);streampos ep=out.tellp();
  out.seekp(cp);put64(nodes);out.seekp(ep);out.close();
  cerr<<"n="<<n<<" "<<(sat?"SAT":"UNSAT")
      <<" eligible_rows="<<rows.size()<<" tree_nodes="<<nodes
      <<" tree_bytes="<<filesystem::file_size(path)<<"\n";
  if(sat)return 1;
 }
 return 0;
}
