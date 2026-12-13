#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=unsigned short;const int U=126;
int pc(int x){return __builtin_popcount((unsigned)x);}int bit(int x){return 1<<x;}
using State=array<int,4>;using View=array<Mask,120>;
struct Candidate{State s;array<int,7>map;View d;};
bool step(int a,int b){for(int i=0;i<7;i++){int n=0;for(int x=0;x<7;x++)if((a&bit(x))&&((U^b)&bit((i-x+7)%7)))n++;if(n>2)return false;}return true;}
View make(const State&s,const array<int,7>&map){int inv[7];for(int i=0;i<7;i++)inv[map[i]]=i;View r{};int j=0;
 for(int i=0;i<5;i++)for(int a=1;a<=6;a++)for(int b=1;b<=6;b++){
  if(i==0&&a!=1||i==4&&b!=1)continue;
  for(int x=0;x<7;x++){
   bool hit=i==0?((U^s[0])&bit((inv[b]-x+7)%7)):i==4?(s[3]&bit((x-inv[a]+7)%7)):(s[i-1]&bit((x-inv[a]+7)%7))&&((U^s[i])&bit((inv[b]-x+7)%7));
   if(hit)r[j]|=bit(map[x]);
  }assert(pc(r[j])<=2);j++;
 }assert(j==120);return r;}
bool pairOK(const View&a,const View&b){for(int i=0;i<120;i++)if(pc(a[i])==2&&pc(b[i])==2&&!(a[i]&b[i]&126))return false;return true;}
int actual(int x,int e){return ((x&126)<<2)|((x&1)?bit((e+2)%3):0);}
bool all3(const View&a,const View&b,const View&c){for(int i=0;i<120;i++){
 int A=actual(a[i],0),B=actual(b[i],1),C=actual(c[i],2);bool ok=false;
 for(int x=0;x<9;x++)for(int y=0;y<9;y++)for(int z=0;z<9;z++)if(!(A&~(bit(x)|bit(y)))&&!(B&~(bit(y)|bit(z)))&&!(C&~(bit(z)|bit(x))))ok=true;
 if(!ok)return false;
 }return true;}
int main(){vector<State>Z,W;for(int a=0;a<128;a+=2)if(pc(a)>=4)for(int b=0;b<128;b+=2)if(step(a,b))for(int c=0;c<128;c+=2)if(step(b,c))for(int d=0;d<128;d+=2)if(pc(d)<=2&&step(c,d)){
 State s={a,b,c,d};if(a==U)Z.push_back(s);if(pc(d)<=1)W.push_back(s);
 }assert(Z.size()==450&&W.size()==3150);array<int,7>p;iota(p.begin(),p.end(),0);auto id=p;vector<Candidate>bank;do{for(auto s:W)bank.push_back({s,p,make(s,p)});}while(next_permutation(p.begin()+2,p.end()));assert(bank.size()==378000);
 long long zero=0,one=0,pairs=0,third=0;
 for(auto s:Z){View a=make(s,id);vector<int>C;for(int i=0;i<(int)bank.size();i++)if(pairOK(a,bank[i].d)){if(pc(bank[i].s[3])==0)zero++;else{one++;C.push_back(i);}}
  for(int i=0;i<(int)C.size();i++)for(int j=i;j<(int)C.size();j++)if(pairOK(bank[C[i]].d,bank[C[j]].d)){pairs++;if(all3(a,bank[C[i]].d,bank[C[j]].d))third++;}
 }cout<<"zero-left "<<Z.size()<<" weak-right "<<W.size()<<" embeddings 120; R0 "<<zero<<" R1 "<<one<<" pairwise triples "<<pairs<<" full triples "<<third<<'\n';assert(zero==0&&one==24&&pairs==36&&third==0);
}
