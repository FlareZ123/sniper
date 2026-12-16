// Enumerate all unlabeled Boolean downsets on six coordinates (one rep/orbit).
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using U=uint64_t;
std::vector<U> ideals(int n){
 if(!n)return {0,1};
 auto D=ideals(n-1);std::vector<U>A;
 int shift=1<<(n-1);
 for(U x:D)for(U y:D)if((x&y)==y)A.push_back(x|(y<<shift));
 return A;
}
std::vector<int> sjt(int n){
 std::vector<int> p(n),dir(n,-1),sw;std::iota(p.begin(),p.end(),0);
 while(true){
  int x=-1,i=-1;
  for(int j=0;j<n;j++){int k=j+dir[p[j]];if(k>=0&&k<n&&p[k]<p[j]&&p[j]>x)x=p[j],i=j;}
  if(i<0)break;
  int j=i+dir[x];sw.push_back(std::min(i,j));std::swap(p[i],p[j]);
  for(int y=x+1;y<n;y++)dir[y]*=-1;
 }
 return sw;
}
int main(){
 auto D=ideals(6);assert(D.size()==7828354);std::sort(D.begin(),D.end());
 assert(std::adjacent_find(D.begin(),D.end())==D.end());
 std::vector<bool>seen(D.size());auto sw=sjt(6);assert(sw.size()==719);
 U a[5]={},b[5]={};for(int i=0;i<5;i++)for(int x=0;x<64;x++){
  if((x&(1<<i)) && !(x&(1<<(i+1))))a[i]|=U(1)<<x;
  if(!(x&(1<<i)) && (x&(1<<(i+1))))b[i]|=U(1)<<x;
 }
 size_t n=0,covered=0;
 for(size_t i=0;i<D.size();i++)if(!seen[i]){
  U x=D[i];seen[i]=true;covered++;n++;std::cout<<x<<'\n';
  for(int j:sw){int z=1<<j;x=(x&~(a[j]|b[j]))|((x&a[j])<<z)|((x&b[j])>>z);
   auto it=std::lower_bound(D.begin(),D.end(),x);assert(it!=D.end()&&*it==x);
   auto k=it-D.begin();if(!seen[k])seen[k]=true,covered++;
  }
 }
 assert(covered==D.size());assert(n==16353);
 std::cerr<<"labelled="<<D.size()<<" orbits="<<n<<" covered="<<covered<<"\n";
}
