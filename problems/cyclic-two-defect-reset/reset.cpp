#include <array>
#include <vector>
#include <iostream>
#include <map>
#include <algorithm>
#include <cassert>
using namespace std;
#ifndef NN
#define NN 16
#endif
constexpr int n=NN,F=(1<<n)-1;
int d[1<<n],q[1<<n];
int threshold(int b,int c,int e){
 fill(d,d+(1<<n),-1);int h=0,t=0;
 for(int i=0;i<n;++i){q[t++]=1<<i;d[1<<i]=0;}
 auto add=[&](int s,int z){if(s&&d[s]<0){d[s]=z;q[t++]=s;}};
 while(h<t){int s=q[h++],z=d[s]+1;if(s==F)return d[s];
 add((s>>1)|((s&1)<<(n-1)),z);
 for(auto [x,y]:{pair{0,b},pair{c,e}}){if(s&(1<<x))continue;if(s&(1<<y)){add(s,z);add(s|(1<<x),z);add((s^(1<<y))|(1<<x),z);}else add(s,z);}
 }return -1;
}
int main(){map<int,int> hist;int best=-1;vector<array<int,3>> witness;for(int b=1;b<n;b++)for(int c=0;c<n;c++)for(int e=0;e<n;e++)if(c!=e&&!(c==0&&e==b)){int v=threshold(b,c,e);++hist[v];if(v>best){best=v;witness.clear();}if(v==best)witness.push_back({b,c,e});}for(auto [k,v]:hist)cout<<k<<" "<<v<<"\n";cout<<"best "<<best<<" count "<<witness.size()<<"\n";for(auto a:witness)cout<<a[0]<<" "<<a[1]<<" "<<a[2]<<"\n";if(n==16){assert(hist[-1]==777&&best==196&&witness.size()==2);assert((witness[0]==array<int,3>{3,1,4}));assert((witness[1]==array<int,3>{3,15,2}));}}
