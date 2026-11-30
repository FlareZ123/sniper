#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <set>
using namespace std;
using U=uint32_t;
// Color refinement, then canonicalize over unresolved color classes.
U canonical(U m) {
 int a[8]={}; for(int j=1;j<8;++j)for(int i=0;i<j;++i)if(m>>(j*(j-1)/2+i)&1){a[i]|=1<<j;a[j]|=1<<i;}
 array<int,8> c{}, next{};
 for(;;){
  array<array<int,9>,8> sig{};
  for(int i=0;i<8;++i){sig[i][0]=c[i];for(int j=0;j<8;++j)if(a[i]>>j&1)++sig[i][1+c[j]];}
  auto s=sig;sort(s.begin(),s.end());auto end=unique(s.begin(),s.end());
  for(int i=0;i<8;++i)next[i]=lower_bound(s.begin(),end,sig[i])-s.begin();
  if(next==c)break;c=next;
 }
 array<int,8> p{};for(int i=0;i<8;++i)p[i]=i;
 sort(p.begin(),p.end(),[&](int i,int j){return c[i]<c[j]||(c[i]==c[j]&&i<j);});
 U best=~U(0);
 for(;;){U v=0;for(int j=1;j<8;++j)for(int i=0;i<j;++i)if(a[p[i]]>>p[j]&1)v|=U(1)<<(j*(j-1)/2+i);best=min(best,v);
  int hi=8;bool advanced=false;while(hi>0){int lo=hi-1;while(lo>0&&c[p[lo-1]]==c[p[hi-1]])--lo;if(next_permutation(p.begin()+lo,p.begin()+hi)){advanced=true;break;}hi=lo;}if(!advanced)break;
 }
 return best;
}
int main(){U x;set<U> out;int count=0;while(cin>>x){++count;for(U s=1;s<128;++s)out.insert(canonical(x|(s<<21)));}cerr<<count<<" bases, "<<out.size()<<" classes\n";for(U m:out)cout<<m<<'\n';}
