#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using U=uint32_t;using Q=uint64_t;
constexpr int N=128;
int pc(U x){return __builtin_popcount(x);}constexpr int G[7]={3,5,7,8,10,12,14};
struct Row{
 array<Q,2>a{},b{};
 void set(int j,int x){if(x==1)a[j/64]|=Q(1)<<(j%64);if(x==2)b[j/64]|=Q(1)<<(j%64);}
 int at(int j)const{Q m=Q(1)<<(j%64);return a[j/64]&m?1:b[j/64]&m?2:0;}
 int pivot()const{for(int j=0;j<2;j++){Q s=a[j]|b[j];if(s)return 64*j+__builtin_ctzll(s);}return N;}
 void neg(){swap(a,b);}
 void add(const Row&r){for(int j=0;j<2;j++){Q c=(a[j]&~(r.a[j]|r.b[j]))|(~(a[j]|b[j])&r.a[j])|(b[j]&r.b[j]);Q d=(b[j]&~(r.a[j]|r.b[j]))|(~(a[j]|b[j])&r.b[j])|(a[j]&r.a[j]);a[j]=c;b[j]=d;}}
 void sub(Row r){r.neg();add(r);}
};
struct Basis{array<Row,N> rows{};array<bool,N> used{};int rank=0;
 void insert(Row r){for(int j=r.pivot();j<N;j=r.pivot()){if(!used[j]){if(r.at(j)==2)r.neg();rows[j]=r;used[j]=true;rank++;return;}if(r.at(j)==1)r.sub(rows[j]);else r.add(rows[j]);}}
 bool contains(Row r)const{for(int j=r.pivot();j<N;j=r.pivot()){if(!used[j])return false;if(r.at(j)==1)r.sub(rows[j]);else r.add(rows[j]);}return true;}
};
int add(int x,int y,int r){int z=0,m=1;for(int i=0;i<r;i++,m*=3,x/=3,y/=3)z+=m*((x%3+y%3)%3);return z;}
int neg(int x,int r){return add(x,x,r);}
int coef(int s,int d){return d==0?(1-s*s+9)%3:d==1?2*s%3:2;}
int power3(int r){int z=1;while(r--)z*=3;return z;}
struct P{
 int r,n,nv=0;vector<int>deg;array<vector<Row>,16> rows;Row rhs[2];map<array<int,16>,bool> memo[2];
 P(int r_,const array<int,7>&ys):r(r_),n(power3(r)),deg(n){
  vector<vector<bool>>S(16,vector<bool>(n));int Y=0;
  for(int m=0;m<128;m++){int g=0,z=0;for(int i=0;i<7;i++)if(m>>i&1){g^=G[i];z=add(z,ys[i],r);}S[g][neg(z,r)]=true;if(m==127)Y=neg(z,r);}
  for(int j=0;j<n;j++){int t=j;while(t){deg[j]+=t%3;t/=3;}}
  for(auto &v:rows)v.resize(n);
  for(int g=0;g<16;g++)for(int s=0;s<n;s++)if(S[g][s]){int k=nv++;assert(k<N);
   for(int j=0;j<n;j++){int c=1,u=s,v=j;for(int i=0;i<r;i++,u/=3,v/=3)c=c*coef(u%3,v%3)%3;if(!c)continue;for(int a=0;a<16;a++)rows[a][j].set(k,pc(a&g)%2?3-c:c);}
   if(g==0&&s==0)rhs[0].set(k,1),rhs[1].set(k,1);
   if(g==1&&s==Y)rhs[0].set(k,1),rhs[1].set(k,2);
  }
 }
 bool cert(const vector<int>&types,int signs){int t=types.size(),par=(9-t)&1;array<int,16>caps{};
  for(int a=0;a<16;a++){int d=100;for(int b=0;b<2;b++){int v=9-t+b+(b^(a&1));for(int i=0;i<t;i++){int g=types[i],u=(pc(a&(g&15))&1)^(b&(g>>4));v+=2*(u^((signs>>i)&1));}d=min(d,v);}caps[a]=d-2*(5-r)-1;}
  auto it=memo[par].find(caps);if(it!=memo[par].end())return it->second;
  Basis B;
  for(int a=0;a<16;a++)for(int j=0;j<n;j++)if(deg[j]>caps[a]){B.insert(rows[a][j]);if(B.rank==nv){memo[par][caps]=false;return false;}}
  bool ret=!B.contains(rhs[par]);memo[par][caps]=ret;return ret;
 }
 bool any(const vector<int>&types){for(int s=0;s<(1<<(int)types.size());s++)if(cert(types,s))return true;return false;}
};
int main(int argc,char**argv){int maxpairs=argc>1?atoi(argv[1]):2;assert(maxpairs>=0&&maxpairs<=3);int rank,orb,idx=0;array<int,7>ys;U allowed=~0xaa55u;long long count[6][8]{};
 while(cin>>rank>>orb){for(int&i:ys)cin>>i;P p(rank,ys);++idx;bool z=p.any({});count[rank][0]++;count[rank][1]+=z;U good=allowed;vector<pair<int,int>> two;vector<array<int,3>>three;
  if(!z&&maxpairs>=1){for(int g=1;g<32;g++)if(good>>g&1)if(p.any({g}))good^=1u<<g;
   count[rank][2]+=good!=allowed;count[rank][3]+=good==0;count[rank][4]+=(good&0xffffu)==0;
  }
  if(!z&&maxpairs>=2){for(int g=1;g<32;g++)if(good>>g&1)for(int h=g;h<32;h++)if(good>>h&1)if(p.any({g,h}))two.emplace_back(g,h);count[rank][5]+=!two.empty();}
  if(!z&&maxpairs>=3){auto bad=[&](int g,int h){return binary_search(two.begin(),two.end(),make_pair(g,h));};for(int g=1;g<32;g++)if(good>>g&1)for(int h=g;h<32;h++)if((good>>h&1)&&!bad(g,h))for(int j=h;j<32;j++)if((good>>j&1)&&!bad(g,j)&&!bad(h,j))if(p.any({g,h,j}))three.push_back({g,h,j});count[rank][6]+=!three.empty();}
  cout<<idx<<" rank "<<rank<<" orbit "<<orb<<" labels";for(int y:ys)cout<<" "<<y;cout<<" nv "<<p.nv<<" zero "<<z<<" allowed "<<hex<<good<<dec<<" two "<<two.size()<<" three "<<three.size();for(auto[g,h]:two)cout<<" "<<g<<","<<h;for(auto a:three)cout<<" "<<a[0]<<","<<a[1]<<","<<a[2];cout<<endl;
 }
 for(int r=3;r<=5;r++){cerr<<"rank "<<r;for(int i=0;i<7;i++)cerr<<" "<<count[r][i];cerr<<"\n";}
 if(maxpairs>=2){assert(count[3][0]==111&&count[4][0]==294&&count[5][0]==111);
 assert(!count[3][1]&&!count[4][1]&&!count[5][1]);
 assert(count[3][2]==109&&count[4][2]==251&&count[5][2]==57);
 assert(count[3][4]==31&&count[4][4]==1&&count[5][4]==0);
 assert(count[3][5]==61&&count[4][5]==153&&count[5][5]==22);}
}
