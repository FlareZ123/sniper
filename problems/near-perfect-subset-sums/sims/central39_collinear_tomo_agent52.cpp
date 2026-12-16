#include <array>
#include <vector>
#include <unordered_map>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdint>
using namespace std;
using U=__uint128_t;using V=array<int,25>;using Row=array<int,5>;
struct Hash{size_t operator()(U x)const{return uint64_t(x)^(uint64_t(x>>64)*0x9e3779b97f4a7c15ULL);}};
U rep(int d){U x=0;for(int i=0;i<25;i++)x|=U(d)<<(4*i);return x;}
const U threes=rep(3),eights=rep(8);
U reduce(U x){U t=((x+threes)&eights)>>3;return x-5*t;}
U add(U x,U y){return reduce(x+y);}
U encode(const V& a){U x=0;for(int i=0;i<25;i++)x|=U(a[i]%5)<<(4*i);return x;}
struct Line{V a;U key;};
vector<Row> rows[2][4];
int main(int argc,char**argv){int mode=argc>1?atoi(argv[1]):0;int t,B;Row b;
 while(cin>>t>>B>>b[0]>>b[1]>>b[2]>>b[3]>>b[4])rows[B==31][t].push_back(b);
 for(int bit=0;bit<2;bit++){if(mode&&mode!=(bit?31:15))continue;B=bit?31:15;vector<Line>L[6];
 for(int f=0;f<6;f++)for(auto r:rows[bit][f==5?1:3]){V a;for(int x=0;x<5;x++)for(int y=0;y<5;y++)a[5*x+y]=r[f==5?y:(x+f*y)%5];L[f].push_back({a,encode(a)});}
 unordered_map<U,vector<uint32_t>,Hash> left;left.reserve(100000);for(unsigned i=0;i<L[0].size();i++)for(unsigned j=0;j<L[1].size();j++){U key=add(L[0][i].key,L[1][j].key);for(unsigned k=0;k<L[2].size();k++)left[add(key,L[2][k].key)].push_back(i|(j<<7)|(k<<14));}
 vector<V> maps;for(int u:{1,4})for(int c=0;c<5;c++)for(int d=1;d<5;d++){V a;for(int x=0;x<5;x++)for(int y=0;y<5;y++)a[5*x+y]=5*((u*x+c*y+(u==1?0:2))%5)+(d*y)%5;maps.push_back(a);}
 assert(maps.size()==40);uint64_t matches=0,feas=0,reps=0,orbitsum=0;uint64_t orbitdist[41]={};U target=rep(B%5+5);
 for(unsigned i=0;i<L[3].size();i++)for(unsigned j=0;j<L[4].size();j++){U key=add(L[3][i].key,L[4][j].key);for(unsigned k=0;k<L[5].size();k++){
  auto it=left.find(reduce(target-add(key,L[5][k].key)));if(it==left.end())continue;
  V z;for(int p=0;p<25;p++)z[p]=L[3][i].a[p]+L[4][j].a[p]+L[5][k].a[p]-B;
  for(uint32_t q:it->second){matches++;const V&a=L[0][q&127].a,&b=L[1][(q>>7)&127].a,&c=L[2][q>>14].a;V v;bool ok=true;
   for(int p=0;p<25;p++){int n=a[p]+b[p]+c[p]+z[p];assert(n%5==0);if(n<0||n>5*(3+(p%5==0&&p/5<=2))){ok=false;break;}v[p]=n/5;}
   if(!ok)continue;feas++;int stabilizer=0;
   for(auto m:maps){int cmp=0;for(int p=0;p<25;p++)if(v[m[p]]!=v[p]){cmp=v[m[p]]-v[p];break;}if(cmp<0){ok=false;break;}stabilizer+=cmp==0;}
   if(!ok)continue;assert(stabilizer&&40%stabilizer==0);int orbit=40/stabilizer;orbitsum+=orbit;reps++;orbitdist[orbit]++;
   cout<<"REP "<<B<<" "<<orbit;for(int x:v)cout<<" "<<x;cout<<"\n";
  }
 }}
 assert(orbitsum==feas);cerr<<B<<" keys "<<left.size()<<" congruence matches "<<matches<<" feasible "<<feas<<" reps "<<reps<<" orbitdist";for(int i=1;i<=40;i++)if(orbitdist[i])cerr<<" "<<i<<":"<<orbitdist[i];cerr<<"\n";
 }
}
