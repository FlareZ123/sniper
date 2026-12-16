#include <array>
#include <algorithm>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
using U=uint32_t;using I=uint64_t;
constexpr U MASK=(1u<<27)-1;
U rot(U x,int k){return ((x<<k)|(x>>(27-k)))&MASK;}
struct Bits{
 std::array<U,3> s;
 Bits add(int x,int y)const{Bits t=*this;for(int b=0;b<3;++b)t.s[(b+y)%3]|=rot(s[b],x);return t;}
 int size()const{return __builtin_popcount(s[0])+__builtin_popcount(s[1])+__builtin_popcount(s[2]);}
 bool periodic(int n)const{if(n%3)return false; if(rot(s[0],9)==s[0]&&rot(s[1],9)==s[1]&&rot(s[2],9)==s[2])return true;
  if(s[0]==s[1]&&s[1]==s[2])return true;
  if(rot(s[0],9)==s[1]&&rot(s[1],9)==s[2]&&rot(s[2],9)==s[0])return true;
  return rot(s[0],18)==s[1]&&rot(s[1],18)==s[2]&&rot(s[2],18)==s[0];}
};
struct E{int x,y;I c;};
std::vector<E> el;std::array<I,81> pref;std::array<I,18> cutoff;std::array<I,18> nodes{}, leaves{};
int F(int m){return 1+(m+1)*(m+1)/4;}
int minm=12,maxm=17;int label;
// Every sign pair is represented by its canonical element. A pair of elements
// uses both signs. Independent sign changes translate the support.
void visit(int i,int m,I cost,const Bits& b){
 ++nodes[m];int s=b.size();if(b.periodic(s))return;
 if(m>=minm&&cost<cutoff[m]&&s<F(m)){
  ++leaves[m];std::fprintf(stderr,"SURVIVOR character %d m=%d size=%d\n",label,m,s);std::exit(2);
 }
 bool useful=false;
 for(int k=std::max(minm,m+1);k<=maxm;++k){
  int need=k-m;if(need>2*(int(el.size())-i))break;
  if(s+need>=std::min(F(k),81))continue;
  if(cost+pref[2*i+need]-pref[2*i]<cutoff[k]){useful=true;break;}
 }
 if(!useful)return;
 for(int j=i;j<(int)el.size();++j){
  E e=el[j];if(cost+e.c>=cutoff[maxm])break;
  Bits q=b.add(e.x,e.y);visit(j+1,m+1,cost+e.c,q);
  if(m+2<=maxm&&cost+2*e.c<cutoff[maxm])visit(j+1,m+2,cost+2*e.c,q.add((27-e.x)%27,(3-e.y)%3));
 }
}
int main(){
 int r,k,l;
 while(std::scanf("%d%d%d%d",&label,&r,&k,&l)==4){
  I c[27];for(int j=0;j<r;++j){unsigned long long z;if(std::scanf("%llu",&z)!=1)return 3;c[j]=z;}
  for(int m=minm;m<=maxm;++m){unsigned long long z;if(std::scanf("%llu",&z)!=1)return 3;cutoff[m]=z;}
  for(int m=minm+1;m<=maxm;++m)assert(cutoff[m]>=cutoff[m-1]);
  el.clear();nodes.fill(0);leaves.fill(0);
  for(int x=0;x<27;++x)for(int y=0;y<3;++y){int z=3*x+y,neg=3*((27-x)%27)+(3-y)%3;if(z<neg)el.push_back({x,y,c[(k*x+l*y)%r]});}
  assert(el.size()==40);std::sort(el.begin(),el.end(),[](E a,E b){return a.c<b.c;});pref[0]=0;for(int i=0;i<80;++i)pref[i+1]=pref[i]+el[i/2].c;
  visit(0,0,0,Bits{{1,0,0}});I n=0;for(I x:nodes)n+=x;std::printf("PASS %d %llu\n",label,(unsigned long long)n);std::fflush(stdout);
 }
}
