// Finite graded-algebra and affine-plane lemmas for the exponent-nine reduction.
// g++ -O3 -std=c++17 ExponentNine53Algebra.cpp -o e9algebra && ./e9algebra
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
namespace Affine {
using U=uint32_t;
vector<U> planes;U low[27][3],high[27][3];
U sh(U B,int x){int str=1;for(int i=0;i<3;i++,str*=3){int a=x/str%3;if(a)B=((B&low[x][i])<<(a*str))|((B&high[x][i])>>((3-a)*str));}return B;}
bool full(U b){if(__builtin_popcount(b)<9)return false;for(U h:planes)if((b&h)==h)return true;return false;}
bool good(const vector<int>& s){assert(s.size()<=8);array<U,9> dp{};dp[0]=1;int k=0;for(int x:s){++k;for(int j=k;j>=1;j--){dp[j]|=sh(dp[j-1],x);if(full(dp[j]))return true;}}return false;}
vector<int> s,t;array<int,27> cnt{};uint64_t nodes[10];int mx,limit,points;bool found;
bool check8(int at,int k){if(k==0)return good(t);if((int)s.size()-at<k)return false;for(int j=at;j+k<=(int)s.size();j++){if(j>at&&s[j]==s[j-1])continue;t.push_back(s[j]);if(check8(j+1,k-1))return true;t.pop_back();}return false;}
bool has_plane(){if(s.size()<=8)return good(s);t.clear();return check8(0,8);}
void dfs(int start){if(found)return;int n=s.size();nodes[n]++;if(has_plane())return;mx=max(mx,n);if(n==limit){found=true;return;}for(int x=start;x<points;x++)if(cnt[x]<2){++cnt[x];s.push_back(x);dfs(x);s.pop_back();--cnt[x];if(found)return;}}
void run(){for(int x=0;x<27;x++){int str=1;for(int i=0;i<3;i++,str*=3){int a=x/str%3;for(int y=0;y<27;y++)if(y/str%3<3-a)low[x][i]|=1u<<y;else high[x][i]|=1u<<y;}}
 set<U> ps;for(int c=1;c<27;c++)for(int k=0;k<3;k++){U b=0;for(int x=0;x<27;x++){int z=0;for(int i=1;i<=9;i*=3)z+=(c/i%3)*(x/i%3);if(z%3==k)b|=1u<<x;}ps.insert(b);}planes.assign(ps.begin(),ps.end());assert(planes.size()==39);
 for(int rank:{2,3}){s={0,1,3};if(rank==3)s.push_back(9);points=rank==2?9:27;limit=rank==2?8:9;cnt.fill(0);fill(begin(nodes),end(nodes),0);mx=0;found=false;for(int x:s)cnt[x]++;dfs(0);assert(!found&&mx==limit-1);cout<<"affine rank "<<rank<<" max bad "<<mx<<" nodes";for(int n=rank+1;n<=limit;n++)cout<<" "<<nodes[n];cout<<endl;}
}
}
namespace PrimeTop {
constexpr int N=1594323; // 3^13
vector<array<int,3>> lines;array<int,13> pw;vector<uint8_t> good(N),sz(N);int top=0;
void dfs(int i,int rem,int id,array<int,27> poly){if(i==13){if(rem==0&&poly[26]){good[id]=1;top++;}return;}dfs(i+1,rem,id,poly);for(int k=1;k<=2&&k<=rem;k++){array<int,27> q{};for(int x=0;x<27;x++)if(poly[x])for(int j=0;j<3;j++){int s=j==0?1:j==1?3:9;if(x/s%3<2)q[x+s]=(q[x+s]+poly[x]*lines[i][j])%3;}poly=q;dfs(i+1,rem-k,id+k*pw[i],poly);}}
void run(){for(int x=1;x<27;x++){array<int,3> v{x%3,x/3%3,x/9};int j=0;while(!v[j])j++;if(v[j]==1)lines.push_back(v);}assert(lines.size()==13);pw[0]=1;for(int i=1;i<13;i++)pw[i]=3*pw[i-1];array<int,27> p{};p[0]=1;dfs(0,6,0,p);assert(top==8892);
 for(int id=0;id<N;id++){int x=id;for(int i=0;i<13;i++,x/=3)if(x%3){sz[id]+=x%3;if(good[id-pw[i]])good[id]=1;}}
 int small=0,large=0;for(int id=0;id<N;id++)if(!good[id]){bool maximal=true;for(int i=0;i<13;i++)if(id/pw[i]%3<2&&!good[id+pw[i]]){maximal=false;break;}if(!maximal)continue;array<int,13> a{};int twos=0;for(int i=0;i<13;i++){a[i]=id/pw[i]%3;twos+=a[i]==2;}
  if(sz[id]<=7){assert(twos<=1&&3*sz[id]+twos<=21);small++;}else{assert(sz[id]==9&&twos==4);bool plane=false;for(auto v:lines){int s=0;for(int i=0;i<13;i++)if((v[0]*lines[i][0]+v[1]*lines[i][1]+v[2]*lines[i][2])%3==0)s+=a[i];if(s==8)plane=true;}assert(plane);large++;}}
 assert(small==1365&&large==117);cout<<"prime top patterns "<<top<<" maximal bad small "<<small<<" plane+one "<<large<<endl;
}
}
namespace WeightedPlane {
array<array<int,2>,4> lines={{{1,0},{0,1},{1,1},{1,2}}};vector<array<int,4>> top;array<int,4> a{};
void dfs(int i,int rem,array<int,81> poly){if(i==4){if(rem==0&&poly[80])top.push_back(a);return;}for(int k=0;k<=8&&k<=rem;k++){a[i]=k;dfs(i+1,rem-k,poly);array<int,81> q{};for(int x=0;x<81;x++)if(poly[x])for(int j=0;j<2;j++){int s=j?9:1;if(x/s%9<8)q[x+s]=(q[x+s]+poly[x]*lines[i][j])%3;}poly=q;}}
void run(){array<int,81> p{};p[0]=1;dfs(0,16,p);assert(top.size()==372);int mask[18];for(int n=0;n<=8;n++)for(int t=0;t<=1;t++){int b=(1<<(n+1))-1;if(t)b|=b<<3;mask[2*n+t]=b&511;}int bad=0,maxterms=0;for(int k=0;k<18*18*18*18;k++){int x=k,m=0;array<int,4> b{};for(int i=0;i<4;i++){int j=x%18;x/=18;m+=j/2+j%2;b[i]=mask[j];}bool good=false;for(auto c:top){bool yes=true;for(int i=0;i<4;i++)if(!(b[i]>>c[i]&1)){yes=false;break;}if(yes){good=true;break;}}if(!good){bad++;maxterms=max(maxterms,m);}}
 assert(bad==18629&&maxterms==17);cout<<"weighted plane top patterns "<<top.size()<<" bad "<<bad<<" max ordinary terms "<<maxterms<<endl;
}
}
int main(){Affine::run();PrimeTop::run();WeightedPlane::run();}
