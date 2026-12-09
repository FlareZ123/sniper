#include <array>
#include <tuple>
#include <vector>
#include <set>
#include <map>
#include <algorithm>
#include <iostream>
#include <fstream>
#include <numeric>
#include <cstdint>
using namespace std;
using A=array<int,8>; using W=array<int,4>; using R=pair<int,int>;
const int B[]={30,7,13,25,5,9,6,12,24,4,8,0};
const int O[]={1,2,3,10,14,16,17,18,20,22,26,28};
uint32_t bm=0,dm=0;
uint32_t at(const A &x,bool top){
 array<pair<int,int>,8> z;for(int i=0;i<8;i++)z[i]={x[i],i};sort(z.begin(),z.end());
 int live=0;uint32_t code=1;for(int i=0;i<8;){int j=i;while(j<8&&z[j].first==z[i].first)j++;
 for(int k=i;k<j;k++)if(z[k].second%2==0)live|=1<<(1+z[k].second/2);
 code|=1u<<(live+top);
 for(int k=i;k<j;k++)if(z[k].second%2==1)live&=~(1<<(1+z[k].second/2));
 if(live||(!top))code|=1u<<(live+top);
 i=j;}
 return code;
}
using Seed=tuple<A,A,R>;
map<int,Seed> seeds;
void calc(const A &lo,const A& hi){A sl;for(int i=0;i<8;i++)sl[i]=hi[i]-lo[i];vector<R> ts={{0,1},{1,1}};for(int i=0;i<8;i++)for(int j=0;j<i;j++)if(sl[i]!=sl[j]){int a=lo[j]-lo[i],b=sl[i]-sl[j];if(b<0){a=-a;b=-b;}if(0<a&&a<b){int g=gcd(a,b);ts.emplace_back(a/g,b/g);}}sort(ts.begin(),ts.end(),[](R a,R b){return a.first*b.second<b.first*a.second;});ts.erase(unique(ts.begin(),ts.end()),ts.end());vector<R> t;for(int i=0;i+1<(int)ts.size();i++){t.push_back(ts[i]);int a=ts[i].first*ts[i+1].second+ts[i+1].first*ts[i].second,b=2*ts[i].second*ts[i+1].second,g=gcd(a,b);t.emplace_back(a/g,b/g);}t.push_back(ts.back());
 vector<A> val;vector<uint32_t> c;for(auto u:t){A x;for(int i=0;i<8;i++)x[i]=u.second*lo[i]+u.first*sl[i];val.push_back(x);c.push_back(at(x,false));}
 vector<uint32_t> suf(t.size()+1,0);vector<bool> valid(t.size()+1,true);for(int k=(int)t.size()-1;k>=0;k--){auto x=val[k];array<pair<int,int>,4> a;for(int j=0;j<4;j++)a[j]={x[2*j],x[2*j+1]};sort(a.begin(),a.end());int r=a[0].second;bool ok=true;for(int j=1;j<4;j++){if(a[j].first>r)ok=false;r=max(r,a[j].second);}uint32_t top=((c[k]&~1u)<<1);suf[k]=suf[k+1]|top;valid[k]=valid[k+1]&&ok&&!(top&~dm);}
 uint32_t pre=1;for(int k=0;k<(int)t.size();k++){if(k%2==1)pre|=c[k];if(valid[k]){auto x=val[k];int lm=*min_element(x.begin(),x.end()),rm=*max_element(x.begin(),x.end());bool l=false,r=false;int lh=*min_element(hi.begin(),hi.end()),rh=*max_element(hi.begin(),hi.end());for(int j=0;j<4;j++){if(x[2*j]==lm&&hi[2*j]==lh)l=true;if(x[2*j+1]==rm&&hi[2*j+1]==rh)r=true;}uint32_t out=pre|suf[k];if(l&&r&&(out&bm)==bm&&!(out&~dm)){int q=0;for(int j=0;j<12;j++)if(out>>O[j]&1)q|=1<<j;if(!seeds.count(q))seeds[q]={lo,hi,t[k]};}}
 pre|=c[k];}
}
int main(){for(int b:B){bm|=1u<<b;for(int x=0;x<32;x++)if((x&b)==x)dm|=1u<<x;}vector<W> orders;for(int i=0;i<256;i++){W a;int m=0;for(int j=0;j<4;j++){a[j]=(i>>(2*j))&3;m|=1<<a[j];}if((m&(m+1))==0)orders.push_back(a);}set<A> L,H;
 for(W l:orders)for(W r:orders)for(int gap=0;gap<2;gap++){int k=*max_element(l.begin(),l.end())+gap;A a;for(int j=0;j<4;j++){a[2*j]=l[j];a[2*j+1]=k+r[j];}L.insert(a);}
 for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int x=0;x<2;x++)for(int y=0;y<2;y++)for(int z=0;z<2;z++){
 int l2=(a==2),l3=(a==1),r2=max(l2,l3)+x,l4=r2+1,r3=l4+y,l5=r3+1,r4=l5+z+(b==2),r5=l5+z+(b==1);H.insert({l2,r2,l3,r3,l4,r4,l5,r5});}
 cerr<<orders.size()<<" weak orders "<<L.size()<<" bottom "<<H.size()<<" top\n";
 long tested=0;for(const A&lo:L)for(const A&hi:H){calc(lo,hi);tested++;}
 cerr<<"tested "<<tested<<" seeds "<<seeds.size()<<"\n";ofstream f("c4_seeds_band.txt");for(auto &[q,ab]:seeds){auto [lo,hi,t]=ab;f<<q;for(int a:lo)f<<" "<<a;for(int a:hi)f<<" "<<a;f<<" "<<t.first<<" "<<t.second<<"\n";}
 return tested!=810000||seeds.size()!=609;
}
