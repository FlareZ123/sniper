// Deterministic coefficient certificate verifier. C++17, with assertions enabled.
// Run: g++ -O3 -std=c++17 ternary-fiber-coefficients-agent45.cpp -o check
//      ./check < ternary-fiber-certificates-agent45.txt
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
using U=uint32_t;
constexpr int q=27, mod=26;
int add[27][27],sub[27][27],mul[27][27],lg[27],ex[52],neg[27],pw[120][27];
int n,cnt[3],w[18],res[18],av[18],A[3][18],baseLog,value;
vector<pair<int,int>> powers;
uint64_t nodes=0,good=0;
// Elements encoded a+3b+9c; t^3=-2t-1.
int prod(int x,int y){
  int result=0;
  for(int j=0;j<3;j++){
    int c=y%3;y/=3;
    if(c){int xx=x,rr=result,t=0,k=1;
      for(int h=0;h<3;h++){t+=((rr%3+c*(xx%3))%3)*k;rr/=3;xx/=3;k*=3;}
      result=t;
    }
    int high=x/9;x=(x*3)%27;
    int xx=x,rr=7,t=0,k=1;
    for(int h=0;h<3;h++){t+=((xx%3+3-(high*(rr%3))%3)%3)*k;rr/=3;xx/=3;k*=3;}
    x=t;
  }
  return result;
}
void setup(){
  for(int x=0;x<q;x++)for(int y=0;y<q;y++){
    int a=x,b=y,t=0,k=1;
    for(int i=0;i<3;i++){t+=((a%3+b%3)%3)*k;a/=3;b/=3;k*=3;}
    add[x][y]=t;mul[x][y]=prod(x,y);
  }
  for(int x=0;x<q;x++)for(int y=0;y<q;y++)if(add[x][y]==0)neg[x]=y;
  for(int x=0;x<q;x++)for(int y=0;y<q;y++)sub[x][y]=add[x][neg[y]];
  int c=1;U seen=0;
  for(int j=0;j<mod;j++){
    assert(c>0&&!(seen>>c&1));seen|=1u<<c;
    ex[j]=ex[j+mod]=c;lg[c]=j;c=mul[c][3];
  }
  assert(c==1);lg[0]=-1;
  for(int x=0;x<q;x++){pw[0][x]=1;for(int k=1;k<120;k++)pw[k][x]=mul[pw[k-1][x]][x];}
}
// Log of Vandermonde on increasing field-element codes.
inline int vv(U mask){
  int v=0;
  while(mask){int x=__builtin_ctz(mask);mask&=mask-1;
    U m=mask;while(m){int y=__builtin_ctz(m);m&=m-1;v+=lg[sub[y][x]];}
  }
  return v%mod;
}
void rec(int i,array<U,3> used,array<U,3> mask,int par,int b){
  ++nodes;
  if(i==n){
    int u=add[add[av[n-2]][av[n-1]]][av[0]],v=add[add[av[n-1]][av[0]]][av[1]];
    int ru=res[n-2],rv=res[n-1];
    if(mask[ru]>>u&1)return;
    par^=__builtin_popcount(mask[ru]>>u)&1;mask[ru]|=1u<<u;
    if(mask[rv]>>v&1)return;
    par^=__builtin_popcount(mask[rv]>>v)&1;mask[rv]|=1u<<v;
    for(int k=0;k<3;k++)if(w[k]==w[n-3+k])b+=lg[sub[av[k]][av[n-3+k]]];
    int z=ex[(vv(mask[0])+vv(mask[1])+vv(mask[2])-b%mod-baseLog+2*mod)%mod];
    if(par)z=neg[z];
    ++good;
    for(auto [k,e]:powers){z=mul[z][pw[e][av[k]]];if(!z)break;}
    value=add[value][z];return;
  }
  int c=w[i];U rem=((1u<<cnt[c])-1)^used[c];
  while(rem){
    int x=__builtin_ctz(rem);rem&=rem-1;
    int a=A[c][x],pp=par^(__builtin_popcount(used[c]>>x)&1),t=b;
    auto m=mask;auto uu=used;
    if(i>=2){
      int z=add[add[av[i-2]][av[i-1]]][a],cc=res[i-2];
      if(m[cc]>>z&1)continue;
      pp^=__builtin_popcount(m[cc]>>z)&1;m[cc]|=1u<<z;
    }
    if(i>=3&&w[i]==w[i-3])t+=lg[sub[a][av[i-3]]];
    av[i]=a;uu[c]|=1u<<x;rec(i+1,uu,m,pp,t);
  }
}
int choose2(int k){return k*(k-1)/2;}
int main(){
  setup();
  set<array<int,3>> checked,expected;
  for(int a=10;a<=14;a++)for(int r=1;r<=a;r++)for(int s=1;s<=r;s++){
    int t=a-r-s;if(t<0||t>s||(t==0&&s<=3)||(s==1&&t==1))continue;
    expected.insert({r,s,t});
  }
  string word;int target;uint64_t totalNodes=0,totalGood=0;
  while(cin>>cnt[0]>>cnt[1]>>cnt[2]>>word>>target){
    array<int,3> profile{cnt[0],cnt[1],cnt[2]};
    assert(expected.count(profile)&&checked.insert(profile).second);
    n=cnt[0]+cnt[1]+cnt[2];assert((int)word.size()==n&&(target==1||target==2));
    array<int,3> wc{},rc{};
    for(int i=0;i<n;i++){w[i]=word[i]-'0';assert(w[i]>=0&&w[i]<3);wc[w[i]]++;}
    assert(wc==profile);
    int omitted=0;
    for(int i=0;i<n;i++){res[i]=(w[i]+w[(i+1)%n]+w[(i+2)%n])%3;rc[res[i]]++;omitted+=w[i]==w[(i+3)%n];}
    int d=choose2(cnt[0])+choose2(cnt[1])+choose2(cnt[2]);
    int D=choose2(rc[0])+choose2(rc[1])+choose2(rc[2])-omitted;
    assert(D>=0&&D<=d);baseLog=0;
    for(int c=0;c<3;c++){
      U mask=0;for(int j=0;j<cnt[c];j++){
        assert(bool(cin>>A[c][j]));int a=A[c][j];
        assert(a>=0&&a<q&&(j==0||a>A[c][j-1]));mask|=1u<<a;
      }
      baseLog=(baseLog+vv(mask))%mod;
    }
    powers.clear();int degree=0;
    for(int i=0;i<n;i++){int e;assert(bool(cin>>e));assert(e>=0&&e<120);degree+=e;if(e)powers.push_back({i,e});}
    assert(degree==d-D);
    value=0;nodes=good=0;rec(0,{0,0,0},{0,0,0},0,0);
    assert(value==target);totalNodes+=nodes;totalGood+=good;
    cout<<cnt[0]<<" "<<cnt[1]<<" "<<cnt[2]<<" c="<<value<<" good="<<good<<" nodes="<<nodes<<endl;
  }
  assert(cin.eof()&&checked==expected&&checked.size()==69);
  cout<<"PASS "<<checked.size()<<" profiles, "<<totalGood<<" nonzero terms, "<<totalNodes<<" nodes\n";
}
