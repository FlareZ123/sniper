// Independent forbidden-hyperedge enumeration, followed by direct meet-in-the-middle.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <set>
#include <algorithm>
#include <cstdlib>
using U=uint64_t; using V=std::array<int,3>;
const int N=42; constexpr U ALL=(1ULL<<42)-1;
std::vector<V> p; int idx[7][7][7];
V add(V a,V b){for(int i=0;i<3;i++)a[i]=(a[i]+b[i])%7;return a;}
V neg(V a){for(int i=0;i<3;i++)a[i]=(7-a[i])%7;return a;}
int id(V a){return idx[a[0]][a[1]][a[2]];}
int dot(V a,V b){return (a[0]*b[0]+a[1]*b[1]+a[2]*b[2])%7;}
U bit(int i){return i<0?0:1ULL<<i;}
int pop(U x){return __builtin_popcountll(x);}
int ctz(U x){return __builtin_ctzll(x);}
// Forbid masks indexed by chosen subset, in decreasing index order.
U E1[N],E2[N][N],E3[N][N][N],E4[N][N][N][N];
U nodes[43],leaves=0,passed=0,first_leaf=0; int target,kmax;
std::vector<int> st; std::set<U> maxima;
U forb(int a){return bit(id(neg(p[a])));}
U forb(int a,int b){return bit(id(neg(add(p[a],p[b]))));}
U forb(int a,int b,int c){return bit(id(neg(add(add(p[a],p[b]),p[c]))));}
U forb(int a,int b,int c,int d){return bit(id(neg(add(add(p[a],p[b]),add(p[c],p[d])))));}
void prep(){
 for(int a=0;a<N;a++){E1[a]=forb(a);
  for(int b=0;b<a;b++){E2[a][b]=forb(a,b);
   for(int c=0;c<b;c++){E3[a][b][c]=forb(a,b,c);
    for(int d=0;d<c;d++)E4[a][b][c][d]=forb(a,b,c,d);
   }
  }
 }
}
// Direct meet-in-the-middle zero-sum test (no incremental reachable-sums state).
bool check(){
 int n=st.size(),a=n/2,b=n-a;std::array<bool,343> ls{};
 auto enc=[](V v){return 49*v[0]+7*v[1]+v[2];};
 std::vector<V> l(1<<a),r(1<<b);
 for(int i=1;i<(1<<a);i++){
  l[i]=add(l[i&(i-1)],p[st[ctz(i)]]);int s=enc(l[i]);
  if(!s)return false;ls[s]=true;
 }
 for(int i=1;i<(1<<b);i++){
  r[i]=add(r[i&(i-1)],p[st[a+ctz(i)]]);
  if(r[i]==V{}||ls[enc(neg(r[i]))])return false;
 }
 return true;
}
void dfs(U avail,U chosen){
 int d=st.size();nodes[d]++;
 if(d==target){leaves++;if(!first_leaf)first_leaf=chosen;if(check()){passed++;maxima.insert(chosen);}return;}
 while(pop(avail)>=target-d){
  int i=ctz(avail);avail^=bit(i);
  U banned=E1[i];
  if(kmax>=3)for(int a:st)banned|=E2[i][a];
  if(kmax>=4)for(int a:st)for(int b:st){if(b>=a)break;banned|=E3[i][a][b];}
  if(kmax>=5)for(int a:st)for(int b:st){if(b>=a)break;for(int c:st){if(c>=b)break;banned|=E4[i][a][b][c];}}
  if(kmax>=6)for(int a:st)for(int b:st){if(b>=a)break;for(int c:st){if(c>=b)break;for(int e:st){if(e>=c)break;banned|=bit(id(neg(add(add(add(p[i],p[a]),add(p[b],p[c])),p[e]))));}}}
  U rem=avail&~banned;if(pop(rem)<target-d-1)continue;
  st.push_back(i);dfs(rem,chosen|bit(i));st.pop_back();
 }
}
int main(int argc,char**argv){
 target=argc>1?atoi(argv[1]):14;kmax=argc>2?atoi(argv[2]):5;
 assert(1<=target&&target<=14&&2<=kmax&&kmax<=6);
 for(int x=0;x<7;x++)for(int y=0;y<7;y++)for(int z=0;z<7;z++){
  idx[x][y][z]=-1;V v={x,y,z};if(dot(v,v)==1){idx[x][y][z]=p.size();p.push_back(v);}
 }
 assert(p.size()==N&&p[0]==V({0,0,1}));prep();st={0};dfs(ALL&~1ULL&~E1[0],1);
 std::cout<<"target "<<target<<" max-edge "<<kmax<<"\n";
 for(int i=1;i<=target;i++)std::cout<<i<<" "<<nodes[i]<<"\n";
 std::cout<<"hypergraph leaves "<<leaves<<" exact accepted "<<passed<<"\n";
 std::cout<<"first relaxed leaf "<<std::hex<<first_leaf<<"\n";
 for(U x:maxima)std::cout<<std::hex<<x<<"\n";
}
