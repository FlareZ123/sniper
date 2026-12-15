#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <cstdint>
#include <iostream>

#include <vector>
using namespace std;
struct Mask {
 uint64_t a[4];
 Mask(uint64_t x=0):a{x,0,0,0}{}
 explicit operator bool() const {return a[0]||a[1]||a[2]||a[3];}
 bool operator==(const Mask& b) const {return a[0]==b.a[0]&&a[1]==b.a[1]&&a[2]==b.a[2]&&a[3]==b.a[3];}
 bool operator<(const Mask& b) const {for(int k=3;k>=0;k--)if(a[k]!=b.a[k])return a[k]<b.a[k];return false;}
 Mask operator&(const Mask& b)const{Mask c;for(int k=0;k<4;k++)c.a[k]=a[k]&b.a[k];return c;}
 Mask operator|(const Mask& b)const{Mask c;for(int k=0;k<4;k++)c.a[k]=a[k]|b.a[k];return c;}
 Mask operator~()const{Mask c;for(int k=0;k<4;k++)c.a[k]=~a[k];return c;}
 Mask& operator&=(const Mask& b){for(int k=0;k<4;k++)a[k]&=b.a[k];return *this;}
 Mask& operator|=(const Mask& b){for(int k=0;k<4;k++)a[k]|=b.a[k];return *this;}
 void clear(){for(int k=0;k<4;k++)if(a[k]){a[k]&=a[k]-1;return;}}
};
struct Term { Mask m; int w; };
int bit(Mask m){for(int k=0;k<4;k++)if(m.a[k])return 64*k+__builtin_ctzll(m.a[k]);abort();}
int pop(Mask m){return __builtin_popcountll(m.a[0])+__builtin_popcountll(m.a[1])+__builtin_popcountll(m.a[2])+__builtin_popcountll(m.a[3]);}
Mask B(int j){Mask m;m.a[j/64]=uint64_t(1)<<(j%64);return m;}
int n,r,sgn,target,ids[24][24],totalvar;
long long nodes,pruned;
uint64_t stamp[256][256]={},epoch=0;
int paircap[256][256]={};
vector<Term> base;
void gen(int i,int len,int k,Mask m){
 if(i==n){if(len==r)base.push_back({m,sgn*(1<<k)*(k%2?-1:1)});return;}
 gen(i+1,len,k,m);
 for(int l=2;l<=n-i && len+l<=r;l++)gen(i+l,len+l,k+1,m|B(ids[i][l]));
}
void reduce(vector<Term>& ts){
 sort(ts.begin(),ts.end(),[](auto const&a,auto const&b){return a.m<b.m;});
 int j=0;
 for(auto t:ts){if(j && ts[j-1].m==t.m)ts[j-1].w+=t.w;else ts[j++]=t;}
 ts.resize(j);ts.erase(remove_if(ts.begin(),ts.end(),[](auto t){return !t.w;}),ts.end());
}
// All terms contain only unresolved variables; c is already forced contribution.
bool solve(vector<Term> ts,int c){
 nodes++;
 if(ts.empty())return c<=target;
 while(true){
  int upper=c;array<int,256> pos{},neg{};Mask all=0;
  for(auto t:ts){if(t.w>0)upper+=t.w;all|=t.m;for(Mask m=t.m;m;m.clear()){int j=bit(m);(t.w>0?pos[j]:neg[j])+=abs(t.w);}}
  if(upper<=target){pruned++;return true;}
  Mask on=0,off=0;
  for(Mask m=all;m;m.clear()){int j=bit(m);if(!neg[j])on|=B(j);else if(!pos[j])off|=B(j);}
  if(on||off){
   int j=0;
   for(auto t:ts){if(t.m&off)continue;t.m&=~on;if(t.m)ts[j++]=t;else c+=t.w;}
   ts.resize(j);reduce(ts);if(ts.empty())return c<=target;continue;
  }
  // Additional upper: any unresolved singleton negative term must pay
  // either its cost (if selected) or loss of all positive terms involving it.
  // For a single variable use min(cost,positive incidence), safe bound.
  int gap=0;array<int,256> capacity{};++epoch;
  for(auto t:ts)if(t.w<0){int k=pop(t.m);if(k==1)capacity[bit(t.m)]+=-t.w;else if(k==2){int u=bit(t.m);t.m.clear();int v=bit(t.m);stamp[u][v]=epoch;paircap[u][v]=-t.w;}}
  // Pack a negative monomial N against positive monomials T containing N.
  // If N is active its penalty pays; otherwise every such T is lost.
  // Allocate pair capacities first, then singleton capacities.
  for(auto t:ts)if(t.w>0){int avail=t.w,vs[16],k=0;for(Mask m=t.m;m;m.clear())vs[k++]=bit(m);
    for(int i=0;i<k&&avail;i++)for(int j=i+1;j<k&&avail;j++)if(stamp[vs[i]][vs[j]]==epoch){int &c=paircap[vs[i]][vs[j]];int f=min(avail,c);c-=f;avail-=f;gap+=f;}
    for(int i=0;i<k&&avail;i++){int v=vs[i],f=min(avail,capacity[v]);capacity[v]-=f;avail-=f;gap+=f;}}
  if(upper-gap<=target){pruned++;return true;}
  // Choose variable with largest positive incidence to eliminate costly off branches.
  int j=-1;long long score=-1;
  for(Mask m=all;m;m.clear()){int i=bit(m);long long s=pos[i]+neg[i];if(s>score){j=i;score=s;}}
  Mask mask=B(j);vector<Term> yes,no;yes.reserve(ts.size());no.reserve(ts.size());int cy=c;
  for(auto t:ts){if(!(t.m&mask)){yes.push_back(t);no.push_back(t);}else{t.m&=~mask;if(t.m)yes.push_back(t);else cy+=t.w;}}
  reduce(yes);return solve(move(yes),cy)&&solve(move(no),c);
 }
}
// Witness height by the independently derived leading-minor recurrence.
int witness_height(int n, const vector<int>& L){
 vector<vector<int>> p(n+1);p[0]={1};
 for(int j=1;j<=n;j++){
  p[j].resize(j+1);for(int k=1;k<=j;k++)p[j][k]=p[j-1][k-1];
  for(int l:L)if(l<=j)for(int k=0;k<=j-l;k++)p[j][k]-=2*p[j-l][k];
 }
 int h=0;for(int a:p[n])h=max(h,abs(a));return h;
}
int main(int argc,char**argv){
 const int expected[]={4440,8168,18210,36300,66542,156580,333156};
 int first=argc>1?atoi(argv[1]):13,last=argc>1?first:19;
 assert(13<=first&&last<=19);
 for(n=first;n<=last;n++){
  target=expected[n-13];
  vector<int> L=n==13?vector<int>{2,3,6,7}:n<=17?vector<int>{2,3,6,7,11}:vector<int>{2,3,7,8,11,12};
  assert(witness_height(n,L)==target);
  totalvar=0;for(int l=2;l<=n;l++)for(int i=0;i+l<=n;i++)ids[i][l]=totalvar++;
  assert(totalvar<=256);
  for(r=2;r<=n;r++)for(int sign:{1,-1}){
   sgn=sign;base.clear();gen(0,0,0,0);nodes=pruned=0;
   int upper=0;for(auto t:base)if(t.w>0)upper+=t.w;
   if(upper<=target)continue;
   if(!solve(base,0)){cerr<<"FAILED "<<n<<" "<<r<<" "<<sgn<<endl;return 1;}
   cout<<n<<" "<<r<<" "<<sgn<<" upper "<<upper<<" nodes "<<nodes<<" pruned "<<pruned<<endl;
  }
  cout<<"PASS exact height "<<n<<" "<<target<<endl;
 }
}
