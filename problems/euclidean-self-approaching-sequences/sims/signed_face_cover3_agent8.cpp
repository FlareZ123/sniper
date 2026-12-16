// Exact finite cover certificate for three-dimensional maximum-norm Voronoi balance.
// g++ -std=c++17 -O3 signed_face_cover3_agent8.cpp -o cover && ./cover
#include <array>
#include <cassert>
#include <functional>
#include <iostream>
#include <vector>
using namespace std;
using Face=array<int,3>;
using Coverage=array<int,26>;
int main(){
 vector<Face> fs;
 for(int k=1;k<=3;k++) for(int x=-1;x<=1;x++) for(int y=-1;y<=1;y++) for(int z=-1;z<=1;z++)
  if((x!=0)+(y!=0)+(z!=0)==k) fs.push_back({x,y,z});
 assert(fs.size()==26);
 int support[26]={},negative[26]={},cap[26]={},hit[8]={};
 bool contained[26][26]={}; vector<pair<int,int>> antipodes;
 for(int m=1;m<8;m++) for(int t=1;t<8;t++) if(t&m) hit[m]|=1<<t;
 for(int i=0;i<26;i++){
  for(int p=0;p<3;p++){
   if(fs[i][p]) support[i]|=1<<p;
   if(fs[i][p]<0) negative[i]|=1<<p;
  }
  for(int t=1;t<8;t++) if(!(t&~support[i])) cap[i]|=1<<t;
  for(int j=0;j<26;j++){
   contained[i][j]=true;
   for(int p=0;p<3;p++) if(fs[i][p]&&fs[i][p]!=fs[j][p]) contained[i][j]=false;
  }
  if(i>=6&&i<18) for(int j=6;j<i;j++)
   if(fs[j][0]==-fs[i][0]&&fs[j][1]==-fs[i][1]&&fs[j][2]==-fs[i][2]) antipodes.push_back({j,i});
 }
 assert(antipodes.size()==6);
 auto add=[&](Coverage& c,int i,int set){for(int j=i;j<26;j++) if(contained[i][j]) c[j]|=set;};
 long checked=0,hard=0; array<long,27> hist{};
 // All axis presence masks, all five states of each support-two antipodal pair.
 // All eight full faces included in the conservative cover requirement.
 for(int a=0;a<64;a++) for(int b=0;b<15625;b++){
  int present=a|(((1<<8)-1)<<18),minor=0,v=b;
  for(auto [i,j]:antipodes){
   int state=v%5; v/=5;
   if(state==1) present|=1<<i;
   if(state==2) present|=1<<j;
   if(state>=3){present|=(1<<i)|(1<<j); minor|=1<<(state==3?i:j);}
  }
  Coverage c{}; int cost=0;
  for(int i=0;i<26;i++) if(present>>i&1){
   int needed=cap[i]&~c[i]; if(!needed) continue;
   int set=cap[i];
   if(minor>>i&1) set=hit[support[i]];
   else for(int p=0;p<3;p++) if((negative[i]>>p&1)&&!(needed&~hit[1<<p])){set=hit[1<<p];break;}
   add(c,i,set); cost++;
   assert(!(cap[i]&~c[i]));
  }
  for(int i=0;i<26;i++) if(present>>i&1) assert(!(cap[i]&~c[i]));
  hist[cost]++; checked++;
  if(cost<=16) continue;
  hard++;
  // In the rare harder cases, keep all axis covers and exhaust subsets of the
  // actual pair-face covers. Each axis is required, and its negative clock
  // comparison dominates its cap. An antipodal enhancement dominates the cap
  // and every single-coordinate enhancement of that pair face.
  Coverage base{}; int axis_cost=0;
  for(int i=0;i<6;i++) if(present>>i&1){
   add(base,i,negative[i]?hit[negative[i]]:cap[i]); axis_cost++;
  }
  vector<int> ps; vector<vector<pair<int,int>>> choices;
  for(int i=6;i<18;i++) if(present>>i&1){
   vector<int> singles;
   if(minor>>i&1) singles={hit[support[i]]};
   else{
    singles.push_back(cap[i]);
    for(int p=0;p<3;p++) if(negative[i]>>p&1) singles.push_back(hit[1<<p]);
   }
   vector<pair<int,int>> opts;
   for(int s=0;s<(1<<(int)singles.size());s++){
    int set=0,k=0; for(int j=0;j<(int)singles.size();j++) if(s>>j&1){set|=singles[j];k++;}
    if(!(cap[i]&~(base[i]|set))) opts.push_back({set,k});
   }
   assert(!opts.empty()); ps.push_back(i); choices.push_back(opts);
  }
  function<bool(int,int,Coverage)> search=[&](int i,int k,Coverage now){
   if(k>16) return false;
   if(i==(int)ps.size()){
    // One full-face cap for each full face not yet covered.
    for(int j=18;j<26;j++) if(cap[j]&~now[j]) {add(now,j,cap[j]); k++;}
    if(k>16) return false;
    for(int j=0;j<26;j++) if(present>>j&1) assert(!(cap[j]&~now[j]));
    return true;
   }
   for(auto [set,cost]:choices[i]){auto next=now;add(next,ps[i],set);if(search(i+1,k+cost,next))return true;}
   return false;
  };
  if(!search(0,axis_cost,base)){cerr<<"FAIL a="<<a<<" b="<<b<<"\n";return 1;}
 }
 assert(checked==1000000); assert(hard==14);
 cout<<"PASS "<<checked<<" configurations; "<<hard<<" exact refinements; cover <=16\n";
 for(int i=0;i<=26;i++) if(hist[i]) cout<<i<<" "<<hist[i]<<"\n";
}
