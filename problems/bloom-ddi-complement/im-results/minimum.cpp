// Exhaustive search after fixing a distance-three pair in G and in its complement.
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t;
int n; U allm;array<U,11> a{};
uint64_t total=0,passedDegrees=0,solutions=0,patternCount=0;
vector<pair<int,int>> pairs;
void setedge(int i,int j){a[i]|=1u<<j;a[j]|=1u<<i;}
void flippedge(int i,int j){a[i]^=1u<<j;a[j]^=1u<<i;}
void test(){
 total++;
 int d[11]={},l[11]={},h[11]={},count[11]={};
 for(int i=0;i<n;i++){
  d[i]=__builtin_popcount(a[i]);
  if(d[i]<1||d[i]>n-2||++count[d[i]]>2)return;
 }
 passedDegrees++;
 // A vertex whose degree is unique cannot cause a DDS collision. But its
 // participation in another vertex's distance-3 count must still be counted.
 for(int i=0;i<n;i++)if(count[d[i]]==2){
  for(int j=0;j<n;j++)if(i!=j){
   if(a[i]>>j&1)h[i]+=((a[i]|a[j])==allm);
   else l[i]+=((a[i]&a[j])==0);
  }
  for(int j=0;j<i;j++)if(d[i]==d[j]&&(l[i]==l[j]||h[i]==h[j]))return;
 }
 solutions++;
 if(solutions==1){cout<<"WITNESS "<<n<<"\n";for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(a[i]>>j&1)cout<<i<<" "<<j<<"\n";}
}
void extend(int j,int lo){
 if(j==n){
  patternCount++;
  // Gray code over all edges between the extra vertices.
  test();
  const uint32_t lim=1u<<pairs.size();
  for(uint32_t x=1;x<lim;x++){auto [v,w]=pairs[__builtin_ctz(x)];flippedge(v,w);test();}
  // Final Gray mask has only the last bit set.
  if(!pairs.empty()){auto [v,w]=pairs.back();flippedge(v,w);}
  return;
 }
 // Type t encodes one of 3 allowed adjacencies to {0,1} and {2,3}.
 for(int t=lo;t<9;t++){
  int x=t/3,y=t%3+1;
  for(int i=0;i<2;i++)if(x>>i&1)setedge(i,j);
  for(int i=0;i<2;i++)if(y>>i&1)setedge(i+2,j);
  extend(j+1,t);
  for(int i=0;i<2;i++)if(x>>i&1)flippedge(i,j);
  for(int i=0;i<2;i++)if(y>>i&1)flippedge(i+2,j);
 }
}
int main(int argc,char**argv){
 n=argc>1?stoi(argv[1]):10;if(n<4||n>10)return 2;allm=(1u<<n)-1;
 setedge(0,2);setedge(1,3);setedge(2,3);
 for(int v=4;v<n;v++)for(int w=v+1;w<n;w++)pairs.push_back({v,w});
 extend(4,0);
 cout<<"n="<<n<<" patterns="<<patternCount<<" graphs="<<total<<" degree-filter="<<passedDegrees<<" witnesses="<<solutions<<"\n";
}
