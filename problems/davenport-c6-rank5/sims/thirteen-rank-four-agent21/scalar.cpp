#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t;
struct Vec{U one=0,two=0;void add(Vec b){U a=one,c=two,z=~(a|c),w=~(b.one|b.two);one=(a&w)|(z&b.one)|(c&b.two);two=(c&w)|(z&b.two)|(a&b.one);}void neg(){swap(one,two);}int get(int k){return (one>>k&1)?1:(two>>k&1)?2:0;}};
int main(){U Olist[]={0x000355a8,0x00035ff8,0x000f1770,0x000f33c2,0x000f3ff2,0x000f77e0,0x00173f7c,0x00173f8c,0x00177e0e,0x0017ff16,0x0017ff80,0x003f3ffe,0x003f5f34,0x003f5ff8,0x003fff02,0x003fff58,0x00ffff0e,0x011f2ffc,0x011f37d8,0x011f67ee,0x011f7ff6,0x011fe3fc,0x011feff0,0x017f7f3c,0x017fbf56,0x017fbffc,0x033f5ff4,0x035f77bc,0x035ff6fe,0x035ffff8,0x03ffff3e,0x03ffff58,0x077f7ff6,0x077feff0,0x0ffffffe,0x17ffffbc};
 int caseid=0;long long expect[5]={0,3,1,0,8};for(U O:Olist){int n=__builtin_popcount(O);if(n!=13)continue;vector<int> g;for(int i=1;i<32;i++)if(O>>i&1)g.push_back(i);U all=(1u<<n)-1;vector<U> masks;for(U m=1;m<all;m++){int b=0;for(int i=0;i<n;i++)if(m>>i&1)b^=g[i];if(!b&&(m&1)==0)masks.push_back(m);}assert(masks.size()==127);
 int z[13]={};long long count=0,surv=0;array<long long,14> hist{};int example[13]={};Vec example_b[13];
 auto test=[&](){count++;U p1=0,p2=0;for(int i=0;i<n;i++){if(z[i]==1)p1|=1u<<i;if(z[i]==2)p2|=1u<<i;}Vec bas[13]{};auto insert=[&](Vec v){for(int i=0;i<n;i++)if(int x=v.get(i)){if(!(bas[i].one|bas[i].two)){if(x==2)v.neg();bas[i]=v;return true;}Vec w=bas[i];if(x==1)w.neg();v.add(w);}return v.get(n)==0;};assert(insert({all,1u<<n}));for(U m:masks){if((__builtin_popcount(m&p1)+2*__builtin_popcount(m&p2))%3)continue;if(!insert({m|(1u<<n),0}))return;}surv++;cout<<hex<<O<<dec<<" z";for(int i=0;i<n;i++)cout<<' '<<g[i]<<':'<<z[i];cout<<endl;int r=0;for(auto v:bas)if(v.one|v.two)r++;hist[r]++;if(surv==1){for(int i=0;i<n;i++){example[i]=z[i];example_b[i]=bas[i];}}};
 auto dfs=[&](auto&&self,int d,int s,bool nz)->void{if(d==n-1){z[d]=(3-s)%3;if(nz||!z[d])test();return;}for(int x=0;x<3;x++){if(!nz&&x==2)continue;z[d]=x;self(self,d+1,(s+x)%3,nz||x);}};dfs(dfs,0,0,false);
 assert(count==265721&&surv==expect[caseid++]&&hist[8]==surv);cout<<hex<<O<<dec<<" tested "<<count<<" survivors "<<surv<<" ranks";for(int r=0;r<=n;r++)if(hist[r])cout<<' '<<r<<':'<<hist[r];cout<<" example";for(int i=0;i<n;i++)cout<<' '<<example[i];cout<<endl;
 }assert(caseid==5);
}
